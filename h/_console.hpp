//
// Created by os on 5/27/24.
//

#ifndef PROJECT_BASE_V1_1__CONSOLE_HPP
#define PROJECT_BASE_V1_1__CONSOLE_HPP

#include "CircularBuffer.hpp"
#include "_sem.hpp"

class IOBuffer{
public:
    void init();

    void put(char c);

    char get();

    bool is_empty() const { return this->buffer.is_empty(); }

private:
    CircularBuffer<char> buffer;
    _sem *empty;
};

class IO{
public:

    static void init();

    static char _getc();

    static void _putc(char c);

    static IOBuffer Input;
    static IOBuffer Output;
};


#endif //PROJECT_BASE_V1_1__CONSOLE_HPP
