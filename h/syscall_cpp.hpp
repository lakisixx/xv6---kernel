//
// Created by os on 4/24/24.
//

#ifndef PROJECT_BASE_V1_1_SYSCALL_CPP_HPP
#define PROJECT_BASE_V1_1_SYSCALL_CPP_HPP

#include "_thread.hpp"

void* operator new (size_t s);
void operator delete (void*);

class RunWrapper;

class Thread {
    friend class RunWrapper;
public:
    Thread(void (*body)(void *), void *arg);
    virtual ~Thread();
    int start();
    static void dispatch();
    static int sleep(time_t);
protected:
    Thread();
    virtual void run() {}
private:
    thread_t myHandle;
    void (*body)(void *);
    void* arg;
};

class Semaphore {
public:
    Semaphore(unsigned init = 1);
    virtual ~Semaphore();
    int wait();
    int signal();
    int timedWait(time_t);
    int tryWait();
private:
    sem_t myHandle;
};

class PeriodicThread : public Thread {
public:
    void terminate();
    void run() override{
        while(period!=0){
            this->periodicActivation();
            Thread::sleep(period);
        }
    }
protected:
    PeriodicThread(time_t period);
    virtual void periodicActivation() {}
private:
    time_t period;
};

class Console {
public:
    static char getc();
    static void putc(char);
};
#endif //PROJECT_BASE_V1_1_SYSCALL_CPP_HPP
