//
// Created by marko on 20.4.22..
//

#include "../lib/hw.h"
#include "../h/_thread.hpp"
#include "../h/print.hpp"

void workerBodyA()
{
    for (uint64 i = 0; i < 10; i++)
    {
        printString1("A: i=");
        printInteger1(i);
        printString1("\n");
        for (uint64 j = 0; j < 10000; j++)
        {
            for (uint64 k = 0; k < 30000; k++)
            {
                // busy wait
            }
        }
        //thread_dispatch();
    }
}

void workerBodyB()
{
    for (uint64 i = 0; i < 16; i++)
    {
        printString1("B: i=");
        printInteger1(i);
        printString1("\n");
        for (uint64 j = 0; j < 10000; j++)
        {
            for (uint64 k = 0; k < 30000; k++)
            {
                // busy wait
            }
        }
        //thread_dispatch();
    }
}

static uint64 fibonacci(uint64 n)
{
    if (n == 0 || n == 1) { return n; }
    if (n % 10 == 0) { _thread::dispatch(); }
    return fibonacci(n - 1) + fibonacci(n - 2);
}

void workerBodyC()
{
    uint8 i = 0;
    for (; i < 3; i++)
    {
        printString1("C: i=");
        printInteger1(i);
        printString1("\n");
    }

    printString1("C: yield\n");
    __asm__ ("li t1, 7");
    _thread::dispatch();

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));

    printString1("C: t1=");
    printInteger1(t1);
    printString1("\n");

    uint64 result = fibonacci(12);
    printString1("C: fibonaci=");
    printInteger1(result);
    printString1("\n");

    for (; i < 6; i++)
    {
        printString1("C: i=");
        printInteger1(i);
        printString1("\n");
    }
//    _thread::yield();
}

void workerBodyD()
{
    uint8 i = 10;
    for (; i < 13; i++)
    {
        printString1("D: i=");
        printInteger1(i);
        printString1("\n");
    }

    printString1("D: yield\n");
    __asm__ ("li t1, 5");
    _thread::dispatch();

    uint64 result = fibonacci(16);
    printString1("D: fibonaci=");
    printInteger1(result);
    printString1("\n");

    for (; i < 16; i++)
    {
        printString1("D: i=");
        printInteger1(i);
        printString1("\n");
    }
//    _thread::yield();
}