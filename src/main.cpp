

#include "../h/_thread.hpp"
#include "../h/workers.hpp"
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../h/syscall_cpp.hpp"
#include "../test/ThreadSleep_C_API_test.hpp"
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "../h/_console.hpp"
#include "../test/Threads_C_API_test.hpp"

extern void userMain();
extern void testConsumerProducer();

void idle_thread_wrapper(void*){
    while(true){
        thread_dispatch();
    }
}

void a_wrapper(void*){
    userMain();
}

_thread* idle_thread;

int main()
{
    Riscv::w_stvec((uint64) &Riscv::supervisorTrap);
    IO::init();
    _thread* kernel_thread, *a_thread;
    thread_create(&kernel_thread, nullptr, nullptr);
    thread_create(&idle_thread, idle_thread_wrapper, nullptr);
    _thread::running = kernel_thread;
    thread_create(&a_thread, a_wrapper, nullptr);
    _thread::enable_user_mode();

    while(!a_thread->is_finished()) thread_dispatch();
    delete idle_thread;
    while(!IO::Output.is_empty()) thread_dispatch();

    delete a_thread;
    delete kernel_thread;
    return 0;
}
