#include "../h/_thread.hpp"

_thread* _thread::running = nullptr;
bool _thread::is_user_mode_enabled = false;
uint64 _thread::timeSliceCounter = 0;

extern _thread* idle_thread;
extern void idle_thread_wrapper(void*);

_thread::_thread(_thread::Task task, void* argument, uint64* allocated_stack) {
    if (task == nullptr) return;

    this->timeSlice = DEFAULT_TIME_SLICE;
    this->task = task;
    this->argument = argument;
    this->allocated_stack = allocated_stack;
    this->saved_context.sp = (uint64) (&allocated_stack[DEFAULT_STACK_SIZE]);
    this->saved_context.ra = (uint64) _thread::thread_wrapper;
    this->state = ThreadState::READY;
    Scheduler::getInstance().put(this);
}

void _thread::dispatch(){
    Riscv::pushRegisters();
    _thread* old_running = _thread::running;
    if (!old_running->is_finished() && !old_running->is_suspended() && !old_running->is_blocked()){
        Scheduler::getInstance().put(old_running);
        old_running->resume();
    }
    _thread::running = Scheduler::getInstance().get();

    _thread::running->state = ThreadState::RUNNING;
    Riscv::w_sstatus(_thread::running->saved_context.sstatus);
    Riscv::w_sepc(_thread::running->saved_context.sepc);
    context_switch(&old_running->saved_context, &_thread::running->saved_context);
    Riscv::popRegisters();
}

int _thread::create_thread(_thread** handle, _thread::Task task, void* argument, uint64* allocatedStack){
    _thread* created_thread = new _thread(task, argument, allocatedStack);
    if (handle != nullptr) *handle = created_thread;
    if (created_thread == nullptr) return -1;
    return 0;
}

void _thread::thread_wrapper() {
    Riscv::popSppSpie();
    /*if (is_user_mode_enabled){
        _thread::switch_to_user_mode();
    }*/
    _thread::running->task(_thread::running->argument);
    thread_exit();
}

int _thread::exit_thread(){
    if (!_thread::running->is_running()) return -1;
    _thread::running->finish();
    _thread::dispatch();
    return 0;
}

bool _thread::switch_to_user_mode(){
    Riscv::w_a0(SyscallID::SW_USR);
    Riscv::ecall();
    return true;
}