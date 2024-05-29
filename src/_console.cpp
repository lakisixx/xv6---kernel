//
// Created by os on 5/27/24.
//
#include "../h/_console.hpp"

IOBuffer IO::Input{};
IOBuffer IO::Output{};

void IOBuffer::init() {
    this->buffer.init();
    empty->open_sem(&empty,0);
}

void IOBuffer::put(char c) {
    this->buffer.put(c);
    empty->signal_sem();
}

char IOBuffer::get() {
    empty->wait_sem();
    char ret = this->buffer.get();
    return ret;
}

void IO::init() {
    Input.init();
    Output.init();
}

char IO::_getc() {
    return Input.get();
}

void IO::_putc(char c) {
    if (c == 127) {
        Output.put(8);
        Output.put(' ');
        Output.put(8);
    } else {
        Output.put(c);
    }
}
