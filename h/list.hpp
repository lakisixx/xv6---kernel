//
// Created by marko on 20.4.22..
//

#ifndef OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_LIST_HPP
#define OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_LIST_HPP

#include "../lib/hw.h"
#include "MemoryAllocator.hpp"

template<typename T>

class Dequeue
{
public:
    struct Node
    {
        Node* next = nullptr;
        T* data;

        Node(T* data, Node* next = nullptr)
        {
            this->data = data;
            this->next = next;
        }
        void *operator new(size_t n)
        {
            return MemoryAllocator::getInstance().mem_alloc(n);
        }

        void *operator new[](size_t n)
        {
            return MemoryAllocator::getInstance().mem_alloc(n);
        }

        void operator delete(void *p) noexcept
        {
            MemoryAllocator::getInstance().mem_free(p);
        }

        void operator delete[](void *p) noexcept
        {
            MemoryAllocator::getInstance().mem_free(p);
        }
    };

    Node* head = nullptr;
    Node* tail = nullptr;

    Dequeue() = default;
    Dequeue(const Dequeue&) = delete; // delete copy constructor
    Dequeue& operator=(const Dequeue&) = delete; // delete copy assignment operator

    void push_back(T* element);

    T* pop_front();

    T* front() const;

    bool contains(T*) const;

    void *operator new(size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    }

    void *operator new[](size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    }

    void operator delete(void *p) noexcept
    {
        MemoryAllocator::getInstance().mem_free(p);
    }

    void operator delete[](void *p) noexcept
    {
        MemoryAllocator::getInstance().mem_free(p);
    }

};
template<typename T>
void Dequeue<T>::push_back(T* element)
{
    Node* node = new Node(element);
    if (this->tail != nullptr)
    {
        this->tail->next = node;
        this->tail = node;
    }
    else
        this->tail = this->head = node;
}

template<typename T>
T* Dequeue<T>::pop_front()
{
    if (this->head == nullptr)
        return nullptr;
    Node* node = this->head;
    this->head = this->head->next;
    if (this->head == nullptr)
        this->tail = nullptr;
    T* data = node->data;
    delete node;
    return data;
}

template<typename T>
T* Dequeue<T>::front() const
{
    if (this->head == nullptr)
        return nullptr;
    else
        return this->head->data;
}

template<typename T>
bool Dequeue<T>::contains(T* t) const {
    Node* p = head;
    while(p){
        if(p->data==t) return true;
        p = p->next;
    }
    return false;
}

#endif //OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_LIST_HPP
