#pragma once

namespace utils {

    class NonCopyable
    {
    public:
        NonCopyable() = default;
        NonCopyable(const NonCopyable&) = delete;
        NonCopyable(NonCopyable&&) = default;
        NonCopyable& operator=(const NonCopyable&) = delete;
        NonCopyable& operator=(NonCopyable&&) = default;
        ~NonCopyable() = default;
    };

    enum class WorkloadType : uint8_t {
        CpuBound,   // чистые вычисления
        IoBound,    // много ожидания
        Mixed       // смешанная нагрузка
    };

    struct TaskError
    {
        std::string                           name;
        std::exception_ptr                    exc;
        std::chrono::system_clock::time_point exc_time;
    };
} // namespace utils
