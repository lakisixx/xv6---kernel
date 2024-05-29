//
// Created by os on 4/23/24.
//

#ifndef PROJECT_BASE_V1_1_SYSCALL_ID_HPP
#define PROJECT_BASE_V1_1_SYSCALL_ID_HPP

enum SyscallID : uint64{
    MEM_ALLOC = 0x01,
    MEM_FREE = 0x02,
    THREAD_CREATE = 0x11,
    THREAD_EXIT = 0x12,
    THREAD_DISPATCH = 0x13,
    SEM_OPEN = 0x21,
    SEM_CLOSE = 0x22,
    SEM_WAIT = 0x23,
    SEM_SIGNAL = 0x24,
    SEM_TIMEDWAIT = 0x25,
    SEM_TRYWAIT = 0x26,
    TIME_SLEEP = 0x31,
    GETC = 0x41,
    PUTC = 0x42,
    SW_USR = 0x100
};


#endif //PROJECT_BASE_V1_1_SYSCALL_ID_HPP
