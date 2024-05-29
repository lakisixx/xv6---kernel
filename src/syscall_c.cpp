//
// Created by os on 4/23/24.
//

#include "../h/syscall_c.hpp"
#include "../h/syscall_id.hpp"
#include "../h/riscv.hpp"

uint64 system_call_function(uint64 call_id, void* a1 = nullptr, void* a2 = nullptr, void* a3 = nullptr, void* a4 = nullptr){


    uint64 ret_value;
    Riscv::ecall();
    ret_value = Riscv::r_a0();
    return ret_value;
}

void *mem_alloc(size_t size) {
    return (void*) system_call_function(SyscallID::MEM_ALLOC, (void*) size);
}

int mem_free(void * ptr) {
    return (int) system_call_function(SyscallID::MEM_FREE, ptr);
}

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    uint64 *stack = nullptr;
    if (start_routine != nullptr) {
        stack = (uint64 *) mem_alloc(sizeof(uint64) * DEFAULT_STACK_SIZE);
        if (stack == nullptr) return -1;
    }
    return (int) system_call_function(SyscallID::THREAD_CREATE, (void*) handle, (void*) start_routine, (void*)arg, (void*) stack);
}

int thread_exit() {
    return (int) system_call_function(SyscallID::THREAD_EXIT);
}

void thread_dispatch() {
    system_call_function(SyscallID::THREAD_DISPATCH);
}

int sem_open(sem_t *handle, uint32 init) {
    return (int) system_call_function(SyscallID::SEM_OPEN, (void*) handle, (void*) ((uint64)init));
}

int sem_close(sem_t handle) {
    return (int) system_call_function(SyscallID::SEM_CLOSE, (void*) handle);
}

int sem_wait(sem_t id) {
    return (int) system_call_function(SyscallID::SEM_WAIT, (void*) id);
}

int sem_signal(sem_t id) {
    return (int) system_call_function(SyscallID::SEM_SIGNAL, (void*) id);
}

int sem_timedwait(sem_t id, time_t timeout) {
    return (int) system_call_function(SyscallID::SEM_TIMEDWAIT, (void*) id, (void*) timeout);
}

int sem_trywait(sem_t id) {
    return (int) system_call_function(SyscallID::SEM_TRYWAIT, (void*) id);
}

int time_sleep(time_t time) {
    return (int) system_call_function(SyscallID::TIME_SLEEP, (void*) time);
}

char getc() {
    return (char) system_call_function(SyscallID::GETC);
}

void putc(char c) {
    system_call_function(SyscallID::PUTC, (void*) ((uint64)c));
}



