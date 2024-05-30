//
// Created by os on 4/24/24.
//

#include "../h/syscall_cpp.hpp"

class RunWrapper{
public:
    static void runWrapper(void* arg) {
        Thread* thread = static_cast<Thread*>(arg);
        thread->run();
    }
};

Thread::Thread(void (* body)(void*), void* arg)
{
    this->body = body;
    this->arg = arg;
    this->myHandle = nullptr;
}

Thread::~Thread()
{
    delete myHandle;
}

int Thread::start()
{
    _thread::Task task_to_run =
            this->body== nullptr?RunWrapper::runWrapper:this->body;
    void* argument = this->body== nullptr?this:this->arg;
    return thread_create(&myHandle, task_to_run, argument);
}

void Thread::dispatch()
{
    thread_dispatch();
}

Thread::Thread()
{
    this->myHandle = nullptr;
    this->body = nullptr;
    this->arg  = nullptr;
}
int Thread::sleep(time_t t)
{
    return time_sleep(t);
}

Semaphore::Semaphore(unsigned int init)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
{
    sem_close(myHandle);
}

int Semaphore::wait()
{
    return sem_wait(myHandle);
}

int Semaphore::signal()
{
    return sem_signal(this->myHandle);
}

int Semaphore::timedWait(time_t t) {
    return sem_timedwait(myHandle, t);
}

int Semaphore::tryWait() {
    return sem_trywait(myHandle);
}

char Console::getc()
{
    return ::getc();
}

void Console::putc(char c)
{
    ::putc(c);
}

void PeriodicThread::terminate() {
    period = 0;
}



PeriodicThread::PeriodicThread(time_t period) {
    this->period = period;
}
