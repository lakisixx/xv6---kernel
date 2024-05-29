//
// Created by os on 4/25/24.
//

#ifndef PROJECT_BASE_V1_1__THREAD_HPP
#define PROJECT_BASE_V1_1__THREAD_HPP

#include "scheduler.hpp"
#include "../lib/hw.h"
#include "syscall_c.hpp"
#include "syscall_id.hpp"
#include "riscv.hpp"
#include "print.hpp"

class _thread
{
    friend class SleepQueue;
    friend class _sem;
public:
    // task is a pointer to a function that has no return value and takes one void* argument
    using Task = void (*)(void*);
    enum ThreadState
    {
        CREATED, READY, RUNNING, SUSPENDED, BLOCKED, FINISHED
    };

    static _thread* running;
    static uint64 timeSliceCounter;

    ~_thread()
    {
        if(allocated_stack) mem_free(allocated_stack);
    }

    static int create_thread(_thread** handle, Task task, void* argument, uint64* allocatedStack);
    static int exit_thread();
    static void dispatch();
    uint64 getTimeSlice() const {return timeSlice;}
    static void enable_user_mode()
    {
        is_user_mode_enabled = true;
    }
    bool is_finished() const
    {
        return this->state == ThreadState::FINISHED;
    }
    bool is_running() const
    {
        return this->state == ThreadState::RUNNING;
    }
    void *operator new(size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    }

    void *operator new[](size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    }

    void operator delete(void *p) noexcept
    {
        MemoryAllocator::getInstance().mem_free(p);
    }

    void operator delete[](void *p) noexcept
    {
        MemoryAllocator::getInstance().mem_free(p);
    }

private:
    struct SavedContext
    {
        uint64 ra;
        uint64 sp;
        uint64 sstatus;
        uint64 sepc;
    };
    // stack is allocated before calling _thread::CreateThread. It is allocated in the C api syscall.
    explicit _thread(_thread::Task task, void* argument, uint64* allocated_stack);

    static void context_switch(SavedContext* old_context, SavedContext* new_context); //implemented in _contextSwitch.s
    static void thread_wrapper();
    static bool switch_to_user_mode(); // calls the necessary assembly instructions to pop the set the appropriate privilege level
    uint64 timeSlice;
    void suspend()
    {
        this->state = ThreadState::SUSPENDED;
    };
    void finish()
    {
        this->state = ThreadState::FINISHED;
    }
    void block()
    {
        this->state = ThreadState::BLOCKED;
    }
    bool is_blocked()
    {
        return this->state == ThreadState::BLOCKED;
    }
    bool is_suspended()
    {
        return this->state == ThreadState::SUSPENDED;
    }
    void resume()
    {
        this->state = ThreadState::READY;
    }

    static bool is_user_mode_enabled;
    ThreadState state = ThreadState::CREATED;
    SavedContext saved_context = { 0, 0 };
    Task task = nullptr;
    uint64* allocated_stack = nullptr;
    void* argument;
    bool wait_returns_error = false;

};

#endif //PROJECT_BASE_V1_1__THREAD_HPP
