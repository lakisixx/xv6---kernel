//
// Created by os on 4/20/24.
//

#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator(){
    start_address = (size_t) HEAP_START_ADDR;
    start_address = start_address-start_address%MEM_BLOCK_SIZE+MEM_BLOCK_SIZE;
    end_address = (size_t) HEAP_END_ADDR;
    free_mem =end_address-start_address;
    head = (BlockList*) start_address;
    head->size = this->end_address - this->start_address - sizeof(BlockList);
    head->next = nullptr;
}

MemoryAllocator &MemoryAllocator::getInstance() {
    static MemoryAllocator instance;
    return instance;
}

void *MemoryAllocator::mem_alloc(size_t size) {
    if (!head || size <= 0) return nullptr;
    size_t number_of_blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    size_t rounded_number_of_bytes = number_of_blocks * MEM_BLOCK_SIZE;
    BlockList *current = head, *previous = nullptr;

    for(;current!=nullptr;previous=current,current=current->next) {
        if(current->size>=size) break;
    }

    if (!current) return nullptr;

    size_t remaining_size = current->size- rounded_number_of_bytes;
    if (remaining_size > sizeof(BlockList) + MEM_BLOCK_SIZE) {
        current->size = rounded_number_of_bytes;
        auto *new_header = (BlockList*)((char *) current + sizeof(BlockList) + rounded_number_of_bytes);
        if (previous) previous->next = new_header;
        else this->head = new_header;
        new_header->next = current->next;
        new_header->size = remaining_size - sizeof(BlockList);
    }
    else {
        if (previous) previous->next = current->next;
        else this->head = current->next;
    }
    current->next = nullptr;
    return (char *) current + sizeof(BlockList);
}


int MemoryAllocator::mem_free(void *ptr) {
    if(ptr == nullptr) return -1;
    auto address = (size_t) ptr;
    if(address<start_address or address>=end_address) return -1;
    auto header = (BlockList*)((char *) ptr-sizeof(BlockList));
    BlockList *current = head > header ? nullptr: head;

    while (current && current->next != nullptr && current->next < header){
        current = current->next;
    }
    if (current == nullptr) {
        header->next = head;
        head = header;
    }
    else {
        header->next = current->next;
        current->next = header;
    }
    return 0;
}

