//
// Created by marko on 20.4.22..
//

#ifndef OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_SCHEDULER_HPP
#define OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_SCHEDULER_HPP

#include "list.hpp"
#include "_thread.hpp"

class _thread;

class Scheduler
{
private:
    static Dequeue<_thread> readyThreadQueue;
    Scheduler() = default;
    Scheduler(const Scheduler&) = delete;
    Scheduler& operator=(const Scheduler&) = delete;
    static int count;
public:
    static _thread *get();

    static void put(_thread *ccb);

    static Scheduler& getInstance();

    static bool isEmpty();

    static int numOfElements();
};

#endif //OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_SCHEDULER_HPP
