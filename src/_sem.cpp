//
// Created by os on 5/16/24.
//
extern "C" void halt();
#include "../h/_sem.hpp"

int _sem::open_sem(sem_t* handle, uint32 init) {
    auto sem_cr = new _sem(init);
    if (handle != nullptr) *handle = sem_cr;
    else return -1;
    return 0;
}

int _sem::close_sem() {
    while (blocked.front() != nullptr)
    {
        _thread* t = blocked.pop_front();
        t->resume();
        t->wait_returns_error = true;
        Scheduler::getInstance().put(t);
    }
    return 0;
}

void _sem::block() {
    _thread::running->block();
    blocked.push_back(_thread::running);
    _thread::dispatch();
}

void _sem::unblock() {
    _thread* t = blocked.pop_front();
    if(t!=nullptr){
        t->resume();
        Scheduler::getInstance().put(t);
    }
}

int _sem::wait_sem() {
    if (val == 0) block();
    else --val;
    return 0;
}

int _sem::signal_sem() {
    if (blocked.front() != nullptr) unblock();
    else ++val;
    return 0;
}

int _sem::timedwait_sem(time_t) {
    return 0;
}

int _sem::trywait_sem() {
    if(val == 0) return 0;
    else if(val > 0) return 1;
    return -1;
}

