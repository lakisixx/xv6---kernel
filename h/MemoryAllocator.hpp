//
// Created by os on 4/20/24.
//

#ifndef PROJECT_BASE_V1_1_MEMORYALLOCATOR_HPP
#define PROJECT_BASE_V1_1_MEMORYALLOCATOR_HPP

#include "../lib/hw.h"

class MemoryAllocator {
public:
    MemoryAllocator(const MemoryAllocator&) = delete;
    MemoryAllocator& operator=(const MemoryAllocator&) = delete;
    static MemoryAllocator& getInstance();
    void* mem_alloc(size_t size);
    int mem_free(void* ptr);
    size_t getFreeMem() const {return free_mem;}
private:
    MemoryAllocator();
    struct BlockList{
        size_t size;
        BlockList* next;
    };
    size_t start_address;
    size_t end_address;
    size_t free_mem;
    BlockList* head;
};


#endif //PROJECT_BASE_V1_1_MEMORYALLOCATOR_HPP
