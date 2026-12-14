#pragma once
#include <condition_variable>
#include <mutex>
#include <vector>
#include <thread>
#include <future>
#include <queue>
#include <functional>
#include <algorithm>

#include "utils.h"

namespace utils
{
    class ThreadPool : public NonCopyable {
    public:
        explicit ThreadPool(std::size_t threadPoolSize = 0);
        template <class F, class ... Args>
        auto submit(
            F&& f,
            Args&&... args)
        -> std::future<std::invoke_result_t<std::decay_t<F>, std::decay_t<Args>...>>;

        ~ThreadPool();

        void setThreadCount(std::size_t threadPoolSize);
        void setWorkload(WorkloadType workload);

        std::vector<TaskError> getLastErrors() const;

    private:
        std::size_t optimalThreadCount(WorkloadType workload);
        void StoreError(std::exception_ptr exc);

        std::size_t recommendedThreadCount() noexcept;

        void shutdown() noexcept;
        void worker(std::stop_token st);

        mutable std::mutex                m_globalMtx;
        mutable std::mutex                m_setThreadCountGuard;

        std::vector<std::jthread>         m_workers;
        std::condition_variable_any       m_globalCv;
        std::queue<std::function<void()>> m_tasks;
        std::atomic_bool                  m_isRunning{true};

        std::mutex                        m_workloadMtx;
        WorkloadType                      m_workload = WorkloadType::Mixed;

        std::vector<TaskError>                m_exceptions;
        std::size_t                           m_exceptionCounter{0};
        std::chrono::system_clock::time_point m_lastErrorTime;
        mutable std::mutex                    m_errorGuard;
    };
} // namespace utils
