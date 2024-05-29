//
// Created by marko on 20.4.22..
//

#include "../h/scheduler.hpp"

Dequeue<_thread> Scheduler::readyThreadQueue;
int Scheduler::count = 0;

_thread *Scheduler::get()
{
    count--;
    return readyThreadQueue.pop_front();
}

void Scheduler::put(_thread *ccb)
{
    readyThreadQueue.push_back(ccb);
    count++;
}

Scheduler &Scheduler::getInstance() {
    static Scheduler s;
    return s;
}

bool Scheduler::isEmpty() {
    return readyThreadQueue.front()==nullptr;
}

int Scheduler::numOfElements() {
    return count;
}

