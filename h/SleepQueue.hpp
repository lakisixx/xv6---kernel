//
// Created by os on 5/19/24.
//

#ifndef PROJECT_BASE_V1_1_SLEEPQUEUE_HPP
#define PROJECT_BASE_V1_1_SLEEPQUEUE_HPP

#include "_thread.hpp"
#include "print.hpp"


class SleepQueue {
    struct Elem
    {
        _thread *data;
        time_t relTime;
        Elem(_thread *data, time_t t) : data(data),relTime(t) {}
        Elem():Elem(nullptr,0){}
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

    };
    Elem* array;
    SleepQueue() : cnt(0){
        array = new Elem[length];
    }
    int cnt;
    int length = 10;
public:
    static SleepQueue& getInstance();
    int insert(time_t);
    void update();
    bool isEmpty(){return cnt==0;}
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
};


#endif //PROJECT_BASE_V1_1_SLEEPQUEUE_HPP
