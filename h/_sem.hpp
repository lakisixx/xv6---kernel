//
// Created by os on 5/16/24.
//

#ifndef PROJECT_BASE_V1_1__SEM_HPP
#define PROJECT_BASE_V1_1__SEM_HPP

#include "syscall_c.hpp"
#include "list.hpp"
#include "_thread.hpp"
#include "../h/print.hpp"

class _sem {
public:
    static int open_sem(sem_t*, uint32);
    int close_sem();
    int wait_sem();
    int signal_sem();
    int timedwait_sem(time_t);
    int trywait_sem();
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
protected:
    void block();
    void unblock();
private:
    _sem(uint32 val = 1) : val(val){}
    unsigned val;
    Dequeue<_thread> blocked;
};


#endif //PROJECT_BASE_V1_1__SEM_HPP
