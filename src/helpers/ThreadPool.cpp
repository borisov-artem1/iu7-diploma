#include "ThreadPool.h"

#include <algorithm>


namespace utils
{
    ThreadPool::ThreadPool(std::size_t threadPoolSize)
    {
        setThreadCount(threadPoolSize);
    }

    void ThreadPool::setWorkload(WorkloadType workload)
    {
        std::lock_guard lock(m_workloadMtx);
        m_workload = workload;
    }

    std::vector<TaskError> ThreadPool::getLastErrors() const
    {
        std::lock_guard lock(m_errorGuard);
        return m_exceptions;
    }

    std::size_t ThreadPool::recommendedThreadCount() noexcept
    {
        const unsigned hc = std::thread::hardware_concurrency();
        return std::max<std::size_t>(1, hc);
    }

    std::size_t ThreadPool::optimalThreadCount(WorkloadType workload)
    {
        std::size_t hw = 0;
        if (const char* env = std::getenv("CPU_LIMIT")) {
            hw = static_cast<std::size_t>(std::max(1L, std::atol(env)));
        }
        if (hw == 0) {
            hw = std::thread::hardware_concurrency();
        }

        if (hw == 0) hw = 2;

        switch (workload) {
        case WorkloadType::CpuBound:
            // Чуть больше ядер, чтобы не простаивать на границах задач,
            // но не настолько, чтобы начать троттлить.
            return std::max<std::size_t>(1, hw);

        case WorkloadType::IoBound:
            // Эвристика: I/O-задачи обычно ждут в 5–20 раз дольше, чем считают.
            // Берём 4× ядра как безопасный старт; точнее — замерять.
            return std::max<std::size_t>(1, hw * 4);

        case WorkloadType::Mixed:
            return std::max<std::size_t>(1, static_cast<std::size_t>(hw * 1.5));
        }
        return std::max<std::size_t>(1, hw);
    }

    template<class F, class... Args>
    auto ThreadPool::submit(
        F&& f,
        Args&&... args)
    -> std::future<std::invoke_result_t<std::decay_t<F>, std::decay_t<Args>...>>
    {
        using ReturnType = std::invoke_result_t<std::decay_t<F>, std::decay_t<Args>...>;

        auto task = std::make_shared<std::packaged_task<ReturnType()>>(
            [func = std::forward<F>(f), ...a = std::forward<Args>(args)] mutable -> ReturnType
            {
                return std::invoke(std::move(func), std::move(a)...);
            });

        auto future = task->get_future();

        if (!m_isRunning)
            throw std::runtime_error("Call submit after destruction");

        {
            std::lock_guard lock(m_globalMtx);
            m_tasks.emplace([task] { (*task)(); });
        }
        m_globalCv.notify_one();

        return future;
    }

    void ThreadPool::setThreadCount(std::size_t threadPoolSize)
    {
        if (threadPoolSize == 0) threadPoolSize = optimalThreadCount(m_workload);

        const std::size_t poolSize = std::clamp<std::size_t>(threadPoolSize, 1, recommendedThreadCount());

        std::lock_guard resizeLock(m_setThreadCountGuard);

        if (poolSize == m_workers.size()) return;

        if (poolSize < m_workers.size())
        {
            std::lock_guard workersLock(m_globalMtx);
            std::vector<std::jthread> retires;
            for (std::size_t i = poolSize; i < m_workers.size(); i++)
            {
                m_workers[i].request_stop();
                retires.push_back(std::move(m_workers[i]));
            }

            m_workers.resize(poolSize);
        } else
        {
            std::lock_guard workersLock(m_globalMtx);
            m_workers.reserve(poolSize);
            std::size_t i = m_workers.size();
            for (; i < poolSize; i++)
            {
                m_workers.emplace_back([this] (std::stop_token st) { worker(st); });
            }
        }
    }

    void ThreadPool::StoreError(std::exception_ptr exc)
    {
        std::lock_guard lock(m_errorGuard);
        std::string name = "Task" + std::to_string(m_exceptionCounter++);
        m_exceptions.emplace_back(std::move(name), std::move(exc), std::chrono::system_clock::now());
    }

    void ThreadPool::shutdown() noexcept
    {
        if (m_isRunning.exchange(true, std::memory_order_acq_rel)) return;

        for (auto& worker : m_workers)
        {
            worker.request_stop();
        }
        m_globalCv.notify_all();
        m_workers.clear();
    }

    void ThreadPool::worker(std::stop_token st)
    {
        std::function<void()> task;
        while (true)
        {
            {
                std::unique_lock lock(m_globalMtx);
                m_globalCv.wait(lock, st, [this]
                {
                    return !m_tasks.empty();
                });

                if (st.stop_requested() || !m_isRunning.load(std::memory_order_relaxed)) return;

                task = std::move(m_tasks.front());
                m_tasks.pop();
            }

            try
            {
                task();
            } catch (...)
            {
                StoreError(std::current_exception());
            }
        }

    }

    ThreadPool::~ThreadPool()
    {
        shutdown();
    }
} // namespace utils
