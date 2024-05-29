#include "../h/riscv.hpp"
#include "../h/_thread.hpp"
#include "../h/_sem.hpp"
#include "../lib/console.h"
#include "../lib/mem.h"
#include "../h/print.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/syscall_c.hpp"
#include "../h/syscall_id.hpp"
#include "../h/SleepQueue.hpp"
#include "../h/_console.hpp"

static int counter = 0;

void Riscv::popSppSpie(){
    __asm__ volatile("csrw sepc, ra");
    __asm__ volatile("sret");
}

void diagnose(){
    printString1("\n");
    const uint64 volatile scause = Riscv::r_scause();
    const uint64 volatile stval = Riscv::r_stval();
    const uint64 volatile sstatus = Riscv::r_sstatus();
    const uint64 volatile sepc = Riscv::r_sepc();
    const long volatile s0 = Riscv::r_s0();
    printString1("stval: ");
    printInteger1(stval);
    printString1("\n");
    printString1("scause: ");
    printInteger1(scause);
    printString1("\n");
    printString1("sstatus: ");
    printInteger1(sstatus);
    printString1("\n");
    printString1("sepc: ");
    printInteger1(sepc);
    printString1("\n");
    printString1("s0: ");
    printInteger1(s0);
    printString1("\n");
}

extern "C" void halt();


extern "C" uint64 handleSupervisorTrap(uint64 s_id, void* a1, void* a2, void* a3, void* a4)
{
    uint64 scause = Riscv::r_scause();
    uint64 ret_value = 0;
    if (scause == 0x0000000000000002UL) {
        printString1("\nException: Illegal instruction!");
        if(counter==0){
            diagnose();
            for(int i = 0; i < 100000000; i++);
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000005UL) {
        printString1("\nException: Illegal read address!");
        if(counter==0){
            diagnose();
            for(int i = 0; i < 100000000; i++);
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000007UL) {
        printString1("\nException: Illegal write address!");
        if(counter==0){
            diagnose();
            for(int i = 0; i < 100000000; i++);
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000008UL || scause == 0x0000000000000009UL) {
        uint64 volatile sepc = Riscv::r_sepc() + 4;
        uint64 volatile sstatus = Riscv::r_sstatus();
        if (s_id == MEM_ALLOC) {
            ret_value = (uint64) MemoryAllocator::getInstance().mem_alloc((size_t) a1);
        } else if (s_id == MEM_FREE) {
            ret_value = (uint64) MemoryAllocator::getInstance().mem_free(a1);
        } else if (s_id == THREAD_CREATE) {
            ret_value = (uint64) _thread::create_thread((_thread **) a1, (_thread::Task) a2, a3, (uint64 *) a4);
        } else if (s_id == THREAD_EXIT)
            ret_value = (uint64) _thread::exit_thread();
        else if (s_id == THREAD_DISPATCH) {
            _thread::dispatch();
        } else if (s_id == SEM_OPEN) {
            ret_value = (uint64) _sem::open_sem((_sem **) a1, (unsigned int) ((uint64) a2));
        } else if (s_id == SEM_CLOSE) {
            ((sem_t) a1)->close_sem();
            ret_value = MemoryAllocator::getInstance().mem_free((sem_t) a1);
        } else if (s_id == SEM_WAIT) {
            ret_value = (uint64) ((sem_t) a1)->wait_sem();
        } else if (s_id == SEM_SIGNAL) {
            ret_value = (uint64) ((sem_t) a1)->signal_sem();
        } else if (s_id == SW_USR) {
            Riscv::ms_sstatus(Riscv::SSTATUS_SIE);
        } else if (s_id == PUTC) {
            IO::_putc((uint64) a1);
        } else if (s_id == GETC) {
            ret_value = (uint64) IO::_getc();
        } else if (s_id == TIME_SLEEP) {
            ret_value = (uint64) SleepQueue::getInstance().insert((time_t) a1);
        } else if (s_id == SEM_TIMEDWAIT) {
            ret_value = (uint64) ((sem_t)a1)->timedwait_sem((time_t)a2);
        }
        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
        return ret_value;
    }
    else if (scause == 0x8000000000000001UL){
            while ((*((char *) CONSOLE_STATUS) & CONSOLE_TX_STATUS_BIT) && !IO::Output.is_empty()) {
                char c = IO::Output.get();
                *(volatile char *) CONSOLE_TX_DATA = c;
            }
            Riscv::mc_sip(Riscv::SIP_SSIP);
            SleepQueue::getInstance().update();
            _thread::timeSliceCounter++;
            if (_thread::timeSliceCounter >= _thread::running->getTimeSlice()) {
                uint64 sepc = Riscv::r_sepc();
                uint64 sstatus = Riscv::r_sstatus();
                _thread::timeSliceCounter = 0;
                _thread::dispatch();
                Riscv::w_sstatus(sstatus);
                Riscv::w_sepc(sepc);
            }

    }
    else if (scause == 0x8000000000000009UL) {
        uint64 sepc = Riscv::r_sepc();
        uint64 sstatuc = Riscv::r_sstatus();
        if (plic_claim() == CONSOLE_IRQ) {
            if ((*((char *) CONSOLE_STATUS) & CONSOLE_RX_STATUS_BIT)) {
                volatile char c = *(char *) CONSOLE_RX_DATA;
                IO::Input.put(c);
            }
            plic_complete(CONSOLE_IRQ);
        }
        Riscv::w_sepc(sepc);
        Riscv::w_sstatus(sstatuc);
    }
    else
    {
        diagnose();
        halt();
    }
    return ret_value;
}