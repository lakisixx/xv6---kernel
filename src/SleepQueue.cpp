//
// Created by os on 5/19/24.
//

#include "../h/SleepQueue.hpp"

SleepQueue &SleepQueue::getInstance() {
    static SleepQueue instance;
    return instance;
}

int SleepQueue::insert(time_t time) {
    if(time<1) return 0;
    _thread::running->suspend();
    for(int i = 0; i < length; i++){
        if(array[i].data == nullptr){
            array[i].data = _thread::running;
            array[i].relTime = time;
            cnt++;
            break;
        }
    }
    _thread::dispatch();
    return 0;
}

void SleepQueue::update() {
    for(int i = 0; i < length && cnt != 0; i++){
        /*printString1("BLocked length ");
        printInteger1(cnt);
        printString1("\n");*/
        if(array[i].data != nullptr){
            if(array[i].relTime<=1){
                array[i].data->resume();
                Scheduler::getInstance().put(array[i].data);
                array[i].data = nullptr;
                array[i].relTime = 0;
                cnt--;
            }
            else array[i].relTime--;
        }
    }
}