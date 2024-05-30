
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	ac013103          	ld	sp,-1344(sp) # 8000bac0 <_GLOBAL_OFFSET_TABLE_+0x48>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	46d060ef          	jal	ra,80006c88 <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <_ZN5Riscv13pushRegistersEv>:
.global _ZN5Riscv13pushRegistersEv
.type _ZN5Riscv13pushRegistersEv, @function
_ZN5Riscv13pushRegistersEv:
    addi sp, sp, -256
    80001000:	f0010113          	addi	sp,sp,-256
    // https://sourceware.org/binutils/docs/as/Irp.html
    .irp index, 3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    sd x\index, \index * 8(sp)
    .endr
    80001004:	00313c23          	sd	gp,24(sp)
    80001008:	02413023          	sd	tp,32(sp)
    8000100c:	02513423          	sd	t0,40(sp)
    80001010:	02613823          	sd	t1,48(sp)
    80001014:	02713c23          	sd	t2,56(sp)
    80001018:	04813023          	sd	s0,64(sp)
    8000101c:	04913423          	sd	s1,72(sp)
    80001020:	04a13823          	sd	a0,80(sp)
    80001024:	04b13c23          	sd	a1,88(sp)
    80001028:	06c13023          	sd	a2,96(sp)
    8000102c:	06d13423          	sd	a3,104(sp)
    80001030:	06e13823          	sd	a4,112(sp)
    80001034:	06f13c23          	sd	a5,120(sp)
    80001038:	09013023          	sd	a6,128(sp)
    8000103c:	09113423          	sd	a7,136(sp)
    80001040:	09213823          	sd	s2,144(sp)
    80001044:	09313c23          	sd	s3,152(sp)
    80001048:	0b413023          	sd	s4,160(sp)
    8000104c:	0b513423          	sd	s5,168(sp)
    80001050:	0b613823          	sd	s6,176(sp)
    80001054:	0b713c23          	sd	s7,184(sp)
    80001058:	0d813023          	sd	s8,192(sp)
    8000105c:	0d913423          	sd	s9,200(sp)
    80001060:	0da13823          	sd	s10,208(sp)
    80001064:	0db13c23          	sd	s11,216(sp)
    80001068:	0fc13023          	sd	t3,224(sp)
    8000106c:	0fd13423          	sd	t4,232(sp)
    80001070:	0fe13823          	sd	t5,240(sp)
    80001074:	0ff13c23          	sd	t6,248(sp)
    ret
    80001078:	00008067          	ret

000000008000107c <_ZN5Riscv12popRegistersEv>:
.type _ZN5Riscv12popRegistersEv, @function
_ZN5Riscv12popRegistersEv:
    // https://sourceware.org/binutils/docs/as/Irp.html
    .irp index, 3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld x\index, \index * 8(sp)
    .endr
    8000107c:	01813183          	ld	gp,24(sp)
    80001080:	02013203          	ld	tp,32(sp)
    80001084:	02813283          	ld	t0,40(sp)
    80001088:	03013303          	ld	t1,48(sp)
    8000108c:	03813383          	ld	t2,56(sp)
    80001090:	04013403          	ld	s0,64(sp)
    80001094:	04813483          	ld	s1,72(sp)
    80001098:	05013503          	ld	a0,80(sp)
    8000109c:	05813583          	ld	a1,88(sp)
    800010a0:	06013603          	ld	a2,96(sp)
    800010a4:	06813683          	ld	a3,104(sp)
    800010a8:	07013703          	ld	a4,112(sp)
    800010ac:	07813783          	ld	a5,120(sp)
    800010b0:	08013803          	ld	a6,128(sp)
    800010b4:	08813883          	ld	a7,136(sp)
    800010b8:	09013903          	ld	s2,144(sp)
    800010bc:	09813983          	ld	s3,152(sp)
    800010c0:	0a013a03          	ld	s4,160(sp)
    800010c4:	0a813a83          	ld	s5,168(sp)
    800010c8:	0b013b03          	ld	s6,176(sp)
    800010cc:	0b813b83          	ld	s7,184(sp)
    800010d0:	0c013c03          	ld	s8,192(sp)
    800010d4:	0c813c83          	ld	s9,200(sp)
    800010d8:	0d013d03          	ld	s10,208(sp)
    800010dc:	0d813d83          	ld	s11,216(sp)
    800010e0:	0e013e03          	ld	t3,224(sp)
    800010e4:	0e813e83          	ld	t4,232(sp)
    800010e8:	0f013f03          	ld	t5,240(sp)
    800010ec:	0f813f83          	ld	t6,248(sp)
    addi sp, sp, 256
    800010f0:	10010113          	addi	sp,sp,256
    ret
    800010f4:	00008067          	ret
	...

0000000080001100 <_ZN5Riscv14supervisorTrapEv>:
.align 4
.global _ZN5Riscv14supervisorTrapEv
.type _ZN5Riscv14supervisorTrapEv, @function
_ZN5Riscv14supervisorTrapEv:
    # push all registers to stack
    addi sp, sp, -256
    80001100:	f0010113          	addi	sp,sp,-256
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    sd x\index, \index * 8(sp)
    .endr
    80001104:	00013023          	sd	zero,0(sp)
    80001108:	00113423          	sd	ra,8(sp)
    8000110c:	00213823          	sd	sp,16(sp)
    80001110:	00313c23          	sd	gp,24(sp)
    80001114:	02413023          	sd	tp,32(sp)
    80001118:	02513423          	sd	t0,40(sp)
    8000111c:	02613823          	sd	t1,48(sp)
    80001120:	02713c23          	sd	t2,56(sp)
    80001124:	04813023          	sd	s0,64(sp)
    80001128:	04913423          	sd	s1,72(sp)
    8000112c:	04a13823          	sd	a0,80(sp)
    80001130:	04b13c23          	sd	a1,88(sp)
    80001134:	06c13023          	sd	a2,96(sp)
    80001138:	06d13423          	sd	a3,104(sp)
    8000113c:	06e13823          	sd	a4,112(sp)
    80001140:	06f13c23          	sd	a5,120(sp)
    80001144:	09013023          	sd	a6,128(sp)
    80001148:	09113423          	sd	a7,136(sp)
    8000114c:	09213823          	sd	s2,144(sp)
    80001150:	09313c23          	sd	s3,152(sp)
    80001154:	0b413023          	sd	s4,160(sp)
    80001158:	0b513423          	sd	s5,168(sp)
    8000115c:	0b613823          	sd	s6,176(sp)
    80001160:	0b713c23          	sd	s7,184(sp)
    80001164:	0d813023          	sd	s8,192(sp)
    80001168:	0d913423          	sd	s9,200(sp)
    8000116c:	0da13823          	sd	s10,208(sp)
    80001170:	0db13c23          	sd	s11,216(sp)
    80001174:	0fc13023          	sd	t3,224(sp)
    80001178:	0fd13423          	sd	t4,232(sp)
    8000117c:	0fe13823          	sd	t5,240(sp)
    80001180:	0ff13c23          	sd	t6,248(sp)

    csrr t0, sepc
    80001184:	141022f3          	csrr	t0,sepc
    sd t0, (sp)
    80001188:	00513023          	sd	t0,0(sp)

    call handleSupervisorTrap
    8000118c:	2c8010ef          	jal	ra,80002454 <handleSupervisorTrap>

    csrr t1, sepc
    80001190:	14102373          	csrr	t1,sepc
    ld t0, (sp)
    80001194:	00013283          	ld	t0,0(sp)
    beq t0, t1, restore
    80001198:	08628463          	beq	t0,t1,80001220 <restore>

    # pop all registers from stack
    .irp index, 0,1,2,3,4,5,6,7,8,9,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld x\index, \index * 8(sp)
    .endr
    8000119c:	00013003          	ld	zero,0(sp)
    800011a0:	00813083          	ld	ra,8(sp)
    800011a4:	01013103          	ld	sp,16(sp)
    800011a8:	01813183          	ld	gp,24(sp)
    800011ac:	02013203          	ld	tp,32(sp)
    800011b0:	02813283          	ld	t0,40(sp)
    800011b4:	03013303          	ld	t1,48(sp)
    800011b8:	03813383          	ld	t2,56(sp)
    800011bc:	04013403          	ld	s0,64(sp)
    800011c0:	04813483          	ld	s1,72(sp)
    800011c4:	05813583          	ld	a1,88(sp)
    800011c8:	06013603          	ld	a2,96(sp)
    800011cc:	06813683          	ld	a3,104(sp)
    800011d0:	07013703          	ld	a4,112(sp)
    800011d4:	07813783          	ld	a5,120(sp)
    800011d8:	08013803          	ld	a6,128(sp)
    800011dc:	08813883          	ld	a7,136(sp)
    800011e0:	09013903          	ld	s2,144(sp)
    800011e4:	09813983          	ld	s3,152(sp)
    800011e8:	0a013a03          	ld	s4,160(sp)
    800011ec:	0a813a83          	ld	s5,168(sp)
    800011f0:	0b013b03          	ld	s6,176(sp)
    800011f4:	0b813b83          	ld	s7,184(sp)
    800011f8:	0c013c03          	ld	s8,192(sp)
    800011fc:	0c813c83          	ld	s9,200(sp)
    80001200:	0d013d03          	ld	s10,208(sp)
    80001204:	0d813d83          	ld	s11,216(sp)
    80001208:	0e013e03          	ld	t3,224(sp)
    8000120c:	0e813e83          	ld	t4,232(sp)
    80001210:	0f013f03          	ld	t5,240(sp)
    80001214:	0f813f83          	ld	t6,248(sp)
    addi sp, sp, 256
    80001218:	10010113          	addi	sp,sp,256
    sret
    8000121c:	10200073          	sret

0000000080001220 <restore>:

   restore:
   .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
       ld x\index, \index * 8(sp)
       .endr
    80001220:	00013003          	ld	zero,0(sp)
    80001224:	00813083          	ld	ra,8(sp)
    80001228:	01013103          	ld	sp,16(sp)
    8000122c:	01813183          	ld	gp,24(sp)
    80001230:	02013203          	ld	tp,32(sp)
    80001234:	02813283          	ld	t0,40(sp)
    80001238:	03013303          	ld	t1,48(sp)
    8000123c:	03813383          	ld	t2,56(sp)
    80001240:	04013403          	ld	s0,64(sp)
    80001244:	04813483          	ld	s1,72(sp)
    80001248:	05013503          	ld	a0,80(sp)
    8000124c:	05813583          	ld	a1,88(sp)
    80001250:	06013603          	ld	a2,96(sp)
    80001254:	06813683          	ld	a3,104(sp)
    80001258:	07013703          	ld	a4,112(sp)
    8000125c:	07813783          	ld	a5,120(sp)
    80001260:	08013803          	ld	a6,128(sp)
    80001264:	08813883          	ld	a7,136(sp)
    80001268:	09013903          	ld	s2,144(sp)
    8000126c:	09813983          	ld	s3,152(sp)
    80001270:	0a013a03          	ld	s4,160(sp)
    80001274:	0a813a83          	ld	s5,168(sp)
    80001278:	0b013b03          	ld	s6,176(sp)
    8000127c:	0b813b83          	ld	s7,184(sp)
    80001280:	0c013c03          	ld	s8,192(sp)
    80001284:	0c813c83          	ld	s9,200(sp)
    80001288:	0d013d03          	ld	s10,208(sp)
    8000128c:	0d813d83          	ld	s11,216(sp)
    80001290:	0e013e03          	ld	t3,224(sp)
    80001294:	0e813e83          	ld	t4,232(sp)
    80001298:	0f013f03          	ld	t5,240(sp)
    8000129c:	0f813f83          	ld	t6,248(sp)
       addi sp, sp, 256
    800012a0:	10010113          	addi	sp,sp,256
       sret
    800012a4:	10200073          	sret
	...

00000000800012b0 <_ZN7_thread14context_switchEPNS_12SavedContextES1_>:
.global _ZN7_thread14context_switchEPNS_12SavedContextES1_
.type _ZN7_thread14context_switchEPNS_12SavedContextES1_, @function
_ZN7_thread14context_switchEPNS_12SavedContextES1_:
    sd ra, 0 * 8(a0)
    800012b0:	00153023          	sd	ra,0(a0) # 1000 <_entry-0x7ffff000>
    sd sp, 1 * 8(a0)
    800012b4:	00253423          	sd	sp,8(a0)

    ld ra, 0 * 8(a1)
    800012b8:	0005b083          	ld	ra,0(a1)
    ld sp, 1 * 8(a1)
    800012bc:	0085b103          	ld	sp,8(a1)

    800012c0:	00008067          	ret

00000000800012c4 <halt>:
.global halt

halt:
    h:
     j h
    800012c4:	0000006f          	j	800012c4 <halt>

00000000800012c8 <copy_and_swap>:
# a1 holds expected value
# a2 holds desired value
# a0 holds return value, 0 if successful, !0 otherwise
.global copy_and_swap
copy_and_swap:
    lr.w t0, (a0)          # Load original value.
    800012c8:	100522af          	lr.w	t0,(a0)
    bne t0, a1, fail       # Doesn’t match, so fail.
    800012cc:	00b29a63          	bne	t0,a1,800012e0 <fail>
    sc.w t0, a2, (a0)      # Try to update.
    800012d0:	18c522af          	sc.w	t0,a2,(a0)
    bnez t0, copy_and_swap # Retry if store-conditional failed.
    800012d4:	fe029ae3          	bnez	t0,800012c8 <copy_and_swap>
    li a0, 0               # Set return to success.
    800012d8:	00000513          	li	a0,0
    jr ra                  # Return.
    800012dc:	00008067          	ret

00000000800012e0 <fail>:
    fail:
    li a0, 1               # Set return to failure.
    800012e0:	00100513          	li	a0,1
    800012e4:	00008067          	ret

00000000800012e8 <_Z20system_call_functionmPvS_S_S_>:

#include "../h/syscall_c.hpp"
#include "../h/syscall_id.hpp"
#include "../h/riscv.hpp"

uint64 system_call_function(uint64 call_id, void* a1 = nullptr, void* a2 = nullptr, void* a3 = nullptr, void* a4 = nullptr){
    800012e8:	fe010113          	addi	sp,sp,-32
    800012ec:	00813c23          	sd	s0,24(sp)
    800012f0:	02010413          	addi	s0,sp,32
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
}

inline void Riscv::ecall()
{
    __asm__ volatile ("ecall");
    800012f4:	00000073          	ecall
}

inline uint64 Riscv::r_a0() {
    uint64 volatile val;
    __asm__ volatile ("mv %[dst], a0":[dst]"=r"(val));
    800012f8:	00050793          	mv	a5,a0
    800012fc:	fef43423          	sd	a5,-24(s0)
    return val;
    80001300:	fe843503          	ld	a0,-24(s0)

    uint64 ret_value;
    Riscv::ecall();
    ret_value = Riscv::r_a0();
    return ret_value;
}
    80001304:	01813403          	ld	s0,24(sp)
    80001308:	02010113          	addi	sp,sp,32
    8000130c:	00008067          	ret

0000000080001310 <mem_alloc>:

void *mem_alloc(size_t size) {
    80001310:	ff010113          	addi	sp,sp,-16
    80001314:	00113423          	sd	ra,8(sp)
    80001318:	00813023          	sd	s0,0(sp)
    8000131c:	01010413          	addi	s0,sp,16
    80001320:	00050593          	mv	a1,a0
    return (void*) system_call_function(SyscallID::MEM_ALLOC, (void*) size);
    80001324:	00000713          	li	a4,0
    80001328:	00000693          	li	a3,0
    8000132c:	00000613          	li	a2,0
    80001330:	00100513          	li	a0,1
    80001334:	00000097          	auipc	ra,0x0
    80001338:	fb4080e7          	jalr	-76(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    8000133c:	00813083          	ld	ra,8(sp)
    80001340:	00013403          	ld	s0,0(sp)
    80001344:	01010113          	addi	sp,sp,16
    80001348:	00008067          	ret

000000008000134c <mem_free>:

int mem_free(void * ptr) {
    8000134c:	ff010113          	addi	sp,sp,-16
    80001350:	00113423          	sd	ra,8(sp)
    80001354:	00813023          	sd	s0,0(sp)
    80001358:	01010413          	addi	s0,sp,16
    8000135c:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::MEM_FREE, ptr);
    80001360:	00000713          	li	a4,0
    80001364:	00000693          	li	a3,0
    80001368:	00000613          	li	a2,0
    8000136c:	00200513          	li	a0,2
    80001370:	00000097          	auipc	ra,0x0
    80001374:	f78080e7          	jalr	-136(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001378:	0005051b          	sext.w	a0,a0
    8000137c:	00813083          	ld	ra,8(sp)
    80001380:	00013403          	ld	s0,0(sp)
    80001384:	01010113          	addi	sp,sp,16
    80001388:	00008067          	ret

000000008000138c <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    8000138c:	fd010113          	addi	sp,sp,-48
    80001390:	02113423          	sd	ra,40(sp)
    80001394:	02813023          	sd	s0,32(sp)
    80001398:	00913c23          	sd	s1,24(sp)
    8000139c:	01213823          	sd	s2,16(sp)
    800013a0:	01313423          	sd	s3,8(sp)
    800013a4:	03010413          	addi	s0,sp,48
    800013a8:	00050913          	mv	s2,a0
    800013ac:	00058493          	mv	s1,a1
    800013b0:	00060993          	mv	s3,a2
    uint64 *stack = nullptr;
    if (start_routine != nullptr) {
    800013b4:	04058863          	beqz	a1,80001404 <thread_create+0x78>
        stack = (uint64 *) mem_alloc(sizeof(uint64) * DEFAULT_STACK_SIZE);
    800013b8:	00008537          	lui	a0,0x8
    800013bc:	00000097          	auipc	ra,0x0
    800013c0:	f54080e7          	jalr	-172(ra) # 80001310 <mem_alloc>
    800013c4:	00050713          	mv	a4,a0
        if (stack == nullptr) return -1;
    800013c8:	04050263          	beqz	a0,8000140c <thread_create+0x80>
    }
    return (int) system_call_function(SyscallID::THREAD_CREATE, (void*) handle, (void*) start_routine, (void*)arg, (void*) stack);
    800013cc:	00098693          	mv	a3,s3
    800013d0:	00048613          	mv	a2,s1
    800013d4:	00090593          	mv	a1,s2
    800013d8:	01100513          	li	a0,17
    800013dc:	00000097          	auipc	ra,0x0
    800013e0:	f0c080e7          	jalr	-244(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
    800013e4:	0005051b          	sext.w	a0,a0
}
    800013e8:	02813083          	ld	ra,40(sp)
    800013ec:	02013403          	ld	s0,32(sp)
    800013f0:	01813483          	ld	s1,24(sp)
    800013f4:	01013903          	ld	s2,16(sp)
    800013f8:	00813983          	ld	s3,8(sp)
    800013fc:	03010113          	addi	sp,sp,48
    80001400:	00008067          	ret
    uint64 *stack = nullptr;
    80001404:	00000713          	li	a4,0
    80001408:	fc5ff06f          	j	800013cc <thread_create+0x40>
        if (stack == nullptr) return -1;
    8000140c:	fff00513          	li	a0,-1
    80001410:	fd9ff06f          	j	800013e8 <thread_create+0x5c>

0000000080001414 <thread_exit>:

int thread_exit() {
    80001414:	ff010113          	addi	sp,sp,-16
    80001418:	00113423          	sd	ra,8(sp)
    8000141c:	00813023          	sd	s0,0(sp)
    80001420:	01010413          	addi	s0,sp,16
    return (int) system_call_function(SyscallID::THREAD_EXIT);
    80001424:	00000713          	li	a4,0
    80001428:	00000693          	li	a3,0
    8000142c:	00000613          	li	a2,0
    80001430:	00000593          	li	a1,0
    80001434:	01200513          	li	a0,18
    80001438:	00000097          	auipc	ra,0x0
    8000143c:	eb0080e7          	jalr	-336(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001440:	0005051b          	sext.w	a0,a0
    80001444:	00813083          	ld	ra,8(sp)
    80001448:	00013403          	ld	s0,0(sp)
    8000144c:	01010113          	addi	sp,sp,16
    80001450:	00008067          	ret

0000000080001454 <thread_dispatch>:

void thread_dispatch() {
    80001454:	ff010113          	addi	sp,sp,-16
    80001458:	00113423          	sd	ra,8(sp)
    8000145c:	00813023          	sd	s0,0(sp)
    80001460:	01010413          	addi	s0,sp,16
    system_call_function(SyscallID::THREAD_DISPATCH);
    80001464:	00000713          	li	a4,0
    80001468:	00000693          	li	a3,0
    8000146c:	00000613          	li	a2,0
    80001470:	00000593          	li	a1,0
    80001474:	01300513          	li	a0,19
    80001478:	00000097          	auipc	ra,0x0
    8000147c:	e70080e7          	jalr	-400(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001480:	00813083          	ld	ra,8(sp)
    80001484:	00013403          	ld	s0,0(sp)
    80001488:	01010113          	addi	sp,sp,16
    8000148c:	00008067          	ret

0000000080001490 <sem_open>:

int sem_open(sem_t *handle, uint32 init) {
    80001490:	ff010113          	addi	sp,sp,-16
    80001494:	00113423          	sd	ra,8(sp)
    80001498:	00813023          	sd	s0,0(sp)
    8000149c:	01010413          	addi	s0,sp,16
    return (int) system_call_function(SyscallID::SEM_OPEN, (void*) handle, (void*) ((uint64)init));
    800014a0:	00000713          	li	a4,0
    800014a4:	00000693          	li	a3,0
    800014a8:	02059613          	slli	a2,a1,0x20
    800014ac:	02065613          	srli	a2,a2,0x20
    800014b0:	00050593          	mv	a1,a0
    800014b4:	02100513          	li	a0,33
    800014b8:	00000097          	auipc	ra,0x0
    800014bc:	e30080e7          	jalr	-464(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    800014c0:	0005051b          	sext.w	a0,a0
    800014c4:	00813083          	ld	ra,8(sp)
    800014c8:	00013403          	ld	s0,0(sp)
    800014cc:	01010113          	addi	sp,sp,16
    800014d0:	00008067          	ret

00000000800014d4 <sem_close>:

int sem_close(sem_t handle) {
    800014d4:	ff010113          	addi	sp,sp,-16
    800014d8:	00113423          	sd	ra,8(sp)
    800014dc:	00813023          	sd	s0,0(sp)
    800014e0:	01010413          	addi	s0,sp,16
    800014e4:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::SEM_CLOSE, (void*) handle);
    800014e8:	00000713          	li	a4,0
    800014ec:	00000693          	li	a3,0
    800014f0:	00000613          	li	a2,0
    800014f4:	02200513          	li	a0,34
    800014f8:	00000097          	auipc	ra,0x0
    800014fc:	df0080e7          	jalr	-528(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001500:	0005051b          	sext.w	a0,a0
    80001504:	00813083          	ld	ra,8(sp)
    80001508:	00013403          	ld	s0,0(sp)
    8000150c:	01010113          	addi	sp,sp,16
    80001510:	00008067          	ret

0000000080001514 <sem_wait>:

int sem_wait(sem_t id) {
    80001514:	ff010113          	addi	sp,sp,-16
    80001518:	00113423          	sd	ra,8(sp)
    8000151c:	00813023          	sd	s0,0(sp)
    80001520:	01010413          	addi	s0,sp,16
    80001524:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::SEM_WAIT, (void*) id);
    80001528:	00000713          	li	a4,0
    8000152c:	00000693          	li	a3,0
    80001530:	00000613          	li	a2,0
    80001534:	02300513          	li	a0,35
    80001538:	00000097          	auipc	ra,0x0
    8000153c:	db0080e7          	jalr	-592(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001540:	0005051b          	sext.w	a0,a0
    80001544:	00813083          	ld	ra,8(sp)
    80001548:	00013403          	ld	s0,0(sp)
    8000154c:	01010113          	addi	sp,sp,16
    80001550:	00008067          	ret

0000000080001554 <sem_signal>:

int sem_signal(sem_t id) {
    80001554:	ff010113          	addi	sp,sp,-16
    80001558:	00113423          	sd	ra,8(sp)
    8000155c:	00813023          	sd	s0,0(sp)
    80001560:	01010413          	addi	s0,sp,16
    80001564:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::SEM_SIGNAL, (void*) id);
    80001568:	00000713          	li	a4,0
    8000156c:	00000693          	li	a3,0
    80001570:	00000613          	li	a2,0
    80001574:	02400513          	li	a0,36
    80001578:	00000097          	auipc	ra,0x0
    8000157c:	d70080e7          	jalr	-656(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001580:	0005051b          	sext.w	a0,a0
    80001584:	00813083          	ld	ra,8(sp)
    80001588:	00013403          	ld	s0,0(sp)
    8000158c:	01010113          	addi	sp,sp,16
    80001590:	00008067          	ret

0000000080001594 <sem_timedwait>:

int sem_timedwait(sem_t id, time_t timeout) {
    80001594:	ff010113          	addi	sp,sp,-16
    80001598:	00113423          	sd	ra,8(sp)
    8000159c:	00813023          	sd	s0,0(sp)
    800015a0:	01010413          	addi	s0,sp,16
    800015a4:	00058613          	mv	a2,a1
    return (int) system_call_function(SyscallID::SEM_TIMEDWAIT, (void*) id, (void*) timeout);
    800015a8:	00000713          	li	a4,0
    800015ac:	00000693          	li	a3,0
    800015b0:	00050593          	mv	a1,a0
    800015b4:	02500513          	li	a0,37
    800015b8:	00000097          	auipc	ra,0x0
    800015bc:	d30080e7          	jalr	-720(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    800015c0:	0005051b          	sext.w	a0,a0
    800015c4:	00813083          	ld	ra,8(sp)
    800015c8:	00013403          	ld	s0,0(sp)
    800015cc:	01010113          	addi	sp,sp,16
    800015d0:	00008067          	ret

00000000800015d4 <sem_trywait>:

int sem_trywait(sem_t id) {
    800015d4:	ff010113          	addi	sp,sp,-16
    800015d8:	00113423          	sd	ra,8(sp)
    800015dc:	00813023          	sd	s0,0(sp)
    800015e0:	01010413          	addi	s0,sp,16
    800015e4:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::SEM_TRYWAIT, (void*) id);
    800015e8:	00000713          	li	a4,0
    800015ec:	00000693          	li	a3,0
    800015f0:	00000613          	li	a2,0
    800015f4:	02600513          	li	a0,38
    800015f8:	00000097          	auipc	ra,0x0
    800015fc:	cf0080e7          	jalr	-784(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001600:	0005051b          	sext.w	a0,a0
    80001604:	00813083          	ld	ra,8(sp)
    80001608:	00013403          	ld	s0,0(sp)
    8000160c:	01010113          	addi	sp,sp,16
    80001610:	00008067          	ret

0000000080001614 <time_sleep>:

int time_sleep(time_t time) {
    80001614:	ff010113          	addi	sp,sp,-16
    80001618:	00113423          	sd	ra,8(sp)
    8000161c:	00813023          	sd	s0,0(sp)
    80001620:	01010413          	addi	s0,sp,16
    80001624:	00050593          	mv	a1,a0
    return (int) system_call_function(SyscallID::TIME_SLEEP, (void*) time);
    80001628:	00000713          	li	a4,0
    8000162c:	00000693          	li	a3,0
    80001630:	00000613          	li	a2,0
    80001634:	03100513          	li	a0,49
    80001638:	00000097          	auipc	ra,0x0
    8000163c:	cb0080e7          	jalr	-848(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001640:	0005051b          	sext.w	a0,a0
    80001644:	00813083          	ld	ra,8(sp)
    80001648:	00013403          	ld	s0,0(sp)
    8000164c:	01010113          	addi	sp,sp,16
    80001650:	00008067          	ret

0000000080001654 <getc>:

char getc() {
    80001654:	ff010113          	addi	sp,sp,-16
    80001658:	00113423          	sd	ra,8(sp)
    8000165c:	00813023          	sd	s0,0(sp)
    80001660:	01010413          	addi	s0,sp,16
    return (char) system_call_function(SyscallID::GETC);
    80001664:	00000713          	li	a4,0
    80001668:	00000693          	li	a3,0
    8000166c:	00000613          	li	a2,0
    80001670:	00000593          	li	a1,0
    80001674:	04100513          	li	a0,65
    80001678:	00000097          	auipc	ra,0x0
    8000167c:	c70080e7          	jalr	-912(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    80001680:	0ff57513          	andi	a0,a0,255
    80001684:	00813083          	ld	ra,8(sp)
    80001688:	00013403          	ld	s0,0(sp)
    8000168c:	01010113          	addi	sp,sp,16
    80001690:	00008067          	ret

0000000080001694 <putc>:

void putc(char c) {
    80001694:	ff010113          	addi	sp,sp,-16
    80001698:	00113423          	sd	ra,8(sp)
    8000169c:	00813023          	sd	s0,0(sp)
    800016a0:	01010413          	addi	s0,sp,16
    800016a4:	00050593          	mv	a1,a0
    system_call_function(SyscallID::PUTC, (void*) ((uint64)c));
    800016a8:	00000713          	li	a4,0
    800016ac:	00000693          	li	a3,0
    800016b0:	00000613          	li	a2,0
    800016b4:	04200513          	li	a0,66
    800016b8:	00000097          	auipc	ra,0x0
    800016bc:	c30080e7          	jalr	-976(ra) # 800012e8 <_Z20system_call_functionmPvS_S_S_>
}
    800016c0:	00813083          	ld	ra,8(sp)
    800016c4:	00013403          	ld	s0,0(sp)
    800016c8:	01010113          	addi	sp,sp,16
    800016cc:	00008067          	ret

00000000800016d0 <_ZN7_thread14thread_wrapperEv>:
    if (handle != nullptr) *handle = created_thread;
    if (created_thread == nullptr) return -1;
    return 0;
}

void _thread::thread_wrapper() {
    800016d0:	ff010113          	addi	sp,sp,-16
    800016d4:	00113423          	sd	ra,8(sp)
    800016d8:	00813023          	sd	s0,0(sp)
    800016dc:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    800016e0:	00001097          	auipc	ra,0x1
    800016e4:	bf8080e7          	jalr	-1032(ra) # 800022d8 <_ZN5Riscv10popSppSpieEv>
    /*if (is_user_mode_enabled){
        _thread::switch_to_user_mode();
    }*/
    _thread::running->task(_thread::running->argument);
    800016e8:	0000a797          	auipc	a5,0xa
    800016ec:	4387b783          	ld	a5,1080(a5) # 8000bb20 <_ZN7_thread7runningE>
    800016f0:	0307b703          	ld	a4,48(a5)
    800016f4:	0407b503          	ld	a0,64(a5)
    800016f8:	000700e7          	jalr	a4
    thread_exit();
    800016fc:	00000097          	auipc	ra,0x0
    80001700:	d18080e7          	jalr	-744(ra) # 80001414 <thread_exit>
}
    80001704:	00813083          	ld	ra,8(sp)
    80001708:	00013403          	ld	s0,0(sp)
    8000170c:	01010113          	addi	sp,sp,16
    80001710:	00008067          	ret

0000000080001714 <_ZN7_threadC1EPFvPvES0_Pm>:
_thread::_thread(_thread::Task task, void* argument, uint64* allocated_stack) {
    80001714:	00052423          	sw	zero,8(a0) # 8008 <_entry-0x7fff7ff8>
    80001718:	00053823          	sd	zero,16(a0)
    8000171c:	00053c23          	sd	zero,24(a0)
    80001720:	02053023          	sd	zero,32(a0)
    80001724:	02053423          	sd	zero,40(a0)
    80001728:	02053823          	sd	zero,48(a0)
    8000172c:	02053c23          	sd	zero,56(a0)
    80001730:	04050423          	sb	zero,72(a0)
    if (task == nullptr) return;
    80001734:	06058c63          	beqz	a1,800017ac <_ZN7_threadC1EPFvPvES0_Pm+0x98>
_thread::_thread(_thread::Task task, void* argument, uint64* allocated_stack) {
    80001738:	fe010113          	addi	sp,sp,-32
    8000173c:	00113c23          	sd	ra,24(sp)
    80001740:	00813823          	sd	s0,16(sp)
    80001744:	00913423          	sd	s1,8(sp)
    80001748:	02010413          	addi	s0,sp,32
    8000174c:	00050493          	mv	s1,a0
    this->timeSlice = DEFAULT_TIME_SLICE;
    80001750:	00200793          	li	a5,2
    80001754:	00f53023          	sd	a5,0(a0)
    this->task = task;
    80001758:	02b53823          	sd	a1,48(a0)
    this->argument = argument;
    8000175c:	04c53023          	sd	a2,64(a0)
    this->allocated_stack = allocated_stack;
    80001760:	02d53c23          	sd	a3,56(a0)
    this->saved_context.sp = (uint64) (&allocated_stack[DEFAULT_STACK_SIZE]);
    80001764:	000087b7          	lui	a5,0x8
    80001768:	00f686b3          	add	a3,a3,a5
    8000176c:	00d53c23          	sd	a3,24(a0)
    this->saved_context.ra = (uint64) _thread::thread_wrapper;
    80001770:	00000797          	auipc	a5,0x0
    80001774:	f6078793          	addi	a5,a5,-160 # 800016d0 <_ZN7_thread14thread_wrapperEv>
    80001778:	00f53823          	sd	a5,16(a0)
    this->state = ThreadState::READY;
    8000177c:	00100793          	li	a5,1
    80001780:	00f52423          	sw	a5,8(a0)
    Scheduler::getInstance().put(this);
    80001784:	00001097          	auipc	ra,0x1
    80001788:	664080e7          	jalr	1636(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    8000178c:	00048513          	mv	a0,s1
    80001790:	00001097          	auipc	ra,0x1
    80001794:	6f4080e7          	jalr	1780(ra) # 80002e84 <_ZN9Scheduler3putEP7_thread>
}
    80001798:	01813083          	ld	ra,24(sp)
    8000179c:	01013403          	ld	s0,16(sp)
    800017a0:	00813483          	ld	s1,8(sp)
    800017a4:	02010113          	addi	sp,sp,32
    800017a8:	00008067          	ret
    800017ac:	00008067          	ret

00000000800017b0 <_ZN7_thread8dispatchEv>:
void _thread::dispatch(){
    800017b0:	fe010113          	addi	sp,sp,-32
    800017b4:	00113c23          	sd	ra,24(sp)
    800017b8:	00813823          	sd	s0,16(sp)
    800017bc:	00913423          	sd	s1,8(sp)
    800017c0:	02010413          	addi	s0,sp,32
    Riscv::pushRegisters();
    800017c4:	00000097          	auipc	ra,0x0
    800017c8:	83c080e7          	jalr	-1988(ra) # 80001000 <_ZN5Riscv13pushRegistersEv>
    _thread* old_running = _thread::running;
    800017cc:	0000a497          	auipc	s1,0xa
    800017d0:	3544b483          	ld	s1,852(s1) # 8000bb20 <_ZN7_thread7runningE>
    {
        is_user_mode_enabled = true;
    }
    bool is_finished() const
    {
        return this->state == ThreadState::FINISHED;
    800017d4:	0084a783          	lw	a5,8(s1)
    if (!old_running->is_finished() && !old_running->is_suspended() && !old_running->is_blocked()){
    800017d8:	00500713          	li	a4,5
    800017dc:	00e78a63          	beq	a5,a4,800017f0 <_ZN7_thread8dispatchEv+0x40>
    800017e0:	00300713          	li	a4,3
    800017e4:	00e78663          	beq	a5,a4,800017f0 <_ZN7_thread8dispatchEv+0x40>
    800017e8:	00400713          	li	a4,4
    800017ec:	06e79063          	bne	a5,a4,8000184c <_ZN7_thread8dispatchEv+0x9c>
    _thread::running = Scheduler::getInstance().get();
    800017f0:	00001097          	auipc	ra,0x1
    800017f4:	5f8080e7          	jalr	1528(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    800017f8:	00001097          	auipc	ra,0x1
    800017fc:	648080e7          	jalr	1608(ra) # 80002e40 <_ZN9Scheduler3getEv>
    80001800:	0000a797          	auipc	a5,0xa
    80001804:	32a7b023          	sd	a0,800(a5) # 8000bb20 <_ZN7_thread7runningE>
    _thread::running->state = ThreadState::RUNNING;
    80001808:	00200793          	li	a5,2
    8000180c:	00f52423          	sw	a5,8(a0)
    Riscv::w_sstatus(_thread::running->saved_context.sstatus);
    80001810:	02053783          	ld	a5,32(a0)
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80001814:	10079073          	csrw	sstatus,a5
    Riscv::w_sepc(_thread::running->saved_context.sepc);
    80001818:	02853783          	ld	a5,40(a0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    8000181c:	14179073          	csrw	sepc,a5
    context_switch(&old_running->saved_context, &_thread::running->saved_context);
    80001820:	01050593          	addi	a1,a0,16
    80001824:	01048513          	addi	a0,s1,16
    80001828:	00000097          	auipc	ra,0x0
    8000182c:	a88080e7          	jalr	-1400(ra) # 800012b0 <_ZN7_thread14context_switchEPNS_12SavedContextES1_>
    Riscv::popRegisters();
    80001830:	00000097          	auipc	ra,0x0
    80001834:	84c080e7          	jalr	-1972(ra) # 8000107c <_ZN5Riscv12popRegistersEv>
}
    80001838:	01813083          	ld	ra,24(sp)
    8000183c:	01013403          	ld	s0,16(sp)
    80001840:	00813483          	ld	s1,8(sp)
    80001844:	02010113          	addi	sp,sp,32
    80001848:	00008067          	ret
        Scheduler::getInstance().put(old_running);
    8000184c:	00001097          	auipc	ra,0x1
    80001850:	59c080e7          	jalr	1436(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    80001854:	00048513          	mv	a0,s1
    80001858:	00001097          	auipc	ra,0x1
    8000185c:	62c080e7          	jalr	1580(ra) # 80002e84 <_ZN9Scheduler3putEP7_thread>
    {
        return this->state == ThreadState::SUSPENDED;
    }
    void resume()
    {
        this->state = ThreadState::READY;
    80001860:	00100793          	li	a5,1
    80001864:	00f4a423          	sw	a5,8(s1)
    }
    80001868:	f89ff06f          	j	800017f0 <_ZN7_thread8dispatchEv+0x40>

000000008000186c <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm>:
int _thread::create_thread(_thread** handle, _thread::Task task, void* argument, uint64* allocatedStack){
    8000186c:	fc010113          	addi	sp,sp,-64
    80001870:	02113c23          	sd	ra,56(sp)
    80001874:	02813823          	sd	s0,48(sp)
    80001878:	02913423          	sd	s1,40(sp)
    8000187c:	03213023          	sd	s2,32(sp)
    80001880:	01313c23          	sd	s3,24(sp)
    80001884:	01413823          	sd	s4,16(sp)
    80001888:	01513423          	sd	s5,8(sp)
    8000188c:	04010413          	addi	s0,sp,64
    80001890:	00050913          	mv	s2,a0
    80001894:	00058993          	mv	s3,a1
    80001898:	00060a13          	mv	s4,a2
    8000189c:	00068a93          	mv	s5,a3
        return MemoryAllocator::getInstance().mem_alloc(n);
    800018a0:	00002097          	auipc	ra,0x2
    800018a4:	a48080e7          	jalr	-1464(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    800018a8:	05000593          	li	a1,80
    800018ac:	00002097          	auipc	ra,0x2
    800018b0:	a98080e7          	jalr	-1384(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
    800018b4:	00050493          	mv	s1,a0
    _thread* created_thread = new _thread(task, argument, allocatedStack);
    800018b8:	000a8693          	mv	a3,s5
    800018bc:	000a0613          	mv	a2,s4
    800018c0:	00098593          	mv	a1,s3
    800018c4:	00000097          	auipc	ra,0x0
    800018c8:	e50080e7          	jalr	-432(ra) # 80001714 <_ZN7_threadC1EPFvPvES0_Pm>
    if (handle != nullptr) *handle = created_thread;
    800018cc:	00090463          	beqz	s2,800018d4 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x68>
    800018d0:	00993023          	sd	s1,0(s2)
    if (created_thread == nullptr) return -1;
    800018d4:	02048663          	beqz	s1,80001900 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x94>
    return 0;
    800018d8:	00000513          	li	a0,0
}
    800018dc:	03813083          	ld	ra,56(sp)
    800018e0:	03013403          	ld	s0,48(sp)
    800018e4:	02813483          	ld	s1,40(sp)
    800018e8:	02013903          	ld	s2,32(sp)
    800018ec:	01813983          	ld	s3,24(sp)
    800018f0:	01013a03          	ld	s4,16(sp)
    800018f4:	00813a83          	ld	s5,8(sp)
    800018f8:	04010113          	addi	sp,sp,64
    800018fc:	00008067          	ret
    if (created_thread == nullptr) return -1;
    80001900:	fff00513          	li	a0,-1
    80001904:	fd9ff06f          	j	800018dc <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x70>
    80001908:	00050913          	mv	s2,a0
        MemoryAllocator::getInstance().mem_free(p);
    8000190c:	00002097          	auipc	ra,0x2
    80001910:	9dc080e7          	jalr	-1572(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80001914:	00048593          	mv	a1,s1
    80001918:	00002097          	auipc	ra,0x2
    8000191c:	ae4080e7          	jalr	-1308(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
    80001920:	00090513          	mv	a0,s2
    80001924:	0000b097          	auipc	ra,0xb
    80001928:	3e4080e7          	jalr	996(ra) # 8000cd08 <_Unwind_Resume>

000000008000192c <_ZN7_thread11exit_threadEv>:

int _thread::exit_thread(){
    if (!_thread::running->is_running()) return -1;
    8000192c:	0000a797          	auipc	a5,0xa
    80001930:	1f47b783          	ld	a5,500(a5) # 8000bb20 <_ZN7_thread7runningE>
        return this->state == ThreadState::RUNNING;
    80001934:	0087a683          	lw	a3,8(a5)
    80001938:	00200713          	li	a4,2
    8000193c:	02e69c63          	bne	a3,a4,80001974 <_ZN7_thread11exit_threadEv+0x48>
int _thread::exit_thread(){
    80001940:	ff010113          	addi	sp,sp,-16
    80001944:	00113423          	sd	ra,8(sp)
    80001948:	00813023          	sd	s0,0(sp)
    8000194c:	01010413          	addi	s0,sp,16
        this->state = ThreadState::FINISHED;
    80001950:	00500713          	li	a4,5
    80001954:	00e7a423          	sw	a4,8(a5)
    _thread::running->finish();
    _thread::dispatch();
    80001958:	00000097          	auipc	ra,0x0
    8000195c:	e58080e7          	jalr	-424(ra) # 800017b0 <_ZN7_thread8dispatchEv>
    return 0;
    80001960:	00000513          	li	a0,0
}
    80001964:	00813083          	ld	ra,8(sp)
    80001968:	00013403          	ld	s0,0(sp)
    8000196c:	01010113          	addi	sp,sp,16
    80001970:	00008067          	ret
    if (!_thread::running->is_running()) return -1;
    80001974:	fff00513          	li	a0,-1
}
    80001978:	00008067          	ret

000000008000197c <_ZN7_thread19switch_to_user_modeEv>:

bool _thread::switch_to_user_mode(){
    8000197c:	ff010113          	addi	sp,sp,-16
    80001980:	00813423          	sd	s0,8(sp)
    80001984:	01010413          	addi	s0,sp,16
}
inline void Riscv::w_a0(uint64 val) {
    __asm__ volatile ("mv a0, %[src]": : [src]"r"(val));
    80001988:	10000793          	li	a5,256
    8000198c:	00078513          	mv	a0,a5
    __asm__ volatile ("ecall");
    80001990:	00000073          	ecall
    Riscv::w_a0(SyscallID::SW_USR);
    Riscv::ecall();
    return true;
    80001994:	00100513          	li	a0,1
    80001998:	00813403          	ld	s0,8(sp)
    8000199c:	01010113          	addi	sp,sp,16
    800019a0:	00008067          	ret

00000000800019a4 <_Z19idle_thread_wrapperPv>:
#include "../h/syscall_cpp.hpp"
#include "../h/_console.hpp"

extern void userMain();

void idle_thread_wrapper(void*){
    800019a4:	ff010113          	addi	sp,sp,-16
    800019a8:	00113423          	sd	ra,8(sp)
    800019ac:	00813023          	sd	s0,0(sp)
    800019b0:	01010413          	addi	s0,sp,16
    while(true){
        thread_dispatch();
    800019b4:	00000097          	auipc	ra,0x0
    800019b8:	aa0080e7          	jalr	-1376(ra) # 80001454 <thread_dispatch>
    while(true){
    800019bc:	ff9ff06f          	j	800019b4 <_Z19idle_thread_wrapperPv+0x10>

00000000800019c0 <_Z9a_wrapperPv>:
    }
}

void a_wrapper(void*){
    800019c0:	ff010113          	addi	sp,sp,-16
    800019c4:	00113423          	sd	ra,8(sp)
    800019c8:	00813023          	sd	s0,0(sp)
    800019cc:	01010413          	addi	s0,sp,16
    userMain();
    800019d0:	00004097          	auipc	ra,0x4
    800019d4:	730080e7          	jalr	1840(ra) # 80006100 <_Z8userMainv>
}
    800019d8:	00813083          	ld	ra,8(sp)
    800019dc:	00013403          	ld	s0,0(sp)
    800019e0:	01010113          	addi	sp,sp,16
    800019e4:	00008067          	ret

00000000800019e8 <main>:

_thread* idle_thread;

int main()
{
    800019e8:	fd010113          	addi	sp,sp,-48
    800019ec:	02113423          	sd	ra,40(sp)
    800019f0:	02813023          	sd	s0,32(sp)
    800019f4:	00913c23          	sd	s1,24(sp)
    800019f8:	03010413          	addi	s0,sp,48
    Riscv::w_stvec((uint64) &Riscv::supervisorTrap);
    800019fc:	0000a797          	auipc	a5,0xa
    80001a00:	0ac7b783          	ld	a5,172(a5) # 8000baa8 <_GLOBAL_OFFSET_TABLE_+0x30>
    __asm__ volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80001a04:	10579073          	csrw	stvec,a5
    IO::init();
    80001a08:	00001097          	auipc	ra,0x1
    80001a0c:	544080e7          	jalr	1348(ra) # 80002f4c <_ZN2IO4initEv>
    _thread* kernel_thread, *a_thread;
    thread_create(&kernel_thread, nullptr, nullptr);
    80001a10:	00000613          	li	a2,0
    80001a14:	00000593          	li	a1,0
    80001a18:	fd840513          	addi	a0,s0,-40
    80001a1c:	00000097          	auipc	ra,0x0
    80001a20:	970080e7          	jalr	-1680(ra) # 8000138c <thread_create>
    thread_create(&idle_thread, idle_thread_wrapper, nullptr);
    80001a24:	00000613          	li	a2,0
    80001a28:	00000597          	auipc	a1,0x0
    80001a2c:	f7c58593          	addi	a1,a1,-132 # 800019a4 <_Z19idle_thread_wrapperPv>
    80001a30:	0000a517          	auipc	a0,0xa
    80001a34:	10850513          	addi	a0,a0,264 # 8000bb38 <idle_thread>
    80001a38:	00000097          	auipc	ra,0x0
    80001a3c:	954080e7          	jalr	-1708(ra) # 8000138c <thread_create>
    _thread::running = kernel_thread;
    80001a40:	0000a797          	auipc	a5,0xa
    80001a44:	0607b783          	ld	a5,96(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001a48:	fd843703          	ld	a4,-40(s0)
    80001a4c:	00e7b023          	sd	a4,0(a5)
    thread_create(&a_thread, a_wrapper, nullptr);
    80001a50:	00000613          	li	a2,0
    80001a54:	00000597          	auipc	a1,0x0
    80001a58:	f6c58593          	addi	a1,a1,-148 # 800019c0 <_Z9a_wrapperPv>
    80001a5c:	fd040513          	addi	a0,s0,-48
    80001a60:	00000097          	auipc	ra,0x0
    80001a64:	92c080e7          	jalr	-1748(ra) # 8000138c <thread_create>
        is_user_mode_enabled = true;
    80001a68:	0000a797          	auipc	a5,0xa
    80001a6c:	0487b783          	ld	a5,72(a5) # 8000bab0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001a70:	00100713          	li	a4,1
    80001a74:	00e78023          	sb	a4,0(a5)
    _thread::enable_user_mode();

    while(!a_thread->is_finished()) thread_dispatch();
    80001a78:	fd043783          	ld	a5,-48(s0)
        return this->state == ThreadState::FINISHED;
    80001a7c:	0087a703          	lw	a4,8(a5)
    80001a80:	00500793          	li	a5,5
    80001a84:	00f70863          	beq	a4,a5,80001a94 <main+0xac>
    80001a88:	00000097          	auipc	ra,0x0
    80001a8c:	9cc080e7          	jalr	-1588(ra) # 80001454 <thread_dispatch>
    80001a90:	fe9ff06f          	j	80001a78 <main+0x90>
    delete idle_thread;
    80001a94:	0000a497          	auipc	s1,0xa
    80001a98:	0a44b483          	ld	s1,164(s1) # 8000bb38 <idle_thread>
    80001a9c:	02048463          	beqz	s1,80001ac4 <main+0xdc>
        if(allocated_stack) mem_free(allocated_stack);
    80001aa0:	0384b503          	ld	a0,56(s1)
    80001aa4:	00050663          	beqz	a0,80001ab0 <main+0xc8>
    80001aa8:	00000097          	auipc	ra,0x0
    80001aac:	8a4080e7          	jalr	-1884(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001ab0:	00002097          	auipc	ra,0x2
    80001ab4:	838080e7          	jalr	-1992(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80001ab8:	00048593          	mv	a1,s1
    80001abc:	00002097          	auipc	ra,0x2
    80001ac0:	940080e7          	jalr	-1728(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>

    T get();

    T &peek();

    inline bool is_empty() const { return this->size == 0; }
    80001ac4:	0000a797          	auipc	a5,0xa
    80001ac8:	fc47b783          	ld	a5,-60(a5) # 8000ba88 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001acc:	0107a783          	lw	a5,16(a5)
    while(!IO::Output.is_empty()) thread_dispatch();
    80001ad0:	00078863          	beqz	a5,80001ae0 <main+0xf8>
    80001ad4:	00000097          	auipc	ra,0x0
    80001ad8:	980080e7          	jalr	-1664(ra) # 80001454 <thread_dispatch>
    80001adc:	fe9ff06f          	j	80001ac4 <main+0xdc>

    delete a_thread;
    80001ae0:	fd043483          	ld	s1,-48(s0)
    80001ae4:	02048463          	beqz	s1,80001b0c <main+0x124>
        if(allocated_stack) mem_free(allocated_stack);
    80001ae8:	0384b503          	ld	a0,56(s1)
    80001aec:	00050663          	beqz	a0,80001af8 <main+0x110>
    80001af0:	00000097          	auipc	ra,0x0
    80001af4:	85c080e7          	jalr	-1956(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001af8:	00001097          	auipc	ra,0x1
    80001afc:	7f0080e7          	jalr	2032(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80001b00:	00048593          	mv	a1,s1
    80001b04:	00002097          	auipc	ra,0x2
    80001b08:	8f8080e7          	jalr	-1800(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
    delete kernel_thread;
    80001b0c:	fd843483          	ld	s1,-40(s0)
    80001b10:	02048463          	beqz	s1,80001b38 <main+0x150>
        if(allocated_stack) mem_free(allocated_stack);
    80001b14:	0384b503          	ld	a0,56(s1)
    80001b18:	00050663          	beqz	a0,80001b24 <main+0x13c>
    80001b1c:	00000097          	auipc	ra,0x0
    80001b20:	830080e7          	jalr	-2000(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001b24:	00001097          	auipc	ra,0x1
    80001b28:	7c4080e7          	jalr	1988(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80001b2c:	00048593          	mv	a1,s1
    80001b30:	00002097          	auipc	ra,0x2
    80001b34:	8cc080e7          	jalr	-1844(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
    return 0;
}
    80001b38:	00000513          	li	a0,0
    80001b3c:	02813083          	ld	ra,40(sp)
    80001b40:	02013403          	ld	s0,32(sp)
    80001b44:	01813483          	ld	s1,24(sp)
    80001b48:	03010113          	addi	sp,sp,48
    80001b4c:	00008067          	ret

0000000080001b50 <_Znwm>:

//using size_t = decltype(sizeof(0));


void *operator new(size_t n)
{
    80001b50:	ff010113          	addi	sp,sp,-16
    80001b54:	00113423          	sd	ra,8(sp)
    80001b58:	00813023          	sd	s0,0(sp)
    80001b5c:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001b60:	fffff097          	auipc	ra,0xfffff
    80001b64:	7b0080e7          	jalr	1968(ra) # 80001310 <mem_alloc>
}
    80001b68:	00813083          	ld	ra,8(sp)
    80001b6c:	00013403          	ld	s0,0(sp)
    80001b70:	01010113          	addi	sp,sp,16
    80001b74:	00008067          	ret

0000000080001b78 <_Znam>:

void *operator new[](size_t n)
{
    80001b78:	ff010113          	addi	sp,sp,-16
    80001b7c:	00113423          	sd	ra,8(sp)
    80001b80:	00813023          	sd	s0,0(sp)
    80001b84:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001b88:	fffff097          	auipc	ra,0xfffff
    80001b8c:	788080e7          	jalr	1928(ra) # 80001310 <mem_alloc>
}
    80001b90:	00813083          	ld	ra,8(sp)
    80001b94:	00013403          	ld	s0,0(sp)
    80001b98:	01010113          	addi	sp,sp,16
    80001b9c:	00008067          	ret

0000000080001ba0 <_ZdlPv>:

void operator delete(void *p) noexcept
{
    80001ba0:	ff010113          	addi	sp,sp,-16
    80001ba4:	00113423          	sd	ra,8(sp)
    80001ba8:	00813023          	sd	s0,0(sp)
    80001bac:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001bb0:	fffff097          	auipc	ra,0xfffff
    80001bb4:	79c080e7          	jalr	1948(ra) # 8000134c <mem_free>
}
    80001bb8:	00813083          	ld	ra,8(sp)
    80001bbc:	00013403          	ld	s0,0(sp)
    80001bc0:	01010113          	addi	sp,sp,16
    80001bc4:	00008067          	ret

0000000080001bc8 <_ZdaPv>:

void operator delete[](void *p) noexcept
{
    80001bc8:	ff010113          	addi	sp,sp,-16
    80001bcc:	00113423          	sd	ra,8(sp)
    80001bd0:	00813023          	sd	s0,0(sp)
    80001bd4:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001bd8:	fffff097          	auipc	ra,0xfffff
    80001bdc:	774080e7          	jalr	1908(ra) # 8000134c <mem_free>
    80001be0:	00813083          	ld	ra,8(sp)
    80001be4:	00013403          	ld	s0,0(sp)
    80001be8:	01010113          	addi	sp,sp,16
    80001bec:	00008067          	ret

0000000080001bf0 <_ZN6ThreadD1Ev>:
    this->body = body;
    this->arg = arg;
    this->myHandle = nullptr;
}

Thread::~Thread()
    80001bf0:	fe010113          	addi	sp,sp,-32
    80001bf4:	00113c23          	sd	ra,24(sp)
    80001bf8:	00813823          	sd	s0,16(sp)
    80001bfc:	00913423          	sd	s1,8(sp)
    80001c00:	02010413          	addi	s0,sp,32
    80001c04:	0000a797          	auipc	a5,0xa
    80001c08:	c9478793          	addi	a5,a5,-876 # 8000b898 <_ZTV6Thread+0x10>
    80001c0c:	00f53023          	sd	a5,0(a0)
{
    delete myHandle;
    80001c10:	00853483          	ld	s1,8(a0)
    80001c14:	02048463          	beqz	s1,80001c3c <_ZN6ThreadD1Ev+0x4c>
        if(allocated_stack) mem_free(allocated_stack);
    80001c18:	0384b503          	ld	a0,56(s1)
    80001c1c:	00050663          	beqz	a0,80001c28 <_ZN6ThreadD1Ev+0x38>
    80001c20:	fffff097          	auipc	ra,0xfffff
    80001c24:	72c080e7          	jalr	1836(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001c28:	00001097          	auipc	ra,0x1
    80001c2c:	6c0080e7          	jalr	1728(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80001c30:	00048593          	mv	a1,s1
    80001c34:	00001097          	auipc	ra,0x1
    80001c38:	7c8080e7          	jalr	1992(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
}
    80001c3c:	01813083          	ld	ra,24(sp)
    80001c40:	01013403          	ld	s0,16(sp)
    80001c44:	00813483          	ld	s1,8(sp)
    80001c48:	02010113          	addi	sp,sp,32
    80001c4c:	00008067          	ret

0000000080001c50 <_ZN6ThreadD0Ev>:
Thread::~Thread()
    80001c50:	fe010113          	addi	sp,sp,-32
    80001c54:	00113c23          	sd	ra,24(sp)
    80001c58:	00813823          	sd	s0,16(sp)
    80001c5c:	00913423          	sd	s1,8(sp)
    80001c60:	02010413          	addi	s0,sp,32
    80001c64:	00050493          	mv	s1,a0
}
    80001c68:	00000097          	auipc	ra,0x0
    80001c6c:	f88080e7          	jalr	-120(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80001c70:	00048513          	mv	a0,s1
    80001c74:	00000097          	auipc	ra,0x0
    80001c78:	f2c080e7          	jalr	-212(ra) # 80001ba0 <_ZdlPv>
    80001c7c:	01813083          	ld	ra,24(sp)
    80001c80:	01013403          	ld	s0,16(sp)
    80001c84:	00813483          	ld	s1,8(sp)
    80001c88:	02010113          	addi	sp,sp,32
    80001c8c:	00008067          	ret

0000000080001c90 <_ZN9SemaphoreD1Ev>:
Semaphore::Semaphore(unsigned int init)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
    80001c90:	ff010113          	addi	sp,sp,-16
    80001c94:	00113423          	sd	ra,8(sp)
    80001c98:	00813023          	sd	s0,0(sp)
    80001c9c:	01010413          	addi	s0,sp,16
    80001ca0:	0000a797          	auipc	a5,0xa
    80001ca4:	c2078793          	addi	a5,a5,-992 # 8000b8c0 <_ZTV9Semaphore+0x10>
    80001ca8:	00f53023          	sd	a5,0(a0)
{
    sem_close(myHandle);
    80001cac:	00853503          	ld	a0,8(a0)
    80001cb0:	00000097          	auipc	ra,0x0
    80001cb4:	824080e7          	jalr	-2012(ra) # 800014d4 <sem_close>
}
    80001cb8:	00813083          	ld	ra,8(sp)
    80001cbc:	00013403          	ld	s0,0(sp)
    80001cc0:	01010113          	addi	sp,sp,16
    80001cc4:	00008067          	ret

0000000080001cc8 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore()
    80001cc8:	fe010113          	addi	sp,sp,-32
    80001ccc:	00113c23          	sd	ra,24(sp)
    80001cd0:	00813823          	sd	s0,16(sp)
    80001cd4:	00913423          	sd	s1,8(sp)
    80001cd8:	02010413          	addi	s0,sp,32
    80001cdc:	00050493          	mv	s1,a0
}
    80001ce0:	00000097          	auipc	ra,0x0
    80001ce4:	fb0080e7          	jalr	-80(ra) # 80001c90 <_ZN9SemaphoreD1Ev>
    80001ce8:	00048513          	mv	a0,s1
    80001cec:	00000097          	auipc	ra,0x0
    80001cf0:	eb4080e7          	jalr	-332(ra) # 80001ba0 <_ZdlPv>
    80001cf4:	01813083          	ld	ra,24(sp)
    80001cf8:	01013403          	ld	s0,16(sp)
    80001cfc:	00813483          	ld	s1,8(sp)
    80001d00:	02010113          	addi	sp,sp,32
    80001d04:	00008067          	ret

0000000080001d08 <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (* body)(void*), void* arg)
    80001d08:	ff010113          	addi	sp,sp,-16
    80001d0c:	00813423          	sd	s0,8(sp)
    80001d10:	01010413          	addi	s0,sp,16
    80001d14:	0000a797          	auipc	a5,0xa
    80001d18:	b8478793          	addi	a5,a5,-1148 # 8000b898 <_ZTV6Thread+0x10>
    80001d1c:	00f53023          	sd	a5,0(a0)
    this->body = body;
    80001d20:	00b53823          	sd	a1,16(a0)
    this->arg = arg;
    80001d24:	00c53c23          	sd	a2,24(a0)
    this->myHandle = nullptr;
    80001d28:	00053423          	sd	zero,8(a0)
}
    80001d2c:	00813403          	ld	s0,8(sp)
    80001d30:	01010113          	addi	sp,sp,16
    80001d34:	00008067          	ret

0000000080001d38 <_ZN6Thread5startEv>:
{
    80001d38:	ff010113          	addi	sp,sp,-16
    80001d3c:	00113423          	sd	ra,8(sp)
    80001d40:	00813023          	sd	s0,0(sp)
    80001d44:	01010413          	addi	s0,sp,16
            this->body== nullptr?RunWrapper::runWrapper:this->body;
    80001d48:	01053783          	ld	a5,16(a0)
    80001d4c:	02078663          	beqz	a5,80001d78 <_ZN6Thread5startEv+0x40>
    80001d50:	00078593          	mv	a1,a5
    void* argument = this->body== nullptr?this:this->arg;
    80001d54:	02078863          	beqz	a5,80001d84 <_ZN6Thread5startEv+0x4c>
    80001d58:	01853603          	ld	a2,24(a0)
    return thread_create(&myHandle, task_to_run, argument);
    80001d5c:	00850513          	addi	a0,a0,8
    80001d60:	fffff097          	auipc	ra,0xfffff
    80001d64:	62c080e7          	jalr	1580(ra) # 8000138c <thread_create>
}
    80001d68:	00813083          	ld	ra,8(sp)
    80001d6c:	00013403          	ld	s0,0(sp)
    80001d70:	01010113          	addi	sp,sp,16
    80001d74:	00008067          	ret
            this->body== nullptr?RunWrapper::runWrapper:this->body;
    80001d78:	00000597          	auipc	a1,0x0
    80001d7c:	26858593          	addi	a1,a1,616 # 80001fe0 <_ZN10RunWrapper10runWrapperEPv>
    80001d80:	fd5ff06f          	j	80001d54 <_ZN6Thread5startEv+0x1c>
    void* argument = this->body== nullptr?this:this->arg;
    80001d84:	00050613          	mv	a2,a0
    80001d88:	fd5ff06f          	j	80001d5c <_ZN6Thread5startEv+0x24>

0000000080001d8c <_ZN6Thread8dispatchEv>:
{
    80001d8c:	ff010113          	addi	sp,sp,-16
    80001d90:	00113423          	sd	ra,8(sp)
    80001d94:	00813023          	sd	s0,0(sp)
    80001d98:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80001d9c:	fffff097          	auipc	ra,0xfffff
    80001da0:	6b8080e7          	jalr	1720(ra) # 80001454 <thread_dispatch>
}
    80001da4:	00813083          	ld	ra,8(sp)
    80001da8:	00013403          	ld	s0,0(sp)
    80001dac:	01010113          	addi	sp,sp,16
    80001db0:	00008067          	ret

0000000080001db4 <_ZN6ThreadC1Ev>:
Thread::Thread()
    80001db4:	ff010113          	addi	sp,sp,-16
    80001db8:	00813423          	sd	s0,8(sp)
    80001dbc:	01010413          	addi	s0,sp,16
    80001dc0:	0000a797          	auipc	a5,0xa
    80001dc4:	ad878793          	addi	a5,a5,-1320 # 8000b898 <_ZTV6Thread+0x10>
    80001dc8:	00f53023          	sd	a5,0(a0)
    this->myHandle = nullptr;
    80001dcc:	00053423          	sd	zero,8(a0)
    this->body = nullptr;
    80001dd0:	00053823          	sd	zero,16(a0)
    this->arg  = nullptr;
    80001dd4:	00053c23          	sd	zero,24(a0)
}
    80001dd8:	00813403          	ld	s0,8(sp)
    80001ddc:	01010113          	addi	sp,sp,16
    80001de0:	00008067          	ret

0000000080001de4 <_ZN6Thread5sleepEm>:
{
    80001de4:	ff010113          	addi	sp,sp,-16
    80001de8:	00113423          	sd	ra,8(sp)
    80001dec:	00813023          	sd	s0,0(sp)
    80001df0:	01010413          	addi	s0,sp,16
    return time_sleep(t);
    80001df4:	00000097          	auipc	ra,0x0
    80001df8:	820080e7          	jalr	-2016(ra) # 80001614 <time_sleep>
}
    80001dfc:	00813083          	ld	ra,8(sp)
    80001e00:	00013403          	ld	s0,0(sp)
    80001e04:	01010113          	addi	sp,sp,16
    80001e08:	00008067          	ret

0000000080001e0c <_ZN9SemaphoreC1Ej>:
Semaphore::Semaphore(unsigned int init)
    80001e0c:	ff010113          	addi	sp,sp,-16
    80001e10:	00113423          	sd	ra,8(sp)
    80001e14:	00813023          	sd	s0,0(sp)
    80001e18:	01010413          	addi	s0,sp,16
    80001e1c:	0000a797          	auipc	a5,0xa
    80001e20:	aa478793          	addi	a5,a5,-1372 # 8000b8c0 <_ZTV9Semaphore+0x10>
    80001e24:	00f53023          	sd	a5,0(a0)
    sem_open(&myHandle, init);
    80001e28:	00850513          	addi	a0,a0,8
    80001e2c:	fffff097          	auipc	ra,0xfffff
    80001e30:	664080e7          	jalr	1636(ra) # 80001490 <sem_open>
}
    80001e34:	00813083          	ld	ra,8(sp)
    80001e38:	00013403          	ld	s0,0(sp)
    80001e3c:	01010113          	addi	sp,sp,16
    80001e40:	00008067          	ret

0000000080001e44 <_ZN9Semaphore4waitEv>:

int Semaphore::wait()
{
    80001e44:	ff010113          	addi	sp,sp,-16
    80001e48:	00113423          	sd	ra,8(sp)
    80001e4c:	00813023          	sd	s0,0(sp)
    80001e50:	01010413          	addi	s0,sp,16
    return sem_wait(myHandle);
    80001e54:	00853503          	ld	a0,8(a0)
    80001e58:	fffff097          	auipc	ra,0xfffff
    80001e5c:	6bc080e7          	jalr	1724(ra) # 80001514 <sem_wait>
}
    80001e60:	00813083          	ld	ra,8(sp)
    80001e64:	00013403          	ld	s0,0(sp)
    80001e68:	01010113          	addi	sp,sp,16
    80001e6c:	00008067          	ret

0000000080001e70 <_ZN9Semaphore6signalEv>:

int Semaphore::signal()
{
    80001e70:	ff010113          	addi	sp,sp,-16
    80001e74:	00113423          	sd	ra,8(sp)
    80001e78:	00813023          	sd	s0,0(sp)
    80001e7c:	01010413          	addi	s0,sp,16
    return sem_signal(this->myHandle);
    80001e80:	00853503          	ld	a0,8(a0)
    80001e84:	fffff097          	auipc	ra,0xfffff
    80001e88:	6d0080e7          	jalr	1744(ra) # 80001554 <sem_signal>
}
    80001e8c:	00813083          	ld	ra,8(sp)
    80001e90:	00013403          	ld	s0,0(sp)
    80001e94:	01010113          	addi	sp,sp,16
    80001e98:	00008067          	ret

0000000080001e9c <_ZN9Semaphore9timedWaitEm>:

int Semaphore::timedWait(time_t t) {
    80001e9c:	ff010113          	addi	sp,sp,-16
    80001ea0:	00113423          	sd	ra,8(sp)
    80001ea4:	00813023          	sd	s0,0(sp)
    80001ea8:	01010413          	addi	s0,sp,16
    return sem_timedwait(myHandle, t);
    80001eac:	00853503          	ld	a0,8(a0)
    80001eb0:	fffff097          	auipc	ra,0xfffff
    80001eb4:	6e4080e7          	jalr	1764(ra) # 80001594 <sem_timedwait>
}
    80001eb8:	00813083          	ld	ra,8(sp)
    80001ebc:	00013403          	ld	s0,0(sp)
    80001ec0:	01010113          	addi	sp,sp,16
    80001ec4:	00008067          	ret

0000000080001ec8 <_ZN9Semaphore7tryWaitEv>:

int Semaphore::tryWait() {
    80001ec8:	ff010113          	addi	sp,sp,-16
    80001ecc:	00113423          	sd	ra,8(sp)
    80001ed0:	00813023          	sd	s0,0(sp)
    80001ed4:	01010413          	addi	s0,sp,16
    return sem_trywait(myHandle);
    80001ed8:	00853503          	ld	a0,8(a0)
    80001edc:	fffff097          	auipc	ra,0xfffff
    80001ee0:	6f8080e7          	jalr	1784(ra) # 800015d4 <sem_trywait>
}
    80001ee4:	00813083          	ld	ra,8(sp)
    80001ee8:	00013403          	ld	s0,0(sp)
    80001eec:	01010113          	addi	sp,sp,16
    80001ef0:	00008067          	ret

0000000080001ef4 <_ZN7Console4getcEv>:

char Console::getc()
{
    80001ef4:	ff010113          	addi	sp,sp,-16
    80001ef8:	00113423          	sd	ra,8(sp)
    80001efc:	00813023          	sd	s0,0(sp)
    80001f00:	01010413          	addi	s0,sp,16
    return ::getc();
    80001f04:	fffff097          	auipc	ra,0xfffff
    80001f08:	750080e7          	jalr	1872(ra) # 80001654 <getc>
}
    80001f0c:	00813083          	ld	ra,8(sp)
    80001f10:	00013403          	ld	s0,0(sp)
    80001f14:	01010113          	addi	sp,sp,16
    80001f18:	00008067          	ret

0000000080001f1c <_ZN7Console4putcEc>:

void Console::putc(char c)
{
    80001f1c:	ff010113          	addi	sp,sp,-16
    80001f20:	00113423          	sd	ra,8(sp)
    80001f24:	00813023          	sd	s0,0(sp)
    80001f28:	01010413          	addi	s0,sp,16
    ::putc(c);
    80001f2c:	fffff097          	auipc	ra,0xfffff
    80001f30:	768080e7          	jalr	1896(ra) # 80001694 <putc>
}
    80001f34:	00813083          	ld	ra,8(sp)
    80001f38:	00013403          	ld	s0,0(sp)
    80001f3c:	01010113          	addi	sp,sp,16
    80001f40:	00008067          	ret

0000000080001f44 <_ZN14PeriodicThread9terminateEv>:

void PeriodicThread::terminate() {
    80001f44:	ff010113          	addi	sp,sp,-16
    80001f48:	00813423          	sd	s0,8(sp)
    80001f4c:	01010413          	addi	s0,sp,16
    period = 0;
    80001f50:	02053023          	sd	zero,32(a0)
}
    80001f54:	00813403          	ld	s0,8(sp)
    80001f58:	01010113          	addi	sp,sp,16
    80001f5c:	00008067          	ret

0000000080001f60 <_ZN14PeriodicThreadC1Em>:



PeriodicThread::PeriodicThread(time_t period) {
    80001f60:	fe010113          	addi	sp,sp,-32
    80001f64:	00113c23          	sd	ra,24(sp)
    80001f68:	00813823          	sd	s0,16(sp)
    80001f6c:	00913423          	sd	s1,8(sp)
    80001f70:	01213023          	sd	s2,0(sp)
    80001f74:	02010413          	addi	s0,sp,32
    80001f78:	00050493          	mv	s1,a0
    80001f7c:	00058913          	mv	s2,a1
    80001f80:	00000097          	auipc	ra,0x0
    80001f84:	e34080e7          	jalr	-460(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80001f88:	0000a797          	auipc	a5,0xa
    80001f8c:	8e078793          	addi	a5,a5,-1824 # 8000b868 <_ZTV14PeriodicThread+0x10>
    80001f90:	00f4b023          	sd	a5,0(s1)
    this->period = period;
    80001f94:	0324b023          	sd	s2,32(s1)
}
    80001f98:	01813083          	ld	ra,24(sp)
    80001f9c:	01013403          	ld	s0,16(sp)
    80001fa0:	00813483          	ld	s1,8(sp)
    80001fa4:	00013903          	ld	s2,0(sp)
    80001fa8:	02010113          	addi	sp,sp,32
    80001fac:	00008067          	ret

0000000080001fb0 <_ZN6Thread3runEv>:
    int start();
    static void dispatch();
    static int sleep(time_t);
protected:
    Thread();
    virtual void run() {}
    80001fb0:	ff010113          	addi	sp,sp,-16
    80001fb4:	00813423          	sd	s0,8(sp)
    80001fb8:	01010413          	addi	s0,sp,16
    80001fbc:	00813403          	ld	s0,8(sp)
    80001fc0:	01010113          	addi	sp,sp,16
    80001fc4:	00008067          	ret

0000000080001fc8 <_ZN14PeriodicThread18periodicActivationEv>:
            Thread::sleep(period);
        }
    }
protected:
    PeriodicThread(time_t period);
    virtual void periodicActivation() {}
    80001fc8:	ff010113          	addi	sp,sp,-16
    80001fcc:	00813423          	sd	s0,8(sp)
    80001fd0:	01010413          	addi	s0,sp,16
    80001fd4:	00813403          	ld	s0,8(sp)
    80001fd8:	01010113          	addi	sp,sp,16
    80001fdc:	00008067          	ret

0000000080001fe0 <_ZN10RunWrapper10runWrapperEPv>:
    static void runWrapper(void* arg) {
    80001fe0:	ff010113          	addi	sp,sp,-16
    80001fe4:	00113423          	sd	ra,8(sp)
    80001fe8:	00813023          	sd	s0,0(sp)
    80001fec:	01010413          	addi	s0,sp,16
        thread->run();
    80001ff0:	00053783          	ld	a5,0(a0)
    80001ff4:	0107b783          	ld	a5,16(a5)
    80001ff8:	000780e7          	jalr	a5
    }
    80001ffc:	00813083          	ld	ra,8(sp)
    80002000:	00013403          	ld	s0,0(sp)
    80002004:	01010113          	addi	sp,sp,16
    80002008:	00008067          	ret

000000008000200c <_ZN14PeriodicThreadD1Ev>:
class PeriodicThread : public Thread {
    8000200c:	ff010113          	addi	sp,sp,-16
    80002010:	00113423          	sd	ra,8(sp)
    80002014:	00813023          	sd	s0,0(sp)
    80002018:	01010413          	addi	s0,sp,16
    8000201c:	0000a797          	auipc	a5,0xa
    80002020:	84c78793          	addi	a5,a5,-1972 # 8000b868 <_ZTV14PeriodicThread+0x10>
    80002024:	00f53023          	sd	a5,0(a0)
    80002028:	00000097          	auipc	ra,0x0
    8000202c:	bc8080e7          	jalr	-1080(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80002030:	00813083          	ld	ra,8(sp)
    80002034:	00013403          	ld	s0,0(sp)
    80002038:	01010113          	addi	sp,sp,16
    8000203c:	00008067          	ret

0000000080002040 <_ZN14PeriodicThreadD0Ev>:
    80002040:	fe010113          	addi	sp,sp,-32
    80002044:	00113c23          	sd	ra,24(sp)
    80002048:	00813823          	sd	s0,16(sp)
    8000204c:	00913423          	sd	s1,8(sp)
    80002050:	02010413          	addi	s0,sp,32
    80002054:	00050493          	mv	s1,a0
    80002058:	0000a797          	auipc	a5,0xa
    8000205c:	81078793          	addi	a5,a5,-2032 # 8000b868 <_ZTV14PeriodicThread+0x10>
    80002060:	00f53023          	sd	a5,0(a0)
    80002064:	00000097          	auipc	ra,0x0
    80002068:	b8c080e7          	jalr	-1140(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    8000206c:	00048513          	mv	a0,s1
    80002070:	00000097          	auipc	ra,0x0
    80002074:	b30080e7          	jalr	-1232(ra) # 80001ba0 <_ZdlPv>
    80002078:	01813083          	ld	ra,24(sp)
    8000207c:	01013403          	ld	s0,16(sp)
    80002080:	00813483          	ld	s1,8(sp)
    80002084:	02010113          	addi	sp,sp,32
    80002088:	00008067          	ret

000000008000208c <_ZN14PeriodicThread3runEv>:
    void run() override{
    8000208c:	fe010113          	addi	sp,sp,-32
    80002090:	00113c23          	sd	ra,24(sp)
    80002094:	00813823          	sd	s0,16(sp)
    80002098:	00913423          	sd	s1,8(sp)
    8000209c:	02010413          	addi	s0,sp,32
    800020a0:	00050493          	mv	s1,a0
        while(period!=0){
    800020a4:	0204b783          	ld	a5,32(s1)
    800020a8:	02078263          	beqz	a5,800020cc <_ZN14PeriodicThread3runEv+0x40>
            this->periodicActivation();
    800020ac:	0004b783          	ld	a5,0(s1)
    800020b0:	0187b783          	ld	a5,24(a5)
    800020b4:	00048513          	mv	a0,s1
    800020b8:	000780e7          	jalr	a5
            Thread::sleep(period);
    800020bc:	0204b503          	ld	a0,32(s1)
    800020c0:	00000097          	auipc	ra,0x0
    800020c4:	d24080e7          	jalr	-732(ra) # 80001de4 <_ZN6Thread5sleepEm>
        while(period!=0){
    800020c8:	fddff06f          	j	800020a4 <_ZN14PeriodicThread3runEv+0x18>
    }
    800020cc:	01813083          	ld	ra,24(sp)
    800020d0:	01013403          	ld	s0,16(sp)
    800020d4:	00813483          	ld	s1,8(sp)
    800020d8:	02010113          	addi	sp,sp,32
    800020dc:	00008067          	ret

00000000800020e0 <_ZN10SleepQueue11getInstanceEv>:
//

#include "../h/SleepQueue.hpp"

SleepQueue &SleepQueue::getInstance() {
    static SleepQueue instance;
    800020e0:	0000a797          	auipc	a5,0xa
    800020e4:	a607c783          	lbu	a5,-1440(a5) # 8000bb40 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    800020e8:	00078863          	beqz	a5,800020f8 <_ZN10SleepQueue11getInstanceEv+0x18>
    return instance;
}
    800020ec:	0000a517          	auipc	a0,0xa
    800020f0:	a5c50513          	addi	a0,a0,-1444 # 8000bb48 <_ZZN10SleepQueue11getInstanceEvE8instance>
    800020f4:	00008067          	ret
SleepQueue &SleepQueue::getInstance() {
    800020f8:	ff010113          	addi	sp,sp,-16
    800020fc:	00113423          	sd	ra,8(sp)
    80002100:	00813023          	sd	s0,0(sp)
    80002104:	01010413          	addi	s0,sp,16
            MemoryAllocator::getInstance().mem_free(p);
        }

    };
    Elem* array;
    SleepQueue() : cnt(0){
    80002108:	0000a797          	auipc	a5,0xa
    8000210c:	a3878793          	addi	a5,a5,-1480 # 8000bb40 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    80002110:	0007a823          	sw	zero,16(a5)
    80002114:	00a00713          	li	a4,10
    80002118:	00e7aa23          	sw	a4,20(a5)
            return MemoryAllocator::getInstance().mem_alloc(n);
    8000211c:	00001097          	auipc	ra,0x1
    80002120:	1cc080e7          	jalr	460(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002124:	0a000593          	li	a1,160
    80002128:	00001097          	auipc	ra,0x1
    8000212c:	21c080e7          	jalr	540(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
        array = new Elem[length];
    80002130:	00050793          	mv	a5,a0
    80002134:	00900713          	li	a4,9
    80002138:	00074c63          	bltz	a4,80002150 <_ZN10SleepQueue11getInstanceEv+0x70>
        Elem(_thread *data, time_t t) : data(data),relTime(t) {}
    8000213c:	0007b023          	sd	zero,0(a5)
    80002140:	0007b423          	sd	zero,8(a5)
        array = new Elem[length];
    80002144:	01078793          	addi	a5,a5,16
    80002148:	fff70713          	addi	a4,a4,-1
    8000214c:	fedff06f          	j	80002138 <_ZN10SleepQueue11getInstanceEv+0x58>
    80002150:	0000a797          	auipc	a5,0xa
    80002154:	9f078793          	addi	a5,a5,-1552 # 8000bb40 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    80002158:	00a7b423          	sd	a0,8(a5)
    static SleepQueue instance;
    8000215c:	00100713          	li	a4,1
    80002160:	00e78023          	sb	a4,0(a5)
}
    80002164:	0000a517          	auipc	a0,0xa
    80002168:	9e450513          	addi	a0,a0,-1564 # 8000bb48 <_ZZN10SleepQueue11getInstanceEvE8instance>
    8000216c:	00813083          	ld	ra,8(sp)
    80002170:	00013403          	ld	s0,0(sp)
    80002174:	01010113          	addi	sp,sp,16
    80002178:	00008067          	ret

000000008000217c <_ZN10SleepQueue6insertEm>:

int SleepQueue::insert(time_t time) {
    if(time<1) return 0;
    8000217c:	08058463          	beqz	a1,80002204 <_ZN10SleepQueue6insertEm+0x88>
int SleepQueue::insert(time_t time) {
    80002180:	ff010113          	addi	sp,sp,-16
    80002184:	00113423          	sd	ra,8(sp)
    80002188:	00813023          	sd	s0,0(sp)
    8000218c:	01010413          	addi	s0,sp,16
    _thread::running->suspend();
    80002190:	0000a797          	auipc	a5,0xa
    80002194:	9107b783          	ld	a5,-1776(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002198:	0007b803          	ld	a6,0(a5)
        this->state = ThreadState::SUSPENDED;
    8000219c:	00300793          	li	a5,3
    800021a0:	00f82423          	sw	a5,8(a6)
    for(int i = 0; i < length; i++){
    800021a4:	00000793          	li	a5,0
    800021a8:	00c52703          	lw	a4,12(a0)
    800021ac:	02e7de63          	bge	a5,a4,800021e8 <_ZN10SleepQueue6insertEm+0x6c>
        if(array[i].data == nullptr){
    800021b0:	00053703          	ld	a4,0(a0)
    800021b4:	00479693          	slli	a3,a5,0x4
    800021b8:	00d70733          	add	a4,a4,a3
    800021bc:	00073603          	ld	a2,0(a4)
    800021c0:	00060663          	beqz	a2,800021cc <_ZN10SleepQueue6insertEm+0x50>
    for(int i = 0; i < length; i++){
    800021c4:	0017879b          	addiw	a5,a5,1
    800021c8:	fe1ff06f          	j	800021a8 <_ZN10SleepQueue6insertEm+0x2c>
            array[i].data = _thread::running;
    800021cc:	01073023          	sd	a6,0(a4)
            array[i].relTime = time;
    800021d0:	00053783          	ld	a5,0(a0)
    800021d4:	00d786b3          	add	a3,a5,a3
    800021d8:	00b6b423          	sd	a1,8(a3)
            cnt++;
    800021dc:	00852783          	lw	a5,8(a0)
    800021e0:	0017879b          	addiw	a5,a5,1
    800021e4:	00f52423          	sw	a5,8(a0)
            break;
        }
    }
    _thread::dispatch();
    800021e8:	fffff097          	auipc	ra,0xfffff
    800021ec:	5c8080e7          	jalr	1480(ra) # 800017b0 <_ZN7_thread8dispatchEv>
    return 0;
}
    800021f0:	00000513          	li	a0,0
    800021f4:	00813083          	ld	ra,8(sp)
    800021f8:	00013403          	ld	s0,0(sp)
    800021fc:	01010113          	addi	sp,sp,16
    80002200:	00008067          	ret
    80002204:	00000513          	li	a0,0
    80002208:	00008067          	ret

000000008000220c <_ZN10SleepQueue6updateEv>:

void SleepQueue::update() {
    8000220c:	fd010113          	addi	sp,sp,-48
    80002210:	02113423          	sd	ra,40(sp)
    80002214:	02813023          	sd	s0,32(sp)
    80002218:	00913c23          	sd	s1,24(sp)
    8000221c:	01213823          	sd	s2,16(sp)
    80002220:	01313423          	sd	s3,8(sp)
    80002224:	03010413          	addi	s0,sp,48
    80002228:	00050493          	mv	s1,a0
    for(int i = 0; i < length && cnt != 0; i++){
    8000222c:	00000913          	li	s2,0
    80002230:	0100006f          	j	80002240 <_ZN10SleepQueue6updateEv+0x34>
                Scheduler::getInstance().put(array[i].data);
                array[i].data = nullptr;
                array[i].relTime = 0;
                cnt--;
            }
            else array[i].relTime--;
    80002234:	fff70713          	addi	a4,a4,-1
    80002238:	00e7b423          	sd	a4,8(a5)
    for(int i = 0; i < length && cnt != 0; i++){
    8000223c:	0019091b          	addiw	s2,s2,1
    80002240:	00c4a783          	lw	a5,12(s1)
    80002244:	06f95c63          	bge	s2,a5,800022bc <_ZN10SleepQueue6updateEv+0xb0>
    80002248:	0084a783          	lw	a5,8(s1)
    8000224c:	06078863          	beqz	a5,800022bc <_ZN10SleepQueue6updateEv+0xb0>
        if(array[i].data != nullptr){
    80002250:	0004b783          	ld	a5,0(s1)
    80002254:	00491993          	slli	s3,s2,0x4
    80002258:	013787b3          	add	a5,a5,s3
    8000225c:	0007b683          	ld	a3,0(a5)
    80002260:	fc068ee3          	beqz	a3,8000223c <_ZN10SleepQueue6updateEv+0x30>
            if(array[i].relTime<=1){
    80002264:	0087b703          	ld	a4,8(a5)
    80002268:	00100613          	li	a2,1
    8000226c:	fce664e3          	bltu	a2,a4,80002234 <_ZN10SleepQueue6updateEv+0x28>
        this->state = ThreadState::READY;
    80002270:	00100793          	li	a5,1
    80002274:	00f6a423          	sw	a5,8(a3)
                Scheduler::getInstance().put(array[i].data);
    80002278:	00001097          	auipc	ra,0x1
    8000227c:	b70080e7          	jalr	-1168(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    80002280:	0004b783          	ld	a5,0(s1)
    80002284:	013787b3          	add	a5,a5,s3
    80002288:	0007b503          	ld	a0,0(a5)
    8000228c:	00001097          	auipc	ra,0x1
    80002290:	bf8080e7          	jalr	-1032(ra) # 80002e84 <_ZN9Scheduler3putEP7_thread>
                array[i].data = nullptr;
    80002294:	0004b783          	ld	a5,0(s1)
    80002298:	013787b3          	add	a5,a5,s3
    8000229c:	0007b023          	sd	zero,0(a5)
                array[i].relTime = 0;
    800022a0:	0004b783          	ld	a5,0(s1)
    800022a4:	013789b3          	add	s3,a5,s3
    800022a8:	0009b423          	sd	zero,8(s3)
                cnt--;
    800022ac:	0084a783          	lw	a5,8(s1)
    800022b0:	fff7879b          	addiw	a5,a5,-1
    800022b4:	00f4a423          	sw	a5,8(s1)
    800022b8:	f85ff06f          	j	8000223c <_ZN10SleepQueue6updateEv+0x30>
        }
    }
    800022bc:	02813083          	ld	ra,40(sp)
    800022c0:	02013403          	ld	s0,32(sp)
    800022c4:	01813483          	ld	s1,24(sp)
    800022c8:	01013903          	ld	s2,16(sp)
    800022cc:	00813983          	ld	s3,8(sp)
    800022d0:	03010113          	addi	sp,sp,48
    800022d4:	00008067          	ret

00000000800022d8 <_ZN5Riscv10popSppSpieEv>:
#include "../h/SleepQueue.hpp"
#include "../h/_console.hpp"

static int counter = 0;

void Riscv::popSppSpie(){
    800022d8:	ff010113          	addi	sp,sp,-16
    800022dc:	00813423          	sd	s0,8(sp)
    800022e0:	01010413          	addi	s0,sp,16
    __asm__ volatile("csrw sepc, ra");
    800022e4:	14109073          	csrw	sepc,ra
    __asm__ volatile("sret");
    800022e8:	10200073          	sret
}
    800022ec:	00813403          	ld	s0,8(sp)
    800022f0:	01010113          	addi	sp,sp,16
    800022f4:	00008067          	ret

00000000800022f8 <_Z8diagnosev>:

void diagnose(){
    800022f8:	fa010113          	addi	sp,sp,-96
    800022fc:	04113c23          	sd	ra,88(sp)
    80002300:	04813823          	sd	s0,80(sp)
    80002304:	06010413          	addi	s0,sp,96
    printString1("\n");
    80002308:	00007517          	auipc	a0,0x7
    8000230c:	12050513          	addi	a0,a0,288 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80002310:	00001097          	auipc	ra,0x1
    80002314:	184080e7          	jalr	388(ra) # 80003494 <_Z12printString1PKc>
    __asm__ volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80002318:	142027f3          	csrr	a5,scause
    8000231c:	fcf43023          	sd	a5,-64(s0)
    return scause;
    80002320:	fc043783          	ld	a5,-64(s0)
    const uint64 volatile scause = Riscv::r_scause();
    80002324:	fef43423          	sd	a5,-24(s0)
    __asm__ volatile ("csrr %[stval], stval" : [stval] "=r"(stval));
    80002328:	143027f3          	csrr	a5,stval
    8000232c:	faf43c23          	sd	a5,-72(s0)
    return stval;
    80002330:	fb843783          	ld	a5,-72(s0)
    const uint64 volatile stval = Riscv::r_stval();
    80002334:	fef43023          	sd	a5,-32(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002338:	100027f3          	csrr	a5,sstatus
    8000233c:	faf43823          	sd	a5,-80(s0)
    return sstatus;
    80002340:	fb043783          	ld	a5,-80(s0)
    const uint64 volatile sstatus = Riscv::r_sstatus();
    80002344:	fcf43c23          	sd	a5,-40(s0)
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002348:	141027f3          	csrr	a5,sepc
    8000234c:	faf43423          	sd	a5,-88(s0)
    return sepc;
    80002350:	fa843783          	ld	a5,-88(s0)
    const uint64 volatile sepc = Riscv::r_sepc();
    80002354:	fcf43823          	sd	a5,-48(s0)
}

inline long Riscv::r_s0() {
    long volatile val;
    __asm__ volatile ("mv %[dst], s0":[dst]"=r"(val));
    80002358:	00040793          	mv	a5,s0
    8000235c:	faf43023          	sd	a5,-96(s0)
    return val;
    80002360:	fa043783          	ld	a5,-96(s0)
    const long volatile s0 = Riscv::r_s0();
    80002364:	fcf43423          	sd	a5,-56(s0)
    printString1("stval: ");
    80002368:	00007517          	auipc	a0,0x7
    8000236c:	cb850513          	addi	a0,a0,-840 # 80009020 <CONSOLE_STATUS+0x10>
    80002370:	00001097          	auipc	ra,0x1
    80002374:	124080e7          	jalr	292(ra) # 80003494 <_Z12printString1PKc>
    printInteger1(stval);
    80002378:	fe043503          	ld	a0,-32(s0)
    8000237c:	00001097          	auipc	ra,0x1
    80002380:	188080e7          	jalr	392(ra) # 80003504 <_Z13printInteger1m>
    printString1("\n");
    80002384:	00007517          	auipc	a0,0x7
    80002388:	0a450513          	addi	a0,a0,164 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    8000238c:	00001097          	auipc	ra,0x1
    80002390:	108080e7          	jalr	264(ra) # 80003494 <_Z12printString1PKc>
    printString1("scause: ");
    80002394:	00007517          	auipc	a0,0x7
    80002398:	c9450513          	addi	a0,a0,-876 # 80009028 <CONSOLE_STATUS+0x18>
    8000239c:	00001097          	auipc	ra,0x1
    800023a0:	0f8080e7          	jalr	248(ra) # 80003494 <_Z12printString1PKc>
    printInteger1(scause);
    800023a4:	fe843503          	ld	a0,-24(s0)
    800023a8:	00001097          	auipc	ra,0x1
    800023ac:	15c080e7          	jalr	348(ra) # 80003504 <_Z13printInteger1m>
    printString1("\n");
    800023b0:	00007517          	auipc	a0,0x7
    800023b4:	07850513          	addi	a0,a0,120 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    800023b8:	00001097          	auipc	ra,0x1
    800023bc:	0dc080e7          	jalr	220(ra) # 80003494 <_Z12printString1PKc>
    printString1("sstatus: ");
    800023c0:	00007517          	auipc	a0,0x7
    800023c4:	c7850513          	addi	a0,a0,-904 # 80009038 <CONSOLE_STATUS+0x28>
    800023c8:	00001097          	auipc	ra,0x1
    800023cc:	0cc080e7          	jalr	204(ra) # 80003494 <_Z12printString1PKc>
    printInteger1(sstatus);
    800023d0:	fd843503          	ld	a0,-40(s0)
    800023d4:	00001097          	auipc	ra,0x1
    800023d8:	130080e7          	jalr	304(ra) # 80003504 <_Z13printInteger1m>
    printString1("\n");
    800023dc:	00007517          	auipc	a0,0x7
    800023e0:	04c50513          	addi	a0,a0,76 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    800023e4:	00001097          	auipc	ra,0x1
    800023e8:	0b0080e7          	jalr	176(ra) # 80003494 <_Z12printString1PKc>
    printString1("sepc: ");
    800023ec:	00007517          	auipc	a0,0x7
    800023f0:	c5c50513          	addi	a0,a0,-932 # 80009048 <CONSOLE_STATUS+0x38>
    800023f4:	00001097          	auipc	ra,0x1
    800023f8:	0a0080e7          	jalr	160(ra) # 80003494 <_Z12printString1PKc>
    printInteger1(sepc);
    800023fc:	fd043503          	ld	a0,-48(s0)
    80002400:	00001097          	auipc	ra,0x1
    80002404:	104080e7          	jalr	260(ra) # 80003504 <_Z13printInteger1m>
    printString1("\n");
    80002408:	00007517          	auipc	a0,0x7
    8000240c:	02050513          	addi	a0,a0,32 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80002410:	00001097          	auipc	ra,0x1
    80002414:	084080e7          	jalr	132(ra) # 80003494 <_Z12printString1PKc>
    printString1("s0: ");
    80002418:	00007517          	auipc	a0,0x7
    8000241c:	c3850513          	addi	a0,a0,-968 # 80009050 <CONSOLE_STATUS+0x40>
    80002420:	00001097          	auipc	ra,0x1
    80002424:	074080e7          	jalr	116(ra) # 80003494 <_Z12printString1PKc>
    printInteger1(s0);
    80002428:	fc843503          	ld	a0,-56(s0)
    8000242c:	00001097          	auipc	ra,0x1
    80002430:	0d8080e7          	jalr	216(ra) # 80003504 <_Z13printInteger1m>
    printString1("\n");
    80002434:	00007517          	auipc	a0,0x7
    80002438:	ff450513          	addi	a0,a0,-12 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    8000243c:	00001097          	auipc	ra,0x1
    80002440:	058080e7          	jalr	88(ra) # 80003494 <_Z12printString1PKc>
}
    80002444:	05813083          	ld	ra,88(sp)
    80002448:	05013403          	ld	s0,80(sp)
    8000244c:	06010113          	addi	sp,sp,96
    80002450:	00008067          	ret

0000000080002454 <handleSupervisorTrap>:

extern "C" void halt();


extern "C" uint64 handleSupervisorTrap(uint64 s_id, void* a1, void* a2, void* a3, void* a4)
{
    80002454:	f6010113          	addi	sp,sp,-160
    80002458:	08113c23          	sd	ra,152(sp)
    8000245c:	08813823          	sd	s0,144(sp)
    80002460:	08913423          	sd	s1,136(sp)
    80002464:	09213023          	sd	s2,128(sp)
    80002468:	07313c23          	sd	s3,120(sp)
    8000246c:	07413823          	sd	s4,112(sp)
    80002470:	07513423          	sd	s5,104(sp)
    80002474:	07613023          	sd	s6,96(sp)
    80002478:	05713c23          	sd	s7,88(sp)
    8000247c:	0a010413          	addi	s0,sp,160
    80002480:	00050993          	mv	s3,a0
    80002484:	00058a13          	mv	s4,a1
    80002488:	00060a93          	mv	s5,a2
    8000248c:	00068b13          	mv	s6,a3
    80002490:	00070b93          	mv	s7,a4
    __asm__ volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80002494:	142027f3          	csrr	a5,scause
    80002498:	f6f43c23          	sd	a5,-136(s0)
    return scause;
    8000249c:	f7843903          	ld	s2,-136(s0)
    uint64 scause = Riscv::r_scause();
    uint64 ret_value = 0;
    if (scause == 0x0000000000000002UL) {
    800024a0:	00200793          	li	a5,2
    800024a4:	08f90063          	beq	s2,a5,80002524 <handleSupervisorTrap+0xd0>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000005UL) {
    800024a8:	00500793          	li	a5,5
    800024ac:	0cf90c63          	beq	s2,a5,80002584 <handleSupervisorTrap+0x130>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000007UL) {
    800024b0:	00700793          	li	a5,7
    800024b4:	12f90863          	beq	s2,a5,800025e4 <handleSupervisorTrap+0x190>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000008UL || scause == 0x0000000000000009UL) {
    800024b8:	ff890793          	addi	a5,s2,-8
    800024bc:	00100713          	li	a4,1
    800024c0:	18f77263          	bgeu	a4,a5,80002644 <handleSupervisorTrap+0x1f0>
        }
        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
        return ret_value;
    }
    else if (scause == 0x8000000000000001UL){
    800024c4:	fff00793          	li	a5,-1
    800024c8:	03f79793          	slli	a5,a5,0x3f
    800024cc:	00178793          	addi	a5,a5,1
    800024d0:	32f90e63          	beq	s2,a5,8000280c <handleSupervisorTrap+0x3b8>
                Riscv::w_sstatus(sstatus);
                Riscv::w_sepc(sepc);
            }

    }
    else if (scause == 0x8000000000000009UL) {
    800024d4:	fff00793          	li	a5,-1
    800024d8:	03f79793          	slli	a5,a5,0x3f
    800024dc:	00978793          	addi	a5,a5,9
    800024e0:	3ef90e63          	beq	s2,a5,800028dc <handleSupervisorTrap+0x488>
        Riscv::w_sepc(sepc);
        Riscv::w_sstatus(sstatuc);
    }
    else
    {
        diagnose();
    800024e4:	00000097          	auipc	ra,0x0
    800024e8:	e14080e7          	jalr	-492(ra) # 800022f8 <_Z8diagnosev>
        halt();
    800024ec:	fffff097          	auipc	ra,0xfffff
    800024f0:	dd8080e7          	jalr	-552(ra) # 800012c4 <halt>
    }
    return ret_value;
    800024f4:	00000513          	li	a0,0
    800024f8:	09813083          	ld	ra,152(sp)
    800024fc:	09013403          	ld	s0,144(sp)
    80002500:	08813483          	ld	s1,136(sp)
    80002504:	08013903          	ld	s2,128(sp)
    80002508:	07813983          	ld	s3,120(sp)
    8000250c:	07013a03          	ld	s4,112(sp)
    80002510:	06813a83          	ld	s5,104(sp)
    80002514:	06013b03          	ld	s6,96(sp)
    80002518:	05813b83          	ld	s7,88(sp)
    8000251c:	0a010113          	addi	sp,sp,160
    80002520:	00008067          	ret
        printString1("\nException: Illegal instruction!");
    80002524:	00007517          	auipc	a0,0x7
    80002528:	b3450513          	addi	a0,a0,-1228 # 80009058 <CONSOLE_STATUS+0x48>
    8000252c:	00001097          	auipc	ra,0x1
    80002530:	f68080e7          	jalr	-152(ra) # 80003494 <_Z12printString1PKc>
        if(counter==0){
    80002534:	00009497          	auipc	s1,0x9
    80002538:	6244a483          	lw	s1,1572(s1) # 8000bb58 <_ZL7counter>
    8000253c:	00048863          	beqz	s1,8000254c <handleSupervisorTrap+0xf8>
        else halt();
    80002540:	fffff097          	auipc	ra,0xfffff
    80002544:	d84080e7          	jalr	-636(ra) # 800012c4 <halt>
    80002548:	f61ff06f          	j	800024a8 <handleSupervisorTrap+0x54>
            diagnose();
    8000254c:	00000097          	auipc	ra,0x0
    80002550:	dac080e7          	jalr	-596(ra) # 800022f8 <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    80002554:	05f5e7b7          	lui	a5,0x5f5e
    80002558:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    8000255c:	0097c663          	blt	a5,s1,80002568 <handleSupervisorTrap+0x114>
    80002560:	0014849b          	addiw	s1,s1,1
    80002564:	ff1ff06f          	j	80002554 <handleSupervisorTrap+0x100>
            counter++;
    80002568:	00009717          	auipc	a4,0x9
    8000256c:	5f070713          	addi	a4,a4,1520 # 8000bb58 <_ZL7counter>
    80002570:	00072783          	lw	a5,0(a4)
    80002574:	0017879b          	addiw	a5,a5,1
    80002578:	00f72023          	sw	a5,0(a4)
            return 0;
    8000257c:	00000513          	li	a0,0
    80002580:	f79ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
        printString1("\nException: Illegal read address!");
    80002584:	00007517          	auipc	a0,0x7
    80002588:	afc50513          	addi	a0,a0,-1284 # 80009080 <CONSOLE_STATUS+0x70>
    8000258c:	00001097          	auipc	ra,0x1
    80002590:	f08080e7          	jalr	-248(ra) # 80003494 <_Z12printString1PKc>
        if(counter==0){
    80002594:	00009497          	auipc	s1,0x9
    80002598:	5c44a483          	lw	s1,1476(s1) # 8000bb58 <_ZL7counter>
    8000259c:	00048863          	beqz	s1,800025ac <handleSupervisorTrap+0x158>
        else halt();
    800025a0:	fffff097          	auipc	ra,0xfffff
    800025a4:	d24080e7          	jalr	-732(ra) # 800012c4 <halt>
    800025a8:	f09ff06f          	j	800024b0 <handleSupervisorTrap+0x5c>
            diagnose();
    800025ac:	00000097          	auipc	ra,0x0
    800025b0:	d4c080e7          	jalr	-692(ra) # 800022f8 <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    800025b4:	05f5e7b7          	lui	a5,0x5f5e
    800025b8:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    800025bc:	0097c663          	blt	a5,s1,800025c8 <handleSupervisorTrap+0x174>
    800025c0:	0014849b          	addiw	s1,s1,1
    800025c4:	ff1ff06f          	j	800025b4 <handleSupervisorTrap+0x160>
            counter++;
    800025c8:	00009717          	auipc	a4,0x9
    800025cc:	59070713          	addi	a4,a4,1424 # 8000bb58 <_ZL7counter>
    800025d0:	00072783          	lw	a5,0(a4)
    800025d4:	0017879b          	addiw	a5,a5,1
    800025d8:	00f72023          	sw	a5,0(a4)
            return 0;
    800025dc:	00000513          	li	a0,0
    800025e0:	f19ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
        printString1("\nException: Illegal write address!");
    800025e4:	00007517          	auipc	a0,0x7
    800025e8:	ac450513          	addi	a0,a0,-1340 # 800090a8 <CONSOLE_STATUS+0x98>
    800025ec:	00001097          	auipc	ra,0x1
    800025f0:	ea8080e7          	jalr	-344(ra) # 80003494 <_Z12printString1PKc>
        if(counter==0){
    800025f4:	00009497          	auipc	s1,0x9
    800025f8:	5644a483          	lw	s1,1380(s1) # 8000bb58 <_ZL7counter>
    800025fc:	00048863          	beqz	s1,8000260c <handleSupervisorTrap+0x1b8>
        else halt();
    80002600:	fffff097          	auipc	ra,0xfffff
    80002604:	cc4080e7          	jalr	-828(ra) # 800012c4 <halt>
    80002608:	eb1ff06f          	j	800024b8 <handleSupervisorTrap+0x64>
            diagnose();
    8000260c:	00000097          	auipc	ra,0x0
    80002610:	cec080e7          	jalr	-788(ra) # 800022f8 <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    80002614:	05f5e7b7          	lui	a5,0x5f5e
    80002618:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    8000261c:	0097c663          	blt	a5,s1,80002628 <handleSupervisorTrap+0x1d4>
    80002620:	0014849b          	addiw	s1,s1,1
    80002624:	ff1ff06f          	j	80002614 <handleSupervisorTrap+0x1c0>
            counter++;
    80002628:	00009717          	auipc	a4,0x9
    8000262c:	53070713          	addi	a4,a4,1328 # 8000bb58 <_ZL7counter>
    80002630:	00072783          	lw	a5,0(a4)
    80002634:	0017879b          	addiw	a5,a5,1
    80002638:	00f72023          	sw	a5,0(a4)
            return 0;
    8000263c:	00000513          	li	a0,0
    80002640:	eb9ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002644:	141027f3          	csrr	a5,sepc
    80002648:	f8f43423          	sd	a5,-120(s0)
    return sepc;
    8000264c:	f8843783          	ld	a5,-120(s0)
        uint64 volatile sepc = Riscv::r_sepc() + 4;
    80002650:	00478793          	addi	a5,a5,4
    80002654:	f6f43423          	sd	a5,-152(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002658:	100027f3          	csrr	a5,sstatus
    8000265c:	f8f43023          	sd	a5,-128(s0)
    return sstatus;
    80002660:	f8043783          	ld	a5,-128(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
    80002664:	f6f43823          	sd	a5,-144(s0)
        if (s_id == MEM_ALLOC) {
    80002668:	00100793          	li	a5,1
    8000266c:	06f98a63          	beq	s3,a5,800026e0 <handleSupervisorTrap+0x28c>
        } else if (s_id == MEM_FREE) {
    80002670:	00200793          	li	a5,2
    80002674:	08f98a63          	beq	s3,a5,80002708 <handleSupervisorTrap+0x2b4>
        } else if (s_id == THREAD_CREATE) {
    80002678:	01100793          	li	a5,17
    8000267c:	0af98263          	beq	s3,a5,80002720 <handleSupervisorTrap+0x2cc>
        } else if (s_id == THREAD_EXIT)
    80002680:	01200793          	li	a5,18
    80002684:	0af98c63          	beq	s3,a5,8000273c <handleSupervisorTrap+0x2e8>
        else if (s_id == THREAD_DISPATCH) {
    80002688:	01300793          	li	a5,19
    8000268c:	0af98e63          	beq	s3,a5,80002748 <handleSupervisorTrap+0x2f4>
        } else if (s_id == SEM_OPEN) {
    80002690:	02100793          	li	a5,33
    80002694:	0cf98263          	beq	s3,a5,80002758 <handleSupervisorTrap+0x304>
        } else if (s_id == SEM_CLOSE) {
    80002698:	02200793          	li	a5,34
    8000269c:	0cf98863          	beq	s3,a5,8000276c <handleSupervisorTrap+0x318>
        } else if (s_id == SEM_WAIT) {
    800026a0:	02300793          	li	a5,35
    800026a4:	0ef98663          	beq	s3,a5,80002790 <handleSupervisorTrap+0x33c>
        } else if (s_id == SEM_SIGNAL) {
    800026a8:	02400793          	li	a5,36
    800026ac:	0ef98a63          	beq	s3,a5,800027a0 <handleSupervisorTrap+0x34c>
        } else if (s_id == SW_USR) {
    800026b0:	10000793          	li	a5,256
    800026b4:	0ef98e63          	beq	s3,a5,800027b0 <handleSupervisorTrap+0x35c>
        } else if (s_id == PUTC) {
    800026b8:	04200793          	li	a5,66
    800026bc:	10f98263          	beq	s3,a5,800027c0 <handleSupervisorTrap+0x36c>
        } else if (s_id == GETC) {
    800026c0:	04100793          	li	a5,65
    800026c4:	10f98863          	beq	s3,a5,800027d4 <handleSupervisorTrap+0x380>
        } else if (s_id == TIME_SLEEP) {
    800026c8:	03100793          	li	a5,49
    800026cc:	10f98a63          	beq	s3,a5,800027e0 <handleSupervisorTrap+0x38c>
        } else if (s_id == SEM_TIMEDWAIT) {
    800026d0:	02500793          	li	a5,37
    800026d4:	12f98263          	beq	s3,a5,800027f8 <handleSupervisorTrap+0x3a4>
    uint64 ret_value = 0;
    800026d8:	00000513          	li	a0,0
    800026dc:	0180006f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) MemoryAllocator::getInstance().mem_alloc((size_t) a1);
    800026e0:	00001097          	auipc	ra,0x1
    800026e4:	c08080e7          	jalr	-1016(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    800026e8:	000a0593          	mv	a1,s4
    800026ec:	00001097          	auipc	ra,0x1
    800026f0:	c58080e7          	jalr	-936(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
        Riscv::w_sstatus(sstatus);
    800026f4:	f7043783          	ld	a5,-144(s0)
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    800026f8:	10079073          	csrw	sstatus,a5
        Riscv::w_sepc(sepc);
    800026fc:	f6843783          	ld	a5,-152(s0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002700:	14179073          	csrw	sepc,a5
        return ret_value;
    80002704:	df5ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
            ret_value = (uint64) MemoryAllocator::getInstance().mem_free(a1);
    80002708:	00001097          	auipc	ra,0x1
    8000270c:	be0080e7          	jalr	-1056(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002710:	000a0593          	mv	a1,s4
    80002714:	00001097          	auipc	ra,0x1
    80002718:	ce8080e7          	jalr	-792(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
    8000271c:	fd9ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) _thread::create_thread((_thread **) a1, (_thread::Task) a2, a3, (uint64 *) a4);
    80002720:	000b8693          	mv	a3,s7
    80002724:	000b0613          	mv	a2,s6
    80002728:	000a8593          	mv	a1,s5
    8000272c:	000a0513          	mv	a0,s4
    80002730:	fffff097          	auipc	ra,0xfffff
    80002734:	13c080e7          	jalr	316(ra) # 8000186c <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm>
    80002738:	fbdff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) _thread::exit_thread();
    8000273c:	fffff097          	auipc	ra,0xfffff
    80002740:	1f0080e7          	jalr	496(ra) # 8000192c <_ZN7_thread11exit_threadEv>
    80002744:	fb1ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            _thread::dispatch();
    80002748:	fffff097          	auipc	ra,0xfffff
    8000274c:	068080e7          	jalr	104(ra) # 800017b0 <_ZN7_thread8dispatchEv>
    uint64 ret_value = 0;
    80002750:	00000513          	li	a0,0
    80002754:	fa1ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) _sem::open_sem((_sem **) a1, (unsigned int) ((uint64) a2));
    80002758:	000a859b          	sext.w	a1,s5
    8000275c:	000a0513          	mv	a0,s4
    80002760:	00000097          	auipc	ra,0x0
    80002764:	20c080e7          	jalr	524(ra) # 8000296c <_ZN4_sem8open_semEPPS_j>
    80002768:	f8dff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ((sem_t) a1)->close_sem();
    8000276c:	000a0513          	mv	a0,s4
    80002770:	00000097          	auipc	ra,0x0
    80002774:	294080e7          	jalr	660(ra) # 80002a04 <_ZN4_sem9close_semEv>
            ret_value = MemoryAllocator::getInstance().mem_free((sem_t) a1);
    80002778:	00001097          	auipc	ra,0x1
    8000277c:	b70080e7          	jalr	-1168(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002780:	000a0593          	mv	a1,s4
    80002784:	00001097          	auipc	ra,0x1
    80002788:	c78080e7          	jalr	-904(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
    8000278c:	f69ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) ((sem_t) a1)->wait_sem();
    80002790:	000a0513          	mv	a0,s4
    80002794:	00000097          	auipc	ra,0x0
    80002798:	3ec080e7          	jalr	1004(ra) # 80002b80 <_ZN4_sem8wait_semEv>
    8000279c:	f59ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) ((sem_t) a1)->signal_sem();
    800027a0:	000a0513          	mv	a0,s4
    800027a4:	00000097          	auipc	ra,0x0
    800027a8:	338080e7          	jalr	824(ra) # 80002adc <_ZN4_sem10signal_semEv>
    800027ac:	f49ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800027b0:	00200793          	li	a5,2
    800027b4:	1007a073          	csrs	sstatus,a5
    uint64 ret_value = 0;
    800027b8:	00000513          	li	a0,0
}
    800027bc:	f39ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            IO::_putc((uint64) a1);
    800027c0:	0ffa7513          	andi	a0,s4,255
    800027c4:	00001097          	auipc	ra,0x1
    800027c8:	87c080e7          	jalr	-1924(ra) # 80003040 <_ZN2IO5_putcEc>
    uint64 ret_value = 0;
    800027cc:	00000513          	li	a0,0
    800027d0:	f25ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) IO::_getc();
    800027d4:	00000097          	auipc	ra,0x0
    800027d8:	7fc080e7          	jalr	2044(ra) # 80002fd0 <_ZN2IO5_getcEv>
    800027dc:	f19ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) SleepQueue::getInstance().insert((time_t) a1);
    800027e0:	00000097          	auipc	ra,0x0
    800027e4:	900080e7          	jalr	-1792(ra) # 800020e0 <_ZN10SleepQueue11getInstanceEv>
    800027e8:	000a0593          	mv	a1,s4
    800027ec:	00000097          	auipc	ra,0x0
    800027f0:	990080e7          	jalr	-1648(ra) # 8000217c <_ZN10SleepQueue6insertEm>
    800027f4:	f01ff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            ret_value = (uint64) ((sem_t)a1)->timedwait_sem((time_t)a2);
    800027f8:	000a8593          	mv	a1,s5
    800027fc:	000a0513          	mv	a0,s4
    80002800:	00000097          	auipc	ra,0x0
    80002804:	404080e7          	jalr	1028(ra) # 80002c04 <_ZN4_sem13timedwait_semEm>
    80002808:	eedff06f          	j	800026f4 <handleSupervisorTrap+0x2a0>
            while ((*((char *) CONSOLE_STATUS) & CONSOLE_TX_STATUS_BIT) && !IO::Output.is_empty()) {
    8000280c:	00009797          	auipc	a5,0x9
    80002810:	2847b783          	ld	a5,644(a5) # 8000ba90 <_GLOBAL_OFFSET_TABLE_+0x18>
    80002814:	0007b783          	ld	a5,0(a5)
    80002818:	0007c783          	lbu	a5,0(a5)
    8000281c:	0207f793          	andi	a5,a5,32
    80002820:	02078c63          	beqz	a5,80002858 <handleSupervisorTrap+0x404>
    80002824:	00009797          	auipc	a5,0x9
    80002828:	2647b783          	ld	a5,612(a5) # 8000ba88 <_GLOBAL_OFFSET_TABLE_+0x10>
    8000282c:	0107a783          	lw	a5,16(a5)
    80002830:	02078463          	beqz	a5,80002858 <handleSupervisorTrap+0x404>
                char c = IO::Output.get();
    80002834:	00009517          	auipc	a0,0x9
    80002838:	25453503          	ld	a0,596(a0) # 8000ba88 <_GLOBAL_OFFSET_TABLE_+0x10>
    8000283c:	00000097          	auipc	ra,0x0
    80002840:	750080e7          	jalr	1872(ra) # 80002f8c <_ZN8IOBuffer3getEv>
                *(volatile char *) CONSOLE_TX_DATA = c;
    80002844:	00009797          	auipc	a5,0x9
    80002848:	2747b783          	ld	a5,628(a5) # 8000bab8 <_GLOBAL_OFFSET_TABLE_+0x40>
    8000284c:	0007b783          	ld	a5,0(a5)
    80002850:	00a78023          	sb	a0,0(a5)
            while ((*((char *) CONSOLE_STATUS) & CONSOLE_TX_STATUS_BIT) && !IO::Output.is_empty()) {
    80002854:	fb9ff06f          	j	8000280c <handleSupervisorTrap+0x3b8>
    __asm__ volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80002858:	00200793          	li	a5,2
    8000285c:	1447b073          	csrc	sip,a5
            SleepQueue::getInstance().update();
    80002860:	00000097          	auipc	ra,0x0
    80002864:	880080e7          	jalr	-1920(ra) # 800020e0 <_ZN10SleepQueue11getInstanceEv>
    80002868:	00000097          	auipc	ra,0x0
    8000286c:	9a4080e7          	jalr	-1628(ra) # 8000220c <_ZN10SleepQueue6updateEv>
            _thread::timeSliceCounter++;
    80002870:	00009717          	auipc	a4,0x9
    80002874:	26873703          	ld	a4,616(a4) # 8000bad8 <_GLOBAL_OFFSET_TABLE_+0x60>
    80002878:	00073783          	ld	a5,0(a4)
    8000287c:	00178793          	addi	a5,a5,1
    80002880:	00f73023          	sd	a5,0(a4)
            if (_thread::timeSliceCounter >= _thread::running->getTimeSlice()) {
    80002884:	00009717          	auipc	a4,0x9
    80002888:	21c73703          	ld	a4,540(a4) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    8000288c:	00073703          	ld	a4,0(a4)
    uint64 getTimeSlice() const {return timeSlice;}
    80002890:	00073703          	ld	a4,0(a4)
    80002894:	00e7f663          	bgeu	a5,a4,800028a0 <handleSupervisorTrap+0x44c>
    return ret_value;
    80002898:	00000513          	li	a0,0
    8000289c:	c5dff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    800028a0:	141027f3          	csrr	a5,sepc
    800028a4:	f8f43c23          	sd	a5,-104(s0)
    return sepc;
    800028a8:	f9843483          	ld	s1,-104(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800028ac:	100027f3          	csrr	a5,sstatus
    800028b0:	f8f43823          	sd	a5,-112(s0)
    return sstatus;
    800028b4:	f9043903          	ld	s2,-112(s0)
                _thread::timeSliceCounter = 0;
    800028b8:	00009797          	auipc	a5,0x9
    800028bc:	2207b783          	ld	a5,544(a5) # 8000bad8 <_GLOBAL_OFFSET_TABLE_+0x60>
    800028c0:	0007b023          	sd	zero,0(a5)
                _thread::dispatch();
    800028c4:	fffff097          	auipc	ra,0xfffff
    800028c8:	eec080e7          	jalr	-276(ra) # 800017b0 <_ZN7_thread8dispatchEv>
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    800028cc:	10091073          	csrw	sstatus,s2
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    800028d0:	14149073          	csrw	sepc,s1
    return ret_value;
    800028d4:	00000513          	li	a0,0
}
    800028d8:	c21ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    800028dc:	141027f3          	csrr	a5,sepc
    800028e0:	faf43423          	sd	a5,-88(s0)
    return sepc;
    800028e4:	fa843903          	ld	s2,-88(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800028e8:	100027f3          	csrr	a5,sstatus
    800028ec:	faf43023          	sd	a5,-96(s0)
    return sstatus;
    800028f0:	fa043483          	ld	s1,-96(s0)
        if (plic_claim() == CONSOLE_IRQ) {
    800028f4:	00005097          	auipc	ra,0x5
    800028f8:	bf0080e7          	jalr	-1040(ra) # 800074e4 <plic_claim>
    800028fc:	00a00793          	li	a5,10
    80002900:	00f50a63          	beq	a0,a5,80002914 <handleSupervisorTrap+0x4c0>
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002904:	14191073          	csrw	sepc,s2
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002908:	10049073          	csrw	sstatus,s1
    return ret_value;
    8000290c:	00000513          	li	a0,0
}
    80002910:	be9ff06f          	j	800024f8 <handleSupervisorTrap+0xa4>
            if ((*((char *) CONSOLE_STATUS) & CONSOLE_RX_STATUS_BIT)) {
    80002914:	00009797          	auipc	a5,0x9
    80002918:	17c7b783          	ld	a5,380(a5) # 8000ba90 <_GLOBAL_OFFSET_TABLE_+0x18>
    8000291c:	0007b783          	ld	a5,0(a5)
    80002920:	0007c783          	lbu	a5,0(a5)
    80002924:	0017f793          	andi	a5,a5,1
    80002928:	00079a63          	bnez	a5,8000293c <handleSupervisorTrap+0x4e8>
            plic_complete(CONSOLE_IRQ);
    8000292c:	00a00513          	li	a0,10
    80002930:	00005097          	auipc	ra,0x5
    80002934:	bec080e7          	jalr	-1044(ra) # 8000751c <plic_complete>
    80002938:	fcdff06f          	j	80002904 <handleSupervisorTrap+0x4b0>
                volatile char c = *(char *) CONSOLE_RX_DATA;
    8000293c:	00009797          	auipc	a5,0x9
    80002940:	1447b783          	ld	a5,324(a5) # 8000ba80 <_GLOBAL_OFFSET_TABLE_+0x8>
    80002944:	0007b783          	ld	a5,0(a5)
    80002948:	0007c783          	lbu	a5,0(a5)
    8000294c:	f6f403a3          	sb	a5,-153(s0)
                IO::Input.put(c);
    80002950:	f6744583          	lbu	a1,-153(s0)
    80002954:	0ff5f593          	andi	a1,a1,255
    80002958:	00009517          	auipc	a0,0x9
    8000295c:	17053503          	ld	a0,368(a0) # 8000bac8 <_GLOBAL_OFFSET_TABLE_+0x50>
    80002960:	00000097          	auipc	ra,0x0
    80002964:	6a0080e7          	jalr	1696(ra) # 80003000 <_ZN8IOBuffer3putEc>
    80002968:	fc5ff06f          	j	8000292c <handleSupervisorTrap+0x4d8>

000000008000296c <_ZN4_sem8open_semEPPS_j>:
// Created by os on 5/16/24.
//
extern "C" void halt();
#include "../h/_sem.hpp"

int _sem::open_sem(sem_t* handle, uint32 init) {
    8000296c:	fe010113          	addi	sp,sp,-32
    80002970:	00113c23          	sd	ra,24(sp)
    80002974:	00813823          	sd	s0,16(sp)
    80002978:	00913423          	sd	s1,8(sp)
    8000297c:	01213023          	sd	s2,0(sp)
    80002980:	02010413          	addi	s0,sp,32
    80002984:	00050493          	mv	s1,a0
    80002988:	00058913          	mv	s2,a1
    int signal_sem();
    int timedwait_sem(time_t);
    int trywait_sem();
    void *operator new(size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    8000298c:	00001097          	auipc	ra,0x1
    80002990:	95c080e7          	jalr	-1700(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002994:	01800593          	li	a1,24
    80002998:	00001097          	auipc	ra,0x1
    8000299c:	9ac080e7          	jalr	-1620(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
    }
protected:
    void block();
    void unblock();
private:
    _sem(uint32 val = 1) : val(val){}
    800029a0:	01252023          	sw	s2,0(a0)
    };

    Node* head = nullptr;
    Node* tail = nullptr;

    Dequeue() = default;
    800029a4:	00053423          	sd	zero,8(a0)
    800029a8:	00053823          	sd	zero,16(a0)
    auto sem_cr = new _sem(init);
    if (handle != nullptr) *handle = sem_cr;
    800029ac:	02048263          	beqz	s1,800029d0 <_ZN4_sem8open_semEPPS_j+0x64>
    800029b0:	00a4b023          	sd	a0,0(s1)
    else return -1;
    return 0;
    800029b4:	00000513          	li	a0,0
}
    800029b8:	01813083          	ld	ra,24(sp)
    800029bc:	01013403          	ld	s0,16(sp)
    800029c0:	00813483          	ld	s1,8(sp)
    800029c4:	00013903          	ld	s2,0(sp)
    800029c8:	02010113          	addi	sp,sp,32
    800029cc:	00008067          	ret
    else return -1;
    800029d0:	fff00513          	li	a0,-1
    800029d4:	fe5ff06f          	j	800029b8 <_ZN4_sem8open_semEPPS_j+0x4c>

00000000800029d8 <_ZN4_sem11trywait_semEv>:
        return -1;
    }
    return 0;
}

int _sem::trywait_sem() {
    800029d8:	ff010113          	addi	sp,sp,-16
    800029dc:	00813423          	sd	s0,8(sp)
    800029e0:	01010413          	addi	s0,sp,16
    if(val == 0) return 0;
    800029e4:	00052783          	lw	a5,0(a0)
    800029e8:	00079a63          	bnez	a5,800029fc <_ZN4_sem11trywait_semEv+0x24>
    800029ec:	00000513          	li	a0,0
    else if(val > 0) return 1;
    return -1;
}
    800029f0:	00813403          	ld	s0,8(sp)
    800029f4:	01010113          	addi	sp,sp,16
    800029f8:	00008067          	ret
    else if(val > 0) return 1;
    800029fc:	00100513          	li	a0,1
    80002a00:	ff1ff06f          	j	800029f0 <_ZN4_sem11trywait_semEv+0x18>

0000000080002a04 <_ZN4_sem9close_semEv>:
int _sem::close_sem() {
    80002a04:	fe010113          	addi	sp,sp,-32
    80002a08:	00113c23          	sd	ra,24(sp)
    80002a0c:	00813823          	sd	s0,16(sp)
    80002a10:	00913423          	sd	s1,8(sp)
    80002a14:	01213023          	sd	s2,0(sp)
    80002a18:	02010413          	addi	s0,sp,32
    80002a1c:	00050913          	mv	s2,a0
    while (blocked.front() != nullptr)
    80002a20:	00890493          	addi	s1,s2,8
    80002a24:	00048513          	mv	a0,s1
    80002a28:	00000097          	auipc	ra,0x0
    80002a2c:	280080e7          	jalr	640(ra) # 80002ca8 <_ZNK7DequeueI7_threadE5frontEv>
    80002a30:	02050c63          	beqz	a0,80002a68 <_ZN4_sem9close_semEv+0x64>
        _thread* t = blocked.pop_front();
    80002a34:	00048513          	mv	a0,s1
    80002a38:	00000097          	auipc	ra,0x0
    80002a3c:	294080e7          	jalr	660(ra) # 80002ccc <_ZN7DequeueI7_threadE9pop_frontEv>
    80002a40:	00050493          	mv	s1,a0
        this->state = ThreadState::READY;
    80002a44:	00100793          	li	a5,1
    80002a48:	00f52423          	sw	a5,8(a0)
        t->wait_returns_error = true;
    80002a4c:	04f50423          	sb	a5,72(a0)
        Scheduler::getInstance().put(t);
    80002a50:	00000097          	auipc	ra,0x0
    80002a54:	398080e7          	jalr	920(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    80002a58:	00048513          	mv	a0,s1
    80002a5c:	00000097          	auipc	ra,0x0
    80002a60:	428080e7          	jalr	1064(ra) # 80002e84 <_ZN9Scheduler3putEP7_thread>
    while (blocked.front() != nullptr)
    80002a64:	fbdff06f          	j	80002a20 <_ZN4_sem9close_semEv+0x1c>
}
    80002a68:	00000513          	li	a0,0
    80002a6c:	01813083          	ld	ra,24(sp)
    80002a70:	01013403          	ld	s0,16(sp)
    80002a74:	00813483          	ld	s1,8(sp)
    80002a78:	00013903          	ld	s2,0(sp)
    80002a7c:	02010113          	addi	sp,sp,32
    80002a80:	00008067          	ret

0000000080002a84 <_ZN4_sem7unblockEv>:
void _sem::unblock() {
    80002a84:	fe010113          	addi	sp,sp,-32
    80002a88:	00113c23          	sd	ra,24(sp)
    80002a8c:	00813823          	sd	s0,16(sp)
    80002a90:	00913423          	sd	s1,8(sp)
    80002a94:	02010413          	addi	s0,sp,32
    _thread* t = blocked.pop_front();
    80002a98:	00850513          	addi	a0,a0,8
    80002a9c:	00000097          	auipc	ra,0x0
    80002aa0:	230080e7          	jalr	560(ra) # 80002ccc <_ZN7DequeueI7_threadE9pop_frontEv>
    if(t!=nullptr){
    80002aa4:	02050263          	beqz	a0,80002ac8 <_ZN4_sem7unblockEv+0x44>
    80002aa8:	00050493          	mv	s1,a0
    80002aac:	00100793          	li	a5,1
    80002ab0:	00f52423          	sw	a5,8(a0)
        Scheduler::getInstance().put(t);
    80002ab4:	00000097          	auipc	ra,0x0
    80002ab8:	334080e7          	jalr	820(ra) # 80002de8 <_ZN9Scheduler11getInstanceEv>
    80002abc:	00048513          	mv	a0,s1
    80002ac0:	00000097          	auipc	ra,0x0
    80002ac4:	3c4080e7          	jalr	964(ra) # 80002e84 <_ZN9Scheduler3putEP7_thread>
}
    80002ac8:	01813083          	ld	ra,24(sp)
    80002acc:	01013403          	ld	s0,16(sp)
    80002ad0:	00813483          	ld	s1,8(sp)
    80002ad4:	02010113          	addi	sp,sp,32
    80002ad8:	00008067          	ret

0000000080002adc <_ZN4_sem10signal_semEv>:
int _sem::signal_sem() {
    80002adc:	fe010113          	addi	sp,sp,-32
    80002ae0:	00113c23          	sd	ra,24(sp)
    80002ae4:	00813823          	sd	s0,16(sp)
    80002ae8:	00913423          	sd	s1,8(sp)
    80002aec:	02010413          	addi	s0,sp,32
    80002af0:	00050493          	mv	s1,a0
    if (blocked.front() != nullptr) unblock();
    80002af4:	00850513          	addi	a0,a0,8
    80002af8:	00000097          	auipc	ra,0x0
    80002afc:	1b0080e7          	jalr	432(ra) # 80002ca8 <_ZNK7DequeueI7_threadE5frontEv>
    80002b00:	02050463          	beqz	a0,80002b28 <_ZN4_sem10signal_semEv+0x4c>
    80002b04:	00048513          	mv	a0,s1
    80002b08:	00000097          	auipc	ra,0x0
    80002b0c:	f7c080e7          	jalr	-132(ra) # 80002a84 <_ZN4_sem7unblockEv>
}
    80002b10:	00000513          	li	a0,0
    80002b14:	01813083          	ld	ra,24(sp)
    80002b18:	01013403          	ld	s0,16(sp)
    80002b1c:	00813483          	ld	s1,8(sp)
    80002b20:	02010113          	addi	sp,sp,32
    80002b24:	00008067          	ret
    else ++val;
    80002b28:	0004a783          	lw	a5,0(s1)
    80002b2c:	0017879b          	addiw	a5,a5,1
    80002b30:	00f4a023          	sw	a5,0(s1)
    80002b34:	fddff06f          	j	80002b10 <_ZN4_sem10signal_semEv+0x34>

0000000080002b38 <_ZN4_sem5blockEv>:
void _sem::block() {
    80002b38:	ff010113          	addi	sp,sp,-16
    80002b3c:	00113423          	sd	ra,8(sp)
    80002b40:	00813023          	sd	s0,0(sp)
    80002b44:	01010413          	addi	s0,sp,16
    _thread::running->block();
    80002b48:	00009797          	auipc	a5,0x9
    80002b4c:	f587b783          	ld	a5,-168(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002b50:	0007b583          	ld	a1,0(a5)
        this->state = ThreadState::BLOCKED;
    80002b54:	00400793          	li	a5,4
    80002b58:	00f5a423          	sw	a5,8(a1)
    blocked.push_back(_thread::running);
    80002b5c:	00850513          	addi	a0,a0,8
    80002b60:	00000097          	auipc	ra,0x0
    80002b64:	1dc080e7          	jalr	476(ra) # 80002d3c <_ZN7DequeueI7_threadE9push_backEPS0_>
    _thread::dispatch();
    80002b68:	fffff097          	auipc	ra,0xfffff
    80002b6c:	c48080e7          	jalr	-952(ra) # 800017b0 <_ZN7_thread8dispatchEv>
}
    80002b70:	00813083          	ld	ra,8(sp)
    80002b74:	00013403          	ld	s0,0(sp)
    80002b78:	01010113          	addi	sp,sp,16
    80002b7c:	00008067          	ret

0000000080002b80 <_ZN4_sem8wait_semEv>:
    if (val == 0) block();
    80002b80:	00052783          	lw	a5,0(a0)
    80002b84:	02078463          	beqz	a5,80002bac <_ZN4_sem8wait_semEv+0x2c>
    else --val;
    80002b88:	fff7879b          	addiw	a5,a5,-1
    80002b8c:	00f52023          	sw	a5,0(a0)
    if(_thread::running->wait_returns_error) {
    80002b90:	00009797          	auipc	a5,0x9
    80002b94:	f107b783          	ld	a5,-240(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002b98:	0007b783          	ld	a5,0(a5)
    80002b9c:	0487c703          	lbu	a4,72(a5)
    80002ba0:	04071c63          	bnez	a4,80002bf8 <_ZN4_sem8wait_semEv+0x78>
    return 0;
    80002ba4:	00000513          	li	a0,0
}
    80002ba8:	00008067          	ret
int _sem::wait_sem() {
    80002bac:	ff010113          	addi	sp,sp,-16
    80002bb0:	00113423          	sd	ra,8(sp)
    80002bb4:	00813023          	sd	s0,0(sp)
    80002bb8:	01010413          	addi	s0,sp,16
    if (val == 0) block();
    80002bbc:	00000097          	auipc	ra,0x0
    80002bc0:	f7c080e7          	jalr	-132(ra) # 80002b38 <_ZN4_sem5blockEv>
    if(_thread::running->wait_returns_error) {
    80002bc4:	00009797          	auipc	a5,0x9
    80002bc8:	edc7b783          	ld	a5,-292(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002bcc:	0007b783          	ld	a5,0(a5)
    80002bd0:	0487c703          	lbu	a4,72(a5)
    80002bd4:	00071c63          	bnez	a4,80002bec <_ZN4_sem8wait_semEv+0x6c>
    return 0;
    80002bd8:	00000513          	li	a0,0
}
    80002bdc:	00813083          	ld	ra,8(sp)
    80002be0:	00013403          	ld	s0,0(sp)
    80002be4:	01010113          	addi	sp,sp,16
    80002be8:	00008067          	ret
        _thread::running->wait_returns_error = false;
    80002bec:	04078423          	sb	zero,72(a5)
        return -1;
    80002bf0:	fff00513          	li	a0,-1
    80002bf4:	fe9ff06f          	j	80002bdc <_ZN4_sem8wait_semEv+0x5c>
        _thread::running->wait_returns_error = false;
    80002bf8:	04078423          	sb	zero,72(a5)
        return -1;
    80002bfc:	fff00513          	li	a0,-1
    80002c00:	00008067          	ret

0000000080002c04 <_ZN4_sem13timedwait_semEm>:
int _sem::timedwait_sem(time_t time) {
    80002c04:	fe010113          	addi	sp,sp,-32
    80002c08:	00113c23          	sd	ra,24(sp)
    80002c0c:	00813823          	sd	s0,16(sp)
    80002c10:	00913423          	sd	s1,8(sp)
    80002c14:	01213023          	sd	s2,0(sp)
    80002c18:	02010413          	addi	s0,sp,32
    80002c1c:	00050493          	mv	s1,a0
    if(val>0) {
    80002c20:	00052783          	lw	a5,0(a0)
    80002c24:	02078463          	beqz	a5,80002c4c <_ZN4_sem13timedwait_semEm+0x48>
        val--;
    80002c28:	fff7879b          	addiw	a5,a5,-1
    80002c2c:	00f52023          	sw	a5,0(a0)
        return 0;
    80002c30:	00000513          	li	a0,0
}
    80002c34:	01813083          	ld	ra,24(sp)
    80002c38:	01013403          	ld	s0,16(sp)
    80002c3c:	00813483          	ld	s1,8(sp)
    80002c40:	00013903          	ld	s2,0(sp)
    80002c44:	02010113          	addi	sp,sp,32
    80002c48:	00008067          	ret
    80002c4c:	00058913          	mv	s2,a1
    block();
    80002c50:	00000097          	auipc	ra,0x0
    80002c54:	ee8080e7          	jalr	-280(ra) # 80002b38 <_ZN4_sem5blockEv>
    time_sleep(time);
    80002c58:	00090513          	mv	a0,s2
    80002c5c:	fffff097          	auipc	ra,0xfffff
    80002c60:	9b8080e7          	jalr	-1608(ra) # 80001614 <time_sleep>
    if(blocked.contains(_thread::running)) return -2;
    80002c64:	00009797          	auipc	a5,0x9
    80002c68:	e3c7b783          	ld	a5,-452(a5) # 8000baa0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002c6c:	0007b903          	ld	s2,0(a5)
    80002c70:	00090593          	mv	a1,s2
    80002c74:	00848513          	addi	a0,s1,8
    80002c78:	00000097          	auipc	ra,0x0
    80002c7c:	134080e7          	jalr	308(ra) # 80002dac <_ZNK7DequeueI7_threadE8containsEPS0_>
    80002c80:	02051063          	bnez	a0,80002ca0 <_ZN4_sem13timedwait_semEm+0x9c>
    if(_thread::running->wait_returns_error) {
    80002c84:	04894783          	lbu	a5,72(s2)
    80002c88:	00079663          	bnez	a5,80002c94 <_ZN4_sem13timedwait_semEm+0x90>
    return 0;
    80002c8c:	00000513          	li	a0,0
    80002c90:	fa5ff06f          	j	80002c34 <_ZN4_sem13timedwait_semEm+0x30>
        _thread::running->wait_returns_error = false;
    80002c94:	04090423          	sb	zero,72(s2)
        return -1;
    80002c98:	fff00513          	li	a0,-1
    80002c9c:	f99ff06f          	j	80002c34 <_ZN4_sem13timedwait_semEm+0x30>
    if(blocked.contains(_thread::running)) return -2;
    80002ca0:	ffe00513          	li	a0,-2
    80002ca4:	f91ff06f          	j	80002c34 <_ZN4_sem13timedwait_semEm+0x30>

0000000080002ca8 <_ZNK7DequeueI7_threadE5frontEv>:
    delete node;
    return data;
}

template<typename T>
T* Dequeue<T>::front() const
    80002ca8:	ff010113          	addi	sp,sp,-16
    80002cac:	00813423          	sd	s0,8(sp)
    80002cb0:	01010413          	addi	s0,sp,16
{
    if (this->head == nullptr)
    80002cb4:	00053503          	ld	a0,0(a0)
    80002cb8:	00050463          	beqz	a0,80002cc0 <_ZNK7DequeueI7_threadE5frontEv+0x18>
        return nullptr;
    else
        return this->head->data;
    80002cbc:	00853503          	ld	a0,8(a0)
}
    80002cc0:	00813403          	ld	s0,8(sp)
    80002cc4:	01010113          	addi	sp,sp,16
    80002cc8:	00008067          	ret

0000000080002ccc <_ZN7DequeueI7_threadE9pop_frontEv>:
T* Dequeue<T>::pop_front()
    80002ccc:	fe010113          	addi	sp,sp,-32
    80002cd0:	00113c23          	sd	ra,24(sp)
    80002cd4:	00813823          	sd	s0,16(sp)
    80002cd8:	00913423          	sd	s1,8(sp)
    80002cdc:	01213023          	sd	s2,0(sp)
    80002ce0:	02010413          	addi	s0,sp,32
    if (this->head == nullptr)
    80002ce4:	00053483          	ld	s1,0(a0)
    80002ce8:	04048663          	beqz	s1,80002d34 <_ZN7DequeueI7_threadE9pop_frontEv+0x68>
    this->head = this->head->next;
    80002cec:	0004b783          	ld	a5,0(s1)
    80002cf0:	00f53023          	sd	a5,0(a0)
    if (this->head == nullptr)
    80002cf4:	02078c63          	beqz	a5,80002d2c <_ZN7DequeueI7_threadE9pop_frontEv+0x60>
    T* data = node->data;
    80002cf8:	0084b903          	ld	s2,8(s1)
            MemoryAllocator::getInstance().mem_free(p);
    80002cfc:	00000097          	auipc	ra,0x0
    80002d00:	5ec080e7          	jalr	1516(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002d04:	00048593          	mv	a1,s1
    80002d08:	00000097          	auipc	ra,0x0
    80002d0c:	6f4080e7          	jalr	1780(ra) # 800033fc <_ZN15MemoryAllocator8mem_freeEPv>
}
    80002d10:	00090513          	mv	a0,s2
    80002d14:	01813083          	ld	ra,24(sp)
    80002d18:	01013403          	ld	s0,16(sp)
    80002d1c:	00813483          	ld	s1,8(sp)
    80002d20:	00013903          	ld	s2,0(sp)
    80002d24:	02010113          	addi	sp,sp,32
    80002d28:	00008067          	ret
        this->tail = nullptr;
    80002d2c:	00053423          	sd	zero,8(a0)
    80002d30:	fc9ff06f          	j	80002cf8 <_ZN7DequeueI7_threadE9pop_frontEv+0x2c>
        return nullptr;
    80002d34:	00048913          	mv	s2,s1
    80002d38:	fd9ff06f          	j	80002d10 <_ZN7DequeueI7_threadE9pop_frontEv+0x44>

0000000080002d3c <_ZN7DequeueI7_threadE9push_backEPS0_>:
void Dequeue<T>::push_back(T* element)
    80002d3c:	fe010113          	addi	sp,sp,-32
    80002d40:	00113c23          	sd	ra,24(sp)
    80002d44:	00813823          	sd	s0,16(sp)
    80002d48:	00913423          	sd	s1,8(sp)
    80002d4c:	01213023          	sd	s2,0(sp)
    80002d50:	02010413          	addi	s0,sp,32
    80002d54:	00050493          	mv	s1,a0
    80002d58:	00058913          	mv	s2,a1
            return MemoryAllocator::getInstance().mem_alloc(n);
    80002d5c:	00000097          	auipc	ra,0x0
    80002d60:	58c080e7          	jalr	1420(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80002d64:	01000593          	li	a1,16
    80002d68:	00000097          	auipc	ra,0x0
    80002d6c:	5dc080e7          	jalr	1500(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
            this->data = data;
    80002d70:	01253423          	sd	s2,8(a0)
            this->next = next;
    80002d74:	00053023          	sd	zero,0(a0)
    if (this->tail != nullptr)
    80002d78:	0084b783          	ld	a5,8(s1)
    80002d7c:	02078263          	beqz	a5,80002da0 <_ZN7DequeueI7_threadE9push_backEPS0_+0x64>
        this->tail->next = node;
    80002d80:	00a7b023          	sd	a0,0(a5)
        this->tail = node;
    80002d84:	00a4b423          	sd	a0,8(s1)
}
    80002d88:	01813083          	ld	ra,24(sp)
    80002d8c:	01013403          	ld	s0,16(sp)
    80002d90:	00813483          	ld	s1,8(sp)
    80002d94:	00013903          	ld	s2,0(sp)
    80002d98:	02010113          	addi	sp,sp,32
    80002d9c:	00008067          	ret
        this->tail = this->head = node;
    80002da0:	00a4b023          	sd	a0,0(s1)
    80002da4:	00a4b423          	sd	a0,8(s1)
}
    80002da8:	fe1ff06f          	j	80002d88 <_ZN7DequeueI7_threadE9push_backEPS0_+0x4c>

0000000080002dac <_ZNK7DequeueI7_threadE8containsEPS0_>:

template<typename T>
bool Dequeue<T>::contains(T* t) const {
    80002dac:	ff010113          	addi	sp,sp,-16
    80002db0:	00813423          	sd	s0,8(sp)
    80002db4:	01010413          	addi	s0,sp,16
    Node* p = head;
    80002db8:	00053783          	ld	a5,0(a0)
    while(p){
    80002dbc:	00078a63          	beqz	a5,80002dd0 <_ZNK7DequeueI7_threadE8containsEPS0_+0x24>
        if(p->data==t) return true;
    80002dc0:	0087b703          	ld	a4,8(a5)
    80002dc4:	00b70e63          	beq	a4,a1,80002de0 <_ZNK7DequeueI7_threadE8containsEPS0_+0x34>
        p = p->next;
    80002dc8:	0007b783          	ld	a5,0(a5)
    while(p){
    80002dcc:	ff1ff06f          	j	80002dbc <_ZNK7DequeueI7_threadE8containsEPS0_+0x10>
    }
    return false;
    80002dd0:	00000513          	li	a0,0
}
    80002dd4:	00813403          	ld	s0,8(sp)
    80002dd8:	01010113          	addi	sp,sp,16
    80002ddc:	00008067          	ret
        if(p->data==t) return true;
    80002de0:	00100513          	li	a0,1
    80002de4:	ff1ff06f          	j	80002dd4 <_ZNK7DequeueI7_threadE8containsEPS0_+0x28>

0000000080002de8 <_ZN9Scheduler11getInstanceEv>:
{
    readyThreadQueue.push_back(ccb);
    count++;
}

Scheduler &Scheduler::getInstance() {
    80002de8:	ff010113          	addi	sp,sp,-16
    80002dec:	00813423          	sd	s0,8(sp)
    80002df0:	01010413          	addi	s0,sp,16
    static Scheduler s;
    80002df4:	00009797          	auipc	a5,0x9
    80002df8:	d6c7c783          	lbu	a5,-660(a5) # 8000bb60 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002dfc:	00079863          	bnez	a5,80002e0c <_ZN9Scheduler11getInstanceEv+0x24>
    80002e00:	00100793          	li	a5,1
    80002e04:	00009717          	auipc	a4,0x9
    80002e08:	d4f70e23          	sb	a5,-676(a4) # 8000bb60 <_ZGVZN9Scheduler11getInstanceEvE1s>
    return s;
}
    80002e0c:	00009517          	auipc	a0,0x9
    80002e10:	d5c50513          	addi	a0,a0,-676 # 8000bb68 <_ZZN9Scheduler11getInstanceEvE1s>
    80002e14:	00813403          	ld	s0,8(sp)
    80002e18:	01010113          	addi	sp,sp,16
    80002e1c:	00008067          	ret

0000000080002e20 <_ZN9Scheduler13numOfElementsEv>:

bool Scheduler::isEmpty() {
    return readyThreadQueue.front()==nullptr;
}

int Scheduler::numOfElements() {
    80002e20:	ff010113          	addi	sp,sp,-16
    80002e24:	00813423          	sd	s0,8(sp)
    80002e28:	01010413          	addi	s0,sp,16
    return count;
}
    80002e2c:	00009517          	auipc	a0,0x9
    80002e30:	d4052503          	lw	a0,-704(a0) # 8000bb6c <_ZN9Scheduler5countE>
    80002e34:	00813403          	ld	s0,8(sp)
    80002e38:	01010113          	addi	sp,sp,16
    80002e3c:	00008067          	ret

0000000080002e40 <_ZN9Scheduler3getEv>:
{
    80002e40:	ff010113          	addi	sp,sp,-16
    80002e44:	00113423          	sd	ra,8(sp)
    80002e48:	00813023          	sd	s0,0(sp)
    80002e4c:	01010413          	addi	s0,sp,16
    count--;
    80002e50:	00009717          	auipc	a4,0x9
    80002e54:	d1070713          	addi	a4,a4,-752 # 8000bb60 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002e58:	00c72783          	lw	a5,12(a4)
    80002e5c:	fff7879b          	addiw	a5,a5,-1
    80002e60:	00f72623          	sw	a5,12(a4)
    return readyThreadQueue.pop_front();
    80002e64:	00009517          	auipc	a0,0x9
    80002e68:	d0c50513          	addi	a0,a0,-756 # 8000bb70 <_ZN9Scheduler16readyThreadQueueE>
    80002e6c:	00000097          	auipc	ra,0x0
    80002e70:	e60080e7          	jalr	-416(ra) # 80002ccc <_ZN7DequeueI7_threadE9pop_frontEv>
}
    80002e74:	00813083          	ld	ra,8(sp)
    80002e78:	00013403          	ld	s0,0(sp)
    80002e7c:	01010113          	addi	sp,sp,16
    80002e80:	00008067          	ret

0000000080002e84 <_ZN9Scheduler3putEP7_thread>:
{
    80002e84:	fe010113          	addi	sp,sp,-32
    80002e88:	00113c23          	sd	ra,24(sp)
    80002e8c:	00813823          	sd	s0,16(sp)
    80002e90:	00913423          	sd	s1,8(sp)
    80002e94:	02010413          	addi	s0,sp,32
    80002e98:	00050593          	mv	a1,a0
    readyThreadQueue.push_back(ccb);
    80002e9c:	00009497          	auipc	s1,0x9
    80002ea0:	cc448493          	addi	s1,s1,-828 # 8000bb60 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002ea4:	00009517          	auipc	a0,0x9
    80002ea8:	ccc50513          	addi	a0,a0,-820 # 8000bb70 <_ZN9Scheduler16readyThreadQueueE>
    80002eac:	00000097          	auipc	ra,0x0
    80002eb0:	e90080e7          	jalr	-368(ra) # 80002d3c <_ZN7DequeueI7_threadE9push_backEPS0_>
    count++;
    80002eb4:	00c4a783          	lw	a5,12(s1)
    80002eb8:	0017879b          	addiw	a5,a5,1
    80002ebc:	00f4a623          	sw	a5,12(s1)
}
    80002ec0:	01813083          	ld	ra,24(sp)
    80002ec4:	01013403          	ld	s0,16(sp)
    80002ec8:	00813483          	ld	s1,8(sp)
    80002ecc:	02010113          	addi	sp,sp,32
    80002ed0:	00008067          	ret

0000000080002ed4 <_ZN9Scheduler7isEmptyEv>:
bool Scheduler::isEmpty() {
    80002ed4:	ff010113          	addi	sp,sp,-16
    80002ed8:	00113423          	sd	ra,8(sp)
    80002edc:	00813023          	sd	s0,0(sp)
    80002ee0:	01010413          	addi	s0,sp,16
    return readyThreadQueue.front()==nullptr;
    80002ee4:	00009517          	auipc	a0,0x9
    80002ee8:	c8c50513          	addi	a0,a0,-884 # 8000bb70 <_ZN9Scheduler16readyThreadQueueE>
    80002eec:	00000097          	auipc	ra,0x0
    80002ef0:	dbc080e7          	jalr	-580(ra) # 80002ca8 <_ZNK7DequeueI7_threadE5frontEv>
}
    80002ef4:	00153513          	seqz	a0,a0
    80002ef8:	00813083          	ld	ra,8(sp)
    80002efc:	00013403          	ld	s0,0(sp)
    80002f00:	01010113          	addi	sp,sp,16
    80002f04:	00008067          	ret

0000000080002f08 <_ZN8IOBuffer4initEv>:
#include "../h/_console.hpp"

IOBuffer IO::Input{};
IOBuffer IO::Output{};

void IOBuffer::init() {
    80002f08:	fe010113          	addi	sp,sp,-32
    80002f0c:	00113c23          	sd	ra,24(sp)
    80002f10:	00813823          	sd	s0,16(sp)
    80002f14:	00913423          	sd	s1,8(sp)
    80002f18:	02010413          	addi	s0,sp,32
    80002f1c:	00050493          	mv	s1,a0
    this->buffer.init();
    80002f20:	00000097          	auipc	ra,0x0
    80002f24:	1a0080e7          	jalr	416(ra) # 800030c0 <_ZN14CircularBufferIcE4initEv>
    empty->open_sem(&empty,0);
    80002f28:	00000593          	li	a1,0
    80002f2c:	01848513          	addi	a0,s1,24
    80002f30:	00000097          	auipc	ra,0x0
    80002f34:	a3c080e7          	jalr	-1476(ra) # 8000296c <_ZN4_sem8open_semEPPS_j>
}
    80002f38:	01813083          	ld	ra,24(sp)
    80002f3c:	01013403          	ld	s0,16(sp)
    80002f40:	00813483          	ld	s1,8(sp)
    80002f44:	02010113          	addi	sp,sp,32
    80002f48:	00008067          	ret

0000000080002f4c <_ZN2IO4initEv>:
    empty->wait_sem();
    char ret = this->buffer.get();
    return ret;
}

void IO::init() {
    80002f4c:	ff010113          	addi	sp,sp,-16
    80002f50:	00113423          	sd	ra,8(sp)
    80002f54:	00813023          	sd	s0,0(sp)
    80002f58:	01010413          	addi	s0,sp,16
    Input.init();
    80002f5c:	00009517          	auipc	a0,0x9
    80002f60:	c2450513          	addi	a0,a0,-988 # 8000bb80 <_ZN2IO5InputE>
    80002f64:	00000097          	auipc	ra,0x0
    80002f68:	fa4080e7          	jalr	-92(ra) # 80002f08 <_ZN8IOBuffer4initEv>
    Output.init();
    80002f6c:	00009517          	auipc	a0,0x9
    80002f70:	c3450513          	addi	a0,a0,-972 # 8000bba0 <_ZN2IO6OutputE>
    80002f74:	00000097          	auipc	ra,0x0
    80002f78:	f94080e7          	jalr	-108(ra) # 80002f08 <_ZN8IOBuffer4initEv>
}
    80002f7c:	00813083          	ld	ra,8(sp)
    80002f80:	00013403          	ld	s0,0(sp)
    80002f84:	01010113          	addi	sp,sp,16
    80002f88:	00008067          	ret

0000000080002f8c <_ZN8IOBuffer3getEv>:
char IOBuffer::get() {
    80002f8c:	fe010113          	addi	sp,sp,-32
    80002f90:	00113c23          	sd	ra,24(sp)
    80002f94:	00813823          	sd	s0,16(sp)
    80002f98:	00913423          	sd	s1,8(sp)
    80002f9c:	02010413          	addi	s0,sp,32
    80002fa0:	00050493          	mv	s1,a0
    empty->wait_sem();
    80002fa4:	01853503          	ld	a0,24(a0)
    80002fa8:	00000097          	auipc	ra,0x0
    80002fac:	bd8080e7          	jalr	-1064(ra) # 80002b80 <_ZN4_sem8wait_semEv>
    char ret = this->buffer.get();
    80002fb0:	00048513          	mv	a0,s1
    80002fb4:	00000097          	auipc	ra,0x0
    80002fb8:	164080e7          	jalr	356(ra) # 80003118 <_ZN14CircularBufferIcE3getEv>
}
    80002fbc:	01813083          	ld	ra,24(sp)
    80002fc0:	01013403          	ld	s0,16(sp)
    80002fc4:	00813483          	ld	s1,8(sp)
    80002fc8:	02010113          	addi	sp,sp,32
    80002fcc:	00008067          	ret

0000000080002fd0 <_ZN2IO5_getcEv>:

char IO::_getc() {
    80002fd0:	ff010113          	addi	sp,sp,-16
    80002fd4:	00113423          	sd	ra,8(sp)
    80002fd8:	00813023          	sd	s0,0(sp)
    80002fdc:	01010413          	addi	s0,sp,16
    return Input.get();
    80002fe0:	00009517          	auipc	a0,0x9
    80002fe4:	ba050513          	addi	a0,a0,-1120 # 8000bb80 <_ZN2IO5InputE>
    80002fe8:	00000097          	auipc	ra,0x0
    80002fec:	fa4080e7          	jalr	-92(ra) # 80002f8c <_ZN8IOBuffer3getEv>
}
    80002ff0:	00813083          	ld	ra,8(sp)
    80002ff4:	00013403          	ld	s0,0(sp)
    80002ff8:	01010113          	addi	sp,sp,16
    80002ffc:	00008067          	ret

0000000080003000 <_ZN8IOBuffer3putEc>:
void IOBuffer::put(char c) {
    80003000:	fe010113          	addi	sp,sp,-32
    80003004:	00113c23          	sd	ra,24(sp)
    80003008:	00813823          	sd	s0,16(sp)
    8000300c:	00913423          	sd	s1,8(sp)
    80003010:	02010413          	addi	s0,sp,32
    80003014:	00050493          	mv	s1,a0
    this->buffer.put(c);
    80003018:	00000097          	auipc	ra,0x0
    8000301c:	1f4080e7          	jalr	500(ra) # 8000320c <_ZN14CircularBufferIcE3putEc>
    empty->signal_sem();
    80003020:	0184b503          	ld	a0,24(s1)
    80003024:	00000097          	auipc	ra,0x0
    80003028:	ab8080e7          	jalr	-1352(ra) # 80002adc <_ZN4_sem10signal_semEv>
}
    8000302c:	01813083          	ld	ra,24(sp)
    80003030:	01013403          	ld	s0,16(sp)
    80003034:	00813483          	ld	s1,8(sp)
    80003038:	02010113          	addi	sp,sp,32
    8000303c:	00008067          	ret

0000000080003040 <_ZN2IO5_putcEc>:

void IO::_putc(char c) {
    80003040:	fe010113          	addi	sp,sp,-32
    80003044:	00113c23          	sd	ra,24(sp)
    80003048:	00813823          	sd	s0,16(sp)
    8000304c:	00913423          	sd	s1,8(sp)
    80003050:	02010413          	addi	s0,sp,32
    if (c == 127) {
    80003054:	07f00793          	li	a5,127
    80003058:	02f50663          	beq	a0,a5,80003084 <_ZN2IO5_putcEc+0x44>
    8000305c:	00050593          	mv	a1,a0
        Output.put(8);
        Output.put(' ');
        Output.put(8);
    } else {
        Output.put(c);
    80003060:	00009517          	auipc	a0,0x9
    80003064:	b4050513          	addi	a0,a0,-1216 # 8000bba0 <_ZN2IO6OutputE>
    80003068:	00000097          	auipc	ra,0x0
    8000306c:	f98080e7          	jalr	-104(ra) # 80003000 <_ZN8IOBuffer3putEc>
    }
}
    80003070:	01813083          	ld	ra,24(sp)
    80003074:	01013403          	ld	s0,16(sp)
    80003078:	00813483          	ld	s1,8(sp)
    8000307c:	02010113          	addi	sp,sp,32
    80003080:	00008067          	ret
        Output.put(8);
    80003084:	00009497          	auipc	s1,0x9
    80003088:	b1c48493          	addi	s1,s1,-1252 # 8000bba0 <_ZN2IO6OutputE>
    8000308c:	00800593          	li	a1,8
    80003090:	00048513          	mv	a0,s1
    80003094:	00000097          	auipc	ra,0x0
    80003098:	f6c080e7          	jalr	-148(ra) # 80003000 <_ZN8IOBuffer3putEc>
        Output.put(' ');
    8000309c:	02000593          	li	a1,32
    800030a0:	00048513          	mv	a0,s1
    800030a4:	00000097          	auipc	ra,0x0
    800030a8:	f5c080e7          	jalr	-164(ra) # 80003000 <_ZN8IOBuffer3putEc>
        Output.put(8);
    800030ac:	00800593          	li	a1,8
    800030b0:	00048513          	mv	a0,s1
    800030b4:	00000097          	auipc	ra,0x0
    800030b8:	f4c080e7          	jalr	-180(ra) # 80003000 <_ZN8IOBuffer3putEc>
    800030bc:	fb5ff06f          	j	80003070 <_ZN2IO5_putcEc+0x30>

00000000800030c0 <_ZN14CircularBufferIcE4initEv>:
    int size;
    int capacity;
};

template<typename T>
void CircularBuffer<T>::init() {
    800030c0:	fe010113          	addi	sp,sp,-32
    800030c4:	00113c23          	sd	ra,24(sp)
    800030c8:	00813823          	sd	s0,16(sp)
    800030cc:	00913423          	sd	s1,8(sp)
    800030d0:	02010413          	addi	s0,sp,32
    800030d4:	00050493          	mv	s1,a0
    this->head = 0;
    800030d8:	00052423          	sw	zero,8(a0)
    this->tail = 0;
    800030dc:	00052623          	sw	zero,12(a0)
    this->size = 0;
    800030e0:	00052823          	sw	zero,16(a0)
    this->capacity = CAPACITY;
    800030e4:	01000793          	li	a5,16
    800030e8:	00f52a23          	sw	a5,20(a0)
    this->queue = (T *) MemoryAllocator::getInstance().mem_alloc(sizeof(T) * CAPACITY);
    800030ec:	00000097          	auipc	ra,0x0
    800030f0:	1fc080e7          	jalr	508(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    800030f4:	01000593          	li	a1,16
    800030f8:	00000097          	auipc	ra,0x0
    800030fc:	24c080e7          	jalr	588(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
    80003100:	00a4b023          	sd	a0,0(s1)
}
    80003104:	01813083          	ld	ra,24(sp)
    80003108:	01013403          	ld	s0,16(sp)
    8000310c:	00813483          	ld	s1,8(sp)
    80003110:	02010113          	addi	sp,sp,32
    80003114:	00008067          	ret

0000000080003118 <_ZN14CircularBufferIcE3getEv>:
    this->tail = (this->tail + 1) % this->capacity;
    this->size++;
}

template<typename T>
T CircularBuffer<T>::get() {
    80003118:	ff010113          	addi	sp,sp,-16
    8000311c:	00813423          	sd	s0,8(sp)
    80003120:	01010413          	addi	s0,sp,16
    80003124:	00050793          	mv	a5,a0
    T ret = this->queue[this->head];
    80003128:	00053683          	ld	a3,0(a0)
    8000312c:	00852703          	lw	a4,8(a0)
    80003130:	00e686b3          	add	a3,a3,a4
    80003134:	0006c503          	lbu	a0,0(a3)
    this->head = (this->head + 1) % this->capacity;
    80003138:	0017071b          	addiw	a4,a4,1
    8000313c:	0147a683          	lw	a3,20(a5)
    80003140:	02d7673b          	remw	a4,a4,a3
    80003144:	00e7a423          	sw	a4,8(a5)
    this->size--;
    80003148:	0107a703          	lw	a4,16(a5)
    8000314c:	fff7071b          	addiw	a4,a4,-1
    80003150:	00e7a823          	sw	a4,16(a5)
    return ret;
}
    80003154:	00813403          	ld	s0,8(sp)
    80003158:	01010113          	addi	sp,sp,16
    8000315c:	00008067          	ret

0000000080003160 <_ZN14CircularBufferIcE6extendEv>:
T &CircularBuffer<T>::peek() {
    return this->queue[this->head];
}

template<typename T>
void CircularBuffer<T>::extend() {
    80003160:	fe010113          	addi	sp,sp,-32
    80003164:	00113c23          	sd	ra,24(sp)
    80003168:	00813823          	sd	s0,16(sp)
    8000316c:	00913423          	sd	s1,8(sp)
    80003170:	01213023          	sd	s2,0(sp)
    80003174:	02010413          	addi	s0,sp,32
    80003178:	00050493          	mv	s1,a0
    T *new_queue = (T *) MemoryAllocator::getInstance().mem_alloc(sizeof(T *) * this->capacity * 2);
    8000317c:	00000097          	auipc	ra,0x0
    80003180:	16c080e7          	jalr	364(ra) # 800032e8 <_ZN15MemoryAllocator11getInstanceEv>
    80003184:	0144a583          	lw	a1,20(s1)
    80003188:	00459593          	slli	a1,a1,0x4
    8000318c:	00000097          	auipc	ra,0x0
    80003190:	1b8080e7          	jalr	440(ra) # 80003344 <_ZN15MemoryAllocator9mem_allocEm>
    80003194:	00050913          	mv	s2,a0
    for (int i = 0, j = this->head; i < this->capacity; i++, j = (j + 1) % this->capacity)
    80003198:	0084a783          	lw	a5,8(s1)
    8000319c:	00000713          	li	a4,0
    800031a0:	0144a683          	lw	a3,20(s1)
    800031a4:	02d75663          	bge	a4,a3,800031d0 <_ZN14CircularBufferIcE6extendEv+0x70>
        new_queue[i] = this->queue[j];
    800031a8:	0004b683          	ld	a3,0(s1)
    800031ac:	00e90633          	add	a2,s2,a4
    800031b0:	00f686b3          	add	a3,a3,a5
    800031b4:	0006c683          	lbu	a3,0(a3)
    800031b8:	00d60023          	sb	a3,0(a2)
    for (int i = 0, j = this->head; i < this->capacity; i++, j = (j + 1) % this->capacity)
    800031bc:	0017071b          	addiw	a4,a4,1
    800031c0:	0017879b          	addiw	a5,a5,1
    800031c4:	0144a683          	lw	a3,20(s1)
    800031c8:	02d7e7bb          	remw	a5,a5,a3
    800031cc:	fd5ff06f          	j	800031a0 <_ZN14CircularBufferIcE6extendEv+0x40>
    mem_free(queue);
    800031d0:	0004b503          	ld	a0,0(s1)
    800031d4:	ffffe097          	auipc	ra,0xffffe
    800031d8:	178080e7          	jalr	376(ra) # 8000134c <mem_free>
    this->queue = new_queue;
    800031dc:	0124b023          	sd	s2,0(s1)
    this->head = 0;
    800031e0:	0004a423          	sw	zero,8(s1)
    this->tail = this->capacity;
    800031e4:	0144a783          	lw	a5,20(s1)
    800031e8:	00f4a623          	sw	a5,12(s1)
    this->capacity *= 2;
    800031ec:	0017979b          	slliw	a5,a5,0x1
    800031f0:	00f4aa23          	sw	a5,20(s1)
}
    800031f4:	01813083          	ld	ra,24(sp)
    800031f8:	01013403          	ld	s0,16(sp)
    800031fc:	00813483          	ld	s1,8(sp)
    80003200:	00013903          	ld	s2,0(sp)
    80003204:	02010113          	addi	sp,sp,32
    80003208:	00008067          	ret

000000008000320c <_ZN14CircularBufferIcE3putEc>:
void CircularBuffer<T>::put(T element) {
    8000320c:	fe010113          	addi	sp,sp,-32
    80003210:	00113c23          	sd	ra,24(sp)
    80003214:	00813823          	sd	s0,16(sp)
    80003218:	00913423          	sd	s1,8(sp)
    8000321c:	01213023          	sd	s2,0(sp)
    80003220:	02010413          	addi	s0,sp,32
    80003224:	00050493          	mv	s1,a0
    80003228:	00058913          	mv	s2,a1
    if (this->size == this->capacity) {
    8000322c:	01052703          	lw	a4,16(a0)
    80003230:	01452783          	lw	a5,20(a0)
    80003234:	04f70663          	beq	a4,a5,80003280 <_ZN14CircularBufferIcE3putEc+0x74>
    this->queue[this->tail] = element;
    80003238:	0004b783          	ld	a5,0(s1)
    8000323c:	00c4a703          	lw	a4,12(s1)
    80003240:	00e787b3          	add	a5,a5,a4
    80003244:	01278023          	sb	s2,0(a5)
    this->tail = (this->tail + 1) % this->capacity;
    80003248:	00c4a783          	lw	a5,12(s1)
    8000324c:	0017879b          	addiw	a5,a5,1
    80003250:	0144a703          	lw	a4,20(s1)
    80003254:	02e7e7bb          	remw	a5,a5,a4
    80003258:	00f4a623          	sw	a5,12(s1)
    this->size++;
    8000325c:	0104a783          	lw	a5,16(s1)
    80003260:	0017879b          	addiw	a5,a5,1
    80003264:	00f4a823          	sw	a5,16(s1)
}
    80003268:	01813083          	ld	ra,24(sp)
    8000326c:	01013403          	ld	s0,16(sp)
    80003270:	00813483          	ld	s1,8(sp)
    80003274:	00013903          	ld	s2,0(sp)
    80003278:	02010113          	addi	sp,sp,32
    8000327c:	00008067          	ret
        this->extend();
    80003280:	00000097          	auipc	ra,0x0
    80003284:	ee0080e7          	jalr	-288(ra) # 80003160 <_ZN14CircularBufferIcE6extendEv>
    80003288:	fb1ff06f          	j	80003238 <_ZN14CircularBufferIcE3putEc+0x2c>

000000008000328c <_ZN15MemoryAllocatorC1Ev>:
// Created by os on 4/20/24.
//

#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator(){
    8000328c:	ff010113          	addi	sp,sp,-16
    80003290:	00813423          	sd	s0,8(sp)
    80003294:	01010413          	addi	s0,sp,16
    start_address = (size_t) HEAP_START_ADDR;
    80003298:	00009797          	auipc	a5,0x9
    8000329c:	8007b783          	ld	a5,-2048(a5) # 8000ba98 <_GLOBAL_OFFSET_TABLE_+0x20>
    800032a0:	0007b703          	ld	a4,0(a5)
    start_address = start_address-start_address%MEM_BLOCK_SIZE+MEM_BLOCK_SIZE;
    800032a4:	fc077713          	andi	a4,a4,-64
    800032a8:	04070693          	addi	a3,a4,64
    800032ac:	00d53023          	sd	a3,0(a0)
    end_address = (size_t) HEAP_END_ADDR;
    800032b0:	00009797          	auipc	a5,0x9
    800032b4:	8207b783          	ld	a5,-2016(a5) # 8000bad0 <_GLOBAL_OFFSET_TABLE_+0x58>
    800032b8:	0007b783          	ld	a5,0(a5)
    800032bc:	00f53423          	sd	a5,8(a0)
    free_mem =end_address-start_address;
    800032c0:	40d787b3          	sub	a5,a5,a3
    800032c4:	00f53823          	sd	a5,16(a0)
    head = (BlockList*) start_address;
    800032c8:	00d53c23          	sd	a3,24(a0)
    head->size = this->end_address - this->start_address - sizeof(BlockList);
    800032cc:	ff078793          	addi	a5,a5,-16
    800032d0:	04f73023          	sd	a5,64(a4)
    head->next = nullptr;
    800032d4:	01853783          	ld	a5,24(a0)
    800032d8:	0007b423          	sd	zero,8(a5)
}
    800032dc:	00813403          	ld	s0,8(sp)
    800032e0:	01010113          	addi	sp,sp,16
    800032e4:	00008067          	ret

00000000800032e8 <_ZN15MemoryAllocator11getInstanceEv>:

MemoryAllocator &MemoryAllocator::getInstance() {
    static MemoryAllocator instance;
    800032e8:	00009797          	auipc	a5,0x9
    800032ec:	8d87c783          	lbu	a5,-1832(a5) # 8000bbc0 <_ZGVZN15MemoryAllocator11getInstanceEvE8instance>
    800032f0:	00078863          	beqz	a5,80003300 <_ZN15MemoryAllocator11getInstanceEv+0x18>
    return instance;
}
    800032f4:	00009517          	auipc	a0,0x9
    800032f8:	8d450513          	addi	a0,a0,-1836 # 8000bbc8 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    800032fc:	00008067          	ret
MemoryAllocator &MemoryAllocator::getInstance() {
    80003300:	ff010113          	addi	sp,sp,-16
    80003304:	00113423          	sd	ra,8(sp)
    80003308:	00813023          	sd	s0,0(sp)
    8000330c:	01010413          	addi	s0,sp,16
    static MemoryAllocator instance;
    80003310:	00009517          	auipc	a0,0x9
    80003314:	8b850513          	addi	a0,a0,-1864 # 8000bbc8 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    80003318:	00000097          	auipc	ra,0x0
    8000331c:	f74080e7          	jalr	-140(ra) # 8000328c <_ZN15MemoryAllocatorC1Ev>
    80003320:	00100793          	li	a5,1
    80003324:	00009717          	auipc	a4,0x9
    80003328:	88f70e23          	sb	a5,-1892(a4) # 8000bbc0 <_ZGVZN15MemoryAllocator11getInstanceEvE8instance>
}
    8000332c:	00009517          	auipc	a0,0x9
    80003330:	89c50513          	addi	a0,a0,-1892 # 8000bbc8 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    80003334:	00813083          	ld	ra,8(sp)
    80003338:	00013403          	ld	s0,0(sp)
    8000333c:	01010113          	addi	sp,sp,16
    80003340:	00008067          	ret

0000000080003344 <_ZN15MemoryAllocator9mem_allocEm>:

void *MemoryAllocator::mem_alloc(size_t size) {
    80003344:	ff010113          	addi	sp,sp,-16
    80003348:	00813423          	sd	s0,8(sp)
    8000334c:	01010413          	addi	s0,sp,16
    80003350:	00050613          	mv	a2,a0
    if (!head || size <= 0) return nullptr;
    80003354:	01853503          	ld	a0,24(a0)
    80003358:	06050663          	beqz	a0,800033c4 <_ZN15MemoryAllocator9mem_allocEm+0x80>
    8000335c:	08058c63          	beqz	a1,800033f4 <_ZN15MemoryAllocator9mem_allocEm+0xb0>
    size_t number_of_blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80003360:	03f58693          	addi	a3,a1,63
    size_t rounded_number_of_bytes = number_of_blocks * MEM_BLOCK_SIZE;
    80003364:	fc06f693          	andi	a3,a3,-64
    BlockList *current = head, *previous = nullptr;
    80003368:	00000713          	li	a4,0
    8000336c:	00c0006f          	j	80003378 <_ZN15MemoryAllocator9mem_allocEm+0x34>

    for(;current!=nullptr;previous=current,current=current->next) {
    80003370:	00050713          	mv	a4,a0
    80003374:	00853503          	ld	a0,8(a0)
    80003378:	00050663          	beqz	a0,80003384 <_ZN15MemoryAllocator9mem_allocEm+0x40>
        if(current->size>=size) break;
    8000337c:	00053783          	ld	a5,0(a0)
    80003380:	feb7e8e3          	bltu	a5,a1,80003370 <_ZN15MemoryAllocator9mem_allocEm+0x2c>
    }

    if (!current) return nullptr;
    80003384:	04050063          	beqz	a0,800033c4 <_ZN15MemoryAllocator9mem_allocEm+0x80>

    size_t remaining_size = current->size- rounded_number_of_bytes;
    80003388:	00053783          	ld	a5,0(a0)
    8000338c:	40d787b3          	sub	a5,a5,a3
    if (remaining_size > sizeof(BlockList) + MEM_BLOCK_SIZE) {
    80003390:	05000593          	li	a1,80
    80003394:	04f5f263          	bgeu	a1,a5,800033d8 <_ZN15MemoryAllocator9mem_allocEm+0x94>
        current->size = rounded_number_of_bytes;
    80003398:	00d53023          	sd	a3,0(a0)
        auto *new_header = (BlockList*)((char *) current + sizeof(BlockList) + rounded_number_of_bytes);
    8000339c:	01068693          	addi	a3,a3,16
    800033a0:	00d506b3          	add	a3,a0,a3
        if (previous) previous->next = new_header;
    800033a4:	02070663          	beqz	a4,800033d0 <_ZN15MemoryAllocator9mem_allocEm+0x8c>
    800033a8:	00d73423          	sd	a3,8(a4)
        else this->head = new_header;
        new_header->next = current->next;
    800033ac:	00853703          	ld	a4,8(a0)
    800033b0:	00e6b423          	sd	a4,8(a3)
        new_header->size = remaining_size - sizeof(BlockList);
    800033b4:	ff078793          	addi	a5,a5,-16
    800033b8:	00f6b023          	sd	a5,0(a3)
    }
    else {
        if (previous) previous->next = current->next;
        else this->head = current->next;
    }
    current->next = nullptr;
    800033bc:	00053423          	sd	zero,8(a0)
    return (char *) current + sizeof(BlockList);
    800033c0:	01050513          	addi	a0,a0,16
}
    800033c4:	00813403          	ld	s0,8(sp)
    800033c8:	01010113          	addi	sp,sp,16
    800033cc:	00008067          	ret
        else this->head = new_header;
    800033d0:	00d63c23          	sd	a3,24(a2)
    800033d4:	fd9ff06f          	j	800033ac <_ZN15MemoryAllocator9mem_allocEm+0x68>
        if (previous) previous->next = current->next;
    800033d8:	00070863          	beqz	a4,800033e8 <_ZN15MemoryAllocator9mem_allocEm+0xa4>
    800033dc:	00853783          	ld	a5,8(a0)
    800033e0:	00f73423          	sd	a5,8(a4)
    800033e4:	fd9ff06f          	j	800033bc <_ZN15MemoryAllocator9mem_allocEm+0x78>
        else this->head = current->next;
    800033e8:	00853783          	ld	a5,8(a0)
    800033ec:	00f63c23          	sd	a5,24(a2)
    800033f0:	fcdff06f          	j	800033bc <_ZN15MemoryAllocator9mem_allocEm+0x78>
    if (!head || size <= 0) return nullptr;
    800033f4:	00000513          	li	a0,0
    800033f8:	fcdff06f          	j	800033c4 <_ZN15MemoryAllocator9mem_allocEm+0x80>

00000000800033fc <_ZN15MemoryAllocator8mem_freeEPv>:


int MemoryAllocator::mem_free(void *ptr) {
    800033fc:	ff010113          	addi	sp,sp,-16
    80003400:	00813423          	sd	s0,8(sp)
    80003404:	01010413          	addi	s0,sp,16
    if(ptr == nullptr) return -1;
    80003408:	06058a63          	beqz	a1,8000347c <_ZN15MemoryAllocator8mem_freeEPv+0x80>
    auto address = (size_t) ptr;
    if(address<start_address or address>=end_address) return -1;
    8000340c:	00053783          	ld	a5,0(a0)
    80003410:	06f5ea63          	bltu	a1,a5,80003484 <_ZN15MemoryAllocator8mem_freeEPv+0x88>
    80003414:	00853783          	ld	a5,8(a0)
    80003418:	06f5fa63          	bgeu	a1,a5,8000348c <_ZN15MemoryAllocator8mem_freeEPv+0x90>
    auto header = (BlockList*)((char *) ptr-sizeof(BlockList));
    8000341c:	ff058693          	addi	a3,a1,-16
    BlockList *current = head > header ? nullptr: head;
    80003420:	01853603          	ld	a2,24(a0)
    80003424:	00c6f663          	bgeu	a3,a2,80003430 <_ZN15MemoryAllocator8mem_freeEPv+0x34>
    80003428:	00000713          	li	a4,0
    8000342c:	0100006f          	j	8000343c <_ZN15MemoryAllocator8mem_freeEPv+0x40>
    80003430:	00060713          	mv	a4,a2
    80003434:	0080006f          	j	8000343c <_ZN15MemoryAllocator8mem_freeEPv+0x40>

    while (current && current->next != nullptr && current->next < header){
        current = current->next;
    80003438:	00078713          	mv	a4,a5
    while (current && current->next != nullptr && current->next < header){
    8000343c:	00070863          	beqz	a4,8000344c <_ZN15MemoryAllocator8mem_freeEPv+0x50>
    80003440:	00873783          	ld	a5,8(a4)
    80003444:	00078463          	beqz	a5,8000344c <_ZN15MemoryAllocator8mem_freeEPv+0x50>
    80003448:	fed7e8e3          	bltu	a5,a3,80003438 <_ZN15MemoryAllocator8mem_freeEPv+0x3c>
    }
    if (current == nullptr) {
    8000344c:	02070063          	beqz	a4,8000346c <_ZN15MemoryAllocator8mem_freeEPv+0x70>
        header->next = head;
        head = header;
    }
    else {
        header->next = current->next;
    80003450:	00873783          	ld	a5,8(a4)
    80003454:	fef5bc23          	sd	a5,-8(a1)
        current->next = header;
    80003458:	00d73423          	sd	a3,8(a4)
    }
    return 0;
    8000345c:	00000513          	li	a0,0
}
    80003460:	00813403          	ld	s0,8(sp)
    80003464:	01010113          	addi	sp,sp,16
    80003468:	00008067          	ret
        header->next = head;
    8000346c:	fec5bc23          	sd	a2,-8(a1)
        head = header;
    80003470:	00d53c23          	sd	a3,24(a0)
    return 0;
    80003474:	00000513          	li	a0,0
    80003478:	fe9ff06f          	j	80003460 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    if(ptr == nullptr) return -1;
    8000347c:	fff00513          	li	a0,-1
    80003480:	fe1ff06f          	j	80003460 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    if(address<start_address or address>=end_address) return -1;
    80003484:	fff00513          	li	a0,-1
    80003488:	fd9ff06f          	j	80003460 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    8000348c:	fff00513          	li	a0,-1
    80003490:	fd1ff06f          	j	80003460 <_ZN15MemoryAllocator8mem_freeEPv+0x64>

0000000080003494 <_Z12printString1PKc>:
#include "../h/riscv.hpp"
#include "../h/_console.hpp"
#include "../h/syscall_c.hpp"

void printString1(char const *string)
{
    80003494:	fd010113          	addi	sp,sp,-48
    80003498:	02113423          	sd	ra,40(sp)
    8000349c:	02813023          	sd	s0,32(sp)
    800034a0:	00913c23          	sd	s1,24(sp)
    800034a4:	01213823          	sd	s2,16(sp)
    800034a8:	03010413          	addi	s0,sp,48
    800034ac:	00050493          	mv	s1,a0
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800034b0:	100027f3          	csrr	a5,sstatus
    800034b4:	fcf43c23          	sd	a5,-40(s0)
    return sstatus;
    800034b8:	fd843903          	ld	s2,-40(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    800034bc:	00200793          	li	a5,2
    800034c0:	1007b073          	csrc	sstatus,a5
    uint64 sstatus = Riscv::r_sstatus();
    Riscv::mc_sstatus(Riscv::SSTATUS_SIE);
    while (*string != '\0')
    800034c4:	0004c503          	lbu	a0,0(s1)
    800034c8:	00050a63          	beqz	a0,800034dc <_Z12printString1PKc+0x48>
    {
        IO::_putc(*string);
    800034cc:	00000097          	auipc	ra,0x0
    800034d0:	b74080e7          	jalr	-1164(ra) # 80003040 <_ZN2IO5_putcEc>
        string++;
    800034d4:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    800034d8:	fedff06f          	j	800034c4 <_Z12printString1PKc+0x30>
    }
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    800034dc:	0009091b          	sext.w	s2,s2
    800034e0:	00297913          	andi	s2,s2,2
    800034e4:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800034e8:	10092073          	csrs	sstatus,s2
}
    800034ec:	02813083          	ld	ra,40(sp)
    800034f0:	02013403          	ld	s0,32(sp)
    800034f4:	01813483          	ld	s1,24(sp)
    800034f8:	01013903          	ld	s2,16(sp)
    800034fc:	03010113          	addi	sp,sp,48
    80003500:	00008067          	ret

0000000080003504 <_Z13printInteger1m>:

void printInteger1(uint64 integer)
{
    80003504:	fc010113          	addi	sp,sp,-64
    80003508:	02113c23          	sd	ra,56(sp)
    8000350c:	02813823          	sd	s0,48(sp)
    80003510:	02913423          	sd	s1,40(sp)
    80003514:	03213023          	sd	s2,32(sp)
    80003518:	04010413          	addi	s0,sp,64
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    8000351c:	100027f3          	csrr	a5,sstatus
    80003520:	fcf43423          	sd	a5,-56(s0)
    return sstatus;
    80003524:	fc843903          	ld	s2,-56(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80003528:	00200793          	li	a5,2
    8000352c:	1007b073          	csrc	sstatus,a5
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80003530:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80003534:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % 10];
    80003538:	00a00613          	li	a2,10
    8000353c:	02c5773b          	remuw	a4,a0,a2
    80003540:	02071693          	slli	a3,a4,0x20
    80003544:	0206d693          	srli	a3,a3,0x20
    80003548:	00006717          	auipc	a4,0x6
    8000354c:	b8870713          	addi	a4,a4,-1144 # 800090d0 <_ZZ13printInteger1mE6digits>
    80003550:	00d70733          	add	a4,a4,a3
    80003554:	00074703          	lbu	a4,0(a4)
    80003558:	fe040693          	addi	a3,s0,-32
    8000355c:	009687b3          	add	a5,a3,s1
    80003560:	0014849b          	addiw	s1,s1,1
    80003564:	fee78823          	sb	a4,-16(a5)
    } while ((x /= 10) != 0);
    80003568:	0005071b          	sext.w	a4,a0
    8000356c:	02c5553b          	divuw	a0,a0,a2
    80003570:	00900793          	li	a5,9
    80003574:	fce7e2e3          	bltu	a5,a4,80003538 <_Z13printInteger1m+0x34>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { IO::_putc(buf[i]); }
    80003578:	fff4849b          	addiw	s1,s1,-1
    8000357c:	0004ce63          	bltz	s1,80003598 <_Z13printInteger1m+0x94>
    80003580:	fe040793          	addi	a5,s0,-32
    80003584:	009787b3          	add	a5,a5,s1
    80003588:	ff07c503          	lbu	a0,-16(a5)
    8000358c:	00000097          	auipc	ra,0x0
    80003590:	ab4080e7          	jalr	-1356(ra) # 80003040 <_ZN2IO5_putcEc>
    80003594:	fe5ff06f          	j	80003578 <_Z13printInteger1m+0x74>
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    80003598:	0009091b          	sext.w	s2,s2
    8000359c:	00297913          	andi	s2,s2,2
    800035a0:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800035a4:	10092073          	csrs	sstatus,s2
    800035a8:	03813083          	ld	ra,56(sp)
    800035ac:	03013403          	ld	s0,48(sp)
    800035b0:	02813483          	ld	s1,40(sp)
    800035b4:	02013903          	ld	s2,32(sp)
    800035b8:	04010113          	addi	sp,sp,64
    800035bc:	00008067          	ret

00000000800035c0 <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    800035c0:	fe010113          	addi	sp,sp,-32
    800035c4:	00113c23          	sd	ra,24(sp)
    800035c8:	00813823          	sd	s0,16(sp)
    800035cc:	00913423          	sd	s1,8(sp)
    800035d0:	01213023          	sd	s2,0(sp)
    800035d4:	02010413          	addi	s0,sp,32
    800035d8:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;
    int key;
    int i = 0;
    800035dc:	00000913          	li	s2,0
    800035e0:	00c0006f          	j	800035ec <_ZL16producerKeyboardPv+0x2c>
    while ((key = getc()) != 49) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    800035e4:	ffffe097          	auipc	ra,0xffffe
    800035e8:	e70080e7          	jalr	-400(ra) # 80001454 <thread_dispatch>
    while ((key = getc()) != 49) {
    800035ec:	ffffe097          	auipc	ra,0xffffe
    800035f0:	068080e7          	jalr	104(ra) # 80001654 <getc>
    800035f4:	0005059b          	sext.w	a1,a0
    800035f8:	03100793          	li	a5,49
    800035fc:	02f58a63          	beq	a1,a5,80003630 <_ZL16producerKeyboardPv+0x70>
        data->buffer->put(key);
    80003600:	0084b503          	ld	a0,8(s1)
    80003604:	00003097          	auipc	ra,0x3
    80003608:	400080e7          	jalr	1024(ra) # 80006a04 <_ZN6Buffer3putEi>
        i++;
    8000360c:	0019071b          	addiw	a4,s2,1
    80003610:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80003614:	0004a683          	lw	a3,0(s1)
    80003618:	0026979b          	slliw	a5,a3,0x2
    8000361c:	00d787bb          	addw	a5,a5,a3
    80003620:	0017979b          	slliw	a5,a5,0x1
    80003624:	02f767bb          	remw	a5,a4,a5
    80003628:	fc0792e3          	bnez	a5,800035ec <_ZL16producerKeyboardPv+0x2c>
    8000362c:	fb9ff06f          	j	800035e4 <_ZL16producerKeyboardPv+0x24>
        }
    }

    threadEnd = 1;
    80003630:	00100793          	li	a5,1
    80003634:	00008717          	auipc	a4,0x8
    80003638:	5af72a23          	sw	a5,1460(a4) # 8000bbe8 <_ZL9threadEnd>
    data->buffer->put('!');
    8000363c:	02100593          	li	a1,33
    80003640:	0084b503          	ld	a0,8(s1)
    80003644:	00003097          	auipc	ra,0x3
    80003648:	3c0080e7          	jalr	960(ra) # 80006a04 <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    8000364c:	0104b503          	ld	a0,16(s1)
    80003650:	ffffe097          	auipc	ra,0xffffe
    80003654:	f04080e7          	jalr	-252(ra) # 80001554 <sem_signal>
}
    80003658:	01813083          	ld	ra,24(sp)
    8000365c:	01013403          	ld	s0,16(sp)
    80003660:	00813483          	ld	s1,8(sp)
    80003664:	00013903          	ld	s2,0(sp)
    80003668:	02010113          	addi	sp,sp,32
    8000366c:	00008067          	ret

0000000080003670 <_ZL8producerPv>:

static void producer(void *arg) {
    80003670:	fe010113          	addi	sp,sp,-32
    80003674:	00113c23          	sd	ra,24(sp)
    80003678:	00813823          	sd	s0,16(sp)
    8000367c:	00913423          	sd	s1,8(sp)
    80003680:	01213023          	sd	s2,0(sp)
    80003684:	02010413          	addi	s0,sp,32
    80003688:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;
    int i = 0;
    8000368c:	00000913          	li	s2,0
    80003690:	00c0006f          	j	8000369c <_ZL8producerPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    80003694:	ffffe097          	auipc	ra,0xffffe
    80003698:	dc0080e7          	jalr	-576(ra) # 80001454 <thread_dispatch>
    while (!threadEnd) {
    8000369c:	00008797          	auipc	a5,0x8
    800036a0:	54c7a783          	lw	a5,1356(a5) # 8000bbe8 <_ZL9threadEnd>
    800036a4:	02079e63          	bnez	a5,800036e0 <_ZL8producerPv+0x70>
        data->buffer->put(data->id + '0');
    800036a8:	0004a583          	lw	a1,0(s1)
    800036ac:	0305859b          	addiw	a1,a1,48
    800036b0:	0084b503          	ld	a0,8(s1)
    800036b4:	00003097          	auipc	ra,0x3
    800036b8:	350080e7          	jalr	848(ra) # 80006a04 <_ZN6Buffer3putEi>
        i++;
    800036bc:	0019071b          	addiw	a4,s2,1
    800036c0:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    800036c4:	0004a683          	lw	a3,0(s1)
    800036c8:	0026979b          	slliw	a5,a3,0x2
    800036cc:	00d787bb          	addw	a5,a5,a3
    800036d0:	0017979b          	slliw	a5,a5,0x1
    800036d4:	02f767bb          	remw	a5,a4,a5
    800036d8:	fc0792e3          	bnez	a5,8000369c <_ZL8producerPv+0x2c>
    800036dc:	fb9ff06f          	j	80003694 <_ZL8producerPv+0x24>
        }
    }

    sem_signal(data->wait);
    800036e0:	0104b503          	ld	a0,16(s1)
    800036e4:	ffffe097          	auipc	ra,0xffffe
    800036e8:	e70080e7          	jalr	-400(ra) # 80001554 <sem_signal>
}
    800036ec:	01813083          	ld	ra,24(sp)
    800036f0:	01013403          	ld	s0,16(sp)
    800036f4:	00813483          	ld	s1,8(sp)
    800036f8:	00013903          	ld	s2,0(sp)
    800036fc:	02010113          	addi	sp,sp,32
    80003700:	00008067          	ret

0000000080003704 <_ZL8consumerPv>:

static void consumer(void *arg) {
    80003704:	fd010113          	addi	sp,sp,-48
    80003708:	02113423          	sd	ra,40(sp)
    8000370c:	02813023          	sd	s0,32(sp)
    80003710:	00913c23          	sd	s1,24(sp)
    80003714:	01213823          	sd	s2,16(sp)
    80003718:	01313423          	sd	s3,8(sp)
    8000371c:	03010413          	addi	s0,sp,48
    80003720:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;
    int i = 0;
    80003724:	00000993          	li	s3,0
    80003728:	01c0006f          	j	80003744 <_ZL8consumerPv+0x40>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            thread_dispatch();
    8000372c:	ffffe097          	auipc	ra,0xffffe
    80003730:	d28080e7          	jalr	-728(ra) # 80001454 <thread_dispatch>
    80003734:	0500006f          	j	80003784 <_ZL8consumerPv+0x80>
        }

        if (i % 80 == 0) {
            putc('\n');
    80003738:	00a00513          	li	a0,10
    8000373c:	ffffe097          	auipc	ra,0xffffe
    80003740:	f58080e7          	jalr	-168(ra) # 80001694 <putc>
    while (!threadEnd) {
    80003744:	00008797          	auipc	a5,0x8
    80003748:	4a47a783          	lw	a5,1188(a5) # 8000bbe8 <_ZL9threadEnd>
    8000374c:	06079063          	bnez	a5,800037ac <_ZL8consumerPv+0xa8>
        int key = data->buffer->get();
    80003750:	00893503          	ld	a0,8(s2)
    80003754:	00003097          	auipc	ra,0x3
    80003758:	340080e7          	jalr	832(ra) # 80006a94 <_ZN6Buffer3getEv>
        i++;
    8000375c:	0019849b          	addiw	s1,s3,1
    80003760:	0004899b          	sext.w	s3,s1
        putc(key);
    80003764:	0ff57513          	andi	a0,a0,255
    80003768:	ffffe097          	auipc	ra,0xffffe
    8000376c:	f2c080e7          	jalr	-212(ra) # 80001694 <putc>
        if (i % (5 * data->id) == 0) {
    80003770:	00092703          	lw	a4,0(s2)
    80003774:	0027179b          	slliw	a5,a4,0x2
    80003778:	00e787bb          	addw	a5,a5,a4
    8000377c:	02f4e7bb          	remw	a5,s1,a5
    80003780:	fa0786e3          	beqz	a5,8000372c <_ZL8consumerPv+0x28>
        if (i % 80 == 0) {
    80003784:	05000793          	li	a5,80
    80003788:	02f4e4bb          	remw	s1,s1,a5
    8000378c:	fa049ce3          	bnez	s1,80003744 <_ZL8consumerPv+0x40>
    80003790:	fa9ff06f          	j	80003738 <_ZL8consumerPv+0x34>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    80003794:	00893503          	ld	a0,8(s2)
    80003798:	00003097          	auipc	ra,0x3
    8000379c:	2fc080e7          	jalr	764(ra) # 80006a94 <_ZN6Buffer3getEv>
        putc(key);
    800037a0:	0ff57513          	andi	a0,a0,255
    800037a4:	ffffe097          	auipc	ra,0xffffe
    800037a8:	ef0080e7          	jalr	-272(ra) # 80001694 <putc>
    while (data->buffer->getCnt() > 0) {
    800037ac:	00893503          	ld	a0,8(s2)
    800037b0:	00003097          	auipc	ra,0x3
    800037b4:	370080e7          	jalr	880(ra) # 80006b20 <_ZN6Buffer6getCntEv>
    800037b8:	fca04ee3          	bgtz	a0,80003794 <_ZL8consumerPv+0x90>
    }

    sem_signal(data->wait);
    800037bc:	01093503          	ld	a0,16(s2)
    800037c0:	ffffe097          	auipc	ra,0xffffe
    800037c4:	d94080e7          	jalr	-620(ra) # 80001554 <sem_signal>
}
    800037c8:	02813083          	ld	ra,40(sp)
    800037cc:	02013403          	ld	s0,32(sp)
    800037d0:	01813483          	ld	s1,24(sp)
    800037d4:	01013903          	ld	s2,16(sp)
    800037d8:	00813983          	ld	s3,8(sp)
    800037dc:	03010113          	addi	sp,sp,48
    800037e0:	00008067          	ret

00000000800037e4 <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    800037e4:	f9010113          	addi	sp,sp,-112
    800037e8:	06113423          	sd	ra,104(sp)
    800037ec:	06813023          	sd	s0,96(sp)
    800037f0:	04913c23          	sd	s1,88(sp)
    800037f4:	05213823          	sd	s2,80(sp)
    800037f8:	05313423          	sd	s3,72(sp)
    800037fc:	05413023          	sd	s4,64(sp)
    80003800:	03513c23          	sd	s5,56(sp)
    80003804:	03613823          	sd	s6,48(sp)
    80003808:	07010413          	addi	s0,sp,112
    for (int i = 0; i <= threadNum; i++) {
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);
    delete buffer;
    8000380c:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    80003810:	00006517          	auipc	a0,0x6
    80003814:	8d050513          	addi	a0,a0,-1840 # 800090e0 <_ZZ13printInteger1mE6digits+0x10>
    80003818:	00002097          	auipc	ra,0x2
    8000381c:	220080e7          	jalr	544(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    80003820:	01e00593          	li	a1,30
    80003824:	fa040493          	addi	s1,s0,-96
    80003828:	00048513          	mv	a0,s1
    8000382c:	00002097          	auipc	ra,0x2
    80003830:	294080e7          	jalr	660(ra) # 80005ac0 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80003834:	00048513          	mv	a0,s1
    80003838:	00002097          	auipc	ra,0x2
    8000383c:	360080e7          	jalr	864(ra) # 80005b98 <_Z11stringToIntPKc>
    80003840:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80003844:	00006517          	auipc	a0,0x6
    80003848:	8bc50513          	addi	a0,a0,-1860 # 80009100 <_ZZ13printInteger1mE6digits+0x30>
    8000384c:	00002097          	auipc	ra,0x2
    80003850:	1ec080e7          	jalr	492(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    80003854:	01e00593          	li	a1,30
    80003858:	00048513          	mv	a0,s1
    8000385c:	00002097          	auipc	ra,0x2
    80003860:	264080e7          	jalr	612(ra) # 80005ac0 <_Z9getStringPci>
    n = stringToInt(input);
    80003864:	00048513          	mv	a0,s1
    80003868:	00002097          	auipc	ra,0x2
    8000386c:	330080e7          	jalr	816(ra) # 80005b98 <_Z11stringToIntPKc>
    80003870:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80003874:	00006517          	auipc	a0,0x6
    80003878:	8ac50513          	addi	a0,a0,-1876 # 80009120 <_ZZ13printInteger1mE6digits+0x50>
    8000387c:	00002097          	auipc	ra,0x2
    80003880:	1bc080e7          	jalr	444(ra) # 80005a38 <_Z11printStringPKc>
    80003884:	00000613          	li	a2,0
    80003888:	00a00593          	li	a1,10
    8000388c:	00090513          	mv	a0,s2
    80003890:	00002097          	auipc	ra,0x2
    80003894:	358080e7          	jalr	856(ra) # 80005be8 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80003898:	00006517          	auipc	a0,0x6
    8000389c:	8a050513          	addi	a0,a0,-1888 # 80009138 <_ZZ13printInteger1mE6digits+0x68>
    800038a0:	00002097          	auipc	ra,0x2
    800038a4:	198080e7          	jalr	408(ra) # 80005a38 <_Z11printStringPKc>
    800038a8:	00000613          	li	a2,0
    800038ac:	00a00593          	li	a1,10
    800038b0:	00048513          	mv	a0,s1
    800038b4:	00002097          	auipc	ra,0x2
    800038b8:	334080e7          	jalr	820(ra) # 80005be8 <_Z8printIntiii>
    printString(".\n");
    800038bc:	00006517          	auipc	a0,0x6
    800038c0:	89450513          	addi	a0,a0,-1900 # 80009150 <_ZZ13printInteger1mE6digits+0x80>
    800038c4:	00002097          	auipc	ra,0x2
    800038c8:	174080e7          	jalr	372(ra) # 80005a38 <_Z11printStringPKc>
    if(threadNum > n) {
    800038cc:	0324c463          	blt	s1,s2,800038f4 <_Z22producerConsumer_C_APIv+0x110>
    } else if (threadNum < 1) {
    800038d0:	03205c63          	blez	s2,80003908 <_Z22producerConsumer_C_APIv+0x124>
    Buffer *buffer = new Buffer(n);
    800038d4:	03800513          	li	a0,56
    800038d8:	ffffe097          	auipc	ra,0xffffe
    800038dc:	278080e7          	jalr	632(ra) # 80001b50 <_Znwm>
    800038e0:	00050a13          	mv	s4,a0
    800038e4:	00048593          	mv	a1,s1
    800038e8:	00003097          	auipc	ra,0x3
    800038ec:	080080e7          	jalr	128(ra) # 80006968 <_ZN6BufferC1Ei>
    800038f0:	0300006f          	j	80003920 <_Z22producerConsumer_C_APIv+0x13c>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    800038f4:	00006517          	auipc	a0,0x6
    800038f8:	86450513          	addi	a0,a0,-1948 # 80009158 <_ZZ13printInteger1mE6digits+0x88>
    800038fc:	00002097          	auipc	ra,0x2
    80003900:	13c080e7          	jalr	316(ra) # 80005a38 <_Z11printStringPKc>
        return;
    80003904:	0140006f          	j	80003918 <_Z22producerConsumer_C_APIv+0x134>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80003908:	00006517          	auipc	a0,0x6
    8000390c:	89050513          	addi	a0,a0,-1904 # 80009198 <_ZZ13printInteger1mE6digits+0xc8>
    80003910:	00002097          	auipc	ra,0x2
    80003914:	128080e7          	jalr	296(ra) # 80005a38 <_Z11printStringPKc>
        return;
    80003918:	000b0113          	mv	sp,s6
    8000391c:	1500006f          	j	80003a6c <_Z22producerConsumer_C_APIv+0x288>
    sem_open(&waitForAll, 0);
    80003920:	00000593          	li	a1,0
    80003924:	00008517          	auipc	a0,0x8
    80003928:	2cc50513          	addi	a0,a0,716 # 8000bbf0 <_ZL10waitForAll>
    8000392c:	ffffe097          	auipc	ra,0xffffe
    80003930:	b64080e7          	jalr	-1180(ra) # 80001490 <sem_open>
    thread_t threads[threadNum];
    80003934:	00391793          	slli	a5,s2,0x3
    80003938:	00f78793          	addi	a5,a5,15
    8000393c:	ff07f793          	andi	a5,a5,-16
    80003940:	40f10133          	sub	sp,sp,a5
    80003944:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    80003948:	0019071b          	addiw	a4,s2,1
    8000394c:	00171793          	slli	a5,a4,0x1
    80003950:	00e787b3          	add	a5,a5,a4
    80003954:	00379793          	slli	a5,a5,0x3
    80003958:	00f78793          	addi	a5,a5,15
    8000395c:	ff07f793          	andi	a5,a5,-16
    80003960:	40f10133          	sub	sp,sp,a5
    80003964:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    80003968:	00191613          	slli	a2,s2,0x1
    8000396c:	012607b3          	add	a5,a2,s2
    80003970:	00379793          	slli	a5,a5,0x3
    80003974:	00f987b3          	add	a5,s3,a5
    80003978:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    8000397c:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    80003980:	00008717          	auipc	a4,0x8
    80003984:	27073703          	ld	a4,624(a4) # 8000bbf0 <_ZL10waitForAll>
    80003988:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    8000398c:	00078613          	mv	a2,a5
    80003990:	00000597          	auipc	a1,0x0
    80003994:	d7458593          	addi	a1,a1,-652 # 80003704 <_ZL8consumerPv>
    80003998:	f9840513          	addi	a0,s0,-104
    8000399c:	ffffe097          	auipc	ra,0xffffe
    800039a0:	9f0080e7          	jalr	-1552(ra) # 8000138c <thread_create>
    for (int i = 0; i < threadNum; i++) {
    800039a4:	00000493          	li	s1,0
    800039a8:	0280006f          	j	800039d0 <_Z22producerConsumer_C_APIv+0x1ec>
        thread_create(threads + i,i > 0 ? producer : producerKeyboard,data + i);
    800039ac:	00000597          	auipc	a1,0x0
    800039b0:	c1458593          	addi	a1,a1,-1004 # 800035c0 <_ZL16producerKeyboardPv>
    800039b4:	00179613          	slli	a2,a5,0x1
    800039b8:	00f60633          	add	a2,a2,a5
    800039bc:	00361613          	slli	a2,a2,0x3
    800039c0:	00c98633          	add	a2,s3,a2
    800039c4:	ffffe097          	auipc	ra,0xffffe
    800039c8:	9c8080e7          	jalr	-1592(ra) # 8000138c <thread_create>
    for (int i = 0; i < threadNum; i++) {
    800039cc:	0014849b          	addiw	s1,s1,1
    800039d0:	0524d263          	bge	s1,s2,80003a14 <_Z22producerConsumer_C_APIv+0x230>
        data[i].id = i;
    800039d4:	00149793          	slli	a5,s1,0x1
    800039d8:	009787b3          	add	a5,a5,s1
    800039dc:	00379793          	slli	a5,a5,0x3
    800039e0:	00f987b3          	add	a5,s3,a5
    800039e4:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    800039e8:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    800039ec:	00008717          	auipc	a4,0x8
    800039f0:	20473703          	ld	a4,516(a4) # 8000bbf0 <_ZL10waitForAll>
    800039f4:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,i > 0 ? producer : producerKeyboard,data + i);
    800039f8:	00048793          	mv	a5,s1
    800039fc:	00349513          	slli	a0,s1,0x3
    80003a00:	00aa8533          	add	a0,s5,a0
    80003a04:	fa9054e3          	blez	s1,800039ac <_Z22producerConsumer_C_APIv+0x1c8>
    80003a08:	00000597          	auipc	a1,0x0
    80003a0c:	c6858593          	addi	a1,a1,-920 # 80003670 <_ZL8producerPv>
    80003a10:	fa5ff06f          	j	800039b4 <_Z22producerConsumer_C_APIv+0x1d0>
    thread_dispatch();
    80003a14:	ffffe097          	auipc	ra,0xffffe
    80003a18:	a40080e7          	jalr	-1472(ra) # 80001454 <thread_dispatch>
    for (int i = 0; i <= threadNum; i++) {
    80003a1c:	00000493          	li	s1,0
    80003a20:	00994e63          	blt	s2,s1,80003a3c <_Z22producerConsumer_C_APIv+0x258>
        sem_wait(waitForAll);
    80003a24:	00008517          	auipc	a0,0x8
    80003a28:	1cc53503          	ld	a0,460(a0) # 8000bbf0 <_ZL10waitForAll>
    80003a2c:	ffffe097          	auipc	ra,0xffffe
    80003a30:	ae8080e7          	jalr	-1304(ra) # 80001514 <sem_wait>
    for (int i = 0; i <= threadNum; i++) {
    80003a34:	0014849b          	addiw	s1,s1,1
    80003a38:	fe9ff06f          	j	80003a20 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80003a3c:	00008517          	auipc	a0,0x8
    80003a40:	1b453503          	ld	a0,436(a0) # 8000bbf0 <_ZL10waitForAll>
    80003a44:	ffffe097          	auipc	ra,0xffffe
    80003a48:	a90080e7          	jalr	-1392(ra) # 800014d4 <sem_close>
    delete buffer;
    80003a4c:	000a0e63          	beqz	s4,80003a68 <_Z22producerConsumer_C_APIv+0x284>
    80003a50:	000a0513          	mv	a0,s4
    80003a54:	00003097          	auipc	ra,0x3
    80003a58:	154080e7          	jalr	340(ra) # 80006ba8 <_ZN6BufferD1Ev>
    80003a5c:	000a0513          	mv	a0,s4
    80003a60:	ffffe097          	auipc	ra,0xffffe
    80003a64:	140080e7          	jalr	320(ra) # 80001ba0 <_ZdlPv>
    80003a68:	000b0113          	mv	sp,s6

}
    80003a6c:	f9040113          	addi	sp,s0,-112
    80003a70:	06813083          	ld	ra,104(sp)
    80003a74:	06013403          	ld	s0,96(sp)
    80003a78:	05813483          	ld	s1,88(sp)
    80003a7c:	05013903          	ld	s2,80(sp)
    80003a80:	04813983          	ld	s3,72(sp)
    80003a84:	04013a03          	ld	s4,64(sp)
    80003a88:	03813a83          	ld	s5,56(sp)
    80003a8c:	03013b03          	ld	s6,48(sp)
    80003a90:	07010113          	addi	sp,sp,112
    80003a94:	00008067          	ret
    80003a98:	00050493          	mv	s1,a0
    Buffer *buffer = new Buffer(n);
    80003a9c:	000a0513          	mv	a0,s4
    80003aa0:	ffffe097          	auipc	ra,0xffffe
    80003aa4:	100080e7          	jalr	256(ra) # 80001ba0 <_ZdlPv>
    80003aa8:	00048513          	mv	a0,s1
    80003aac:	00009097          	auipc	ra,0x9
    80003ab0:	25c080e7          	jalr	604(ra) # 8000cd08 <_Unwind_Resume>

0000000080003ab4 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003ab4:	fe010113          	addi	sp,sp,-32
    80003ab8:	00113c23          	sd	ra,24(sp)
    80003abc:	00813823          	sd	s0,16(sp)
    80003ac0:	00913423          	sd	s1,8(sp)
    80003ac4:	01213023          	sd	s2,0(sp)
    80003ac8:	02010413          	addi	s0,sp,32
    80003acc:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003ad0:	00100793          	li	a5,1
    80003ad4:	02a7f863          	bgeu	a5,a0,80003b04 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003ad8:	00a00793          	li	a5,10
    80003adc:	02f577b3          	remu	a5,a0,a5
    80003ae0:	02078e63          	beqz	a5,80003b1c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003ae4:	fff48513          	addi	a0,s1,-1
    80003ae8:	00000097          	auipc	ra,0x0
    80003aec:	fcc080e7          	jalr	-52(ra) # 80003ab4 <_ZL9fibonaccim>
    80003af0:	00050913          	mv	s2,a0
    80003af4:	ffe48513          	addi	a0,s1,-2
    80003af8:	00000097          	auipc	ra,0x0
    80003afc:	fbc080e7          	jalr	-68(ra) # 80003ab4 <_ZL9fibonaccim>
    80003b00:	00a90533          	add	a0,s2,a0
}
    80003b04:	01813083          	ld	ra,24(sp)
    80003b08:	01013403          	ld	s0,16(sp)
    80003b0c:	00813483          	ld	s1,8(sp)
    80003b10:	00013903          	ld	s2,0(sp)
    80003b14:	02010113          	addi	sp,sp,32
    80003b18:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003b1c:	ffffe097          	auipc	ra,0xffffe
    80003b20:	938080e7          	jalr	-1736(ra) # 80001454 <thread_dispatch>
    80003b24:	fc1ff06f          	j	80003ae4 <_ZL9fibonaccim+0x30>

0000000080003b28 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80003b28:	fe010113          	addi	sp,sp,-32
    80003b2c:	00113c23          	sd	ra,24(sp)
    80003b30:	00813823          	sd	s0,16(sp)
    80003b34:	00913423          	sd	s1,8(sp)
    80003b38:	01213023          	sd	s2,0(sp)
    80003b3c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003b40:	00000913          	li	s2,0
    80003b44:	0380006f          	j	80003b7c <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003b48:	ffffe097          	auipc	ra,0xffffe
    80003b4c:	90c080e7          	jalr	-1780(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80003b50:	00148493          	addi	s1,s1,1
    80003b54:	000027b7          	lui	a5,0x2
    80003b58:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003b5c:	0097ee63          	bltu	a5,s1,80003b78 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003b60:	00000713          	li	a4,0
    80003b64:	000077b7          	lui	a5,0x7
    80003b68:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003b6c:	fce7eee3          	bltu	a5,a4,80003b48 <_ZN7WorkerA11workerBodyAEPv+0x20>
    80003b70:	00170713          	addi	a4,a4,1
    80003b74:	ff1ff06f          	j	80003b64 <_ZN7WorkerA11workerBodyAEPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80003b78:	00190913          	addi	s2,s2,1
    80003b7c:	00900793          	li	a5,9
    80003b80:	0527e063          	bltu	a5,s2,80003bc0 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003b84:	00005517          	auipc	a0,0x5
    80003b88:	64450513          	addi	a0,a0,1604 # 800091c8 <_ZZ13printInteger1mE6digits+0xf8>
    80003b8c:	00002097          	auipc	ra,0x2
    80003b90:	eac080e7          	jalr	-340(ra) # 80005a38 <_Z11printStringPKc>
    80003b94:	00000613          	li	a2,0
    80003b98:	00a00593          	li	a1,10
    80003b9c:	0009051b          	sext.w	a0,s2
    80003ba0:	00002097          	auipc	ra,0x2
    80003ba4:	048080e7          	jalr	72(ra) # 80005be8 <_Z8printIntiii>
    80003ba8:	00006517          	auipc	a0,0x6
    80003bac:	88050513          	addi	a0,a0,-1920 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003bb0:	00002097          	auipc	ra,0x2
    80003bb4:	e88080e7          	jalr	-376(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003bb8:	00000493          	li	s1,0
    80003bbc:	f99ff06f          	j	80003b54 <_ZN7WorkerA11workerBodyAEPv+0x2c>
        }
    }
    printString("A finished!\n");
    80003bc0:	00005517          	auipc	a0,0x5
    80003bc4:	61050513          	addi	a0,a0,1552 # 800091d0 <_ZZ13printInteger1mE6digits+0x100>
    80003bc8:	00002097          	auipc	ra,0x2
    80003bcc:	e70080e7          	jalr	-400(ra) # 80005a38 <_Z11printStringPKc>
    finishedA = true;
    80003bd0:	00100793          	li	a5,1
    80003bd4:	00008717          	auipc	a4,0x8
    80003bd8:	02f70223          	sb	a5,36(a4) # 8000bbf8 <_ZL9finishedA>
}
    80003bdc:	01813083          	ld	ra,24(sp)
    80003be0:	01013403          	ld	s0,16(sp)
    80003be4:	00813483          	ld	s1,8(sp)
    80003be8:	00013903          	ld	s2,0(sp)
    80003bec:	02010113          	addi	sp,sp,32
    80003bf0:	00008067          	ret

0000000080003bf4 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003bf4:	fe010113          	addi	sp,sp,-32
    80003bf8:	00113c23          	sd	ra,24(sp)
    80003bfc:	00813823          	sd	s0,16(sp)
    80003c00:	00913423          	sd	s1,8(sp)
    80003c04:	01213023          	sd	s2,0(sp)
    80003c08:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003c0c:	00000913          	li	s2,0
    80003c10:	0380006f          	j	80003c48 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003c14:	ffffe097          	auipc	ra,0xffffe
    80003c18:	840080e7          	jalr	-1984(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80003c1c:	00148493          	addi	s1,s1,1
    80003c20:	000027b7          	lui	a5,0x2
    80003c24:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003c28:	0097ee63          	bltu	a5,s1,80003c44 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c2c:	00000713          	li	a4,0
    80003c30:	000077b7          	lui	a5,0x7
    80003c34:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003c38:	fce7eee3          	bltu	a5,a4,80003c14 <_ZN7WorkerB11workerBodyBEPv+0x20>
    80003c3c:	00170713          	addi	a4,a4,1
    80003c40:	ff1ff06f          	j	80003c30 <_ZN7WorkerB11workerBodyBEPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80003c44:	00190913          	addi	s2,s2,1
    80003c48:	00f00793          	li	a5,15
    80003c4c:	0527e063          	bltu	a5,s2,80003c8c <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80003c50:	00005517          	auipc	a0,0x5
    80003c54:	59050513          	addi	a0,a0,1424 # 800091e0 <_ZZ13printInteger1mE6digits+0x110>
    80003c58:	00002097          	auipc	ra,0x2
    80003c5c:	de0080e7          	jalr	-544(ra) # 80005a38 <_Z11printStringPKc>
    80003c60:	00000613          	li	a2,0
    80003c64:	00a00593          	li	a1,10
    80003c68:	0009051b          	sext.w	a0,s2
    80003c6c:	00002097          	auipc	ra,0x2
    80003c70:	f7c080e7          	jalr	-132(ra) # 80005be8 <_Z8printIntiii>
    80003c74:	00005517          	auipc	a0,0x5
    80003c78:	7b450513          	addi	a0,a0,1972 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003c7c:	00002097          	auipc	ra,0x2
    80003c80:	dbc080e7          	jalr	-580(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003c84:	00000493          	li	s1,0
    80003c88:	f99ff06f          	j	80003c20 <_ZN7WorkerB11workerBodyBEPv+0x2c>
        }
    }
    printString("B finished!\n");
    80003c8c:	00005517          	auipc	a0,0x5
    80003c90:	55c50513          	addi	a0,a0,1372 # 800091e8 <_ZZ13printInteger1mE6digits+0x118>
    80003c94:	00002097          	auipc	ra,0x2
    80003c98:	da4080e7          	jalr	-604(ra) # 80005a38 <_Z11printStringPKc>
    finishedB = true;
    80003c9c:	00100793          	li	a5,1
    80003ca0:	00008717          	auipc	a4,0x8
    80003ca4:	f4f70ca3          	sb	a5,-167(a4) # 8000bbf9 <_ZL9finishedB>
    thread_dispatch();
    80003ca8:	ffffd097          	auipc	ra,0xffffd
    80003cac:	7ac080e7          	jalr	1964(ra) # 80001454 <thread_dispatch>
}
    80003cb0:	01813083          	ld	ra,24(sp)
    80003cb4:	01013403          	ld	s0,16(sp)
    80003cb8:	00813483          	ld	s1,8(sp)
    80003cbc:	00013903          	ld	s2,0(sp)
    80003cc0:	02010113          	addi	sp,sp,32
    80003cc4:	00008067          	ret

0000000080003cc8 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003cc8:	fe010113          	addi	sp,sp,-32
    80003ccc:	00113c23          	sd	ra,24(sp)
    80003cd0:	00813823          	sd	s0,16(sp)
    80003cd4:	00913423          	sd	s1,8(sp)
    80003cd8:	01213023          	sd	s2,0(sp)
    80003cdc:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003ce0:	00000493          	li	s1,0
    80003ce4:	0400006f          	j	80003d24 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003ce8:	00005517          	auipc	a0,0x5
    80003cec:	51050513          	addi	a0,a0,1296 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80003cf0:	00002097          	auipc	ra,0x2
    80003cf4:	d48080e7          	jalr	-696(ra) # 80005a38 <_Z11printStringPKc>
    80003cf8:	00000613          	li	a2,0
    80003cfc:	00a00593          	li	a1,10
    80003d00:	00048513          	mv	a0,s1
    80003d04:	00002097          	auipc	ra,0x2
    80003d08:	ee4080e7          	jalr	-284(ra) # 80005be8 <_Z8printIntiii>
    80003d0c:	00005517          	auipc	a0,0x5
    80003d10:	71c50513          	addi	a0,a0,1820 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003d14:	00002097          	auipc	ra,0x2
    80003d18:	d24080e7          	jalr	-732(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003d1c:	0014849b          	addiw	s1,s1,1
    80003d20:	0ff4f493          	andi	s1,s1,255
    80003d24:	00200793          	li	a5,2
    80003d28:	fc97f0e3          	bgeu	a5,s1,80003ce8 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80003d2c:	00005517          	auipc	a0,0x5
    80003d30:	4d450513          	addi	a0,a0,1236 # 80009200 <_ZZ13printInteger1mE6digits+0x130>
    80003d34:	00002097          	auipc	ra,0x2
    80003d38:	d04080e7          	jalr	-764(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003d3c:	00700313          	li	t1,7
    thread_dispatch();
    80003d40:	ffffd097          	auipc	ra,0xffffd
    80003d44:	714080e7          	jalr	1812(ra) # 80001454 <thread_dispatch>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003d48:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80003d4c:	00005517          	auipc	a0,0x5
    80003d50:	4c450513          	addi	a0,a0,1220 # 80009210 <_ZZ13printInteger1mE6digits+0x140>
    80003d54:	00002097          	auipc	ra,0x2
    80003d58:	ce4080e7          	jalr	-796(ra) # 80005a38 <_Z11printStringPKc>
    80003d5c:	00000613          	li	a2,0
    80003d60:	00a00593          	li	a1,10
    80003d64:	0009051b          	sext.w	a0,s2
    80003d68:	00002097          	auipc	ra,0x2
    80003d6c:	e80080e7          	jalr	-384(ra) # 80005be8 <_Z8printIntiii>
    80003d70:	00005517          	auipc	a0,0x5
    80003d74:	6b850513          	addi	a0,a0,1720 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003d78:	00002097          	auipc	ra,0x2
    80003d7c:	cc0080e7          	jalr	-832(ra) # 80005a38 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003d80:	00c00513          	li	a0,12
    80003d84:	00000097          	auipc	ra,0x0
    80003d88:	d30080e7          	jalr	-720(ra) # 80003ab4 <_ZL9fibonaccim>
    80003d8c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003d90:	00005517          	auipc	a0,0x5
    80003d94:	48850513          	addi	a0,a0,1160 # 80009218 <_ZZ13printInteger1mE6digits+0x148>
    80003d98:	00002097          	auipc	ra,0x2
    80003d9c:	ca0080e7          	jalr	-864(ra) # 80005a38 <_Z11printStringPKc>
    80003da0:	00000613          	li	a2,0
    80003da4:	00a00593          	li	a1,10
    80003da8:	0009051b          	sext.w	a0,s2
    80003dac:	00002097          	auipc	ra,0x2
    80003db0:	e3c080e7          	jalr	-452(ra) # 80005be8 <_Z8printIntiii>
    80003db4:	00005517          	auipc	a0,0x5
    80003db8:	67450513          	addi	a0,a0,1652 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003dbc:	00002097          	auipc	ra,0x2
    80003dc0:	c7c080e7          	jalr	-900(ra) # 80005a38 <_Z11printStringPKc>
    80003dc4:	0400006f          	j	80003e04 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003dc8:	00005517          	auipc	a0,0x5
    80003dcc:	43050513          	addi	a0,a0,1072 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80003dd0:	00002097          	auipc	ra,0x2
    80003dd4:	c68080e7          	jalr	-920(ra) # 80005a38 <_Z11printStringPKc>
    80003dd8:	00000613          	li	a2,0
    80003ddc:	00a00593          	li	a1,10
    80003de0:	00048513          	mv	a0,s1
    80003de4:	00002097          	auipc	ra,0x2
    80003de8:	e04080e7          	jalr	-508(ra) # 80005be8 <_Z8printIntiii>
    80003dec:	00005517          	auipc	a0,0x5
    80003df0:	63c50513          	addi	a0,a0,1596 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003df4:	00002097          	auipc	ra,0x2
    80003df8:	c44080e7          	jalr	-956(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003dfc:	0014849b          	addiw	s1,s1,1
    80003e00:	0ff4f493          	andi	s1,s1,255
    80003e04:	00500793          	li	a5,5
    80003e08:	fc97f0e3          	bgeu	a5,s1,80003dc8 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("C finished!\n");
    80003e0c:	00005517          	auipc	a0,0x5
    80003e10:	41c50513          	addi	a0,a0,1052 # 80009228 <_ZZ13printInteger1mE6digits+0x158>
    80003e14:	00002097          	auipc	ra,0x2
    80003e18:	c24080e7          	jalr	-988(ra) # 80005a38 <_Z11printStringPKc>
    finishedC = true;
    80003e1c:	00100793          	li	a5,1
    80003e20:	00008717          	auipc	a4,0x8
    80003e24:	dcf70d23          	sb	a5,-550(a4) # 8000bbfa <_ZL9finishedC>
    thread_dispatch();
    80003e28:	ffffd097          	auipc	ra,0xffffd
    80003e2c:	62c080e7          	jalr	1580(ra) # 80001454 <thread_dispatch>
}
    80003e30:	01813083          	ld	ra,24(sp)
    80003e34:	01013403          	ld	s0,16(sp)
    80003e38:	00813483          	ld	s1,8(sp)
    80003e3c:	00013903          	ld	s2,0(sp)
    80003e40:	02010113          	addi	sp,sp,32
    80003e44:	00008067          	ret

0000000080003e48 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003e48:	fe010113          	addi	sp,sp,-32
    80003e4c:	00113c23          	sd	ra,24(sp)
    80003e50:	00813823          	sd	s0,16(sp)
    80003e54:	00913423          	sd	s1,8(sp)
    80003e58:	01213023          	sd	s2,0(sp)
    80003e5c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003e60:	00a00493          	li	s1,10
    80003e64:	0400006f          	j	80003ea4 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003e68:	00005517          	auipc	a0,0x5
    80003e6c:	3d050513          	addi	a0,a0,976 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    80003e70:	00002097          	auipc	ra,0x2
    80003e74:	bc8080e7          	jalr	-1080(ra) # 80005a38 <_Z11printStringPKc>
    80003e78:	00000613          	li	a2,0
    80003e7c:	00a00593          	li	a1,10
    80003e80:	00048513          	mv	a0,s1
    80003e84:	00002097          	auipc	ra,0x2
    80003e88:	d64080e7          	jalr	-668(ra) # 80005be8 <_Z8printIntiii>
    80003e8c:	00005517          	auipc	a0,0x5
    80003e90:	59c50513          	addi	a0,a0,1436 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003e94:	00002097          	auipc	ra,0x2
    80003e98:	ba4080e7          	jalr	-1116(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003e9c:	0014849b          	addiw	s1,s1,1
    80003ea0:	0ff4f493          	andi	s1,s1,255
    80003ea4:	00c00793          	li	a5,12
    80003ea8:	fc97f0e3          	bgeu	a5,s1,80003e68 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003eac:	00005517          	auipc	a0,0x5
    80003eb0:	39450513          	addi	a0,a0,916 # 80009240 <_ZZ13printInteger1mE6digits+0x170>
    80003eb4:	00002097          	auipc	ra,0x2
    80003eb8:	b84080e7          	jalr	-1148(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003ebc:	00500313          	li	t1,5
    thread_dispatch();
    80003ec0:	ffffd097          	auipc	ra,0xffffd
    80003ec4:	594080e7          	jalr	1428(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    80003ec8:	01000513          	li	a0,16
    80003ecc:	00000097          	auipc	ra,0x0
    80003ed0:	be8080e7          	jalr	-1048(ra) # 80003ab4 <_ZL9fibonaccim>
    80003ed4:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003ed8:	00005517          	auipc	a0,0x5
    80003edc:	37850513          	addi	a0,a0,888 # 80009250 <_ZZ13printInteger1mE6digits+0x180>
    80003ee0:	00002097          	auipc	ra,0x2
    80003ee4:	b58080e7          	jalr	-1192(ra) # 80005a38 <_Z11printStringPKc>
    80003ee8:	00000613          	li	a2,0
    80003eec:	00a00593          	li	a1,10
    80003ef0:	0009051b          	sext.w	a0,s2
    80003ef4:	00002097          	auipc	ra,0x2
    80003ef8:	cf4080e7          	jalr	-780(ra) # 80005be8 <_Z8printIntiii>
    80003efc:	00005517          	auipc	a0,0x5
    80003f00:	52c50513          	addi	a0,a0,1324 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003f04:	00002097          	auipc	ra,0x2
    80003f08:	b34080e7          	jalr	-1228(ra) # 80005a38 <_Z11printStringPKc>
    80003f0c:	0400006f          	j	80003f4c <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003f10:	00005517          	auipc	a0,0x5
    80003f14:	32850513          	addi	a0,a0,808 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    80003f18:	00002097          	auipc	ra,0x2
    80003f1c:	b20080e7          	jalr	-1248(ra) # 80005a38 <_Z11printStringPKc>
    80003f20:	00000613          	li	a2,0
    80003f24:	00a00593          	li	a1,10
    80003f28:	00048513          	mv	a0,s1
    80003f2c:	00002097          	auipc	ra,0x2
    80003f30:	cbc080e7          	jalr	-836(ra) # 80005be8 <_Z8printIntiii>
    80003f34:	00005517          	auipc	a0,0x5
    80003f38:	4f450513          	addi	a0,a0,1268 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80003f3c:	00002097          	auipc	ra,0x2
    80003f40:	afc080e7          	jalr	-1284(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003f44:	0014849b          	addiw	s1,s1,1
    80003f48:	0ff4f493          	andi	s1,s1,255
    80003f4c:	00f00793          	li	a5,15
    80003f50:	fc97f0e3          	bgeu	a5,s1,80003f10 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003f54:	00005517          	auipc	a0,0x5
    80003f58:	30c50513          	addi	a0,a0,780 # 80009260 <_ZZ13printInteger1mE6digits+0x190>
    80003f5c:	00002097          	auipc	ra,0x2
    80003f60:	adc080e7          	jalr	-1316(ra) # 80005a38 <_Z11printStringPKc>
    finishedD = true;
    80003f64:	00100793          	li	a5,1
    80003f68:	00008717          	auipc	a4,0x8
    80003f6c:	c8f709a3          	sb	a5,-877(a4) # 8000bbfb <_ZL9finishedD>
    thread_dispatch();
    80003f70:	ffffd097          	auipc	ra,0xffffd
    80003f74:	4e4080e7          	jalr	1252(ra) # 80001454 <thread_dispatch>
}
    80003f78:	01813083          	ld	ra,24(sp)
    80003f7c:	01013403          	ld	s0,16(sp)
    80003f80:	00813483          	ld	s1,8(sp)
    80003f84:	00013903          	ld	s2,0(sp)
    80003f88:	02010113          	addi	sp,sp,32
    80003f8c:	00008067          	ret

0000000080003f90 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003f90:	fc010113          	addi	sp,sp,-64
    80003f94:	02113c23          	sd	ra,56(sp)
    80003f98:	02813823          	sd	s0,48(sp)
    80003f9c:	02913423          	sd	s1,40(sp)
    80003fa0:	03213023          	sd	s2,32(sp)
    80003fa4:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003fa8:	02000513          	li	a0,32
    80003fac:	ffffe097          	auipc	ra,0xffffe
    80003fb0:	ba4080e7          	jalr	-1116(ra) # 80001b50 <_Znwm>
    80003fb4:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003fb8:	ffffe097          	auipc	ra,0xffffe
    80003fbc:	dfc080e7          	jalr	-516(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80003fc0:	00008797          	auipc	a5,0x8
    80003fc4:	92078793          	addi	a5,a5,-1760 # 8000b8e0 <_ZTV7WorkerA+0x10>
    80003fc8:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80003fcc:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003fd0:	00005517          	auipc	a0,0x5
    80003fd4:	2a050513          	addi	a0,a0,672 # 80009270 <_ZZ13printInteger1mE6digits+0x1a0>
    80003fd8:	00002097          	auipc	ra,0x2
    80003fdc:	a60080e7          	jalr	-1440(ra) # 80005a38 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80003fe0:	02000513          	li	a0,32
    80003fe4:	ffffe097          	auipc	ra,0xffffe
    80003fe8:	b6c080e7          	jalr	-1172(ra) # 80001b50 <_Znwm>
    80003fec:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003ff0:	ffffe097          	auipc	ra,0xffffe
    80003ff4:	dc4080e7          	jalr	-572(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80003ff8:	00008797          	auipc	a5,0x8
    80003ffc:	91078793          	addi	a5,a5,-1776 # 8000b908 <_ZTV7WorkerB+0x10>
    80004000:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80004004:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80004008:	00005517          	auipc	a0,0x5
    8000400c:	28050513          	addi	a0,a0,640 # 80009288 <_ZZ13printInteger1mE6digits+0x1b8>
    80004010:	00002097          	auipc	ra,0x2
    80004014:	a28080e7          	jalr	-1496(ra) # 80005a38 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80004018:	02000513          	li	a0,32
    8000401c:	ffffe097          	auipc	ra,0xffffe
    80004020:	b34080e7          	jalr	-1228(ra) # 80001b50 <_Znwm>
    80004024:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80004028:	ffffe097          	auipc	ra,0xffffe
    8000402c:	d8c080e7          	jalr	-628(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80004030:	00008797          	auipc	a5,0x8
    80004034:	90078793          	addi	a5,a5,-1792 # 8000b930 <_ZTV7WorkerC+0x10>
    80004038:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    8000403c:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80004040:	00005517          	auipc	a0,0x5
    80004044:	26050513          	addi	a0,a0,608 # 800092a0 <_ZZ13printInteger1mE6digits+0x1d0>
    80004048:	00002097          	auipc	ra,0x2
    8000404c:	9f0080e7          	jalr	-1552(ra) # 80005a38 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80004050:	02000513          	li	a0,32
    80004054:	ffffe097          	auipc	ra,0xffffe
    80004058:	afc080e7          	jalr	-1284(ra) # 80001b50 <_Znwm>
    8000405c:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80004060:	ffffe097          	auipc	ra,0xffffe
    80004064:	d54080e7          	jalr	-684(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80004068:	00008797          	auipc	a5,0x8
    8000406c:	8f078793          	addi	a5,a5,-1808 # 8000b958 <_ZTV7WorkerD+0x10>
    80004070:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80004074:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80004078:	00005517          	auipc	a0,0x5
    8000407c:	24050513          	addi	a0,a0,576 # 800092b8 <_ZZ13printInteger1mE6digits+0x1e8>
    80004080:	00002097          	auipc	ra,0x2
    80004084:	9b8080e7          	jalr	-1608(ra) # 80005a38 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80004088:	00000493          	li	s1,0
    8000408c:	00300793          	li	a5,3
    80004090:	0297c663          	blt	a5,s1,800040bc <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80004094:	00349793          	slli	a5,s1,0x3
    80004098:	fe040713          	addi	a4,s0,-32
    8000409c:	00f707b3          	add	a5,a4,a5
    800040a0:	fe07b503          	ld	a0,-32(a5)
    800040a4:	ffffe097          	auipc	ra,0xffffe
    800040a8:	c94080e7          	jalr	-876(ra) # 80001d38 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    800040ac:	0014849b          	addiw	s1,s1,1
    800040b0:	fddff06f          	j	8000408c <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    800040b4:	ffffe097          	auipc	ra,0xffffe
    800040b8:	cd8080e7          	jalr	-808(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800040bc:	00008797          	auipc	a5,0x8
    800040c0:	b3c7c783          	lbu	a5,-1220(a5) # 8000bbf8 <_ZL9finishedA>
    800040c4:	fe0788e3          	beqz	a5,800040b4 <_Z20Threads_CPP_API_testv+0x124>
    800040c8:	00008797          	auipc	a5,0x8
    800040cc:	b317c783          	lbu	a5,-1231(a5) # 8000bbf9 <_ZL9finishedB>
    800040d0:	fe0782e3          	beqz	a5,800040b4 <_Z20Threads_CPP_API_testv+0x124>
    800040d4:	00008797          	auipc	a5,0x8
    800040d8:	b267c783          	lbu	a5,-1242(a5) # 8000bbfa <_ZL9finishedC>
    800040dc:	fc078ce3          	beqz	a5,800040b4 <_Z20Threads_CPP_API_testv+0x124>
    800040e0:	00008797          	auipc	a5,0x8
    800040e4:	b1b7c783          	lbu	a5,-1253(a5) # 8000bbfb <_ZL9finishedD>
    800040e8:	fc0786e3          	beqz	a5,800040b4 <_Z20Threads_CPP_API_testv+0x124>
    800040ec:	fc040493          	addi	s1,s0,-64
    800040f0:	0080006f          	j	800040f8 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    800040f4:	00848493          	addi	s1,s1,8
    800040f8:	fe040793          	addi	a5,s0,-32
    800040fc:	08f48663          	beq	s1,a5,80004188 <_Z20Threads_CPP_API_testv+0x1f8>
    80004100:	0004b503          	ld	a0,0(s1)
    80004104:	fe0508e3          	beqz	a0,800040f4 <_Z20Threads_CPP_API_testv+0x164>
    80004108:	00053783          	ld	a5,0(a0)
    8000410c:	0087b783          	ld	a5,8(a5)
    80004110:	000780e7          	jalr	a5
    80004114:	fe1ff06f          	j	800040f4 <_Z20Threads_CPP_API_testv+0x164>
    80004118:	00050913          	mv	s2,a0
    threads[0] = new WorkerA();
    8000411c:	00048513          	mv	a0,s1
    80004120:	ffffe097          	auipc	ra,0xffffe
    80004124:	a80080e7          	jalr	-1408(ra) # 80001ba0 <_ZdlPv>
    80004128:	00090513          	mv	a0,s2
    8000412c:	00009097          	auipc	ra,0x9
    80004130:	bdc080e7          	jalr	-1060(ra) # 8000cd08 <_Unwind_Resume>
    80004134:	00050913          	mv	s2,a0
    threads[1] = new WorkerB();
    80004138:	00048513          	mv	a0,s1
    8000413c:	ffffe097          	auipc	ra,0xffffe
    80004140:	a64080e7          	jalr	-1436(ra) # 80001ba0 <_ZdlPv>
    80004144:	00090513          	mv	a0,s2
    80004148:	00009097          	auipc	ra,0x9
    8000414c:	bc0080e7          	jalr	-1088(ra) # 8000cd08 <_Unwind_Resume>
    80004150:	00050913          	mv	s2,a0
    threads[2] = new WorkerC();
    80004154:	00048513          	mv	a0,s1
    80004158:	ffffe097          	auipc	ra,0xffffe
    8000415c:	a48080e7          	jalr	-1464(ra) # 80001ba0 <_ZdlPv>
    80004160:	00090513          	mv	a0,s2
    80004164:	00009097          	auipc	ra,0x9
    80004168:	ba4080e7          	jalr	-1116(ra) # 8000cd08 <_Unwind_Resume>
    8000416c:	00050913          	mv	s2,a0
    threads[3] = new WorkerD();
    80004170:	00048513          	mv	a0,s1
    80004174:	ffffe097          	auipc	ra,0xffffe
    80004178:	a2c080e7          	jalr	-1492(ra) # 80001ba0 <_ZdlPv>
    8000417c:	00090513          	mv	a0,s2
    80004180:	00009097          	auipc	ra,0x9
    80004184:	b88080e7          	jalr	-1144(ra) # 8000cd08 <_Unwind_Resume>
}
    80004188:	03813083          	ld	ra,56(sp)
    8000418c:	03013403          	ld	s0,48(sp)
    80004190:	02813483          	ld	s1,40(sp)
    80004194:	02013903          	ld	s2,32(sp)
    80004198:	04010113          	addi	sp,sp,64
    8000419c:	00008067          	ret

00000000800041a0 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800041a0:	ff010113          	addi	sp,sp,-16
    800041a4:	00113423          	sd	ra,8(sp)
    800041a8:	00813023          	sd	s0,0(sp)
    800041ac:	01010413          	addi	s0,sp,16
    800041b0:	00007797          	auipc	a5,0x7
    800041b4:	73078793          	addi	a5,a5,1840 # 8000b8e0 <_ZTV7WorkerA+0x10>
    800041b8:	00f53023          	sd	a5,0(a0)
    800041bc:	ffffe097          	auipc	ra,0xffffe
    800041c0:	a34080e7          	jalr	-1484(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    800041c4:	00813083          	ld	ra,8(sp)
    800041c8:	00013403          	ld	s0,0(sp)
    800041cc:	01010113          	addi	sp,sp,16
    800041d0:	00008067          	ret

00000000800041d4 <_ZN7WorkerAD0Ev>:
    800041d4:	fe010113          	addi	sp,sp,-32
    800041d8:	00113c23          	sd	ra,24(sp)
    800041dc:	00813823          	sd	s0,16(sp)
    800041e0:	00913423          	sd	s1,8(sp)
    800041e4:	02010413          	addi	s0,sp,32
    800041e8:	00050493          	mv	s1,a0
    800041ec:	00007797          	auipc	a5,0x7
    800041f0:	6f478793          	addi	a5,a5,1780 # 8000b8e0 <_ZTV7WorkerA+0x10>
    800041f4:	00f53023          	sd	a5,0(a0)
    800041f8:	ffffe097          	auipc	ra,0xffffe
    800041fc:	9f8080e7          	jalr	-1544(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004200:	00048513          	mv	a0,s1
    80004204:	ffffe097          	auipc	ra,0xffffe
    80004208:	99c080e7          	jalr	-1636(ra) # 80001ba0 <_ZdlPv>
    8000420c:	01813083          	ld	ra,24(sp)
    80004210:	01013403          	ld	s0,16(sp)
    80004214:	00813483          	ld	s1,8(sp)
    80004218:	02010113          	addi	sp,sp,32
    8000421c:	00008067          	ret

0000000080004220 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80004220:	ff010113          	addi	sp,sp,-16
    80004224:	00113423          	sd	ra,8(sp)
    80004228:	00813023          	sd	s0,0(sp)
    8000422c:	01010413          	addi	s0,sp,16
    80004230:	00007797          	auipc	a5,0x7
    80004234:	6d878793          	addi	a5,a5,1752 # 8000b908 <_ZTV7WorkerB+0x10>
    80004238:	00f53023          	sd	a5,0(a0)
    8000423c:	ffffe097          	auipc	ra,0xffffe
    80004240:	9b4080e7          	jalr	-1612(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004244:	00813083          	ld	ra,8(sp)
    80004248:	00013403          	ld	s0,0(sp)
    8000424c:	01010113          	addi	sp,sp,16
    80004250:	00008067          	ret

0000000080004254 <_ZN7WorkerBD0Ev>:
    80004254:	fe010113          	addi	sp,sp,-32
    80004258:	00113c23          	sd	ra,24(sp)
    8000425c:	00813823          	sd	s0,16(sp)
    80004260:	00913423          	sd	s1,8(sp)
    80004264:	02010413          	addi	s0,sp,32
    80004268:	00050493          	mv	s1,a0
    8000426c:	00007797          	auipc	a5,0x7
    80004270:	69c78793          	addi	a5,a5,1692 # 8000b908 <_ZTV7WorkerB+0x10>
    80004274:	00f53023          	sd	a5,0(a0)
    80004278:	ffffe097          	auipc	ra,0xffffe
    8000427c:	978080e7          	jalr	-1672(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004280:	00048513          	mv	a0,s1
    80004284:	ffffe097          	auipc	ra,0xffffe
    80004288:	91c080e7          	jalr	-1764(ra) # 80001ba0 <_ZdlPv>
    8000428c:	01813083          	ld	ra,24(sp)
    80004290:	01013403          	ld	s0,16(sp)
    80004294:	00813483          	ld	s1,8(sp)
    80004298:	02010113          	addi	sp,sp,32
    8000429c:	00008067          	ret

00000000800042a0 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800042a0:	ff010113          	addi	sp,sp,-16
    800042a4:	00113423          	sd	ra,8(sp)
    800042a8:	00813023          	sd	s0,0(sp)
    800042ac:	01010413          	addi	s0,sp,16
    800042b0:	00007797          	auipc	a5,0x7
    800042b4:	68078793          	addi	a5,a5,1664 # 8000b930 <_ZTV7WorkerC+0x10>
    800042b8:	00f53023          	sd	a5,0(a0)
    800042bc:	ffffe097          	auipc	ra,0xffffe
    800042c0:	934080e7          	jalr	-1740(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    800042c4:	00813083          	ld	ra,8(sp)
    800042c8:	00013403          	ld	s0,0(sp)
    800042cc:	01010113          	addi	sp,sp,16
    800042d0:	00008067          	ret

00000000800042d4 <_ZN7WorkerCD0Ev>:
    800042d4:	fe010113          	addi	sp,sp,-32
    800042d8:	00113c23          	sd	ra,24(sp)
    800042dc:	00813823          	sd	s0,16(sp)
    800042e0:	00913423          	sd	s1,8(sp)
    800042e4:	02010413          	addi	s0,sp,32
    800042e8:	00050493          	mv	s1,a0
    800042ec:	00007797          	auipc	a5,0x7
    800042f0:	64478793          	addi	a5,a5,1604 # 8000b930 <_ZTV7WorkerC+0x10>
    800042f4:	00f53023          	sd	a5,0(a0)
    800042f8:	ffffe097          	auipc	ra,0xffffe
    800042fc:	8f8080e7          	jalr	-1800(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004300:	00048513          	mv	a0,s1
    80004304:	ffffe097          	auipc	ra,0xffffe
    80004308:	89c080e7          	jalr	-1892(ra) # 80001ba0 <_ZdlPv>
    8000430c:	01813083          	ld	ra,24(sp)
    80004310:	01013403          	ld	s0,16(sp)
    80004314:	00813483          	ld	s1,8(sp)
    80004318:	02010113          	addi	sp,sp,32
    8000431c:	00008067          	ret

0000000080004320 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80004320:	ff010113          	addi	sp,sp,-16
    80004324:	00113423          	sd	ra,8(sp)
    80004328:	00813023          	sd	s0,0(sp)
    8000432c:	01010413          	addi	s0,sp,16
    80004330:	00007797          	auipc	a5,0x7
    80004334:	62878793          	addi	a5,a5,1576 # 8000b958 <_ZTV7WorkerD+0x10>
    80004338:	00f53023          	sd	a5,0(a0)
    8000433c:	ffffe097          	auipc	ra,0xffffe
    80004340:	8b4080e7          	jalr	-1868(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004344:	00813083          	ld	ra,8(sp)
    80004348:	00013403          	ld	s0,0(sp)
    8000434c:	01010113          	addi	sp,sp,16
    80004350:	00008067          	ret

0000000080004354 <_ZN7WorkerDD0Ev>:
    80004354:	fe010113          	addi	sp,sp,-32
    80004358:	00113c23          	sd	ra,24(sp)
    8000435c:	00813823          	sd	s0,16(sp)
    80004360:	00913423          	sd	s1,8(sp)
    80004364:	02010413          	addi	s0,sp,32
    80004368:	00050493          	mv	s1,a0
    8000436c:	00007797          	auipc	a5,0x7
    80004370:	5ec78793          	addi	a5,a5,1516 # 8000b958 <_ZTV7WorkerD+0x10>
    80004374:	00f53023          	sd	a5,0(a0)
    80004378:	ffffe097          	auipc	ra,0xffffe
    8000437c:	878080e7          	jalr	-1928(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004380:	00048513          	mv	a0,s1
    80004384:	ffffe097          	auipc	ra,0xffffe
    80004388:	81c080e7          	jalr	-2020(ra) # 80001ba0 <_ZdlPv>
    8000438c:	01813083          	ld	ra,24(sp)
    80004390:	01013403          	ld	s0,16(sp)
    80004394:	00813483          	ld	s1,8(sp)
    80004398:	02010113          	addi	sp,sp,32
    8000439c:	00008067          	ret

00000000800043a0 <_ZN7WorkerA3runEv>:
    void run() override {
    800043a0:	ff010113          	addi	sp,sp,-16
    800043a4:	00113423          	sd	ra,8(sp)
    800043a8:	00813023          	sd	s0,0(sp)
    800043ac:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    800043b0:	00000593          	li	a1,0
    800043b4:	fffff097          	auipc	ra,0xfffff
    800043b8:	774080e7          	jalr	1908(ra) # 80003b28 <_ZN7WorkerA11workerBodyAEPv>
    }
    800043bc:	00813083          	ld	ra,8(sp)
    800043c0:	00013403          	ld	s0,0(sp)
    800043c4:	01010113          	addi	sp,sp,16
    800043c8:	00008067          	ret

00000000800043cc <_ZN7WorkerB3runEv>:
    void run() override {
    800043cc:	ff010113          	addi	sp,sp,-16
    800043d0:	00113423          	sd	ra,8(sp)
    800043d4:	00813023          	sd	s0,0(sp)
    800043d8:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    800043dc:	00000593          	li	a1,0
    800043e0:	00000097          	auipc	ra,0x0
    800043e4:	814080e7          	jalr	-2028(ra) # 80003bf4 <_ZN7WorkerB11workerBodyBEPv>
    }
    800043e8:	00813083          	ld	ra,8(sp)
    800043ec:	00013403          	ld	s0,0(sp)
    800043f0:	01010113          	addi	sp,sp,16
    800043f4:	00008067          	ret

00000000800043f8 <_ZN7WorkerC3runEv>:
    void run() override {
    800043f8:	ff010113          	addi	sp,sp,-16
    800043fc:	00113423          	sd	ra,8(sp)
    80004400:	00813023          	sd	s0,0(sp)
    80004404:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004408:	00000593          	li	a1,0
    8000440c:	00000097          	auipc	ra,0x0
    80004410:	8bc080e7          	jalr	-1860(ra) # 80003cc8 <_ZN7WorkerC11workerBodyCEPv>
    }
    80004414:	00813083          	ld	ra,8(sp)
    80004418:	00013403          	ld	s0,0(sp)
    8000441c:	01010113          	addi	sp,sp,16
    80004420:	00008067          	ret

0000000080004424 <_ZN7WorkerD3runEv>:
    void run() override {
    80004424:	ff010113          	addi	sp,sp,-16
    80004428:	00113423          	sd	ra,8(sp)
    8000442c:	00813023          	sd	s0,0(sp)
    80004430:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004434:	00000593          	li	a1,0
    80004438:	00000097          	auipc	ra,0x0
    8000443c:	a10080e7          	jalr	-1520(ra) # 80003e48 <_ZN7WorkerD11workerBodyDEPv>
    }
    80004440:	00813083          	ld	ra,8(sp)
    80004444:	00013403          	ld	s0,0(sp)
    80004448:	01010113          	addi	sp,sp,16
    8000444c:	00008067          	ret

0000000080004450 <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    80004450:	f8010113          	addi	sp,sp,-128
    80004454:	06113c23          	sd	ra,120(sp)
    80004458:	06813823          	sd	s0,112(sp)
    8000445c:	06913423          	sd	s1,104(sp)
    80004460:	07213023          	sd	s2,96(sp)
    80004464:	05313c23          	sd	s3,88(sp)
    80004468:	05413823          	sd	s4,80(sp)
    8000446c:	05513423          	sd	s5,72(sp)
    80004470:	05613023          	sd	s6,64(sp)
    80004474:	03713c23          	sd	s7,56(sp)
    80004478:	03813823          	sd	s8,48(sp)
    8000447c:	03913423          	sd	s9,40(sp)
    80004480:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    80004484:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    80004488:	00005517          	auipc	a0,0x5
    8000448c:	c5850513          	addi	a0,a0,-936 # 800090e0 <_ZZ13printInteger1mE6digits+0x10>
    80004490:	00001097          	auipc	ra,0x1
    80004494:	5a8080e7          	jalr	1448(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    80004498:	01e00593          	li	a1,30
    8000449c:	f8040493          	addi	s1,s0,-128
    800044a0:	00048513          	mv	a0,s1
    800044a4:	00001097          	auipc	ra,0x1
    800044a8:	61c080e7          	jalr	1564(ra) # 80005ac0 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800044ac:	00048513          	mv	a0,s1
    800044b0:	00001097          	auipc	ra,0x1
    800044b4:	6e8080e7          	jalr	1768(ra) # 80005b98 <_Z11stringToIntPKc>
    800044b8:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800044bc:	00005517          	auipc	a0,0x5
    800044c0:	c4450513          	addi	a0,a0,-956 # 80009100 <_ZZ13printInteger1mE6digits+0x30>
    800044c4:	00001097          	auipc	ra,0x1
    800044c8:	574080e7          	jalr	1396(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    800044cc:	01e00593          	li	a1,30
    800044d0:	00048513          	mv	a0,s1
    800044d4:	00001097          	auipc	ra,0x1
    800044d8:	5ec080e7          	jalr	1516(ra) # 80005ac0 <_Z9getStringPci>
    n = stringToInt(input);
    800044dc:	00048513          	mv	a0,s1
    800044e0:	00001097          	auipc	ra,0x1
    800044e4:	6b8080e7          	jalr	1720(ra) # 80005b98 <_Z11stringToIntPKc>
    800044e8:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    800044ec:	00005517          	auipc	a0,0x5
    800044f0:	c3450513          	addi	a0,a0,-972 # 80009120 <_ZZ13printInteger1mE6digits+0x50>
    800044f4:	00001097          	auipc	ra,0x1
    800044f8:	544080e7          	jalr	1348(ra) # 80005a38 <_Z11printStringPKc>
    printInt(threadNum);
    800044fc:	00000613          	li	a2,0
    80004500:	00a00593          	li	a1,10
    80004504:	00098513          	mv	a0,s3
    80004508:	00001097          	auipc	ra,0x1
    8000450c:	6e0080e7          	jalr	1760(ra) # 80005be8 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80004510:	00005517          	auipc	a0,0x5
    80004514:	c2850513          	addi	a0,a0,-984 # 80009138 <_ZZ13printInteger1mE6digits+0x68>
    80004518:	00001097          	auipc	ra,0x1
    8000451c:	520080e7          	jalr	1312(ra) # 80005a38 <_Z11printStringPKc>
    printInt(n);
    80004520:	00000613          	li	a2,0
    80004524:	00a00593          	li	a1,10
    80004528:	00048513          	mv	a0,s1
    8000452c:	00001097          	auipc	ra,0x1
    80004530:	6bc080e7          	jalr	1724(ra) # 80005be8 <_Z8printIntiii>
    printString(".\n");
    80004534:	00005517          	auipc	a0,0x5
    80004538:	c1c50513          	addi	a0,a0,-996 # 80009150 <_ZZ13printInteger1mE6digits+0x80>
    8000453c:	00001097          	auipc	ra,0x1
    80004540:	4fc080e7          	jalr	1276(ra) # 80005a38 <_Z11printStringPKc>
    if (threadNum > n) {
    80004544:	0334c463          	blt	s1,s3,8000456c <_Z20testConsumerProducerv+0x11c>
    } else if (threadNum < 1) {
    80004548:	03305c63          	blez	s3,80004580 <_Z20testConsumerProducerv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    8000454c:	03800513          	li	a0,56
    80004550:	ffffd097          	auipc	ra,0xffffd
    80004554:	600080e7          	jalr	1536(ra) # 80001b50 <_Znwm>
    80004558:	00050a93          	mv	s5,a0
    8000455c:	00048593          	mv	a1,s1
    80004560:	00001097          	auipc	ra,0x1
    80004564:	7a8080e7          	jalr	1960(ra) # 80005d08 <_ZN9BufferCPPC1Ei>
    80004568:	0300006f          	j	80004598 <_Z20testConsumerProducerv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    8000456c:	00005517          	auipc	a0,0x5
    80004570:	bec50513          	addi	a0,a0,-1044 # 80009158 <_ZZ13printInteger1mE6digits+0x88>
    80004574:	00001097          	auipc	ra,0x1
    80004578:	4c4080e7          	jalr	1220(ra) # 80005a38 <_Z11printStringPKc>
        return;
    8000457c:	0140006f          	j	80004590 <_Z20testConsumerProducerv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80004580:	00005517          	auipc	a0,0x5
    80004584:	c1850513          	addi	a0,a0,-1000 # 80009198 <_ZZ13printInteger1mE6digits+0xc8>
    80004588:	00001097          	auipc	ra,0x1
    8000458c:	4b0080e7          	jalr	1200(ra) # 80005a38 <_Z11printStringPKc>
        return;
    80004590:	000c0113          	mv	sp,s8
    80004594:	2140006f          	j	800047a8 <_Z20testConsumerProducerv+0x358>
    waitForAll = new Semaphore(0);
    80004598:	01000513          	li	a0,16
    8000459c:	ffffd097          	auipc	ra,0xffffd
    800045a0:	5b4080e7          	jalr	1460(ra) # 80001b50 <_Znwm>
    800045a4:	00050913          	mv	s2,a0
    800045a8:	00000593          	li	a1,0
    800045ac:	ffffe097          	auipc	ra,0xffffe
    800045b0:	860080e7          	jalr	-1952(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    800045b4:	00007797          	auipc	a5,0x7
    800045b8:	6527ba23          	sd	s2,1620(a5) # 8000bc08 <_ZL10waitForAll>
    Thread *producers[threadNum];
    800045bc:	00399793          	slli	a5,s3,0x3
    800045c0:	00f78793          	addi	a5,a5,15
    800045c4:	ff07f793          	andi	a5,a5,-16
    800045c8:	40f10133          	sub	sp,sp,a5
    800045cc:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    800045d0:	0019871b          	addiw	a4,s3,1
    800045d4:	00171793          	slli	a5,a4,0x1
    800045d8:	00e787b3          	add	a5,a5,a4
    800045dc:	00379793          	slli	a5,a5,0x3
    800045e0:	00f78793          	addi	a5,a5,15
    800045e4:	ff07f793          	andi	a5,a5,-16
    800045e8:	40f10133          	sub	sp,sp,a5
    800045ec:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    800045f0:	00199493          	slli	s1,s3,0x1
    800045f4:	013484b3          	add	s1,s1,s3
    800045f8:	00349493          	slli	s1,s1,0x3
    800045fc:	009b04b3          	add	s1,s6,s1
    80004600:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    80004604:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    80004608:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    8000460c:	02800513          	li	a0,40
    80004610:	ffffd097          	auipc	ra,0xffffd
    80004614:	540080e7          	jalr	1344(ra) # 80001b50 <_Znwm>
    80004618:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    8000461c:	ffffd097          	auipc	ra,0xffffd
    80004620:	798080e7          	jalr	1944(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80004624:	00007797          	auipc	a5,0x7
    80004628:	3ac78793          	addi	a5,a5,940 # 8000b9d0 <_ZTV8Consumer+0x10>
    8000462c:	00fbb023          	sd	a5,0(s7)
    80004630:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80004634:	000b8513          	mv	a0,s7
    80004638:	ffffd097          	auipc	ra,0xffffd
    8000463c:	700080e7          	jalr	1792(ra) # 80001d38 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80004640:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80004644:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80004648:	00007797          	auipc	a5,0x7
    8000464c:	5c07b783          	ld	a5,1472(a5) # 8000bc08 <_ZL10waitForAll>
    80004650:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004654:	02800513          	li	a0,40
    80004658:	ffffd097          	auipc	ra,0xffffd
    8000465c:	4f8080e7          	jalr	1272(ra) # 80001b50 <_Znwm>
    80004660:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80004664:	ffffd097          	auipc	ra,0xffffd
    80004668:	750080e7          	jalr	1872(ra) # 80001db4 <_ZN6ThreadC1Ev>
    8000466c:	00007797          	auipc	a5,0x7
    80004670:	31478793          	addi	a5,a5,788 # 8000b980 <_ZTV16ProducerKeyborad+0x10>
    80004674:	00f4b023          	sd	a5,0(s1)
    80004678:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    8000467c:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80004680:	00048513          	mv	a0,s1
    80004684:	ffffd097          	auipc	ra,0xffffd
    80004688:	6b4080e7          	jalr	1716(ra) # 80001d38 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    8000468c:	00100913          	li	s2,1
    80004690:	0300006f          	j	800046c0 <_Z20testConsumerProducerv+0x270>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80004694:	00007797          	auipc	a5,0x7
    80004698:	31478793          	addi	a5,a5,788 # 8000b9a8 <_ZTV8Producer+0x10>
    8000469c:	00fcb023          	sd	a5,0(s9)
    800046a0:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    800046a4:	00391793          	slli	a5,s2,0x3
    800046a8:	00fa07b3          	add	a5,s4,a5
    800046ac:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    800046b0:	000c8513          	mv	a0,s9
    800046b4:	ffffd097          	auipc	ra,0xffffd
    800046b8:	684080e7          	jalr	1668(ra) # 80001d38 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    800046bc:	0019091b          	addiw	s2,s2,1
    800046c0:	05395263          	bge	s2,s3,80004704 <_Z20testConsumerProducerv+0x2b4>
        threadData[i].id = i;
    800046c4:	00191493          	slli	s1,s2,0x1
    800046c8:	012484b3          	add	s1,s1,s2
    800046cc:	00349493          	slli	s1,s1,0x3
    800046d0:	009b04b3          	add	s1,s6,s1
    800046d4:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    800046d8:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    800046dc:	00007797          	auipc	a5,0x7
    800046e0:	52c7b783          	ld	a5,1324(a5) # 8000bc08 <_ZL10waitForAll>
    800046e4:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    800046e8:	02800513          	li	a0,40
    800046ec:	ffffd097          	auipc	ra,0xffffd
    800046f0:	464080e7          	jalr	1124(ra) # 80001b50 <_Znwm>
    800046f4:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    800046f8:	ffffd097          	auipc	ra,0xffffd
    800046fc:	6bc080e7          	jalr	1724(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80004700:	f95ff06f          	j	80004694 <_Z20testConsumerProducerv+0x244>
    Thread::dispatch();
    80004704:	ffffd097          	auipc	ra,0xffffd
    80004708:	688080e7          	jalr	1672(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    8000470c:	00000493          	li	s1,0
    80004710:	0099ce63          	blt	s3,s1,8000472c <_Z20testConsumerProducerv+0x2dc>
        waitForAll->wait();
    80004714:	00007517          	auipc	a0,0x7
    80004718:	4f453503          	ld	a0,1268(a0) # 8000bc08 <_ZL10waitForAll>
    8000471c:	ffffd097          	auipc	ra,0xffffd
    80004720:	728080e7          	jalr	1832(ra) # 80001e44 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80004724:	0014849b          	addiw	s1,s1,1
    80004728:	fe9ff06f          	j	80004710 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    8000472c:	00007517          	auipc	a0,0x7
    80004730:	4dc53503          	ld	a0,1244(a0) # 8000bc08 <_ZL10waitForAll>
    80004734:	00050863          	beqz	a0,80004744 <_Z20testConsumerProducerv+0x2f4>
    80004738:	00053783          	ld	a5,0(a0)
    8000473c:	0087b783          	ld	a5,8(a5)
    80004740:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    80004744:	00000493          	li	s1,0
    80004748:	0080006f          	j	80004750 <_Z20testConsumerProducerv+0x300>
    for (int i = 0; i < threadNum; i++) {
    8000474c:	0014849b          	addiw	s1,s1,1
    80004750:	0334d263          	bge	s1,s3,80004774 <_Z20testConsumerProducerv+0x324>
        delete producers[i];
    80004754:	00349793          	slli	a5,s1,0x3
    80004758:	00fa07b3          	add	a5,s4,a5
    8000475c:	0007b503          	ld	a0,0(a5)
    80004760:	fe0506e3          	beqz	a0,8000474c <_Z20testConsumerProducerv+0x2fc>
    80004764:	00053783          	ld	a5,0(a0)
    80004768:	0087b783          	ld	a5,8(a5)
    8000476c:	000780e7          	jalr	a5
    80004770:	fddff06f          	j	8000474c <_Z20testConsumerProducerv+0x2fc>
    delete consumer;
    80004774:	000b8a63          	beqz	s7,80004788 <_Z20testConsumerProducerv+0x338>
    80004778:	000bb783          	ld	a5,0(s7)
    8000477c:	0087b783          	ld	a5,8(a5)
    80004780:	000b8513          	mv	a0,s7
    80004784:	000780e7          	jalr	a5
    delete buffer;
    80004788:	000a8e63          	beqz	s5,800047a4 <_Z20testConsumerProducerv+0x354>
    8000478c:	000a8513          	mv	a0,s5
    80004790:	00002097          	auipc	ra,0x2
    80004794:	870080e7          	jalr	-1936(ra) # 80006000 <_ZN9BufferCPPD1Ev>
    80004798:	000a8513          	mv	a0,s5
    8000479c:	ffffd097          	auipc	ra,0xffffd
    800047a0:	404080e7          	jalr	1028(ra) # 80001ba0 <_ZdlPv>
    800047a4:	000c0113          	mv	sp,s8
}
    800047a8:	f8040113          	addi	sp,s0,-128
    800047ac:	07813083          	ld	ra,120(sp)
    800047b0:	07013403          	ld	s0,112(sp)
    800047b4:	06813483          	ld	s1,104(sp)
    800047b8:	06013903          	ld	s2,96(sp)
    800047bc:	05813983          	ld	s3,88(sp)
    800047c0:	05013a03          	ld	s4,80(sp)
    800047c4:	04813a83          	ld	s5,72(sp)
    800047c8:	04013b03          	ld	s6,64(sp)
    800047cc:	03813b83          	ld	s7,56(sp)
    800047d0:	03013c03          	ld	s8,48(sp)
    800047d4:	02813c83          	ld	s9,40(sp)
    800047d8:	08010113          	addi	sp,sp,128
    800047dc:	00008067          	ret
    800047e0:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    800047e4:	000a8513          	mv	a0,s5
    800047e8:	ffffd097          	auipc	ra,0xffffd
    800047ec:	3b8080e7          	jalr	952(ra) # 80001ba0 <_ZdlPv>
    800047f0:	00048513          	mv	a0,s1
    800047f4:	00008097          	auipc	ra,0x8
    800047f8:	514080e7          	jalr	1300(ra) # 8000cd08 <_Unwind_Resume>
    800047fc:	00050493          	mv	s1,a0
    waitForAll = new Semaphore(0);
    80004800:	00090513          	mv	a0,s2
    80004804:	ffffd097          	auipc	ra,0xffffd
    80004808:	39c080e7          	jalr	924(ra) # 80001ba0 <_ZdlPv>
    8000480c:	00048513          	mv	a0,s1
    80004810:	00008097          	auipc	ra,0x8
    80004814:	4f8080e7          	jalr	1272(ra) # 8000cd08 <_Unwind_Resume>
    80004818:	00050493          	mv	s1,a0
    Thread *consumer = new Consumer(&threadData[threadNum]);
    8000481c:	000b8513          	mv	a0,s7
    80004820:	ffffd097          	auipc	ra,0xffffd
    80004824:	380080e7          	jalr	896(ra) # 80001ba0 <_ZdlPv>
    80004828:	00048513          	mv	a0,s1
    8000482c:	00008097          	auipc	ra,0x8
    80004830:	4dc080e7          	jalr	1244(ra) # 8000cd08 <_Unwind_Resume>
    80004834:	00050913          	mv	s2,a0
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004838:	00048513          	mv	a0,s1
    8000483c:	ffffd097          	auipc	ra,0xffffd
    80004840:	364080e7          	jalr	868(ra) # 80001ba0 <_ZdlPv>
    80004844:	00090513          	mv	a0,s2
    80004848:	00008097          	auipc	ra,0x8
    8000484c:	4c0080e7          	jalr	1216(ra) # 8000cd08 <_Unwind_Resume>
    80004850:	00050493          	mv	s1,a0
        producers[i] = new Producer(&threadData[i]);
    80004854:	000c8513          	mv	a0,s9
    80004858:	ffffd097          	auipc	ra,0xffffd
    8000485c:	348080e7          	jalr	840(ra) # 80001ba0 <_ZdlPv>
    80004860:	00048513          	mv	a0,s1
    80004864:	00008097          	auipc	ra,0x8
    80004868:	4a4080e7          	jalr	1188(ra) # 8000cd08 <_Unwind_Resume>

000000008000486c <_ZN8Consumer3runEv>:
    void run() override {
    8000486c:	fd010113          	addi	sp,sp,-48
    80004870:	02113423          	sd	ra,40(sp)
    80004874:	02813023          	sd	s0,32(sp)
    80004878:	00913c23          	sd	s1,24(sp)
    8000487c:	01213823          	sd	s2,16(sp)
    80004880:	01313423          	sd	s3,8(sp)
    80004884:	03010413          	addi	s0,sp,48
    80004888:	00050913          	mv	s2,a0
        int i = 0;
    8000488c:	00000993          	li	s3,0
    80004890:	0100006f          	j	800048a0 <_ZN8Consumer3runEv+0x34>
                Console::putc('\n');
    80004894:	00a00513          	li	a0,10
    80004898:	ffffd097          	auipc	ra,0xffffd
    8000489c:	684080e7          	jalr	1668(ra) # 80001f1c <_ZN7Console4putcEc>
        while (!threadEnd) {
    800048a0:	00007797          	auipc	a5,0x7
    800048a4:	3607a783          	lw	a5,864(a5) # 8000bc00 <_ZL9threadEnd>
    800048a8:	04079a63          	bnez	a5,800048fc <_ZN8Consumer3runEv+0x90>
            int key = td->buffer->get();
    800048ac:	02093783          	ld	a5,32(s2)
    800048b0:	0087b503          	ld	a0,8(a5)
    800048b4:	00001097          	auipc	ra,0x1
    800048b8:	638080e7          	jalr	1592(ra) # 80005eec <_ZN9BufferCPP3getEv>
            i++;
    800048bc:	0019849b          	addiw	s1,s3,1
    800048c0:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    800048c4:	0ff57513          	andi	a0,a0,255
    800048c8:	ffffd097          	auipc	ra,0xffffd
    800048cc:	654080e7          	jalr	1620(ra) # 80001f1c <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    800048d0:	05000793          	li	a5,80
    800048d4:	02f4e4bb          	remw	s1,s1,a5
    800048d8:	fc0494e3          	bnez	s1,800048a0 <_ZN8Consumer3runEv+0x34>
    800048dc:	fb9ff06f          	j	80004894 <_ZN8Consumer3runEv+0x28>
            int key = td->buffer->get();
    800048e0:	02093783          	ld	a5,32(s2)
    800048e4:	0087b503          	ld	a0,8(a5)
    800048e8:	00001097          	auipc	ra,0x1
    800048ec:	604080e7          	jalr	1540(ra) # 80005eec <_ZN9BufferCPP3getEv>
            Console::putc(key);
    800048f0:	0ff57513          	andi	a0,a0,255
    800048f4:	ffffd097          	auipc	ra,0xffffd
    800048f8:	628080e7          	jalr	1576(ra) # 80001f1c <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    800048fc:	02093783          	ld	a5,32(s2)
    80004900:	0087b503          	ld	a0,8(a5)
    80004904:	00001097          	auipc	ra,0x1
    80004908:	674080e7          	jalr	1652(ra) # 80005f78 <_ZN9BufferCPP6getCntEv>
    8000490c:	fca04ae3          	bgtz	a0,800048e0 <_ZN8Consumer3runEv+0x74>
        td->sem->signal();
    80004910:	02093783          	ld	a5,32(s2)
    80004914:	0107b503          	ld	a0,16(a5)
    80004918:	ffffd097          	auipc	ra,0xffffd
    8000491c:	558080e7          	jalr	1368(ra) # 80001e70 <_ZN9Semaphore6signalEv>
    }
    80004920:	02813083          	ld	ra,40(sp)
    80004924:	02013403          	ld	s0,32(sp)
    80004928:	01813483          	ld	s1,24(sp)
    8000492c:	01013903          	ld	s2,16(sp)
    80004930:	00813983          	ld	s3,8(sp)
    80004934:	03010113          	addi	sp,sp,48
    80004938:	00008067          	ret

000000008000493c <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    8000493c:	ff010113          	addi	sp,sp,-16
    80004940:	00113423          	sd	ra,8(sp)
    80004944:	00813023          	sd	s0,0(sp)
    80004948:	01010413          	addi	s0,sp,16
    8000494c:	00007797          	auipc	a5,0x7
    80004950:	08478793          	addi	a5,a5,132 # 8000b9d0 <_ZTV8Consumer+0x10>
    80004954:	00f53023          	sd	a5,0(a0)
    80004958:	ffffd097          	auipc	ra,0xffffd
    8000495c:	298080e7          	jalr	664(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004960:	00813083          	ld	ra,8(sp)
    80004964:	00013403          	ld	s0,0(sp)
    80004968:	01010113          	addi	sp,sp,16
    8000496c:	00008067          	ret

0000000080004970 <_ZN8ConsumerD0Ev>:
    80004970:	fe010113          	addi	sp,sp,-32
    80004974:	00113c23          	sd	ra,24(sp)
    80004978:	00813823          	sd	s0,16(sp)
    8000497c:	00913423          	sd	s1,8(sp)
    80004980:	02010413          	addi	s0,sp,32
    80004984:	00050493          	mv	s1,a0
    80004988:	00007797          	auipc	a5,0x7
    8000498c:	04878793          	addi	a5,a5,72 # 8000b9d0 <_ZTV8Consumer+0x10>
    80004990:	00f53023          	sd	a5,0(a0)
    80004994:	ffffd097          	auipc	ra,0xffffd
    80004998:	25c080e7          	jalr	604(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    8000499c:	00048513          	mv	a0,s1
    800049a0:	ffffd097          	auipc	ra,0xffffd
    800049a4:	200080e7          	jalr	512(ra) # 80001ba0 <_ZdlPv>
    800049a8:	01813083          	ld	ra,24(sp)
    800049ac:	01013403          	ld	s0,16(sp)
    800049b0:	00813483          	ld	s1,8(sp)
    800049b4:	02010113          	addi	sp,sp,32
    800049b8:	00008067          	ret

00000000800049bc <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    800049bc:	ff010113          	addi	sp,sp,-16
    800049c0:	00113423          	sd	ra,8(sp)
    800049c4:	00813023          	sd	s0,0(sp)
    800049c8:	01010413          	addi	s0,sp,16
    800049cc:	00007797          	auipc	a5,0x7
    800049d0:	fb478793          	addi	a5,a5,-76 # 8000b980 <_ZTV16ProducerKeyborad+0x10>
    800049d4:	00f53023          	sd	a5,0(a0)
    800049d8:	ffffd097          	auipc	ra,0xffffd
    800049dc:	218080e7          	jalr	536(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    800049e0:	00813083          	ld	ra,8(sp)
    800049e4:	00013403          	ld	s0,0(sp)
    800049e8:	01010113          	addi	sp,sp,16
    800049ec:	00008067          	ret

00000000800049f0 <_ZN16ProducerKeyboradD0Ev>:
    800049f0:	fe010113          	addi	sp,sp,-32
    800049f4:	00113c23          	sd	ra,24(sp)
    800049f8:	00813823          	sd	s0,16(sp)
    800049fc:	00913423          	sd	s1,8(sp)
    80004a00:	02010413          	addi	s0,sp,32
    80004a04:	00050493          	mv	s1,a0
    80004a08:	00007797          	auipc	a5,0x7
    80004a0c:	f7878793          	addi	a5,a5,-136 # 8000b980 <_ZTV16ProducerKeyborad+0x10>
    80004a10:	00f53023          	sd	a5,0(a0)
    80004a14:	ffffd097          	auipc	ra,0xffffd
    80004a18:	1dc080e7          	jalr	476(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004a1c:	00048513          	mv	a0,s1
    80004a20:	ffffd097          	auipc	ra,0xffffd
    80004a24:	180080e7          	jalr	384(ra) # 80001ba0 <_ZdlPv>
    80004a28:	01813083          	ld	ra,24(sp)
    80004a2c:	01013403          	ld	s0,16(sp)
    80004a30:	00813483          	ld	s1,8(sp)
    80004a34:	02010113          	addi	sp,sp,32
    80004a38:	00008067          	ret

0000000080004a3c <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    80004a3c:	ff010113          	addi	sp,sp,-16
    80004a40:	00113423          	sd	ra,8(sp)
    80004a44:	00813023          	sd	s0,0(sp)
    80004a48:	01010413          	addi	s0,sp,16
    80004a4c:	00007797          	auipc	a5,0x7
    80004a50:	f5c78793          	addi	a5,a5,-164 # 8000b9a8 <_ZTV8Producer+0x10>
    80004a54:	00f53023          	sd	a5,0(a0)
    80004a58:	ffffd097          	auipc	ra,0xffffd
    80004a5c:	198080e7          	jalr	408(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004a60:	00813083          	ld	ra,8(sp)
    80004a64:	00013403          	ld	s0,0(sp)
    80004a68:	01010113          	addi	sp,sp,16
    80004a6c:	00008067          	ret

0000000080004a70 <_ZN8ProducerD0Ev>:
    80004a70:	fe010113          	addi	sp,sp,-32
    80004a74:	00113c23          	sd	ra,24(sp)
    80004a78:	00813823          	sd	s0,16(sp)
    80004a7c:	00913423          	sd	s1,8(sp)
    80004a80:	02010413          	addi	s0,sp,32
    80004a84:	00050493          	mv	s1,a0
    80004a88:	00007797          	auipc	a5,0x7
    80004a8c:	f2078793          	addi	a5,a5,-224 # 8000b9a8 <_ZTV8Producer+0x10>
    80004a90:	00f53023          	sd	a5,0(a0)
    80004a94:	ffffd097          	auipc	ra,0xffffd
    80004a98:	15c080e7          	jalr	348(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80004a9c:	00048513          	mv	a0,s1
    80004aa0:	ffffd097          	auipc	ra,0xffffd
    80004aa4:	100080e7          	jalr	256(ra) # 80001ba0 <_ZdlPv>
    80004aa8:	01813083          	ld	ra,24(sp)
    80004aac:	01013403          	ld	s0,16(sp)
    80004ab0:	00813483          	ld	s1,8(sp)
    80004ab4:	02010113          	addi	sp,sp,32
    80004ab8:	00008067          	ret

0000000080004abc <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    80004abc:	fe010113          	addi	sp,sp,-32
    80004ac0:	00113c23          	sd	ra,24(sp)
    80004ac4:	00813823          	sd	s0,16(sp)
    80004ac8:	00913423          	sd	s1,8(sp)
    80004acc:	02010413          	addi	s0,sp,32
    80004ad0:	00050493          	mv	s1,a0
        while ((key = getc()) != 49) {
    80004ad4:	ffffd097          	auipc	ra,0xffffd
    80004ad8:	b80080e7          	jalr	-1152(ra) # 80001654 <getc>
    80004adc:	0005059b          	sext.w	a1,a0
    80004ae0:	03100793          	li	a5,49
    80004ae4:	00f58c63          	beq	a1,a5,80004afc <_ZN16ProducerKeyborad3runEv+0x40>
            td->buffer->put(key);
    80004ae8:	0204b783          	ld	a5,32(s1)
    80004aec:	0087b503          	ld	a0,8(a5)
    80004af0:	00001097          	auipc	ra,0x1
    80004af4:	36c080e7          	jalr	876(ra) # 80005e5c <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 49) {
    80004af8:	fddff06f          	j	80004ad4 <_ZN16ProducerKeyborad3runEv+0x18>
        threadEnd = 1;
    80004afc:	00100793          	li	a5,1
    80004b00:	00007717          	auipc	a4,0x7
    80004b04:	10f72023          	sw	a5,256(a4) # 8000bc00 <_ZL9threadEnd>
        td->buffer->put('!');
    80004b08:	0204b783          	ld	a5,32(s1)
    80004b0c:	02100593          	li	a1,33
    80004b10:	0087b503          	ld	a0,8(a5)
    80004b14:	00001097          	auipc	ra,0x1
    80004b18:	348080e7          	jalr	840(ra) # 80005e5c <_ZN9BufferCPP3putEi>
        td->sem->signal();
    80004b1c:	0204b783          	ld	a5,32(s1)
    80004b20:	0107b503          	ld	a0,16(a5)
    80004b24:	ffffd097          	auipc	ra,0xffffd
    80004b28:	34c080e7          	jalr	844(ra) # 80001e70 <_ZN9Semaphore6signalEv>
    }
    80004b2c:	01813083          	ld	ra,24(sp)
    80004b30:	01013403          	ld	s0,16(sp)
    80004b34:	00813483          	ld	s1,8(sp)
    80004b38:	02010113          	addi	sp,sp,32
    80004b3c:	00008067          	ret

0000000080004b40 <_ZN8Producer3runEv>:
    void run() override {
    80004b40:	fe010113          	addi	sp,sp,-32
    80004b44:	00113c23          	sd	ra,24(sp)
    80004b48:	00813823          	sd	s0,16(sp)
    80004b4c:	00913423          	sd	s1,8(sp)
    80004b50:	01213023          	sd	s2,0(sp)
    80004b54:	02010413          	addi	s0,sp,32
    80004b58:	00050493          	mv	s1,a0
        int i = 0;
    80004b5c:	00000913          	li	s2,0
        while (!threadEnd) {
    80004b60:	00007797          	auipc	a5,0x7
    80004b64:	0a07a783          	lw	a5,160(a5) # 8000bc00 <_ZL9threadEnd>
    80004b68:	04079263          	bnez	a5,80004bac <_ZN8Producer3runEv+0x6c>
            td->buffer->put(td->id + '0');
    80004b6c:	0204b783          	ld	a5,32(s1)
    80004b70:	0007a583          	lw	a1,0(a5)
    80004b74:	0305859b          	addiw	a1,a1,48
    80004b78:	0087b503          	ld	a0,8(a5)
    80004b7c:	00001097          	auipc	ra,0x1
    80004b80:	2e0080e7          	jalr	736(ra) # 80005e5c <_ZN9BufferCPP3putEi>
            i++;
    80004b84:	0019071b          	addiw	a4,s2,1
    80004b88:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    80004b8c:	0204b783          	ld	a5,32(s1)
    80004b90:	0007a783          	lw	a5,0(a5)
    80004b94:	00e787bb          	addw	a5,a5,a4
    80004b98:	00500513          	li	a0,5
    80004b9c:	02a7e53b          	remw	a0,a5,a0
    80004ba0:	ffffd097          	auipc	ra,0xffffd
    80004ba4:	244080e7          	jalr	580(ra) # 80001de4 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80004ba8:	fb9ff06f          	j	80004b60 <_ZN8Producer3runEv+0x20>
        td->sem->signal();
    80004bac:	0204b783          	ld	a5,32(s1)
    80004bb0:	0107b503          	ld	a0,16(a5)
    80004bb4:	ffffd097          	auipc	ra,0xffffd
    80004bb8:	2bc080e7          	jalr	700(ra) # 80001e70 <_ZN9Semaphore6signalEv>
    }
    80004bbc:	01813083          	ld	ra,24(sp)
    80004bc0:	01013403          	ld	s0,16(sp)
    80004bc4:	00813483          	ld	s1,8(sp)
    80004bc8:	00013903          	ld	s2,0(sp)
    80004bcc:	02010113          	addi	sp,sp,32
    80004bd0:	00008067          	ret

0000000080004bd4 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004bd4:	fe010113          	addi	sp,sp,-32
    80004bd8:	00113c23          	sd	ra,24(sp)
    80004bdc:	00813823          	sd	s0,16(sp)
    80004be0:	00913423          	sd	s1,8(sp)
    80004be4:	01213023          	sd	s2,0(sp)
    80004be8:	02010413          	addi	s0,sp,32
    80004bec:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004bf0:	00100793          	li	a5,1
    80004bf4:	02a7f863          	bgeu	a5,a0,80004c24 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004bf8:	00a00793          	li	a5,10
    80004bfc:	02f577b3          	remu	a5,a0,a5
    80004c00:	02078e63          	beqz	a5,80004c3c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004c04:	fff48513          	addi	a0,s1,-1
    80004c08:	00000097          	auipc	ra,0x0
    80004c0c:	fcc080e7          	jalr	-52(ra) # 80004bd4 <_ZL9fibonaccim>
    80004c10:	00050913          	mv	s2,a0
    80004c14:	ffe48513          	addi	a0,s1,-2
    80004c18:	00000097          	auipc	ra,0x0
    80004c1c:	fbc080e7          	jalr	-68(ra) # 80004bd4 <_ZL9fibonaccim>
    80004c20:	00a90533          	add	a0,s2,a0
}
    80004c24:	01813083          	ld	ra,24(sp)
    80004c28:	01013403          	ld	s0,16(sp)
    80004c2c:	00813483          	ld	s1,8(sp)
    80004c30:	00013903          	ld	s2,0(sp)
    80004c34:	02010113          	addi	sp,sp,32
    80004c38:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004c3c:	ffffd097          	auipc	ra,0xffffd
    80004c40:	818080e7          	jalr	-2024(ra) # 80001454 <thread_dispatch>
    80004c44:	fc1ff06f          	j	80004c04 <_ZL9fibonaccim+0x30>

0000000080004c48 <_ZL11workerBodyDPv>:
    printString("C finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004c48:	fe010113          	addi	sp,sp,-32
    80004c4c:	00113c23          	sd	ra,24(sp)
    80004c50:	00813823          	sd	s0,16(sp)
    80004c54:	00913423          	sd	s1,8(sp)
    80004c58:	01213023          	sd	s2,0(sp)
    80004c5c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004c60:	00a00493          	li	s1,10
    80004c64:	0400006f          	j	80004ca4 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004c68:	00004517          	auipc	a0,0x4
    80004c6c:	5d050513          	addi	a0,a0,1488 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    80004c70:	00001097          	auipc	ra,0x1
    80004c74:	dc8080e7          	jalr	-568(ra) # 80005a38 <_Z11printStringPKc>
    80004c78:	00000613          	li	a2,0
    80004c7c:	00a00593          	li	a1,10
    80004c80:	00048513          	mv	a0,s1
    80004c84:	00001097          	auipc	ra,0x1
    80004c88:	f64080e7          	jalr	-156(ra) # 80005be8 <_Z8printIntiii>
    80004c8c:	00004517          	auipc	a0,0x4
    80004c90:	79c50513          	addi	a0,a0,1948 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004c94:	00001097          	auipc	ra,0x1
    80004c98:	da4080e7          	jalr	-604(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004c9c:	0014849b          	addiw	s1,s1,1
    80004ca0:	0ff4f493          	andi	s1,s1,255
    80004ca4:	00c00793          	li	a5,12
    80004ca8:	fc97f0e3          	bgeu	a5,s1,80004c68 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004cac:	00004517          	auipc	a0,0x4
    80004cb0:	59450513          	addi	a0,a0,1428 # 80009240 <_ZZ13printInteger1mE6digits+0x170>
    80004cb4:	00001097          	auipc	ra,0x1
    80004cb8:	d84080e7          	jalr	-636(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004cbc:	00500313          	li	t1,5
    thread_dispatch();
    80004cc0:	ffffc097          	auipc	ra,0xffffc
    80004cc4:	794080e7          	jalr	1940(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    80004cc8:	01000513          	li	a0,16
    80004ccc:	00000097          	auipc	ra,0x0
    80004cd0:	f08080e7          	jalr	-248(ra) # 80004bd4 <_ZL9fibonaccim>
    80004cd4:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004cd8:	00004517          	auipc	a0,0x4
    80004cdc:	57850513          	addi	a0,a0,1400 # 80009250 <_ZZ13printInteger1mE6digits+0x180>
    80004ce0:	00001097          	auipc	ra,0x1
    80004ce4:	d58080e7          	jalr	-680(ra) # 80005a38 <_Z11printStringPKc>
    80004ce8:	00000613          	li	a2,0
    80004cec:	00a00593          	li	a1,10
    80004cf0:	0009051b          	sext.w	a0,s2
    80004cf4:	00001097          	auipc	ra,0x1
    80004cf8:	ef4080e7          	jalr	-268(ra) # 80005be8 <_Z8printIntiii>
    80004cfc:	00004517          	auipc	a0,0x4
    80004d00:	72c50513          	addi	a0,a0,1836 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004d04:	00001097          	auipc	ra,0x1
    80004d08:	d34080e7          	jalr	-716(ra) # 80005a38 <_Z11printStringPKc>
    80004d0c:	0400006f          	j	80004d4c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004d10:	00004517          	auipc	a0,0x4
    80004d14:	52850513          	addi	a0,a0,1320 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    80004d18:	00001097          	auipc	ra,0x1
    80004d1c:	d20080e7          	jalr	-736(ra) # 80005a38 <_Z11printStringPKc>
    80004d20:	00000613          	li	a2,0
    80004d24:	00a00593          	li	a1,10
    80004d28:	00048513          	mv	a0,s1
    80004d2c:	00001097          	auipc	ra,0x1
    80004d30:	ebc080e7          	jalr	-324(ra) # 80005be8 <_Z8printIntiii>
    80004d34:	00004517          	auipc	a0,0x4
    80004d38:	6f450513          	addi	a0,a0,1780 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004d3c:	00001097          	auipc	ra,0x1
    80004d40:	cfc080e7          	jalr	-772(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004d44:	0014849b          	addiw	s1,s1,1
    80004d48:	0ff4f493          	andi	s1,s1,255
    80004d4c:	00f00793          	li	a5,15
    80004d50:	fc97f0e3          	bgeu	a5,s1,80004d10 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004d54:	00004517          	auipc	a0,0x4
    80004d58:	50c50513          	addi	a0,a0,1292 # 80009260 <_ZZ13printInteger1mE6digits+0x190>
    80004d5c:	00001097          	auipc	ra,0x1
    80004d60:	cdc080e7          	jalr	-804(ra) # 80005a38 <_Z11printStringPKc>
    finishedD = true;
    80004d64:	00100793          	li	a5,1
    80004d68:	00007717          	auipc	a4,0x7
    80004d6c:	eaf70423          	sb	a5,-344(a4) # 8000bc10 <_ZL9finishedD>
    thread_dispatch();
    80004d70:	ffffc097          	auipc	ra,0xffffc
    80004d74:	6e4080e7          	jalr	1764(ra) # 80001454 <thread_dispatch>
}
    80004d78:	01813083          	ld	ra,24(sp)
    80004d7c:	01013403          	ld	s0,16(sp)
    80004d80:	00813483          	ld	s1,8(sp)
    80004d84:	00013903          	ld	s2,0(sp)
    80004d88:	02010113          	addi	sp,sp,32
    80004d8c:	00008067          	ret

0000000080004d90 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004d90:	fe010113          	addi	sp,sp,-32
    80004d94:	00113c23          	sd	ra,24(sp)
    80004d98:	00813823          	sd	s0,16(sp)
    80004d9c:	00913423          	sd	s1,8(sp)
    80004da0:	01213023          	sd	s2,0(sp)
    80004da4:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004da8:	00000493          	li	s1,0
    80004dac:	0400006f          	j	80004dec <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004db0:	00004517          	auipc	a0,0x4
    80004db4:	44850513          	addi	a0,a0,1096 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80004db8:	00001097          	auipc	ra,0x1
    80004dbc:	c80080e7          	jalr	-896(ra) # 80005a38 <_Z11printStringPKc>
    80004dc0:	00000613          	li	a2,0
    80004dc4:	00a00593          	li	a1,10
    80004dc8:	00048513          	mv	a0,s1
    80004dcc:	00001097          	auipc	ra,0x1
    80004dd0:	e1c080e7          	jalr	-484(ra) # 80005be8 <_Z8printIntiii>
    80004dd4:	00004517          	auipc	a0,0x4
    80004dd8:	65450513          	addi	a0,a0,1620 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004ddc:	00001097          	auipc	ra,0x1
    80004de0:	c5c080e7          	jalr	-932(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004de4:	0014849b          	addiw	s1,s1,1
    80004de8:	0ff4f493          	andi	s1,s1,255
    80004dec:	00200793          	li	a5,2
    80004df0:	fc97f0e3          	bgeu	a5,s1,80004db0 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004df4:	00004517          	auipc	a0,0x4
    80004df8:	40c50513          	addi	a0,a0,1036 # 80009200 <_ZZ13printInteger1mE6digits+0x130>
    80004dfc:	00001097          	auipc	ra,0x1
    80004e00:	c3c080e7          	jalr	-964(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004e04:	00700313          	li	t1,7
    thread_dispatch();
    80004e08:	ffffc097          	auipc	ra,0xffffc
    80004e0c:	64c080e7          	jalr	1612(ra) # 80001454 <thread_dispatch>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004e10:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004e14:	00004517          	auipc	a0,0x4
    80004e18:	3fc50513          	addi	a0,a0,1020 # 80009210 <_ZZ13printInteger1mE6digits+0x140>
    80004e1c:	00001097          	auipc	ra,0x1
    80004e20:	c1c080e7          	jalr	-996(ra) # 80005a38 <_Z11printStringPKc>
    80004e24:	00000613          	li	a2,0
    80004e28:	00a00593          	li	a1,10
    80004e2c:	0009051b          	sext.w	a0,s2
    80004e30:	00001097          	auipc	ra,0x1
    80004e34:	db8080e7          	jalr	-584(ra) # 80005be8 <_Z8printIntiii>
    80004e38:	00004517          	auipc	a0,0x4
    80004e3c:	5f050513          	addi	a0,a0,1520 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004e40:	00001097          	auipc	ra,0x1
    80004e44:	bf8080e7          	jalr	-1032(ra) # 80005a38 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004e48:	00c00513          	li	a0,12
    80004e4c:	00000097          	auipc	ra,0x0
    80004e50:	d88080e7          	jalr	-632(ra) # 80004bd4 <_ZL9fibonaccim>
    80004e54:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004e58:	00004517          	auipc	a0,0x4
    80004e5c:	3c050513          	addi	a0,a0,960 # 80009218 <_ZZ13printInteger1mE6digits+0x148>
    80004e60:	00001097          	auipc	ra,0x1
    80004e64:	bd8080e7          	jalr	-1064(ra) # 80005a38 <_Z11printStringPKc>
    80004e68:	00000613          	li	a2,0
    80004e6c:	00a00593          	li	a1,10
    80004e70:	0009051b          	sext.w	a0,s2
    80004e74:	00001097          	auipc	ra,0x1
    80004e78:	d74080e7          	jalr	-652(ra) # 80005be8 <_Z8printIntiii>
    80004e7c:	00004517          	auipc	a0,0x4
    80004e80:	5ac50513          	addi	a0,a0,1452 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004e84:	00001097          	auipc	ra,0x1
    80004e88:	bb4080e7          	jalr	-1100(ra) # 80005a38 <_Z11printStringPKc>
    80004e8c:	0400006f          	j	80004ecc <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004e90:	00004517          	auipc	a0,0x4
    80004e94:	36850513          	addi	a0,a0,872 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80004e98:	00001097          	auipc	ra,0x1
    80004e9c:	ba0080e7          	jalr	-1120(ra) # 80005a38 <_Z11printStringPKc>
    80004ea0:	00000613          	li	a2,0
    80004ea4:	00a00593          	li	a1,10
    80004ea8:	00048513          	mv	a0,s1
    80004eac:	00001097          	auipc	ra,0x1
    80004eb0:	d3c080e7          	jalr	-708(ra) # 80005be8 <_Z8printIntiii>
    80004eb4:	00004517          	auipc	a0,0x4
    80004eb8:	57450513          	addi	a0,a0,1396 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004ebc:	00001097          	auipc	ra,0x1
    80004ec0:	b7c080e7          	jalr	-1156(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004ec4:	0014849b          	addiw	s1,s1,1
    80004ec8:	0ff4f493          	andi	s1,s1,255
    80004ecc:	00500793          	li	a5,5
    80004ed0:	fc97f0e3          	bgeu	a5,s1,80004e90 <_ZL11workerBodyCPv+0x100>
    printString("C finished!\n");
    80004ed4:	00004517          	auipc	a0,0x4
    80004ed8:	35450513          	addi	a0,a0,852 # 80009228 <_ZZ13printInteger1mE6digits+0x158>
    80004edc:	00001097          	auipc	ra,0x1
    80004ee0:	b5c080e7          	jalr	-1188(ra) # 80005a38 <_Z11printStringPKc>
    finishedC = true;
    80004ee4:	00100793          	li	a5,1
    80004ee8:	00007717          	auipc	a4,0x7
    80004eec:	d2f704a3          	sb	a5,-727(a4) # 8000bc11 <_ZL9finishedC>
    thread_dispatch();
    80004ef0:	ffffc097          	auipc	ra,0xffffc
    80004ef4:	564080e7          	jalr	1380(ra) # 80001454 <thread_dispatch>
}
    80004ef8:	01813083          	ld	ra,24(sp)
    80004efc:	01013403          	ld	s0,16(sp)
    80004f00:	00813483          	ld	s1,8(sp)
    80004f04:	00013903          	ld	s2,0(sp)
    80004f08:	02010113          	addi	sp,sp,32
    80004f0c:	00008067          	ret

0000000080004f10 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004f10:	fe010113          	addi	sp,sp,-32
    80004f14:	00113c23          	sd	ra,24(sp)
    80004f18:	00813823          	sd	s0,16(sp)
    80004f1c:	00913423          	sd	s1,8(sp)
    80004f20:	01213023          	sd	s2,0(sp)
    80004f24:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004f28:	00000913          	li	s2,0
    80004f2c:	0380006f          	j	80004f64 <_ZL11workerBodyBPv+0x54>
            thread_dispatch();
    80004f30:	ffffc097          	auipc	ra,0xffffc
    80004f34:	524080e7          	jalr	1316(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80004f38:	00148493          	addi	s1,s1,1
    80004f3c:	000027b7          	lui	a5,0x2
    80004f40:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004f44:	0097ee63          	bltu	a5,s1,80004f60 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004f48:	00000713          	li	a4,0
    80004f4c:	000077b7          	lui	a5,0x7
    80004f50:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004f54:	fce7eee3          	bltu	a5,a4,80004f30 <_ZL11workerBodyBPv+0x20>
    80004f58:	00170713          	addi	a4,a4,1
    80004f5c:	ff1ff06f          	j	80004f4c <_ZL11workerBodyBPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80004f60:	00190913          	addi	s2,s2,1
    80004f64:	00f00793          	li	a5,15
    80004f68:	0527e063          	bltu	a5,s2,80004fa8 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004f6c:	00004517          	auipc	a0,0x4
    80004f70:	27450513          	addi	a0,a0,628 # 800091e0 <_ZZ13printInteger1mE6digits+0x110>
    80004f74:	00001097          	auipc	ra,0x1
    80004f78:	ac4080e7          	jalr	-1340(ra) # 80005a38 <_Z11printStringPKc>
    80004f7c:	00000613          	li	a2,0
    80004f80:	00a00593          	li	a1,10
    80004f84:	0009051b          	sext.w	a0,s2
    80004f88:	00001097          	auipc	ra,0x1
    80004f8c:	c60080e7          	jalr	-928(ra) # 80005be8 <_Z8printIntiii>
    80004f90:	00004517          	auipc	a0,0x4
    80004f94:	49850513          	addi	a0,a0,1176 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80004f98:	00001097          	auipc	ra,0x1
    80004f9c:	aa0080e7          	jalr	-1376(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004fa0:	00000493          	li	s1,0
    80004fa4:	f99ff06f          	j	80004f3c <_ZL11workerBodyBPv+0x2c>
    printString("B finished!\n");
    80004fa8:	00004517          	auipc	a0,0x4
    80004fac:	24050513          	addi	a0,a0,576 # 800091e8 <_ZZ13printInteger1mE6digits+0x118>
    80004fb0:	00001097          	auipc	ra,0x1
    80004fb4:	a88080e7          	jalr	-1400(ra) # 80005a38 <_Z11printStringPKc>
    finishedB = true;
    80004fb8:	00100793          	li	a5,1
    80004fbc:	00007717          	auipc	a4,0x7
    80004fc0:	c4f70b23          	sb	a5,-938(a4) # 8000bc12 <_ZL9finishedB>
    thread_dispatch();
    80004fc4:	ffffc097          	auipc	ra,0xffffc
    80004fc8:	490080e7          	jalr	1168(ra) # 80001454 <thread_dispatch>
}
    80004fcc:	01813083          	ld	ra,24(sp)
    80004fd0:	01013403          	ld	s0,16(sp)
    80004fd4:	00813483          	ld	s1,8(sp)
    80004fd8:	00013903          	ld	s2,0(sp)
    80004fdc:	02010113          	addi	sp,sp,32
    80004fe0:	00008067          	ret

0000000080004fe4 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80004fe4:	fe010113          	addi	sp,sp,-32
    80004fe8:	00113c23          	sd	ra,24(sp)
    80004fec:	00813823          	sd	s0,16(sp)
    80004ff0:	00913423          	sd	s1,8(sp)
    80004ff4:	01213023          	sd	s2,0(sp)
    80004ff8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004ffc:	00000913          	li	s2,0
    80005000:	0380006f          	j	80005038 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80005004:	ffffc097          	auipc	ra,0xffffc
    80005008:	450080e7          	jalr	1104(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    8000500c:	00148493          	addi	s1,s1,1
    80005010:	000027b7          	lui	a5,0x2
    80005014:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80005018:	0097ee63          	bltu	a5,s1,80005034 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000501c:	00000713          	li	a4,0
    80005020:	000077b7          	lui	a5,0x7
    80005024:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80005028:	fce7eee3          	bltu	a5,a4,80005004 <_ZL11workerBodyAPv+0x20>
    8000502c:	00170713          	addi	a4,a4,1
    80005030:	ff1ff06f          	j	80005020 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80005034:	00190913          	addi	s2,s2,1
    80005038:	00900793          	li	a5,9
    8000503c:	0527e063          	bltu	a5,s2,8000507c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80005040:	00004517          	auipc	a0,0x4
    80005044:	18850513          	addi	a0,a0,392 # 800091c8 <_ZZ13printInteger1mE6digits+0xf8>
    80005048:	00001097          	auipc	ra,0x1
    8000504c:	9f0080e7          	jalr	-1552(ra) # 80005a38 <_Z11printStringPKc>
    80005050:	00000613          	li	a2,0
    80005054:	00a00593          	li	a1,10
    80005058:	0009051b          	sext.w	a0,s2
    8000505c:	00001097          	auipc	ra,0x1
    80005060:	b8c080e7          	jalr	-1140(ra) # 80005be8 <_Z8printIntiii>
    80005064:	00004517          	auipc	a0,0x4
    80005068:	3c450513          	addi	a0,a0,964 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    8000506c:	00001097          	auipc	ra,0x1
    80005070:	9cc080e7          	jalr	-1588(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80005074:	00000493          	li	s1,0
    80005078:	f99ff06f          	j	80005010 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    8000507c:	00004517          	auipc	a0,0x4
    80005080:	15450513          	addi	a0,a0,340 # 800091d0 <_ZZ13printInteger1mE6digits+0x100>
    80005084:	00001097          	auipc	ra,0x1
    80005088:	9b4080e7          	jalr	-1612(ra) # 80005a38 <_Z11printStringPKc>
    finishedA = true;
    8000508c:	00100793          	li	a5,1
    80005090:	00007717          	auipc	a4,0x7
    80005094:	b8f701a3          	sb	a5,-1149(a4) # 8000bc13 <_ZL9finishedA>
}
    80005098:	01813083          	ld	ra,24(sp)
    8000509c:	01013403          	ld	s0,16(sp)
    800050a0:	00813483          	ld	s1,8(sp)
    800050a4:	00013903          	ld	s2,0(sp)
    800050a8:	02010113          	addi	sp,sp,32
    800050ac:	00008067          	ret

00000000800050b0 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    800050b0:	fd010113          	addi	sp,sp,-48
    800050b4:	02113423          	sd	ra,40(sp)
    800050b8:	02813023          	sd	s0,32(sp)
    800050bc:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800050c0:	00000613          	li	a2,0
    800050c4:	00000597          	auipc	a1,0x0
    800050c8:	f2058593          	addi	a1,a1,-224 # 80004fe4 <_ZL11workerBodyAPv>
    800050cc:	fd040513          	addi	a0,s0,-48
    800050d0:	ffffc097          	auipc	ra,0xffffc
    800050d4:	2bc080e7          	jalr	700(ra) # 8000138c <thread_create>
    printString("ThreadA created\n");
    800050d8:	00004517          	auipc	a0,0x4
    800050dc:	19850513          	addi	a0,a0,408 # 80009270 <_ZZ13printInteger1mE6digits+0x1a0>
    800050e0:	00001097          	auipc	ra,0x1
    800050e4:	958080e7          	jalr	-1704(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800050e8:	00000613          	li	a2,0
    800050ec:	00000597          	auipc	a1,0x0
    800050f0:	e2458593          	addi	a1,a1,-476 # 80004f10 <_ZL11workerBodyBPv>
    800050f4:	fd840513          	addi	a0,s0,-40
    800050f8:	ffffc097          	auipc	ra,0xffffc
    800050fc:	294080e7          	jalr	660(ra) # 8000138c <thread_create>
    printString("ThreadB created\n");
    80005100:	00004517          	auipc	a0,0x4
    80005104:	18850513          	addi	a0,a0,392 # 80009288 <_ZZ13printInteger1mE6digits+0x1b8>
    80005108:	00001097          	auipc	ra,0x1
    8000510c:	930080e7          	jalr	-1744(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80005110:	00000613          	li	a2,0
    80005114:	00000597          	auipc	a1,0x0
    80005118:	c7c58593          	addi	a1,a1,-900 # 80004d90 <_ZL11workerBodyCPv>
    8000511c:	fe040513          	addi	a0,s0,-32
    80005120:	ffffc097          	auipc	ra,0xffffc
    80005124:	26c080e7          	jalr	620(ra) # 8000138c <thread_create>
    printString("ThreadC created\n");
    80005128:	00004517          	auipc	a0,0x4
    8000512c:	17850513          	addi	a0,a0,376 # 800092a0 <_ZZ13printInteger1mE6digits+0x1d0>
    80005130:	00001097          	auipc	ra,0x1
    80005134:	908080e7          	jalr	-1784(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80005138:	00000613          	li	a2,0
    8000513c:	00000597          	auipc	a1,0x0
    80005140:	b0c58593          	addi	a1,a1,-1268 # 80004c48 <_ZL11workerBodyDPv>
    80005144:	fe840513          	addi	a0,s0,-24
    80005148:	ffffc097          	auipc	ra,0xffffc
    8000514c:	244080e7          	jalr	580(ra) # 8000138c <thread_create>
    printString("ThreadD created\n");
    80005150:	00004517          	auipc	a0,0x4
    80005154:	16850513          	addi	a0,a0,360 # 800092b8 <_ZZ13printInteger1mE6digits+0x1e8>
    80005158:	00001097          	auipc	ra,0x1
    8000515c:	8e0080e7          	jalr	-1824(ra) # 80005a38 <_Z11printStringPKc>
    80005160:	00c0006f          	j	8000516c <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80005164:	ffffc097          	auipc	ra,0xffffc
    80005168:	2f0080e7          	jalr	752(ra) # 80001454 <thread_dispatch>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    8000516c:	00007797          	auipc	a5,0x7
    80005170:	aa77c783          	lbu	a5,-1369(a5) # 8000bc13 <_ZL9finishedA>
    80005174:	fe0788e3          	beqz	a5,80005164 <_Z18Threads_C_API_testv+0xb4>
    80005178:	00007797          	auipc	a5,0x7
    8000517c:	a9a7c783          	lbu	a5,-1382(a5) # 8000bc12 <_ZL9finishedB>
    80005180:	fe0782e3          	beqz	a5,80005164 <_Z18Threads_C_API_testv+0xb4>
    80005184:	00007797          	auipc	a5,0x7
    80005188:	a8d7c783          	lbu	a5,-1395(a5) # 8000bc11 <_ZL9finishedC>
    8000518c:	fc078ce3          	beqz	a5,80005164 <_Z18Threads_C_API_testv+0xb4>
    80005190:	00007797          	auipc	a5,0x7
    80005194:	a807c783          	lbu	a5,-1408(a5) # 8000bc10 <_ZL9finishedD>
    80005198:	fc0786e3          	beqz	a5,80005164 <_Z18Threads_C_API_testv+0xb4>
    }

}
    8000519c:	02813083          	ld	ra,40(sp)
    800051a0:	02013403          	ld	s0,32(sp)
    800051a4:	03010113          	addi	sp,sp,48
    800051a8:	00008067          	ret

00000000800051ac <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    800051ac:	fd010113          	addi	sp,sp,-48
    800051b0:	02113423          	sd	ra,40(sp)
    800051b4:	02813023          	sd	s0,32(sp)
    800051b8:	00913c23          	sd	s1,24(sp)
    800051bc:	01213823          	sd	s2,16(sp)
    800051c0:	01313423          	sd	s3,8(sp)
    800051c4:	03010413          	addi	s0,sp,48
    800051c8:	00050993          	mv	s3,a0
    800051cc:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    800051d0:	00000913          	li	s2,0
    800051d4:	00c0006f          	j	800051e0 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    while ((key = getc()) != 49) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    800051d8:	ffffd097          	auipc	ra,0xffffd
    800051dc:	bb4080e7          	jalr	-1100(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    while ((key = getc()) != 49) {
    800051e0:	ffffc097          	auipc	ra,0xffffc
    800051e4:	474080e7          	jalr	1140(ra) # 80001654 <getc>
    800051e8:	0005059b          	sext.w	a1,a0
    800051ec:	03100793          	li	a5,49
    800051f0:	02f58a63          	beq	a1,a5,80005224 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x78>
        data->buffer->put(key);
    800051f4:	0084b503          	ld	a0,8(s1)
    800051f8:	00001097          	auipc	ra,0x1
    800051fc:	c64080e7          	jalr	-924(ra) # 80005e5c <_ZN9BufferCPP3putEi>
        i++;
    80005200:	0019071b          	addiw	a4,s2,1
    80005204:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80005208:	0004a683          	lw	a3,0(s1)
    8000520c:	0026979b          	slliw	a5,a3,0x2
    80005210:	00d787bb          	addw	a5,a5,a3
    80005214:	0017979b          	slliw	a5,a5,0x1
    80005218:	02f767bb          	remw	a5,a4,a5
    8000521c:	fc0792e3          	bnez	a5,800051e0 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    80005220:	fb9ff06f          	j	800051d8 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x2c>
        }
    }

    threadEnd = 1;
    80005224:	00100793          	li	a5,1
    80005228:	00007717          	auipc	a4,0x7
    8000522c:	9ef72823          	sw	a5,-1552(a4) # 8000bc18 <_ZL9threadEnd>
    td->buffer->put('!');
    80005230:	0209b783          	ld	a5,32(s3)
    80005234:	02100593          	li	a1,33
    80005238:	0087b503          	ld	a0,8(a5)
    8000523c:	00001097          	auipc	ra,0x1
    80005240:	c20080e7          	jalr	-992(ra) # 80005e5c <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80005244:	0104b503          	ld	a0,16(s1)
    80005248:	ffffd097          	auipc	ra,0xffffd
    8000524c:	c28080e7          	jalr	-984(ra) # 80001e70 <_ZN9Semaphore6signalEv>
}
    80005250:	02813083          	ld	ra,40(sp)
    80005254:	02013403          	ld	s0,32(sp)
    80005258:	01813483          	ld	s1,24(sp)
    8000525c:	01013903          	ld	s2,16(sp)
    80005260:	00813983          	ld	s3,8(sp)
    80005264:	03010113          	addi	sp,sp,48
    80005268:	00008067          	ret

000000008000526c <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    8000526c:	fe010113          	addi	sp,sp,-32
    80005270:	00113c23          	sd	ra,24(sp)
    80005274:	00813823          	sd	s0,16(sp)
    80005278:	00913423          	sd	s1,8(sp)
    8000527c:	01213023          	sd	s2,0(sp)
    80005280:	02010413          	addi	s0,sp,32
    80005284:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80005288:	00000913          	li	s2,0
    8000528c:	00c0006f          	j	80005298 <_ZN12ProducerSync8producerEPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80005290:	ffffd097          	auipc	ra,0xffffd
    80005294:	afc080e7          	jalr	-1284(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    while (!threadEnd) {
    80005298:	00007797          	auipc	a5,0x7
    8000529c:	9807a783          	lw	a5,-1664(a5) # 8000bc18 <_ZL9threadEnd>
    800052a0:	02079e63          	bnez	a5,800052dc <_ZN12ProducerSync8producerEPv+0x70>
        data->buffer->put(data->id + '0');
    800052a4:	0004a583          	lw	a1,0(s1)
    800052a8:	0305859b          	addiw	a1,a1,48
    800052ac:	0084b503          	ld	a0,8(s1)
    800052b0:	00001097          	auipc	ra,0x1
    800052b4:	bac080e7          	jalr	-1108(ra) # 80005e5c <_ZN9BufferCPP3putEi>
        i++;
    800052b8:	0019071b          	addiw	a4,s2,1
    800052bc:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    800052c0:	0004a683          	lw	a3,0(s1)
    800052c4:	0026979b          	slliw	a5,a3,0x2
    800052c8:	00d787bb          	addw	a5,a5,a3
    800052cc:	0017979b          	slliw	a5,a5,0x1
    800052d0:	02f767bb          	remw	a5,a4,a5
    800052d4:	fc0792e3          	bnez	a5,80005298 <_ZN12ProducerSync8producerEPv+0x2c>
    800052d8:	fb9ff06f          	j	80005290 <_ZN12ProducerSync8producerEPv+0x24>
        }
    }

    data->wait->signal();
    800052dc:	0104b503          	ld	a0,16(s1)
    800052e0:	ffffd097          	auipc	ra,0xffffd
    800052e4:	b90080e7          	jalr	-1136(ra) # 80001e70 <_ZN9Semaphore6signalEv>
}
    800052e8:	01813083          	ld	ra,24(sp)
    800052ec:	01013403          	ld	s0,16(sp)
    800052f0:	00813483          	ld	s1,8(sp)
    800052f4:	00013903          	ld	s2,0(sp)
    800052f8:	02010113          	addi	sp,sp,32
    800052fc:	00008067          	ret

0000000080005300 <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80005300:	fd010113          	addi	sp,sp,-48
    80005304:	02113423          	sd	ra,40(sp)
    80005308:	02813023          	sd	s0,32(sp)
    8000530c:	00913c23          	sd	s1,24(sp)
    80005310:	01213823          	sd	s2,16(sp)
    80005314:	01313423          	sd	s3,8(sp)
    80005318:	01413023          	sd	s4,0(sp)
    8000531c:	03010413          	addi	s0,sp,48
    80005320:	00050993          	mv	s3,a0
    80005324:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80005328:	00000a13          	li	s4,0
    8000532c:	01c0006f          	j	80005348 <_ZN12ConsumerSync8consumerEPv+0x48>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            Thread::dispatch();
    80005330:	ffffd097          	auipc	ra,0xffffd
    80005334:	a5c080e7          	jalr	-1444(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    80005338:	0500006f          	j	80005388 <_ZN12ConsumerSync8consumerEPv+0x88>
        }

        if (i % 80 == 0) {
            putc('\n');
    8000533c:	00a00513          	li	a0,10
    80005340:	ffffc097          	auipc	ra,0xffffc
    80005344:	354080e7          	jalr	852(ra) # 80001694 <putc>
    while (!threadEnd) {
    80005348:	00007797          	auipc	a5,0x7
    8000534c:	8d07a783          	lw	a5,-1840(a5) # 8000bc18 <_ZL9threadEnd>
    80005350:	06079263          	bnez	a5,800053b4 <_ZN12ConsumerSync8consumerEPv+0xb4>
        int key = data->buffer->get();
    80005354:	00893503          	ld	a0,8(s2)
    80005358:	00001097          	auipc	ra,0x1
    8000535c:	b94080e7          	jalr	-1132(ra) # 80005eec <_ZN9BufferCPP3getEv>
        i++;
    80005360:	001a049b          	addiw	s1,s4,1
    80005364:	00048a1b          	sext.w	s4,s1
        putc(key);
    80005368:	0ff57513          	andi	a0,a0,255
    8000536c:	ffffc097          	auipc	ra,0xffffc
    80005370:	328080e7          	jalr	808(ra) # 80001694 <putc>
        if (i % (5 * data->id) == 0) {
    80005374:	00092703          	lw	a4,0(s2)
    80005378:	0027179b          	slliw	a5,a4,0x2
    8000537c:	00e787bb          	addw	a5,a5,a4
    80005380:	02f4e7bb          	remw	a5,s1,a5
    80005384:	fa0786e3          	beqz	a5,80005330 <_ZN12ConsumerSync8consumerEPv+0x30>
        if (i % 80 == 0) {
    80005388:	05000793          	li	a5,80
    8000538c:	02f4e4bb          	remw	s1,s1,a5
    80005390:	fa049ce3          	bnez	s1,80005348 <_ZN12ConsumerSync8consumerEPv+0x48>
    80005394:	fa9ff06f          	j	8000533c <_ZN12ConsumerSync8consumerEPv+0x3c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    80005398:	0209b783          	ld	a5,32(s3)
    8000539c:	0087b503          	ld	a0,8(a5)
    800053a0:	00001097          	auipc	ra,0x1
    800053a4:	b4c080e7          	jalr	-1204(ra) # 80005eec <_ZN9BufferCPP3getEv>
        Console::putc(key);
    800053a8:	0ff57513          	andi	a0,a0,255
    800053ac:	ffffd097          	auipc	ra,0xffffd
    800053b0:	b70080e7          	jalr	-1168(ra) # 80001f1c <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    800053b4:	0209b783          	ld	a5,32(s3)
    800053b8:	0087b503          	ld	a0,8(a5)
    800053bc:	00001097          	auipc	ra,0x1
    800053c0:	bbc080e7          	jalr	-1092(ra) # 80005f78 <_ZN9BufferCPP6getCntEv>
    800053c4:	fca04ae3          	bgtz	a0,80005398 <_ZN12ConsumerSync8consumerEPv+0x98>
    }

    data->wait->signal();
    800053c8:	01093503          	ld	a0,16(s2)
    800053cc:	ffffd097          	auipc	ra,0xffffd
    800053d0:	aa4080e7          	jalr	-1372(ra) # 80001e70 <_ZN9Semaphore6signalEv>
}
    800053d4:	02813083          	ld	ra,40(sp)
    800053d8:	02013403          	ld	s0,32(sp)
    800053dc:	01813483          	ld	s1,24(sp)
    800053e0:	01013903          	ld	s2,16(sp)
    800053e4:	00813983          	ld	s3,8(sp)
    800053e8:	00013a03          	ld	s4,0(sp)
    800053ec:	03010113          	addi	sp,sp,48
    800053f0:	00008067          	ret

00000000800053f4 <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    800053f4:	f8010113          	addi	sp,sp,-128
    800053f8:	06113c23          	sd	ra,120(sp)
    800053fc:	06813823          	sd	s0,112(sp)
    80005400:	06913423          	sd	s1,104(sp)
    80005404:	07213023          	sd	s2,96(sp)
    80005408:	05313c23          	sd	s3,88(sp)
    8000540c:	05413823          	sd	s4,80(sp)
    80005410:	05513423          	sd	s5,72(sp)
    80005414:	05613023          	sd	s6,64(sp)
    80005418:	03713c23          	sd	s7,56(sp)
    8000541c:	03813823          	sd	s8,48(sp)
    80005420:	03913423          	sd	s9,40(sp)
    80005424:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    80005428:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    8000542c:	00004517          	auipc	a0,0x4
    80005430:	cb450513          	addi	a0,a0,-844 # 800090e0 <_ZZ13printInteger1mE6digits+0x10>
    80005434:	00000097          	auipc	ra,0x0
    80005438:	604080e7          	jalr	1540(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    8000543c:	01e00593          	li	a1,30
    80005440:	f8040493          	addi	s1,s0,-128
    80005444:	00048513          	mv	a0,s1
    80005448:	00000097          	auipc	ra,0x0
    8000544c:	678080e7          	jalr	1656(ra) # 80005ac0 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80005450:	00048513          	mv	a0,s1
    80005454:	00000097          	auipc	ra,0x0
    80005458:	744080e7          	jalr	1860(ra) # 80005b98 <_Z11stringToIntPKc>
    8000545c:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80005460:	00004517          	auipc	a0,0x4
    80005464:	ca050513          	addi	a0,a0,-864 # 80009100 <_ZZ13printInteger1mE6digits+0x30>
    80005468:	00000097          	auipc	ra,0x0
    8000546c:	5d0080e7          	jalr	1488(ra) # 80005a38 <_Z11printStringPKc>
    getString(input, 30);
    80005470:	01e00593          	li	a1,30
    80005474:	00048513          	mv	a0,s1
    80005478:	00000097          	auipc	ra,0x0
    8000547c:	648080e7          	jalr	1608(ra) # 80005ac0 <_Z9getStringPci>
    n = stringToInt(input);
    80005480:	00048513          	mv	a0,s1
    80005484:	00000097          	auipc	ra,0x0
    80005488:	714080e7          	jalr	1812(ra) # 80005b98 <_Z11stringToIntPKc>
    8000548c:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80005490:	00004517          	auipc	a0,0x4
    80005494:	c9050513          	addi	a0,a0,-880 # 80009120 <_ZZ13printInteger1mE6digits+0x50>
    80005498:	00000097          	auipc	ra,0x0
    8000549c:	5a0080e7          	jalr	1440(ra) # 80005a38 <_Z11printStringPKc>
    800054a0:	00000613          	li	a2,0
    800054a4:	00a00593          	li	a1,10
    800054a8:	00090513          	mv	a0,s2
    800054ac:	00000097          	auipc	ra,0x0
    800054b0:	73c080e7          	jalr	1852(ra) # 80005be8 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800054b4:	00004517          	auipc	a0,0x4
    800054b8:	c8450513          	addi	a0,a0,-892 # 80009138 <_ZZ13printInteger1mE6digits+0x68>
    800054bc:	00000097          	auipc	ra,0x0
    800054c0:	57c080e7          	jalr	1404(ra) # 80005a38 <_Z11printStringPKc>
    800054c4:	00000613          	li	a2,0
    800054c8:	00a00593          	li	a1,10
    800054cc:	00048513          	mv	a0,s1
    800054d0:	00000097          	auipc	ra,0x0
    800054d4:	718080e7          	jalr	1816(ra) # 80005be8 <_Z8printIntiii>
    printString(".\n");
    800054d8:	00004517          	auipc	a0,0x4
    800054dc:	c7850513          	addi	a0,a0,-904 # 80009150 <_ZZ13printInteger1mE6digits+0x80>
    800054e0:	00000097          	auipc	ra,0x0
    800054e4:	558080e7          	jalr	1368(ra) # 80005a38 <_Z11printStringPKc>
    if(threadNum > n) {
    800054e8:	0324c463          	blt	s1,s2,80005510 <_Z29producerConsumer_CPP_Sync_APIv+0x11c>
    } else if (threadNum < 1) {
    800054ec:	03205c63          	blez	s2,80005524 <_Z29producerConsumer_CPP_Sync_APIv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    800054f0:	03800513          	li	a0,56
    800054f4:	ffffc097          	auipc	ra,0xffffc
    800054f8:	65c080e7          	jalr	1628(ra) # 80001b50 <_Znwm>
    800054fc:	00050a93          	mv	s5,a0
    80005500:	00048593          	mv	a1,s1
    80005504:	00001097          	auipc	ra,0x1
    80005508:	804080e7          	jalr	-2044(ra) # 80005d08 <_ZN9BufferCPPC1Ei>
    8000550c:	0300006f          	j	8000553c <_Z29producerConsumer_CPP_Sync_APIv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80005510:	00004517          	auipc	a0,0x4
    80005514:	c4850513          	addi	a0,a0,-952 # 80009158 <_ZZ13printInteger1mE6digits+0x88>
    80005518:	00000097          	auipc	ra,0x0
    8000551c:	520080e7          	jalr	1312(ra) # 80005a38 <_Z11printStringPKc>
        return;
    80005520:	0140006f          	j	80005534 <_Z29producerConsumer_CPP_Sync_APIv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80005524:	00004517          	auipc	a0,0x4
    80005528:	c7450513          	addi	a0,a0,-908 # 80009198 <_ZZ13printInteger1mE6digits+0xc8>
    8000552c:	00000097          	auipc	ra,0x0
    80005530:	50c080e7          	jalr	1292(ra) # 80005a38 <_Z11printStringPKc>
        return;
    80005534:	000b8113          	mv	sp,s7
    80005538:	2380006f          	j	80005770 <_Z29producerConsumer_CPP_Sync_APIv+0x37c>
    waitForAll = new Semaphore(0);
    8000553c:	01000513          	li	a0,16
    80005540:	ffffc097          	auipc	ra,0xffffc
    80005544:	610080e7          	jalr	1552(ra) # 80001b50 <_Znwm>
    80005548:	00050493          	mv	s1,a0
    8000554c:	00000593          	li	a1,0
    80005550:	ffffd097          	auipc	ra,0xffffd
    80005554:	8bc080e7          	jalr	-1860(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    80005558:	00006797          	auipc	a5,0x6
    8000555c:	6c97b423          	sd	s1,1736(a5) # 8000bc20 <_ZL10waitForAll>
    Thread* threads[threadNum];
    80005560:	00391793          	slli	a5,s2,0x3
    80005564:	00f78793          	addi	a5,a5,15
    80005568:	ff07f793          	andi	a5,a5,-16
    8000556c:	40f10133          	sub	sp,sp,a5
    80005570:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    80005574:	0019071b          	addiw	a4,s2,1
    80005578:	00171793          	slli	a5,a4,0x1
    8000557c:	00e787b3          	add	a5,a5,a4
    80005580:	00379793          	slli	a5,a5,0x3
    80005584:	00f78793          	addi	a5,a5,15
    80005588:	ff07f793          	andi	a5,a5,-16
    8000558c:	40f10133          	sub	sp,sp,a5
    80005590:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    80005594:	00191c13          	slli	s8,s2,0x1
    80005598:	012c07b3          	add	a5,s8,s2
    8000559c:	00379793          	slli	a5,a5,0x3
    800055a0:	00fa07b3          	add	a5,s4,a5
    800055a4:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    800055a8:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    800055ac:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    800055b0:	02800513          	li	a0,40
    800055b4:	ffffc097          	auipc	ra,0xffffc
    800055b8:	59c080e7          	jalr	1436(ra) # 80001b50 <_Znwm>
    800055bc:	00050b13          	mv	s6,a0
    800055c0:	012c0c33          	add	s8,s8,s2
    800055c4:	003c1c13          	slli	s8,s8,0x3
    800055c8:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800055cc:	ffffc097          	auipc	ra,0xffffc
    800055d0:	7e8080e7          	jalr	2024(ra) # 80001db4 <_ZN6ThreadC1Ev>
    800055d4:	00006797          	auipc	a5,0x6
    800055d8:	47478793          	addi	a5,a5,1140 # 8000ba48 <_ZTV12ConsumerSync+0x10>
    800055dc:	00fb3023          	sd	a5,0(s6)
    800055e0:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    800055e4:	000b0513          	mv	a0,s6
    800055e8:	ffffc097          	auipc	ra,0xffffc
    800055ec:	750080e7          	jalr	1872(ra) # 80001d38 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    800055f0:	00000493          	li	s1,0
    800055f4:	0380006f          	j	8000562c <_Z29producerConsumer_CPP_Sync_APIv+0x238>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800055f8:	00006797          	auipc	a5,0x6
    800055fc:	42878793          	addi	a5,a5,1064 # 8000ba20 <_ZTV12ProducerSync+0x10>
    80005600:	00fcb023          	sd	a5,0(s9)
    80005604:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    80005608:	00349793          	slli	a5,s1,0x3
    8000560c:	00f987b3          	add	a5,s3,a5
    80005610:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    80005614:	00349793          	slli	a5,s1,0x3
    80005618:	00f987b3          	add	a5,s3,a5
    8000561c:	0007b503          	ld	a0,0(a5)
    80005620:	ffffc097          	auipc	ra,0xffffc
    80005624:	718080e7          	jalr	1816(ra) # 80001d38 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80005628:	0014849b          	addiw	s1,s1,1
    8000562c:	0b24d063          	bge	s1,s2,800056cc <_Z29producerConsumer_CPP_Sync_APIv+0x2d8>
        data[i].id = i;
    80005630:	00149793          	slli	a5,s1,0x1
    80005634:	009787b3          	add	a5,a5,s1
    80005638:	00379793          	slli	a5,a5,0x3
    8000563c:	00fa07b3          	add	a5,s4,a5
    80005640:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80005644:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    80005648:	00006717          	auipc	a4,0x6
    8000564c:	5d873703          	ld	a4,1496(a4) # 8000bc20 <_ZL10waitForAll>
    80005650:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    80005654:	02905863          	blez	s1,80005684 <_Z29producerConsumer_CPP_Sync_APIv+0x290>
            threads[i] = new ProducerSync(data+i);
    80005658:	02800513          	li	a0,40
    8000565c:	ffffc097          	auipc	ra,0xffffc
    80005660:	4f4080e7          	jalr	1268(ra) # 80001b50 <_Znwm>
    80005664:	00050c93          	mv	s9,a0
    80005668:	00149c13          	slli	s8,s1,0x1
    8000566c:	009c0c33          	add	s8,s8,s1
    80005670:	003c1c13          	slli	s8,s8,0x3
    80005674:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80005678:	ffffc097          	auipc	ra,0xffffc
    8000567c:	73c080e7          	jalr	1852(ra) # 80001db4 <_ZN6ThreadC1Ev>
    80005680:	f79ff06f          	j	800055f8 <_Z29producerConsumer_CPP_Sync_APIv+0x204>
            threads[i] = new ProducerKeyboard(data+i);
    80005684:	02800513          	li	a0,40
    80005688:	ffffc097          	auipc	ra,0xffffc
    8000568c:	4c8080e7          	jalr	1224(ra) # 80001b50 <_Znwm>
    80005690:	00050c93          	mv	s9,a0
    80005694:	00149c13          	slli	s8,s1,0x1
    80005698:	009c0c33          	add	s8,s8,s1
    8000569c:	003c1c13          	slli	s8,s8,0x3
    800056a0:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800056a4:	ffffc097          	auipc	ra,0xffffc
    800056a8:	710080e7          	jalr	1808(ra) # 80001db4 <_ZN6ThreadC1Ev>
    800056ac:	00006797          	auipc	a5,0x6
    800056b0:	34c78793          	addi	a5,a5,844 # 8000b9f8 <_ZTV16ProducerKeyboard+0x10>
    800056b4:	00fcb023          	sd	a5,0(s9)
    800056b8:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    800056bc:	00349793          	slli	a5,s1,0x3
    800056c0:	00f987b3          	add	a5,s3,a5
    800056c4:	0197b023          	sd	s9,0(a5)
    800056c8:	f4dff06f          	j	80005614 <_Z29producerConsumer_CPP_Sync_APIv+0x220>
    Thread::dispatch();
    800056cc:	ffffc097          	auipc	ra,0xffffc
    800056d0:	6c0080e7          	jalr	1728(ra) # 80001d8c <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800056d4:	00000493          	li	s1,0
    800056d8:	00994e63          	blt	s2,s1,800056f4 <_Z29producerConsumer_CPP_Sync_APIv+0x300>
        waitForAll->wait();
    800056dc:	00006517          	auipc	a0,0x6
    800056e0:	54453503          	ld	a0,1348(a0) # 8000bc20 <_ZL10waitForAll>
    800056e4:	ffffc097          	auipc	ra,0xffffc
    800056e8:	760080e7          	jalr	1888(ra) # 80001e44 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    800056ec:	0014849b          	addiw	s1,s1,1
    800056f0:	fe9ff06f          	j	800056d8 <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    800056f4:	00000493          	li	s1,0
    800056f8:	0080006f          	j	80005700 <_Z29producerConsumer_CPP_Sync_APIv+0x30c>
    800056fc:	0014849b          	addiw	s1,s1,1
    80005700:	0324d263          	bge	s1,s2,80005724 <_Z29producerConsumer_CPP_Sync_APIv+0x330>
        delete threads[i];
    80005704:	00349793          	slli	a5,s1,0x3
    80005708:	00f987b3          	add	a5,s3,a5
    8000570c:	0007b503          	ld	a0,0(a5)
    80005710:	fe0506e3          	beqz	a0,800056fc <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    80005714:	00053783          	ld	a5,0(a0)
    80005718:	0087b783          	ld	a5,8(a5)
    8000571c:	000780e7          	jalr	a5
    80005720:	fddff06f          	j	800056fc <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    delete consumerThread;
    80005724:	000b0a63          	beqz	s6,80005738 <_Z29producerConsumer_CPP_Sync_APIv+0x344>
    80005728:	000b3783          	ld	a5,0(s6)
    8000572c:	0087b783          	ld	a5,8(a5)
    80005730:	000b0513          	mv	a0,s6
    80005734:	000780e7          	jalr	a5
    delete waitForAll;
    80005738:	00006517          	auipc	a0,0x6
    8000573c:	4e853503          	ld	a0,1256(a0) # 8000bc20 <_ZL10waitForAll>
    80005740:	00050863          	beqz	a0,80005750 <_Z29producerConsumer_CPP_Sync_APIv+0x35c>
    80005744:	00053783          	ld	a5,0(a0)
    80005748:	0087b783          	ld	a5,8(a5)
    8000574c:	000780e7          	jalr	a5
    delete buffer;
    80005750:	000a8e63          	beqz	s5,8000576c <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    80005754:	000a8513          	mv	a0,s5
    80005758:	00001097          	auipc	ra,0x1
    8000575c:	8a8080e7          	jalr	-1880(ra) # 80006000 <_ZN9BufferCPPD1Ev>
    80005760:	000a8513          	mv	a0,s5
    80005764:	ffffc097          	auipc	ra,0xffffc
    80005768:	43c080e7          	jalr	1084(ra) # 80001ba0 <_ZdlPv>
    8000576c:	000b8113          	mv	sp,s7

}
    80005770:	f8040113          	addi	sp,s0,-128
    80005774:	07813083          	ld	ra,120(sp)
    80005778:	07013403          	ld	s0,112(sp)
    8000577c:	06813483          	ld	s1,104(sp)
    80005780:	06013903          	ld	s2,96(sp)
    80005784:	05813983          	ld	s3,88(sp)
    80005788:	05013a03          	ld	s4,80(sp)
    8000578c:	04813a83          	ld	s5,72(sp)
    80005790:	04013b03          	ld	s6,64(sp)
    80005794:	03813b83          	ld	s7,56(sp)
    80005798:	03013c03          	ld	s8,48(sp)
    8000579c:	02813c83          	ld	s9,40(sp)
    800057a0:	08010113          	addi	sp,sp,128
    800057a4:	00008067          	ret
    800057a8:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    800057ac:	000a8513          	mv	a0,s5
    800057b0:	ffffc097          	auipc	ra,0xffffc
    800057b4:	3f0080e7          	jalr	1008(ra) # 80001ba0 <_ZdlPv>
    800057b8:	00048513          	mv	a0,s1
    800057bc:	00007097          	auipc	ra,0x7
    800057c0:	54c080e7          	jalr	1356(ra) # 8000cd08 <_Unwind_Resume>
    800057c4:	00050913          	mv	s2,a0
    waitForAll = new Semaphore(0);
    800057c8:	00048513          	mv	a0,s1
    800057cc:	ffffc097          	auipc	ra,0xffffc
    800057d0:	3d4080e7          	jalr	980(ra) # 80001ba0 <_ZdlPv>
    800057d4:	00090513          	mv	a0,s2
    800057d8:	00007097          	auipc	ra,0x7
    800057dc:	530080e7          	jalr	1328(ra) # 8000cd08 <_Unwind_Resume>
    800057e0:	00050493          	mv	s1,a0
    consumerThread = new ConsumerSync(data+threadNum);
    800057e4:	000b0513          	mv	a0,s6
    800057e8:	ffffc097          	auipc	ra,0xffffc
    800057ec:	3b8080e7          	jalr	952(ra) # 80001ba0 <_ZdlPv>
    800057f0:	00048513          	mv	a0,s1
    800057f4:	00007097          	auipc	ra,0x7
    800057f8:	514080e7          	jalr	1300(ra) # 8000cd08 <_Unwind_Resume>
    800057fc:	00050493          	mv	s1,a0
            threads[i] = new ProducerSync(data+i);
    80005800:	000c8513          	mv	a0,s9
    80005804:	ffffc097          	auipc	ra,0xffffc
    80005808:	39c080e7          	jalr	924(ra) # 80001ba0 <_ZdlPv>
    8000580c:	00048513          	mv	a0,s1
    80005810:	00007097          	auipc	ra,0x7
    80005814:	4f8080e7          	jalr	1272(ra) # 8000cd08 <_Unwind_Resume>
    80005818:	00050493          	mv	s1,a0
            threads[i] = new ProducerKeyboard(data+i);
    8000581c:	000c8513          	mv	a0,s9
    80005820:	ffffc097          	auipc	ra,0xffffc
    80005824:	380080e7          	jalr	896(ra) # 80001ba0 <_ZdlPv>
    80005828:	00048513          	mv	a0,s1
    8000582c:	00007097          	auipc	ra,0x7
    80005830:	4dc080e7          	jalr	1244(ra) # 8000cd08 <_Unwind_Resume>

0000000080005834 <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    80005834:	ff010113          	addi	sp,sp,-16
    80005838:	00113423          	sd	ra,8(sp)
    8000583c:	00813023          	sd	s0,0(sp)
    80005840:	01010413          	addi	s0,sp,16
    80005844:	00006797          	auipc	a5,0x6
    80005848:	20478793          	addi	a5,a5,516 # 8000ba48 <_ZTV12ConsumerSync+0x10>
    8000584c:	00f53023          	sd	a5,0(a0)
    80005850:	ffffc097          	auipc	ra,0xffffc
    80005854:	3a0080e7          	jalr	928(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80005858:	00813083          	ld	ra,8(sp)
    8000585c:	00013403          	ld	s0,0(sp)
    80005860:	01010113          	addi	sp,sp,16
    80005864:	00008067          	ret

0000000080005868 <_ZN12ConsumerSyncD0Ev>:
    80005868:	fe010113          	addi	sp,sp,-32
    8000586c:	00113c23          	sd	ra,24(sp)
    80005870:	00813823          	sd	s0,16(sp)
    80005874:	00913423          	sd	s1,8(sp)
    80005878:	02010413          	addi	s0,sp,32
    8000587c:	00050493          	mv	s1,a0
    80005880:	00006797          	auipc	a5,0x6
    80005884:	1c878793          	addi	a5,a5,456 # 8000ba48 <_ZTV12ConsumerSync+0x10>
    80005888:	00f53023          	sd	a5,0(a0)
    8000588c:	ffffc097          	auipc	ra,0xffffc
    80005890:	364080e7          	jalr	868(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80005894:	00048513          	mv	a0,s1
    80005898:	ffffc097          	auipc	ra,0xffffc
    8000589c:	308080e7          	jalr	776(ra) # 80001ba0 <_ZdlPv>
    800058a0:	01813083          	ld	ra,24(sp)
    800058a4:	01013403          	ld	s0,16(sp)
    800058a8:	00813483          	ld	s1,8(sp)
    800058ac:	02010113          	addi	sp,sp,32
    800058b0:	00008067          	ret

00000000800058b4 <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    800058b4:	ff010113          	addi	sp,sp,-16
    800058b8:	00113423          	sd	ra,8(sp)
    800058bc:	00813023          	sd	s0,0(sp)
    800058c0:	01010413          	addi	s0,sp,16
    800058c4:	00006797          	auipc	a5,0x6
    800058c8:	15c78793          	addi	a5,a5,348 # 8000ba20 <_ZTV12ProducerSync+0x10>
    800058cc:	00f53023          	sd	a5,0(a0)
    800058d0:	ffffc097          	auipc	ra,0xffffc
    800058d4:	320080e7          	jalr	800(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    800058d8:	00813083          	ld	ra,8(sp)
    800058dc:	00013403          	ld	s0,0(sp)
    800058e0:	01010113          	addi	sp,sp,16
    800058e4:	00008067          	ret

00000000800058e8 <_ZN12ProducerSyncD0Ev>:
    800058e8:	fe010113          	addi	sp,sp,-32
    800058ec:	00113c23          	sd	ra,24(sp)
    800058f0:	00813823          	sd	s0,16(sp)
    800058f4:	00913423          	sd	s1,8(sp)
    800058f8:	02010413          	addi	s0,sp,32
    800058fc:	00050493          	mv	s1,a0
    80005900:	00006797          	auipc	a5,0x6
    80005904:	12078793          	addi	a5,a5,288 # 8000ba20 <_ZTV12ProducerSync+0x10>
    80005908:	00f53023          	sd	a5,0(a0)
    8000590c:	ffffc097          	auipc	ra,0xffffc
    80005910:	2e4080e7          	jalr	740(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80005914:	00048513          	mv	a0,s1
    80005918:	ffffc097          	auipc	ra,0xffffc
    8000591c:	288080e7          	jalr	648(ra) # 80001ba0 <_ZdlPv>
    80005920:	01813083          	ld	ra,24(sp)
    80005924:	01013403          	ld	s0,16(sp)
    80005928:	00813483          	ld	s1,8(sp)
    8000592c:	02010113          	addi	sp,sp,32
    80005930:	00008067          	ret

0000000080005934 <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    80005934:	ff010113          	addi	sp,sp,-16
    80005938:	00113423          	sd	ra,8(sp)
    8000593c:	00813023          	sd	s0,0(sp)
    80005940:	01010413          	addi	s0,sp,16
    80005944:	00006797          	auipc	a5,0x6
    80005948:	0b478793          	addi	a5,a5,180 # 8000b9f8 <_ZTV16ProducerKeyboard+0x10>
    8000594c:	00f53023          	sd	a5,0(a0)
    80005950:	ffffc097          	auipc	ra,0xffffc
    80005954:	2a0080e7          	jalr	672(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80005958:	00813083          	ld	ra,8(sp)
    8000595c:	00013403          	ld	s0,0(sp)
    80005960:	01010113          	addi	sp,sp,16
    80005964:	00008067          	ret

0000000080005968 <_ZN16ProducerKeyboardD0Ev>:
    80005968:	fe010113          	addi	sp,sp,-32
    8000596c:	00113c23          	sd	ra,24(sp)
    80005970:	00813823          	sd	s0,16(sp)
    80005974:	00913423          	sd	s1,8(sp)
    80005978:	02010413          	addi	s0,sp,32
    8000597c:	00050493          	mv	s1,a0
    80005980:	00006797          	auipc	a5,0x6
    80005984:	07878793          	addi	a5,a5,120 # 8000b9f8 <_ZTV16ProducerKeyboard+0x10>
    80005988:	00f53023          	sd	a5,0(a0)
    8000598c:	ffffc097          	auipc	ra,0xffffc
    80005990:	264080e7          	jalr	612(ra) # 80001bf0 <_ZN6ThreadD1Ev>
    80005994:	00048513          	mv	a0,s1
    80005998:	ffffc097          	auipc	ra,0xffffc
    8000599c:	208080e7          	jalr	520(ra) # 80001ba0 <_ZdlPv>
    800059a0:	01813083          	ld	ra,24(sp)
    800059a4:	01013403          	ld	s0,16(sp)
    800059a8:	00813483          	ld	s1,8(sp)
    800059ac:	02010113          	addi	sp,sp,32
    800059b0:	00008067          	ret

00000000800059b4 <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    800059b4:	ff010113          	addi	sp,sp,-16
    800059b8:	00113423          	sd	ra,8(sp)
    800059bc:	00813023          	sd	s0,0(sp)
    800059c0:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    800059c4:	02053583          	ld	a1,32(a0)
    800059c8:	fffff097          	auipc	ra,0xfffff
    800059cc:	7e4080e7          	jalr	2020(ra) # 800051ac <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    800059d0:	00813083          	ld	ra,8(sp)
    800059d4:	00013403          	ld	s0,0(sp)
    800059d8:	01010113          	addi	sp,sp,16
    800059dc:	00008067          	ret

00000000800059e0 <_ZN12ProducerSync3runEv>:
    void run() override {
    800059e0:	ff010113          	addi	sp,sp,-16
    800059e4:	00113423          	sd	ra,8(sp)
    800059e8:	00813023          	sd	s0,0(sp)
    800059ec:	01010413          	addi	s0,sp,16
        producer(td);
    800059f0:	02053583          	ld	a1,32(a0)
    800059f4:	00000097          	auipc	ra,0x0
    800059f8:	878080e7          	jalr	-1928(ra) # 8000526c <_ZN12ProducerSync8producerEPv>
    }
    800059fc:	00813083          	ld	ra,8(sp)
    80005a00:	00013403          	ld	s0,0(sp)
    80005a04:	01010113          	addi	sp,sp,16
    80005a08:	00008067          	ret

0000000080005a0c <_ZN12ConsumerSync3runEv>:
    void run() override {
    80005a0c:	ff010113          	addi	sp,sp,-16
    80005a10:	00113423          	sd	ra,8(sp)
    80005a14:	00813023          	sd	s0,0(sp)
    80005a18:	01010413          	addi	s0,sp,16
        consumer(td);
    80005a1c:	02053583          	ld	a1,32(a0)
    80005a20:	00000097          	auipc	ra,0x0
    80005a24:	8e0080e7          	jalr	-1824(ra) # 80005300 <_ZN12ConsumerSync8consumerEPv>
    }
    80005a28:	00813083          	ld	ra,8(sp)
    80005a2c:	00013403          	ld	s0,0(sp)
    80005a30:	01010113          	addi	sp,sp,16
    80005a34:	00008067          	ret

0000000080005a38 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    80005a38:	fe010113          	addi	sp,sp,-32
    80005a3c:	00113c23          	sd	ra,24(sp)
    80005a40:	00813823          	sd	s0,16(sp)
    80005a44:	00913423          	sd	s1,8(sp)
    80005a48:	02010413          	addi	s0,sp,32
    80005a4c:	00050493          	mv	s1,a0
    LOCK();
    80005a50:	00100613          	li	a2,1
    80005a54:	00000593          	li	a1,0
    80005a58:	00006517          	auipc	a0,0x6
    80005a5c:	1d050513          	addi	a0,a0,464 # 8000bc28 <lockPrint>
    80005a60:	ffffc097          	auipc	ra,0xffffc
    80005a64:	868080e7          	jalr	-1944(ra) # 800012c8 <copy_and_swap>
    80005a68:	00050863          	beqz	a0,80005a78 <_Z11printStringPKc+0x40>
    80005a6c:	ffffc097          	auipc	ra,0xffffc
    80005a70:	9e8080e7          	jalr	-1560(ra) # 80001454 <thread_dispatch>
    80005a74:	fddff06f          	j	80005a50 <_Z11printStringPKc+0x18>
    while (*string != '\0')
    80005a78:	0004c503          	lbu	a0,0(s1)
    80005a7c:	00050a63          	beqz	a0,80005a90 <_Z11printStringPKc+0x58>
    {
        putc(*string);
    80005a80:	ffffc097          	auipc	ra,0xffffc
    80005a84:	c14080e7          	jalr	-1004(ra) # 80001694 <putc>
        string++;
    80005a88:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005a8c:	fedff06f          	j	80005a78 <_Z11printStringPKc+0x40>
    }
    UNLOCK();
    80005a90:	00000613          	li	a2,0
    80005a94:	00100593          	li	a1,1
    80005a98:	00006517          	auipc	a0,0x6
    80005a9c:	19050513          	addi	a0,a0,400 # 8000bc28 <lockPrint>
    80005aa0:	ffffc097          	auipc	ra,0xffffc
    80005aa4:	828080e7          	jalr	-2008(ra) # 800012c8 <copy_and_swap>
    80005aa8:	fe0514e3          	bnez	a0,80005a90 <_Z11printStringPKc+0x58>
}
    80005aac:	01813083          	ld	ra,24(sp)
    80005ab0:	01013403          	ld	s0,16(sp)
    80005ab4:	00813483          	ld	s1,8(sp)
    80005ab8:	02010113          	addi	sp,sp,32
    80005abc:	00008067          	ret

0000000080005ac0 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80005ac0:	fd010113          	addi	sp,sp,-48
    80005ac4:	02113423          	sd	ra,40(sp)
    80005ac8:	02813023          	sd	s0,32(sp)
    80005acc:	00913c23          	sd	s1,24(sp)
    80005ad0:	01213823          	sd	s2,16(sp)
    80005ad4:	01313423          	sd	s3,8(sp)
    80005ad8:	01413023          	sd	s4,0(sp)
    80005adc:	03010413          	addi	s0,sp,48
    80005ae0:	00050993          	mv	s3,a0
    80005ae4:	00058a13          	mv	s4,a1
    LOCK();
    80005ae8:	00100613          	li	a2,1
    80005aec:	00000593          	li	a1,0
    80005af0:	00006517          	auipc	a0,0x6
    80005af4:	13850513          	addi	a0,a0,312 # 8000bc28 <lockPrint>
    80005af8:	ffffb097          	auipc	ra,0xffffb
    80005afc:	7d0080e7          	jalr	2000(ra) # 800012c8 <copy_and_swap>
    80005b00:	00050863          	beqz	a0,80005b10 <_Z9getStringPci+0x50>
    80005b04:	ffffc097          	auipc	ra,0xffffc
    80005b08:	950080e7          	jalr	-1712(ra) # 80001454 <thread_dispatch>
    80005b0c:	fddff06f          	j	80005ae8 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    80005b10:	00000913          	li	s2,0
    80005b14:	00090493          	mv	s1,s2
    80005b18:	0019091b          	addiw	s2,s2,1
    80005b1c:	03495a63          	bge	s2,s4,80005b50 <_Z9getStringPci+0x90>
        cc = getc();
    80005b20:	ffffc097          	auipc	ra,0xffffc
    80005b24:	b34080e7          	jalr	-1228(ra) # 80001654 <getc>
        if(cc < 1)
    80005b28:	02050463          	beqz	a0,80005b50 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    80005b2c:	009984b3          	add	s1,s3,s1
    80005b30:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    80005b34:	00a00793          	li	a5,10
    80005b38:	00f50a63          	beq	a0,a5,80005b4c <_Z9getStringPci+0x8c>
    80005b3c:	00d00793          	li	a5,13
    80005b40:	fcf51ae3          	bne	a0,a5,80005b14 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80005b44:	00090493          	mv	s1,s2
    80005b48:	0080006f          	j	80005b50 <_Z9getStringPci+0x90>
    80005b4c:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    80005b50:	009984b3          	add	s1,s3,s1
    80005b54:	00048023          	sb	zero,0(s1)

    UNLOCK();
    80005b58:	00000613          	li	a2,0
    80005b5c:	00100593          	li	a1,1
    80005b60:	00006517          	auipc	a0,0x6
    80005b64:	0c850513          	addi	a0,a0,200 # 8000bc28 <lockPrint>
    80005b68:	ffffb097          	auipc	ra,0xffffb
    80005b6c:	760080e7          	jalr	1888(ra) # 800012c8 <copy_and_swap>
    80005b70:	fe0514e3          	bnez	a0,80005b58 <_Z9getStringPci+0x98>
    return buf;
}
    80005b74:	00098513          	mv	a0,s3
    80005b78:	02813083          	ld	ra,40(sp)
    80005b7c:	02013403          	ld	s0,32(sp)
    80005b80:	01813483          	ld	s1,24(sp)
    80005b84:	01013903          	ld	s2,16(sp)
    80005b88:	00813983          	ld	s3,8(sp)
    80005b8c:	00013a03          	ld	s4,0(sp)
    80005b90:	03010113          	addi	sp,sp,48
    80005b94:	00008067          	ret

0000000080005b98 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80005b98:	ff010113          	addi	sp,sp,-16
    80005b9c:	00813423          	sd	s0,8(sp)
    80005ba0:	01010413          	addi	s0,sp,16
    80005ba4:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80005ba8:	00000513          	li	a0,0
    while ('0' <= *s && *s <= '9')
    80005bac:	0006c603          	lbu	a2,0(a3)
    80005bb0:	fd06071b          	addiw	a4,a2,-48
    80005bb4:	0ff77713          	andi	a4,a4,255
    80005bb8:	00900793          	li	a5,9
    80005bbc:	02e7e063          	bltu	a5,a4,80005bdc <_Z11stringToIntPKc+0x44>
        n = n * 10 + *s++ - '0';
    80005bc0:	0025179b          	slliw	a5,a0,0x2
    80005bc4:	00a787bb          	addw	a5,a5,a0
    80005bc8:	0017979b          	slliw	a5,a5,0x1
    80005bcc:	00168693          	addi	a3,a3,1
    80005bd0:	00c787bb          	addw	a5,a5,a2
    80005bd4:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80005bd8:	fd5ff06f          	j	80005bac <_Z11stringToIntPKc+0x14>
    return n;
}
    80005bdc:	00813403          	ld	s0,8(sp)
    80005be0:	01010113          	addi	sp,sp,16
    80005be4:	00008067          	ret

0000000080005be8 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    80005be8:	fc010113          	addi	sp,sp,-64
    80005bec:	02113c23          	sd	ra,56(sp)
    80005bf0:	02813823          	sd	s0,48(sp)
    80005bf4:	02913423          	sd	s1,40(sp)
    80005bf8:	03213023          	sd	s2,32(sp)
    80005bfc:	01313c23          	sd	s3,24(sp)
    80005c00:	04010413          	addi	s0,sp,64
    80005c04:	00050493          	mv	s1,a0
    80005c08:	00058913          	mv	s2,a1
    80005c0c:	00060993          	mv	s3,a2
    LOCK();
    80005c10:	00100613          	li	a2,1
    80005c14:	00000593          	li	a1,0
    80005c18:	00006517          	auipc	a0,0x6
    80005c1c:	01050513          	addi	a0,a0,16 # 8000bc28 <lockPrint>
    80005c20:	ffffb097          	auipc	ra,0xffffb
    80005c24:	6a8080e7          	jalr	1704(ra) # 800012c8 <copy_and_swap>
    80005c28:	00050863          	beqz	a0,80005c38 <_Z8printIntiii+0x50>
    80005c2c:	ffffc097          	auipc	ra,0xffffc
    80005c30:	828080e7          	jalr	-2008(ra) # 80001454 <thread_dispatch>
    80005c34:	fddff06f          	j	80005c10 <_Z8printIntiii+0x28>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    80005c38:	00098463          	beqz	s3,80005c40 <_Z8printIntiii+0x58>
    80005c3c:	0804c463          	bltz	s1,80005cc4 <_Z8printIntiii+0xdc>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    80005c40:	0004851b          	sext.w	a0,s1
    neg = 0;
    80005c44:	00000593          	li	a1,0
    }

    i = 0;
    80005c48:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80005c4c:	0009079b          	sext.w	a5,s2
    80005c50:	0325773b          	remuw	a4,a0,s2
    80005c54:	00048613          	mv	a2,s1
    80005c58:	0014849b          	addiw	s1,s1,1
    80005c5c:	02071693          	slli	a3,a4,0x20
    80005c60:	0206d693          	srli	a3,a3,0x20
    80005c64:	00006717          	auipc	a4,0x6
    80005c68:	dfc70713          	addi	a4,a4,-516 # 8000ba60 <digits>
    80005c6c:	00d70733          	add	a4,a4,a3
    80005c70:	00074683          	lbu	a3,0(a4)
    80005c74:	fd040713          	addi	a4,s0,-48
    80005c78:	00c70733          	add	a4,a4,a2
    80005c7c:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80005c80:	0005071b          	sext.w	a4,a0
    80005c84:	0325553b          	divuw	a0,a0,s2
    80005c88:	fcf772e3          	bgeu	a4,a5,80005c4c <_Z8printIntiii+0x64>
    if(neg)
    80005c8c:	00058c63          	beqz	a1,80005ca4 <_Z8printIntiii+0xbc>
        buf[i++] = '-';
    80005c90:	fd040793          	addi	a5,s0,-48
    80005c94:	009784b3          	add	s1,a5,s1
    80005c98:	02d00793          	li	a5,45
    80005c9c:	fef48823          	sb	a5,-16(s1)
    80005ca0:	0026049b          	addiw	s1,a2,2

    while(--i >= 0)
    80005ca4:	fff4849b          	addiw	s1,s1,-1
    80005ca8:	0204c463          	bltz	s1,80005cd0 <_Z8printIntiii+0xe8>
        putc(buf[i]);
    80005cac:	fd040793          	addi	a5,s0,-48
    80005cb0:	009787b3          	add	a5,a5,s1
    80005cb4:	ff07c503          	lbu	a0,-16(a5)
    80005cb8:	ffffc097          	auipc	ra,0xffffc
    80005cbc:	9dc080e7          	jalr	-1572(ra) # 80001694 <putc>
    80005cc0:	fe5ff06f          	j	80005ca4 <_Z8printIntiii+0xbc>
        x = -xx;
    80005cc4:	4090053b          	negw	a0,s1
        neg = 1;
    80005cc8:	00100593          	li	a1,1
        x = -xx;
    80005ccc:	f7dff06f          	j	80005c48 <_Z8printIntiii+0x60>

    UNLOCK();
    80005cd0:	00000613          	li	a2,0
    80005cd4:	00100593          	li	a1,1
    80005cd8:	00006517          	auipc	a0,0x6
    80005cdc:	f5050513          	addi	a0,a0,-176 # 8000bc28 <lockPrint>
    80005ce0:	ffffb097          	auipc	ra,0xffffb
    80005ce4:	5e8080e7          	jalr	1512(ra) # 800012c8 <copy_and_swap>
    80005ce8:	fe0514e3          	bnez	a0,80005cd0 <_Z8printIntiii+0xe8>
    80005cec:	03813083          	ld	ra,56(sp)
    80005cf0:	03013403          	ld	s0,48(sp)
    80005cf4:	02813483          	ld	s1,40(sp)
    80005cf8:	02013903          	ld	s2,32(sp)
    80005cfc:	01813983          	ld	s3,24(sp)
    80005d00:	04010113          	addi	sp,sp,64
    80005d04:	00008067          	ret

0000000080005d08 <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80005d08:	fd010113          	addi	sp,sp,-48
    80005d0c:	02113423          	sd	ra,40(sp)
    80005d10:	02813023          	sd	s0,32(sp)
    80005d14:	00913c23          	sd	s1,24(sp)
    80005d18:	01213823          	sd	s2,16(sp)
    80005d1c:	01313423          	sd	s3,8(sp)
    80005d20:	03010413          	addi	s0,sp,48
    80005d24:	00050493          	mv	s1,a0
    80005d28:	00058913          	mv	s2,a1
    80005d2c:	0015879b          	addiw	a5,a1,1
    80005d30:	0007851b          	sext.w	a0,a5
    80005d34:	00f4a023          	sw	a5,0(s1)
    80005d38:	0004a823          	sw	zero,16(s1)
    80005d3c:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80005d40:	00251513          	slli	a0,a0,0x2
    80005d44:	ffffb097          	auipc	ra,0xffffb
    80005d48:	5cc080e7          	jalr	1484(ra) # 80001310 <mem_alloc>
    80005d4c:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    80005d50:	01000513          	li	a0,16
    80005d54:	ffffc097          	auipc	ra,0xffffc
    80005d58:	dfc080e7          	jalr	-516(ra) # 80001b50 <_Znwm>
    80005d5c:	00050993          	mv	s3,a0
    80005d60:	00000593          	li	a1,0
    80005d64:	ffffc097          	auipc	ra,0xffffc
    80005d68:	0a8080e7          	jalr	168(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    80005d6c:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    80005d70:	01000513          	li	a0,16
    80005d74:	ffffc097          	auipc	ra,0xffffc
    80005d78:	ddc080e7          	jalr	-548(ra) # 80001b50 <_Znwm>
    80005d7c:	00050993          	mv	s3,a0
    80005d80:	00090593          	mv	a1,s2
    80005d84:	ffffc097          	auipc	ra,0xffffc
    80005d88:	088080e7          	jalr	136(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    80005d8c:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    80005d90:	01000513          	li	a0,16
    80005d94:	ffffc097          	auipc	ra,0xffffc
    80005d98:	dbc080e7          	jalr	-580(ra) # 80001b50 <_Znwm>
    80005d9c:	00050913          	mv	s2,a0
    80005da0:	00100593          	li	a1,1
    80005da4:	ffffc097          	auipc	ra,0xffffc
    80005da8:	068080e7          	jalr	104(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    80005dac:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80005db0:	01000513          	li	a0,16
    80005db4:	ffffc097          	auipc	ra,0xffffc
    80005db8:	d9c080e7          	jalr	-612(ra) # 80001b50 <_Znwm>
    80005dbc:	00050913          	mv	s2,a0
    80005dc0:	00100593          	li	a1,1
    80005dc4:	ffffc097          	auipc	ra,0xffffc
    80005dc8:	048080e7          	jalr	72(ra) # 80001e0c <_ZN9SemaphoreC1Ej>
    80005dcc:	0324b823          	sd	s2,48(s1)
}
    80005dd0:	02813083          	ld	ra,40(sp)
    80005dd4:	02013403          	ld	s0,32(sp)
    80005dd8:	01813483          	ld	s1,24(sp)
    80005ddc:	01013903          	ld	s2,16(sp)
    80005de0:	00813983          	ld	s3,8(sp)
    80005de4:	03010113          	addi	sp,sp,48
    80005de8:	00008067          	ret
    80005dec:	00050493          	mv	s1,a0
    itemAvailable = new Semaphore(0);
    80005df0:	00098513          	mv	a0,s3
    80005df4:	ffffc097          	auipc	ra,0xffffc
    80005df8:	dac080e7          	jalr	-596(ra) # 80001ba0 <_ZdlPv>
    80005dfc:	00048513          	mv	a0,s1
    80005e00:	00007097          	auipc	ra,0x7
    80005e04:	f08080e7          	jalr	-248(ra) # 8000cd08 <_Unwind_Resume>
    80005e08:	00050493          	mv	s1,a0
    spaceAvailable = new Semaphore(_cap);
    80005e0c:	00098513          	mv	a0,s3
    80005e10:	ffffc097          	auipc	ra,0xffffc
    80005e14:	d90080e7          	jalr	-624(ra) # 80001ba0 <_ZdlPv>
    80005e18:	00048513          	mv	a0,s1
    80005e1c:	00007097          	auipc	ra,0x7
    80005e20:	eec080e7          	jalr	-276(ra) # 8000cd08 <_Unwind_Resume>
    80005e24:	00050493          	mv	s1,a0
    mutexHead = new Semaphore(1);
    80005e28:	00090513          	mv	a0,s2
    80005e2c:	ffffc097          	auipc	ra,0xffffc
    80005e30:	d74080e7          	jalr	-652(ra) # 80001ba0 <_ZdlPv>
    80005e34:	00048513          	mv	a0,s1
    80005e38:	00007097          	auipc	ra,0x7
    80005e3c:	ed0080e7          	jalr	-304(ra) # 8000cd08 <_Unwind_Resume>
    80005e40:	00050493          	mv	s1,a0
    mutexTail = new Semaphore(1);
    80005e44:	00090513          	mv	a0,s2
    80005e48:	ffffc097          	auipc	ra,0xffffc
    80005e4c:	d58080e7          	jalr	-680(ra) # 80001ba0 <_ZdlPv>
    80005e50:	00048513          	mv	a0,s1
    80005e54:	00007097          	auipc	ra,0x7
    80005e58:	eb4080e7          	jalr	-332(ra) # 8000cd08 <_Unwind_Resume>

0000000080005e5c <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    80005e5c:	fe010113          	addi	sp,sp,-32
    80005e60:	00113c23          	sd	ra,24(sp)
    80005e64:	00813823          	sd	s0,16(sp)
    80005e68:	00913423          	sd	s1,8(sp)
    80005e6c:	01213023          	sd	s2,0(sp)
    80005e70:	02010413          	addi	s0,sp,32
    80005e74:	00050493          	mv	s1,a0
    80005e78:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    80005e7c:	01853503          	ld	a0,24(a0)
    80005e80:	ffffc097          	auipc	ra,0xffffc
    80005e84:	fc4080e7          	jalr	-60(ra) # 80001e44 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    80005e88:	0304b503          	ld	a0,48(s1)
    80005e8c:	ffffc097          	auipc	ra,0xffffc
    80005e90:	fb8080e7          	jalr	-72(ra) # 80001e44 <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    80005e94:	0084b783          	ld	a5,8(s1)
    80005e98:	0144a703          	lw	a4,20(s1)
    80005e9c:	00271713          	slli	a4,a4,0x2
    80005ea0:	00e787b3          	add	a5,a5,a4
    80005ea4:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80005ea8:	0144a783          	lw	a5,20(s1)
    80005eac:	0017879b          	addiw	a5,a5,1
    80005eb0:	0004a703          	lw	a4,0(s1)
    80005eb4:	02e7e7bb          	remw	a5,a5,a4
    80005eb8:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    80005ebc:	0304b503          	ld	a0,48(s1)
    80005ec0:	ffffc097          	auipc	ra,0xffffc
    80005ec4:	fb0080e7          	jalr	-80(ra) # 80001e70 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80005ec8:	0204b503          	ld	a0,32(s1)
    80005ecc:	ffffc097          	auipc	ra,0xffffc
    80005ed0:	fa4080e7          	jalr	-92(ra) # 80001e70 <_ZN9Semaphore6signalEv>

}
    80005ed4:	01813083          	ld	ra,24(sp)
    80005ed8:	01013403          	ld	s0,16(sp)
    80005edc:	00813483          	ld	s1,8(sp)
    80005ee0:	00013903          	ld	s2,0(sp)
    80005ee4:	02010113          	addi	sp,sp,32
    80005ee8:	00008067          	ret

0000000080005eec <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    80005eec:	fe010113          	addi	sp,sp,-32
    80005ef0:	00113c23          	sd	ra,24(sp)
    80005ef4:	00813823          	sd	s0,16(sp)
    80005ef8:	00913423          	sd	s1,8(sp)
    80005efc:	01213023          	sd	s2,0(sp)
    80005f00:	02010413          	addi	s0,sp,32
    80005f04:	00050493          	mv	s1,a0
    itemAvailable->wait();
    80005f08:	02053503          	ld	a0,32(a0)
    80005f0c:	ffffc097          	auipc	ra,0xffffc
    80005f10:	f38080e7          	jalr	-200(ra) # 80001e44 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    80005f14:	0284b503          	ld	a0,40(s1)
    80005f18:	ffffc097          	auipc	ra,0xffffc
    80005f1c:	f2c080e7          	jalr	-212(ra) # 80001e44 <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    80005f20:	0084b703          	ld	a4,8(s1)
    80005f24:	0104a783          	lw	a5,16(s1)
    80005f28:	00279693          	slli	a3,a5,0x2
    80005f2c:	00d70733          	add	a4,a4,a3
    80005f30:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80005f34:	0017879b          	addiw	a5,a5,1
    80005f38:	0004a703          	lw	a4,0(s1)
    80005f3c:	02e7e7bb          	remw	a5,a5,a4
    80005f40:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    80005f44:	0284b503          	ld	a0,40(s1)
    80005f48:	ffffc097          	auipc	ra,0xffffc
    80005f4c:	f28080e7          	jalr	-216(ra) # 80001e70 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    80005f50:	0184b503          	ld	a0,24(s1)
    80005f54:	ffffc097          	auipc	ra,0xffffc
    80005f58:	f1c080e7          	jalr	-228(ra) # 80001e70 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005f5c:	00090513          	mv	a0,s2
    80005f60:	01813083          	ld	ra,24(sp)
    80005f64:	01013403          	ld	s0,16(sp)
    80005f68:	00813483          	ld	s1,8(sp)
    80005f6c:	00013903          	ld	s2,0(sp)
    80005f70:	02010113          	addi	sp,sp,32
    80005f74:	00008067          	ret

0000000080005f78 <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    80005f78:	fe010113          	addi	sp,sp,-32
    80005f7c:	00113c23          	sd	ra,24(sp)
    80005f80:	00813823          	sd	s0,16(sp)
    80005f84:	00913423          	sd	s1,8(sp)
    80005f88:	01213023          	sd	s2,0(sp)
    80005f8c:	02010413          	addi	s0,sp,32
    80005f90:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    80005f94:	02853503          	ld	a0,40(a0)
    80005f98:	ffffc097          	auipc	ra,0xffffc
    80005f9c:	eac080e7          	jalr	-340(ra) # 80001e44 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80005fa0:	0304b503          	ld	a0,48(s1)
    80005fa4:	ffffc097          	auipc	ra,0xffffc
    80005fa8:	ea0080e7          	jalr	-352(ra) # 80001e44 <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    80005fac:	0144a783          	lw	a5,20(s1)
    80005fb0:	0104a903          	lw	s2,16(s1)
    80005fb4:	0327ce63          	blt	a5,s2,80005ff0 <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    80005fb8:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    80005fbc:	0304b503          	ld	a0,48(s1)
    80005fc0:	ffffc097          	auipc	ra,0xffffc
    80005fc4:	eb0080e7          	jalr	-336(ra) # 80001e70 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80005fc8:	0284b503          	ld	a0,40(s1)
    80005fcc:	ffffc097          	auipc	ra,0xffffc
    80005fd0:	ea4080e7          	jalr	-348(ra) # 80001e70 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005fd4:	00090513          	mv	a0,s2
    80005fd8:	01813083          	ld	ra,24(sp)
    80005fdc:	01013403          	ld	s0,16(sp)
    80005fe0:	00813483          	ld	s1,8(sp)
    80005fe4:	00013903          	ld	s2,0(sp)
    80005fe8:	02010113          	addi	sp,sp,32
    80005fec:	00008067          	ret
        ret = cap - head + tail;
    80005ff0:	0004a703          	lw	a4,0(s1)
    80005ff4:	4127093b          	subw	s2,a4,s2
    80005ff8:	00f9093b          	addw	s2,s2,a5
    80005ffc:	fc1ff06f          	j	80005fbc <_ZN9BufferCPP6getCntEv+0x44>

0000000080006000 <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    80006000:	fe010113          	addi	sp,sp,-32
    80006004:	00113c23          	sd	ra,24(sp)
    80006008:	00813823          	sd	s0,16(sp)
    8000600c:	00913423          	sd	s1,8(sp)
    80006010:	02010413          	addi	s0,sp,32
    80006014:	00050493          	mv	s1,a0
    Console::putc('\n');
    80006018:	00a00513          	li	a0,10
    8000601c:	ffffc097          	auipc	ra,0xffffc
    80006020:	f00080e7          	jalr	-256(ra) # 80001f1c <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    80006024:	00003517          	auipc	a0,0x3
    80006028:	2ac50513          	addi	a0,a0,684 # 800092d0 <_ZZ13printInteger1mE6digits+0x200>
    8000602c:	00000097          	auipc	ra,0x0
    80006030:	a0c080e7          	jalr	-1524(ra) # 80005a38 <_Z11printStringPKc>
    while (getCnt()) {
    80006034:	00048513          	mv	a0,s1
    80006038:	00000097          	auipc	ra,0x0
    8000603c:	f40080e7          	jalr	-192(ra) # 80005f78 <_ZN9BufferCPP6getCntEv>
    80006040:	02050c63          	beqz	a0,80006078 <_ZN9BufferCPPD1Ev+0x78>
        char ch = buffer[head];
    80006044:	0084b783          	ld	a5,8(s1)
    80006048:	0104a703          	lw	a4,16(s1)
    8000604c:	00271713          	slli	a4,a4,0x2
    80006050:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    80006054:	0007c503          	lbu	a0,0(a5)
    80006058:	ffffc097          	auipc	ra,0xffffc
    8000605c:	ec4080e7          	jalr	-316(ra) # 80001f1c <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    80006060:	0104a783          	lw	a5,16(s1)
    80006064:	0017879b          	addiw	a5,a5,1
    80006068:	0004a703          	lw	a4,0(s1)
    8000606c:	02e7e7bb          	remw	a5,a5,a4
    80006070:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    80006074:	fc1ff06f          	j	80006034 <_ZN9BufferCPPD1Ev+0x34>
    Console::putc('!');
    80006078:	02100513          	li	a0,33
    8000607c:	ffffc097          	auipc	ra,0xffffc
    80006080:	ea0080e7          	jalr	-352(ra) # 80001f1c <_ZN7Console4putcEc>
    Console::putc('\n');
    80006084:	00a00513          	li	a0,10
    80006088:	ffffc097          	auipc	ra,0xffffc
    8000608c:	e94080e7          	jalr	-364(ra) # 80001f1c <_ZN7Console4putcEc>
    mem_free(buffer);
    80006090:	0084b503          	ld	a0,8(s1)
    80006094:	ffffb097          	auipc	ra,0xffffb
    80006098:	2b8080e7          	jalr	696(ra) # 8000134c <mem_free>
    delete itemAvailable;
    8000609c:	0204b503          	ld	a0,32(s1)
    800060a0:	00050863          	beqz	a0,800060b0 <_ZN9BufferCPPD1Ev+0xb0>
    800060a4:	00053783          	ld	a5,0(a0)
    800060a8:	0087b783          	ld	a5,8(a5)
    800060ac:	000780e7          	jalr	a5
    delete spaceAvailable;
    800060b0:	0184b503          	ld	a0,24(s1)
    800060b4:	00050863          	beqz	a0,800060c4 <_ZN9BufferCPPD1Ev+0xc4>
    800060b8:	00053783          	ld	a5,0(a0)
    800060bc:	0087b783          	ld	a5,8(a5)
    800060c0:	000780e7          	jalr	a5
    delete mutexTail;
    800060c4:	0304b503          	ld	a0,48(s1)
    800060c8:	00050863          	beqz	a0,800060d8 <_ZN9BufferCPPD1Ev+0xd8>
    800060cc:	00053783          	ld	a5,0(a0)
    800060d0:	0087b783          	ld	a5,8(a5)
    800060d4:	000780e7          	jalr	a5
    delete mutexHead;
    800060d8:	0284b503          	ld	a0,40(s1)
    800060dc:	00050863          	beqz	a0,800060ec <_ZN9BufferCPPD1Ev+0xec>
    800060e0:	00053783          	ld	a5,0(a0)
    800060e4:	0087b783          	ld	a5,8(a5)
    800060e8:	000780e7          	jalr	a5
}
    800060ec:	01813083          	ld	ra,24(sp)
    800060f0:	01013403          	ld	s0,16(sp)
    800060f4:	00813483          	ld	s1,8(sp)
    800060f8:	02010113          	addi	sp,sp,32
    800060fc:	00008067          	ret

0000000080006100 <_Z8userMainv>:
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    80006100:	fe010113          	addi	sp,sp,-32
    80006104:	00113c23          	sd	ra,24(sp)
    80006108:	00813823          	sd	s0,16(sp)
    8000610c:	00913423          	sd	s1,8(sp)
    80006110:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    80006114:	00003517          	auipc	a0,0x3
    80006118:	1d450513          	addi	a0,a0,468 # 800092e8 <_ZZ13printInteger1mE6digits+0x218>
    8000611c:	00000097          	auipc	ra,0x0
    80006120:	91c080e7          	jalr	-1764(ra) # 80005a38 <_Z11printStringPKc>
    int test = getc() - '0';
    80006124:	ffffb097          	auipc	ra,0xffffb
    80006128:	530080e7          	jalr	1328(ra) # 80001654 <getc>
    8000612c:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80006130:	ffffb097          	auipc	ra,0xffffb
    80006134:	524080e7          	jalr	1316(ra) # 80001654 <getc>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80006138:	00700793          	li	a5,7
    8000613c:	1097e263          	bltu	a5,s1,80006240 <_Z8userMainv+0x140>
    80006140:	00249493          	slli	s1,s1,0x2
    80006144:	00003717          	auipc	a4,0x3
    80006148:	3fc70713          	addi	a4,a4,1020 # 80009540 <_ZZ13printInteger1mE6digits+0x470>
    8000614c:	00e484b3          	add	s1,s1,a4
    80006150:	0004a783          	lw	a5,0(s1)
    80006154:	00e787b3          	add	a5,a5,a4
    80006158:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    8000615c:	fffff097          	auipc	ra,0xfffff
    80006160:	f54080e7          	jalr	-172(ra) # 800050b0 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80006164:	00003517          	auipc	a0,0x3
    80006168:	1a450513          	addi	a0,a0,420 # 80009308 <_ZZ13printInteger1mE6digits+0x238>
    8000616c:	00000097          	auipc	ra,0x0
    80006170:	8cc080e7          	jalr	-1844(ra) # 80005a38 <_Z11printStringPKc>
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }
    80006174:	01813083          	ld	ra,24(sp)
    80006178:	01013403          	ld	s0,16(sp)
    8000617c:	00813483          	ld	s1,8(sp)
    80006180:	02010113          	addi	sp,sp,32
    80006184:	00008067          	ret
            Threads_CPP_API_test();
    80006188:	ffffe097          	auipc	ra,0xffffe
    8000618c:	e08080e7          	jalr	-504(ra) # 80003f90 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80006190:	00003517          	auipc	a0,0x3
    80006194:	1b850513          	addi	a0,a0,440 # 80009348 <_ZZ13printInteger1mE6digits+0x278>
    80006198:	00000097          	auipc	ra,0x0
    8000619c:	8a0080e7          	jalr	-1888(ra) # 80005a38 <_Z11printStringPKc>
            break;
    800061a0:	fd5ff06f          	j	80006174 <_Z8userMainv+0x74>
            producerConsumer_C_API();
    800061a4:	ffffd097          	auipc	ra,0xffffd
    800061a8:	640080e7          	jalr	1600(ra) # 800037e4 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    800061ac:	00003517          	auipc	a0,0x3
    800061b0:	1dc50513          	addi	a0,a0,476 # 80009388 <_ZZ13printInteger1mE6digits+0x2b8>
    800061b4:	00000097          	auipc	ra,0x0
    800061b8:	884080e7          	jalr	-1916(ra) # 80005a38 <_Z11printStringPKc>
            break;
    800061bc:	fb9ff06f          	j	80006174 <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    800061c0:	fffff097          	auipc	ra,0xfffff
    800061c4:	234080e7          	jalr	564(ra) # 800053f4 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    800061c8:	00003517          	auipc	a0,0x3
    800061cc:	21050513          	addi	a0,a0,528 # 800093d8 <_ZZ13printInteger1mE6digits+0x308>
    800061d0:	00000097          	auipc	ra,0x0
    800061d4:	868080e7          	jalr	-1944(ra) # 80005a38 <_Z11printStringPKc>
            break;
    800061d8:	f9dff06f          	j	80006174 <_Z8userMainv+0x74>
            testSleeping();
    800061dc:	00000097          	auipc	ra,0x0
    800061e0:	11c080e7          	jalr	284(ra) # 800062f8 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    800061e4:	00003517          	auipc	a0,0x3
    800061e8:	24c50513          	addi	a0,a0,588 # 80009430 <_ZZ13printInteger1mE6digits+0x360>
    800061ec:	00000097          	auipc	ra,0x0
    800061f0:	84c080e7          	jalr	-1972(ra) # 80005a38 <_Z11printStringPKc>
            break;
    800061f4:	f81ff06f          	j	80006174 <_Z8userMainv+0x74>
            testConsumerProducer();
    800061f8:	ffffe097          	auipc	ra,0xffffe
    800061fc:	258080e7          	jalr	600(ra) # 80004450 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80006200:	00003517          	auipc	a0,0x3
    80006204:	26050513          	addi	a0,a0,608 # 80009460 <_ZZ13printInteger1mE6digits+0x390>
    80006208:	00000097          	auipc	ra,0x0
    8000620c:	830080e7          	jalr	-2000(ra) # 80005a38 <_Z11printStringPKc>
            break;
    80006210:	f65ff06f          	j	80006174 <_Z8userMainv+0x74>
            System_Mode_test();
    80006214:	00000097          	auipc	ra,0x0
    80006218:	658080e7          	jalr	1624(ra) # 8000686c <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    8000621c:	00003517          	auipc	a0,0x3
    80006220:	28450513          	addi	a0,a0,644 # 800094a0 <_ZZ13printInteger1mE6digits+0x3d0>
    80006224:	00000097          	auipc	ra,0x0
    80006228:	814080e7          	jalr	-2028(ra) # 80005a38 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    8000622c:	00003517          	auipc	a0,0x3
    80006230:	29450513          	addi	a0,a0,660 # 800094c0 <_ZZ13printInteger1mE6digits+0x3f0>
    80006234:	00000097          	auipc	ra,0x0
    80006238:	804080e7          	jalr	-2044(ra) # 80005a38 <_Z11printStringPKc>
            break;
    8000623c:	f39ff06f          	j	80006174 <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    80006240:	00003517          	auipc	a0,0x3
    80006244:	2d850513          	addi	a0,a0,728 # 80009518 <_ZZ13printInteger1mE6digits+0x448>
    80006248:	fffff097          	auipc	ra,0xfffff
    8000624c:	7f0080e7          	jalr	2032(ra) # 80005a38 <_Z11printStringPKc>
    80006250:	f25ff06f          	j	80006174 <_Z8userMainv+0x74>

0000000080006254 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80006254:	fe010113          	addi	sp,sp,-32
    80006258:	00113c23          	sd	ra,24(sp)
    8000625c:	00813823          	sd	s0,16(sp)
    80006260:	00913423          	sd	s1,8(sp)
    80006264:	01213023          	sd	s2,0(sp)
    80006268:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    8000626c:	00053903          	ld	s2,0(a0)
    int i = 6;
    80006270:	00600493          	li	s1,6
    while (--i > 0) {
    80006274:	fff4849b          	addiw	s1,s1,-1
    80006278:	04905463          	blez	s1,800062c0 <_ZL9sleepyRunPv+0x6c>
        printString("Hello ");
    8000627c:	00003517          	auipc	a0,0x3
    80006280:	2e450513          	addi	a0,a0,740 # 80009560 <_ZZ13printInteger1mE6digits+0x490>
    80006284:	fffff097          	auipc	ra,0xfffff
    80006288:	7b4080e7          	jalr	1972(ra) # 80005a38 <_Z11printStringPKc>
        printInt(sleep_time);
    8000628c:	00000613          	li	a2,0
    80006290:	00a00593          	li	a1,10
    80006294:	0009051b          	sext.w	a0,s2
    80006298:	00000097          	auipc	ra,0x0
    8000629c:	950080e7          	jalr	-1712(ra) # 80005be8 <_Z8printIntiii>
        printString(" !\n");
    800062a0:	00003517          	auipc	a0,0x3
    800062a4:	2c850513          	addi	a0,a0,712 # 80009568 <_ZZ13printInteger1mE6digits+0x498>
    800062a8:	fffff097          	auipc	ra,0xfffff
    800062ac:	790080e7          	jalr	1936(ra) # 80005a38 <_Z11printStringPKc>
        time_sleep(sleep_time);
    800062b0:	00090513          	mv	a0,s2
    800062b4:	ffffb097          	auipc	ra,0xffffb
    800062b8:	360080e7          	jalr	864(ra) # 80001614 <time_sleep>
    while (--i > 0) {
    800062bc:	fb9ff06f          	j	80006274 <_ZL9sleepyRunPv+0x20>
    }
    finished[sleep_time/10-1] = true;
    800062c0:	00a00793          	li	a5,10
    800062c4:	02f95933          	divu	s2,s2,a5
    800062c8:	fff90913          	addi	s2,s2,-1
    800062cc:	00006797          	auipc	a5,0x6
    800062d0:	96478793          	addi	a5,a5,-1692 # 8000bc30 <_ZL8finished>
    800062d4:	01278933          	add	s2,a5,s2
    800062d8:	00100793          	li	a5,1
    800062dc:	00f90023          	sb	a5,0(s2)
}
    800062e0:	01813083          	ld	ra,24(sp)
    800062e4:	01013403          	ld	s0,16(sp)
    800062e8:	00813483          	ld	s1,8(sp)
    800062ec:	00013903          	ld	s2,0(sp)
    800062f0:	02010113          	addi	sp,sp,32
    800062f4:	00008067          	ret

00000000800062f8 <_Z12testSleepingv>:

void testSleeping() {
    800062f8:	fc010113          	addi	sp,sp,-64
    800062fc:	02113c23          	sd	ra,56(sp)
    80006300:	02813823          	sd	s0,48(sp)
    80006304:	02913423          	sd	s1,40(sp)
    80006308:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    8000630c:	00a00793          	li	a5,10
    80006310:	fcf43823          	sd	a5,-48(s0)
    80006314:	01400793          	li	a5,20
    80006318:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    8000631c:	00000493          	li	s1,0
    80006320:	02c0006f          	j	8000634c <_Z12testSleepingv+0x54>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80006324:	00349793          	slli	a5,s1,0x3
    80006328:	fd040613          	addi	a2,s0,-48
    8000632c:	00f60633          	add	a2,a2,a5
    80006330:	00000597          	auipc	a1,0x0
    80006334:	f2458593          	addi	a1,a1,-220 # 80006254 <_ZL9sleepyRunPv>
    80006338:	fc040513          	addi	a0,s0,-64
    8000633c:	00f50533          	add	a0,a0,a5
    80006340:	ffffb097          	auipc	ra,0xffffb
    80006344:	04c080e7          	jalr	76(ra) # 8000138c <thread_create>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80006348:	0014849b          	addiw	s1,s1,1
    8000634c:	00100793          	li	a5,1
    80006350:	fc97dae3          	bge	a5,s1,80006324 <_Z12testSleepingv+0x2c>
    }

    while (!(finished[0] && finished[1])) {}
    80006354:	00006797          	auipc	a5,0x6
    80006358:	8dc7c783          	lbu	a5,-1828(a5) # 8000bc30 <_ZL8finished>
    8000635c:	fe078ce3          	beqz	a5,80006354 <_Z12testSleepingv+0x5c>
    80006360:	00006797          	auipc	a5,0x6
    80006364:	8d17c783          	lbu	a5,-1839(a5) # 8000bc31 <_ZL8finished+0x1>
    80006368:	fe0786e3          	beqz	a5,80006354 <_Z12testSleepingv+0x5c>
}
    8000636c:	03813083          	ld	ra,56(sp)
    80006370:	03013403          	ld	s0,48(sp)
    80006374:	02813483          	ld	s1,40(sp)
    80006378:	04010113          	addi	sp,sp,64
    8000637c:	00008067          	ret

0000000080006380 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80006380:	fe010113          	addi	sp,sp,-32
    80006384:	00113c23          	sd	ra,24(sp)
    80006388:	00813823          	sd	s0,16(sp)
    8000638c:	00913423          	sd	s1,8(sp)
    80006390:	01213023          	sd	s2,0(sp)
    80006394:	02010413          	addi	s0,sp,32
    80006398:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    8000639c:	00100793          	li	a5,1
    800063a0:	02a7f863          	bgeu	a5,a0,800063d0 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800063a4:	00a00793          	li	a5,10
    800063a8:	02f577b3          	remu	a5,a0,a5
    800063ac:	02078e63          	beqz	a5,800063e8 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800063b0:	fff48513          	addi	a0,s1,-1
    800063b4:	00000097          	auipc	ra,0x0
    800063b8:	fcc080e7          	jalr	-52(ra) # 80006380 <_ZL9fibonaccim>
    800063bc:	00050913          	mv	s2,a0
    800063c0:	ffe48513          	addi	a0,s1,-2
    800063c4:	00000097          	auipc	ra,0x0
    800063c8:	fbc080e7          	jalr	-68(ra) # 80006380 <_ZL9fibonaccim>
    800063cc:	00a90533          	add	a0,s2,a0
}
    800063d0:	01813083          	ld	ra,24(sp)
    800063d4:	01013403          	ld	s0,16(sp)
    800063d8:	00813483          	ld	s1,8(sp)
    800063dc:	00013903          	ld	s2,0(sp)
    800063e0:	02010113          	addi	sp,sp,32
    800063e4:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800063e8:	ffffb097          	auipc	ra,0xffffb
    800063ec:	06c080e7          	jalr	108(ra) # 80001454 <thread_dispatch>
    800063f0:	fc1ff06f          	j	800063b0 <_ZL9fibonaccim+0x30>

00000000800063f4 <_ZL11workerBodyDPv>:
    printString("C finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    800063f4:	fe010113          	addi	sp,sp,-32
    800063f8:	00113c23          	sd	ra,24(sp)
    800063fc:	00813823          	sd	s0,16(sp)
    80006400:	00913423          	sd	s1,8(sp)
    80006404:	01213023          	sd	s2,0(sp)
    80006408:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    8000640c:	00a00493          	li	s1,10
    80006410:	0400006f          	j	80006450 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80006414:	00003517          	auipc	a0,0x3
    80006418:	e2450513          	addi	a0,a0,-476 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    8000641c:	fffff097          	auipc	ra,0xfffff
    80006420:	61c080e7          	jalr	1564(ra) # 80005a38 <_Z11printStringPKc>
    80006424:	00000613          	li	a2,0
    80006428:	00a00593          	li	a1,10
    8000642c:	00048513          	mv	a0,s1
    80006430:	fffff097          	auipc	ra,0xfffff
    80006434:	7b8080e7          	jalr	1976(ra) # 80005be8 <_Z8printIntiii>
    80006438:	00003517          	auipc	a0,0x3
    8000643c:	ff050513          	addi	a0,a0,-16 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006440:	fffff097          	auipc	ra,0xfffff
    80006444:	5f8080e7          	jalr	1528(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80006448:	0014849b          	addiw	s1,s1,1
    8000644c:	0ff4f493          	andi	s1,s1,255
    80006450:	00c00793          	li	a5,12
    80006454:	fc97f0e3          	bgeu	a5,s1,80006414 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80006458:	00003517          	auipc	a0,0x3
    8000645c:	de850513          	addi	a0,a0,-536 # 80009240 <_ZZ13printInteger1mE6digits+0x170>
    80006460:	fffff097          	auipc	ra,0xfffff
    80006464:	5d8080e7          	jalr	1496(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80006468:	00500313          	li	t1,5
    thread_dispatch();
    8000646c:	ffffb097          	auipc	ra,0xffffb
    80006470:	fe8080e7          	jalr	-24(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    80006474:	01000513          	li	a0,16
    80006478:	00000097          	auipc	ra,0x0
    8000647c:	f08080e7          	jalr	-248(ra) # 80006380 <_ZL9fibonaccim>
    80006480:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80006484:	00003517          	auipc	a0,0x3
    80006488:	dcc50513          	addi	a0,a0,-564 # 80009250 <_ZZ13printInteger1mE6digits+0x180>
    8000648c:	fffff097          	auipc	ra,0xfffff
    80006490:	5ac080e7          	jalr	1452(ra) # 80005a38 <_Z11printStringPKc>
    80006494:	00000613          	li	a2,0
    80006498:	00a00593          	li	a1,10
    8000649c:	0009051b          	sext.w	a0,s2
    800064a0:	fffff097          	auipc	ra,0xfffff
    800064a4:	748080e7          	jalr	1864(ra) # 80005be8 <_Z8printIntiii>
    800064a8:	00003517          	auipc	a0,0x3
    800064ac:	f8050513          	addi	a0,a0,-128 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    800064b0:	fffff097          	auipc	ra,0xfffff
    800064b4:	588080e7          	jalr	1416(ra) # 80005a38 <_Z11printStringPKc>
    800064b8:	0400006f          	j	800064f8 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800064bc:	00003517          	auipc	a0,0x3
    800064c0:	d7c50513          	addi	a0,a0,-644 # 80009238 <_ZZ13printInteger1mE6digits+0x168>
    800064c4:	fffff097          	auipc	ra,0xfffff
    800064c8:	574080e7          	jalr	1396(ra) # 80005a38 <_Z11printStringPKc>
    800064cc:	00000613          	li	a2,0
    800064d0:	00a00593          	li	a1,10
    800064d4:	00048513          	mv	a0,s1
    800064d8:	fffff097          	auipc	ra,0xfffff
    800064dc:	710080e7          	jalr	1808(ra) # 80005be8 <_Z8printIntiii>
    800064e0:	00003517          	auipc	a0,0x3
    800064e4:	f4850513          	addi	a0,a0,-184 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    800064e8:	fffff097          	auipc	ra,0xfffff
    800064ec:	550080e7          	jalr	1360(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 16; i++) {
    800064f0:	0014849b          	addiw	s1,s1,1
    800064f4:	0ff4f493          	andi	s1,s1,255
    800064f8:	00f00793          	li	a5,15
    800064fc:	fc97f0e3          	bgeu	a5,s1,800064bc <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80006500:	00003517          	auipc	a0,0x3
    80006504:	d6050513          	addi	a0,a0,-672 # 80009260 <_ZZ13printInteger1mE6digits+0x190>
    80006508:	fffff097          	auipc	ra,0xfffff
    8000650c:	530080e7          	jalr	1328(ra) # 80005a38 <_Z11printStringPKc>
    finishedD = true;
    80006510:	00100793          	li	a5,1
    80006514:	00005717          	auipc	a4,0x5
    80006518:	70f70f23          	sb	a5,1822(a4) # 8000bc32 <_ZL9finishedD>
    thread_dispatch();
    8000651c:	ffffb097          	auipc	ra,0xffffb
    80006520:	f38080e7          	jalr	-200(ra) # 80001454 <thread_dispatch>
}
    80006524:	01813083          	ld	ra,24(sp)
    80006528:	01013403          	ld	s0,16(sp)
    8000652c:	00813483          	ld	s1,8(sp)
    80006530:	00013903          	ld	s2,0(sp)
    80006534:	02010113          	addi	sp,sp,32
    80006538:	00008067          	ret

000000008000653c <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    8000653c:	fe010113          	addi	sp,sp,-32
    80006540:	00113c23          	sd	ra,24(sp)
    80006544:	00813823          	sd	s0,16(sp)
    80006548:	00913423          	sd	s1,8(sp)
    8000654c:	01213023          	sd	s2,0(sp)
    80006550:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80006554:	00000493          	li	s1,0
    80006558:	0400006f          	j	80006598 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    8000655c:	00003517          	auipc	a0,0x3
    80006560:	c9c50513          	addi	a0,a0,-868 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80006564:	fffff097          	auipc	ra,0xfffff
    80006568:	4d4080e7          	jalr	1236(ra) # 80005a38 <_Z11printStringPKc>
    8000656c:	00000613          	li	a2,0
    80006570:	00a00593          	li	a1,10
    80006574:	00048513          	mv	a0,s1
    80006578:	fffff097          	auipc	ra,0xfffff
    8000657c:	670080e7          	jalr	1648(ra) # 80005be8 <_Z8printIntiii>
    80006580:	00003517          	auipc	a0,0x3
    80006584:	ea850513          	addi	a0,a0,-344 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006588:	fffff097          	auipc	ra,0xfffff
    8000658c:	4b0080e7          	jalr	1200(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80006590:	0014849b          	addiw	s1,s1,1
    80006594:	0ff4f493          	andi	s1,s1,255
    80006598:	00200793          	li	a5,2
    8000659c:	fc97f0e3          	bgeu	a5,s1,8000655c <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800065a0:	00003517          	auipc	a0,0x3
    800065a4:	c6050513          	addi	a0,a0,-928 # 80009200 <_ZZ13printInteger1mE6digits+0x130>
    800065a8:	fffff097          	auipc	ra,0xfffff
    800065ac:	490080e7          	jalr	1168(ra) # 80005a38 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800065b0:	00700313          	li	t1,7
    thread_dispatch();
    800065b4:	ffffb097          	auipc	ra,0xffffb
    800065b8:	ea0080e7          	jalr	-352(ra) # 80001454 <thread_dispatch>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800065bc:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    800065c0:	00003517          	auipc	a0,0x3
    800065c4:	c5050513          	addi	a0,a0,-944 # 80009210 <_ZZ13printInteger1mE6digits+0x140>
    800065c8:	fffff097          	auipc	ra,0xfffff
    800065cc:	470080e7          	jalr	1136(ra) # 80005a38 <_Z11printStringPKc>
    800065d0:	00000613          	li	a2,0
    800065d4:	00a00593          	li	a1,10
    800065d8:	0009051b          	sext.w	a0,s2
    800065dc:	fffff097          	auipc	ra,0xfffff
    800065e0:	60c080e7          	jalr	1548(ra) # 80005be8 <_Z8printIntiii>
    800065e4:	00003517          	auipc	a0,0x3
    800065e8:	e4450513          	addi	a0,a0,-444 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    800065ec:	fffff097          	auipc	ra,0xfffff
    800065f0:	44c080e7          	jalr	1100(ra) # 80005a38 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    800065f4:	00c00513          	li	a0,12
    800065f8:	00000097          	auipc	ra,0x0
    800065fc:	d88080e7          	jalr	-632(ra) # 80006380 <_ZL9fibonaccim>
    80006600:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80006604:	00003517          	auipc	a0,0x3
    80006608:	c1450513          	addi	a0,a0,-1004 # 80009218 <_ZZ13printInteger1mE6digits+0x148>
    8000660c:	fffff097          	auipc	ra,0xfffff
    80006610:	42c080e7          	jalr	1068(ra) # 80005a38 <_Z11printStringPKc>
    80006614:	00000613          	li	a2,0
    80006618:	00a00593          	li	a1,10
    8000661c:	0009051b          	sext.w	a0,s2
    80006620:	fffff097          	auipc	ra,0xfffff
    80006624:	5c8080e7          	jalr	1480(ra) # 80005be8 <_Z8printIntiii>
    80006628:	00003517          	auipc	a0,0x3
    8000662c:	e0050513          	addi	a0,a0,-512 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006630:	fffff097          	auipc	ra,0xfffff
    80006634:	408080e7          	jalr	1032(ra) # 80005a38 <_Z11printStringPKc>
    80006638:	0400006f          	j	80006678 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    8000663c:	00003517          	auipc	a0,0x3
    80006640:	bbc50513          	addi	a0,a0,-1092 # 800091f8 <_ZZ13printInteger1mE6digits+0x128>
    80006644:	fffff097          	auipc	ra,0xfffff
    80006648:	3f4080e7          	jalr	1012(ra) # 80005a38 <_Z11printStringPKc>
    8000664c:	00000613          	li	a2,0
    80006650:	00a00593          	li	a1,10
    80006654:	00048513          	mv	a0,s1
    80006658:	fffff097          	auipc	ra,0xfffff
    8000665c:	590080e7          	jalr	1424(ra) # 80005be8 <_Z8printIntiii>
    80006660:	00003517          	auipc	a0,0x3
    80006664:	dc850513          	addi	a0,a0,-568 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006668:	fffff097          	auipc	ra,0xfffff
    8000666c:	3d0080e7          	jalr	976(ra) # 80005a38 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80006670:	0014849b          	addiw	s1,s1,1
    80006674:	0ff4f493          	andi	s1,s1,255
    80006678:	00500793          	li	a5,5
    8000667c:	fc97f0e3          	bgeu	a5,s1,8000663c <_ZL11workerBodyCPv+0x100>
    printString("C finished!\n");
    80006680:	00003517          	auipc	a0,0x3
    80006684:	ba850513          	addi	a0,a0,-1112 # 80009228 <_ZZ13printInteger1mE6digits+0x158>
    80006688:	fffff097          	auipc	ra,0xfffff
    8000668c:	3b0080e7          	jalr	944(ra) # 80005a38 <_Z11printStringPKc>
    finishedC = true;
    80006690:	00100793          	li	a5,1
    80006694:	00005717          	auipc	a4,0x5
    80006698:	58f70fa3          	sb	a5,1439(a4) # 8000bc33 <_ZL9finishedC>
    thread_dispatch();
    8000669c:	ffffb097          	auipc	ra,0xffffb
    800066a0:	db8080e7          	jalr	-584(ra) # 80001454 <thread_dispatch>
}
    800066a4:	01813083          	ld	ra,24(sp)
    800066a8:	01013403          	ld	s0,16(sp)
    800066ac:	00813483          	ld	s1,8(sp)
    800066b0:	00013903          	ld	s2,0(sp)
    800066b4:	02010113          	addi	sp,sp,32
    800066b8:	00008067          	ret

00000000800066bc <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    800066bc:	fe010113          	addi	sp,sp,-32
    800066c0:	00113c23          	sd	ra,24(sp)
    800066c4:	00813823          	sd	s0,16(sp)
    800066c8:	00913423          	sd	s1,8(sp)
    800066cc:	01213023          	sd	s2,0(sp)
    800066d0:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    800066d4:	00000913          	li	s2,0
    800066d8:	0400006f          	j	80006718 <_ZL11workerBodyBPv+0x5c>
            thread_dispatch();
    800066dc:	ffffb097          	auipc	ra,0xffffb
    800066e0:	d78080e7          	jalr	-648(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    800066e4:	00148493          	addi	s1,s1,1
    800066e8:	000027b7          	lui	a5,0x2
    800066ec:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800066f0:	0097ee63          	bltu	a5,s1,8000670c <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800066f4:	00000713          	li	a4,0
    800066f8:	000077b7          	lui	a5,0x7
    800066fc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80006700:	fce7eee3          	bltu	a5,a4,800066dc <_ZL11workerBodyBPv+0x20>
    80006704:	00170713          	addi	a4,a4,1
    80006708:	ff1ff06f          	j	800066f8 <_ZL11workerBodyBPv+0x3c>
        if (i == 10) {
    8000670c:	00a00793          	li	a5,10
    80006710:	04f90663          	beq	s2,a5,8000675c <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80006714:	00190913          	addi	s2,s2,1
    80006718:	00f00793          	li	a5,15
    8000671c:	0527e463          	bltu	a5,s2,80006764 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    80006720:	00003517          	auipc	a0,0x3
    80006724:	ac050513          	addi	a0,a0,-1344 # 800091e0 <_ZZ13printInteger1mE6digits+0x110>
    80006728:	fffff097          	auipc	ra,0xfffff
    8000672c:	310080e7          	jalr	784(ra) # 80005a38 <_Z11printStringPKc>
    80006730:	00000613          	li	a2,0
    80006734:	00a00593          	li	a1,10
    80006738:	0009051b          	sext.w	a0,s2
    8000673c:	fffff097          	auipc	ra,0xfffff
    80006740:	4ac080e7          	jalr	1196(ra) # 80005be8 <_Z8printIntiii>
    80006744:	00003517          	auipc	a0,0x3
    80006748:	ce450513          	addi	a0,a0,-796 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    8000674c:	fffff097          	auipc	ra,0xfffff
    80006750:	2ec080e7          	jalr	748(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80006754:	00000493          	li	s1,0
    80006758:	f91ff06f          	j	800066e8 <_ZL11workerBodyBPv+0x2c>
            asm volatile("csrr t6, sepc");
    8000675c:	14102ff3          	csrr	t6,sepc
    80006760:	fb5ff06f          	j	80006714 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    80006764:	00003517          	auipc	a0,0x3
    80006768:	a8450513          	addi	a0,a0,-1404 # 800091e8 <_ZZ13printInteger1mE6digits+0x118>
    8000676c:	fffff097          	auipc	ra,0xfffff
    80006770:	2cc080e7          	jalr	716(ra) # 80005a38 <_Z11printStringPKc>
    finishedB = true;
    80006774:	00100793          	li	a5,1
    80006778:	00005717          	auipc	a4,0x5
    8000677c:	4af70e23          	sb	a5,1212(a4) # 8000bc34 <_ZL9finishedB>
    thread_dispatch();
    80006780:	ffffb097          	auipc	ra,0xffffb
    80006784:	cd4080e7          	jalr	-812(ra) # 80001454 <thread_dispatch>
}
    80006788:	01813083          	ld	ra,24(sp)
    8000678c:	01013403          	ld	s0,16(sp)
    80006790:	00813483          	ld	s1,8(sp)
    80006794:	00013903          	ld	s2,0(sp)
    80006798:	02010113          	addi	sp,sp,32
    8000679c:	00008067          	ret

00000000800067a0 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800067a0:	fe010113          	addi	sp,sp,-32
    800067a4:	00113c23          	sd	ra,24(sp)
    800067a8:	00813823          	sd	s0,16(sp)
    800067ac:	00913423          	sd	s1,8(sp)
    800067b0:	01213023          	sd	s2,0(sp)
    800067b4:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800067b8:	00000913          	li	s2,0
    800067bc:	0380006f          	j	800067f4 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    800067c0:	ffffb097          	auipc	ra,0xffffb
    800067c4:	c94080e7          	jalr	-876(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    800067c8:	00148493          	addi	s1,s1,1
    800067cc:	000027b7          	lui	a5,0x2
    800067d0:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800067d4:	0097ee63          	bltu	a5,s1,800067f0 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800067d8:	00000713          	li	a4,0
    800067dc:	000077b7          	lui	a5,0x7
    800067e0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800067e4:	fce7eee3          	bltu	a5,a4,800067c0 <_ZL11workerBodyAPv+0x20>
    800067e8:	00170713          	addi	a4,a4,1
    800067ec:	ff1ff06f          	j	800067dc <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    800067f0:	00190913          	addi	s2,s2,1
    800067f4:	00900793          	li	a5,9
    800067f8:	0527e063          	bltu	a5,s2,80006838 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800067fc:	00003517          	auipc	a0,0x3
    80006800:	9cc50513          	addi	a0,a0,-1588 # 800091c8 <_ZZ13printInteger1mE6digits+0xf8>
    80006804:	fffff097          	auipc	ra,0xfffff
    80006808:	234080e7          	jalr	564(ra) # 80005a38 <_Z11printStringPKc>
    8000680c:	00000613          	li	a2,0
    80006810:	00a00593          	li	a1,10
    80006814:	0009051b          	sext.w	a0,s2
    80006818:	fffff097          	auipc	ra,0xfffff
    8000681c:	3d0080e7          	jalr	976(ra) # 80005be8 <_Z8printIntiii>
    80006820:	00003517          	auipc	a0,0x3
    80006824:	c0850513          	addi	a0,a0,-1016 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006828:	fffff097          	auipc	ra,0xfffff
    8000682c:	210080e7          	jalr	528(ra) # 80005a38 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80006830:	00000493          	li	s1,0
    80006834:	f99ff06f          	j	800067cc <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    80006838:	00003517          	auipc	a0,0x3
    8000683c:	99850513          	addi	a0,a0,-1640 # 800091d0 <_ZZ13printInteger1mE6digits+0x100>
    80006840:	fffff097          	auipc	ra,0xfffff
    80006844:	1f8080e7          	jalr	504(ra) # 80005a38 <_Z11printStringPKc>
    finishedA = true;
    80006848:	00100793          	li	a5,1
    8000684c:	00005717          	auipc	a4,0x5
    80006850:	3ef704a3          	sb	a5,1001(a4) # 8000bc35 <_ZL9finishedA>
}
    80006854:	01813083          	ld	ra,24(sp)
    80006858:	01013403          	ld	s0,16(sp)
    8000685c:	00813483          	ld	s1,8(sp)
    80006860:	00013903          	ld	s2,0(sp)
    80006864:	02010113          	addi	sp,sp,32
    80006868:	00008067          	ret

000000008000686c <_Z16System_Mode_testv>:


void System_Mode_test() {
    8000686c:	fd010113          	addi	sp,sp,-48
    80006870:	02113423          	sd	ra,40(sp)
    80006874:	02813023          	sd	s0,32(sp)
    80006878:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    8000687c:	00000613          	li	a2,0
    80006880:	00000597          	auipc	a1,0x0
    80006884:	f2058593          	addi	a1,a1,-224 # 800067a0 <_ZL11workerBodyAPv>
    80006888:	fd040513          	addi	a0,s0,-48
    8000688c:	ffffb097          	auipc	ra,0xffffb
    80006890:	b00080e7          	jalr	-1280(ra) # 8000138c <thread_create>
    printString("ThreadA created\n");
    80006894:	00003517          	auipc	a0,0x3
    80006898:	9dc50513          	addi	a0,a0,-1572 # 80009270 <_ZZ13printInteger1mE6digits+0x1a0>
    8000689c:	fffff097          	auipc	ra,0xfffff
    800068a0:	19c080e7          	jalr	412(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800068a4:	00000613          	li	a2,0
    800068a8:	00000597          	auipc	a1,0x0
    800068ac:	e1458593          	addi	a1,a1,-492 # 800066bc <_ZL11workerBodyBPv>
    800068b0:	fd840513          	addi	a0,s0,-40
    800068b4:	ffffb097          	auipc	ra,0xffffb
    800068b8:	ad8080e7          	jalr	-1320(ra) # 8000138c <thread_create>
    printString("ThreadB created\n");
    800068bc:	00003517          	auipc	a0,0x3
    800068c0:	9cc50513          	addi	a0,a0,-1588 # 80009288 <_ZZ13printInteger1mE6digits+0x1b8>
    800068c4:	fffff097          	auipc	ra,0xfffff
    800068c8:	174080e7          	jalr	372(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    800068cc:	00000613          	li	a2,0
    800068d0:	00000597          	auipc	a1,0x0
    800068d4:	c6c58593          	addi	a1,a1,-916 # 8000653c <_ZL11workerBodyCPv>
    800068d8:	fe040513          	addi	a0,s0,-32
    800068dc:	ffffb097          	auipc	ra,0xffffb
    800068e0:	ab0080e7          	jalr	-1360(ra) # 8000138c <thread_create>
    printString("ThreadC created\n");
    800068e4:	00003517          	auipc	a0,0x3
    800068e8:	9bc50513          	addi	a0,a0,-1604 # 800092a0 <_ZZ13printInteger1mE6digits+0x1d0>
    800068ec:	fffff097          	auipc	ra,0xfffff
    800068f0:	14c080e7          	jalr	332(ra) # 80005a38 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    800068f4:	00000613          	li	a2,0
    800068f8:	00000597          	auipc	a1,0x0
    800068fc:	afc58593          	addi	a1,a1,-1284 # 800063f4 <_ZL11workerBodyDPv>
    80006900:	fe840513          	addi	a0,s0,-24
    80006904:	ffffb097          	auipc	ra,0xffffb
    80006908:	a88080e7          	jalr	-1400(ra) # 8000138c <thread_create>
    printString("ThreadD created\n");
    8000690c:	00003517          	auipc	a0,0x3
    80006910:	9ac50513          	addi	a0,a0,-1620 # 800092b8 <_ZZ13printInteger1mE6digits+0x1e8>
    80006914:	fffff097          	auipc	ra,0xfffff
    80006918:	124080e7          	jalr	292(ra) # 80005a38 <_Z11printStringPKc>
    8000691c:	00c0006f          	j	80006928 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80006920:	ffffb097          	auipc	ra,0xffffb
    80006924:	b34080e7          	jalr	-1228(ra) # 80001454 <thread_dispatch>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80006928:	00005797          	auipc	a5,0x5
    8000692c:	30d7c783          	lbu	a5,781(a5) # 8000bc35 <_ZL9finishedA>
    80006930:	fe0788e3          	beqz	a5,80006920 <_Z16System_Mode_testv+0xb4>
    80006934:	00005797          	auipc	a5,0x5
    80006938:	3007c783          	lbu	a5,768(a5) # 8000bc34 <_ZL9finishedB>
    8000693c:	fe0782e3          	beqz	a5,80006920 <_Z16System_Mode_testv+0xb4>
    80006940:	00005797          	auipc	a5,0x5
    80006944:	2f37c783          	lbu	a5,755(a5) # 8000bc33 <_ZL9finishedC>
    80006948:	fc078ce3          	beqz	a5,80006920 <_Z16System_Mode_testv+0xb4>
    8000694c:	00005797          	auipc	a5,0x5
    80006950:	2e67c783          	lbu	a5,742(a5) # 8000bc32 <_ZL9finishedD>
    80006954:	fc0786e3          	beqz	a5,80006920 <_Z16System_Mode_testv+0xb4>
    }

}
    80006958:	02813083          	ld	ra,40(sp)
    8000695c:	02013403          	ld	s0,32(sp)
    80006960:	03010113          	addi	sp,sp,48
    80006964:	00008067          	ret

0000000080006968 <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80006968:	fe010113          	addi	sp,sp,-32
    8000696c:	00113c23          	sd	ra,24(sp)
    80006970:	00813823          	sd	s0,16(sp)
    80006974:	00913423          	sd	s1,8(sp)
    80006978:	01213023          	sd	s2,0(sp)
    8000697c:	02010413          	addi	s0,sp,32
    80006980:	00050493          	mv	s1,a0
    80006984:	00058913          	mv	s2,a1
    80006988:	0015879b          	addiw	a5,a1,1
    8000698c:	0007851b          	sext.w	a0,a5
    80006990:	00f4a023          	sw	a5,0(s1)
    80006994:	0004a823          	sw	zero,16(s1)
    80006998:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    8000699c:	00251513          	slli	a0,a0,0x2
    800069a0:	ffffb097          	auipc	ra,0xffffb
    800069a4:	970080e7          	jalr	-1680(ra) # 80001310 <mem_alloc>
    800069a8:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    800069ac:	00000593          	li	a1,0
    800069b0:	02048513          	addi	a0,s1,32
    800069b4:	ffffb097          	auipc	ra,0xffffb
    800069b8:	adc080e7          	jalr	-1316(ra) # 80001490 <sem_open>
    sem_open(&spaceAvailable, _cap);
    800069bc:	00090593          	mv	a1,s2
    800069c0:	01848513          	addi	a0,s1,24
    800069c4:	ffffb097          	auipc	ra,0xffffb
    800069c8:	acc080e7          	jalr	-1332(ra) # 80001490 <sem_open>
    sem_open(&mutexHead, 1);
    800069cc:	00100593          	li	a1,1
    800069d0:	02848513          	addi	a0,s1,40
    800069d4:	ffffb097          	auipc	ra,0xffffb
    800069d8:	abc080e7          	jalr	-1348(ra) # 80001490 <sem_open>
    sem_open(&mutexTail, 1);
    800069dc:	00100593          	li	a1,1
    800069e0:	03048513          	addi	a0,s1,48
    800069e4:	ffffb097          	auipc	ra,0xffffb
    800069e8:	aac080e7          	jalr	-1364(ra) # 80001490 <sem_open>
}
    800069ec:	01813083          	ld	ra,24(sp)
    800069f0:	01013403          	ld	s0,16(sp)
    800069f4:	00813483          	ld	s1,8(sp)
    800069f8:	00013903          	ld	s2,0(sp)
    800069fc:	02010113          	addi	sp,sp,32
    80006a00:	00008067          	ret

0000000080006a04 <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    80006a04:	fe010113          	addi	sp,sp,-32
    80006a08:	00113c23          	sd	ra,24(sp)
    80006a0c:	00813823          	sd	s0,16(sp)
    80006a10:	00913423          	sd	s1,8(sp)
    80006a14:	01213023          	sd	s2,0(sp)
    80006a18:	02010413          	addi	s0,sp,32
    80006a1c:	00050493          	mv	s1,a0
    80006a20:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    80006a24:	01853503          	ld	a0,24(a0)
    80006a28:	ffffb097          	auipc	ra,0xffffb
    80006a2c:	aec080e7          	jalr	-1300(ra) # 80001514 <sem_wait>

    sem_wait(mutexTail);
    80006a30:	0304b503          	ld	a0,48(s1)
    80006a34:	ffffb097          	auipc	ra,0xffffb
    80006a38:	ae0080e7          	jalr	-1312(ra) # 80001514 <sem_wait>
    buffer[tail] = val;
    80006a3c:	0084b783          	ld	a5,8(s1)
    80006a40:	0144a703          	lw	a4,20(s1)
    80006a44:	00271713          	slli	a4,a4,0x2
    80006a48:	00e787b3          	add	a5,a5,a4
    80006a4c:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80006a50:	0144a783          	lw	a5,20(s1)
    80006a54:	0017879b          	addiw	a5,a5,1
    80006a58:	0004a703          	lw	a4,0(s1)
    80006a5c:	02e7e7bb          	remw	a5,a5,a4
    80006a60:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    80006a64:	0304b503          	ld	a0,48(s1)
    80006a68:	ffffb097          	auipc	ra,0xffffb
    80006a6c:	aec080e7          	jalr	-1300(ra) # 80001554 <sem_signal>

    sem_signal(itemAvailable);
    80006a70:	0204b503          	ld	a0,32(s1)
    80006a74:	ffffb097          	auipc	ra,0xffffb
    80006a78:	ae0080e7          	jalr	-1312(ra) # 80001554 <sem_signal>

}
    80006a7c:	01813083          	ld	ra,24(sp)
    80006a80:	01013403          	ld	s0,16(sp)
    80006a84:	00813483          	ld	s1,8(sp)
    80006a88:	00013903          	ld	s2,0(sp)
    80006a8c:	02010113          	addi	sp,sp,32
    80006a90:	00008067          	ret

0000000080006a94 <_ZN6Buffer3getEv>:

int Buffer::get() {
    80006a94:	fe010113          	addi	sp,sp,-32
    80006a98:	00113c23          	sd	ra,24(sp)
    80006a9c:	00813823          	sd	s0,16(sp)
    80006aa0:	00913423          	sd	s1,8(sp)
    80006aa4:	01213023          	sd	s2,0(sp)
    80006aa8:	02010413          	addi	s0,sp,32
    80006aac:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80006ab0:	02053503          	ld	a0,32(a0)
    80006ab4:	ffffb097          	auipc	ra,0xffffb
    80006ab8:	a60080e7          	jalr	-1440(ra) # 80001514 <sem_wait>

    sem_wait(mutexHead);
    80006abc:	0284b503          	ld	a0,40(s1)
    80006ac0:	ffffb097          	auipc	ra,0xffffb
    80006ac4:	a54080e7          	jalr	-1452(ra) # 80001514 <sem_wait>

    int ret = buffer[head];
    80006ac8:	0084b703          	ld	a4,8(s1)
    80006acc:	0104a783          	lw	a5,16(s1)
    80006ad0:	00279693          	slli	a3,a5,0x2
    80006ad4:	00d70733          	add	a4,a4,a3
    80006ad8:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80006adc:	0017879b          	addiw	a5,a5,1
    80006ae0:	0004a703          	lw	a4,0(s1)
    80006ae4:	02e7e7bb          	remw	a5,a5,a4
    80006ae8:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    80006aec:	0284b503          	ld	a0,40(s1)
    80006af0:	ffffb097          	auipc	ra,0xffffb
    80006af4:	a64080e7          	jalr	-1436(ra) # 80001554 <sem_signal>

    sem_signal(spaceAvailable);
    80006af8:	0184b503          	ld	a0,24(s1)
    80006afc:	ffffb097          	auipc	ra,0xffffb
    80006b00:	a58080e7          	jalr	-1448(ra) # 80001554 <sem_signal>

    return ret;
}
    80006b04:	00090513          	mv	a0,s2
    80006b08:	01813083          	ld	ra,24(sp)
    80006b0c:	01013403          	ld	s0,16(sp)
    80006b10:	00813483          	ld	s1,8(sp)
    80006b14:	00013903          	ld	s2,0(sp)
    80006b18:	02010113          	addi	sp,sp,32
    80006b1c:	00008067          	ret

0000000080006b20 <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    80006b20:	fe010113          	addi	sp,sp,-32
    80006b24:	00113c23          	sd	ra,24(sp)
    80006b28:	00813823          	sd	s0,16(sp)
    80006b2c:	00913423          	sd	s1,8(sp)
    80006b30:	01213023          	sd	s2,0(sp)
    80006b34:	02010413          	addi	s0,sp,32
    80006b38:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    80006b3c:	02853503          	ld	a0,40(a0)
    80006b40:	ffffb097          	auipc	ra,0xffffb
    80006b44:	9d4080e7          	jalr	-1580(ra) # 80001514 <sem_wait>
    sem_wait(mutexTail);
    80006b48:	0304b503          	ld	a0,48(s1)
    80006b4c:	ffffb097          	auipc	ra,0xffffb
    80006b50:	9c8080e7          	jalr	-1592(ra) # 80001514 <sem_wait>

    if (tail >= head) {
    80006b54:	0144a783          	lw	a5,20(s1)
    80006b58:	0104a903          	lw	s2,16(s1)
    80006b5c:	0327ce63          	blt	a5,s2,80006b98 <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    80006b60:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    80006b64:	0304b503          	ld	a0,48(s1)
    80006b68:	ffffb097          	auipc	ra,0xffffb
    80006b6c:	9ec080e7          	jalr	-1556(ra) # 80001554 <sem_signal>
    sem_signal(mutexHead);
    80006b70:	0284b503          	ld	a0,40(s1)
    80006b74:	ffffb097          	auipc	ra,0xffffb
    80006b78:	9e0080e7          	jalr	-1568(ra) # 80001554 <sem_signal>

    return ret;
}
    80006b7c:	00090513          	mv	a0,s2
    80006b80:	01813083          	ld	ra,24(sp)
    80006b84:	01013403          	ld	s0,16(sp)
    80006b88:	00813483          	ld	s1,8(sp)
    80006b8c:	00013903          	ld	s2,0(sp)
    80006b90:	02010113          	addi	sp,sp,32
    80006b94:	00008067          	ret
        ret = cap - head + tail;
    80006b98:	0004a703          	lw	a4,0(s1)
    80006b9c:	4127093b          	subw	s2,a4,s2
    80006ba0:	00f9093b          	addw	s2,s2,a5
    80006ba4:	fc1ff06f          	j	80006b64 <_ZN6Buffer6getCntEv+0x44>

0000000080006ba8 <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    80006ba8:	fe010113          	addi	sp,sp,-32
    80006bac:	00113c23          	sd	ra,24(sp)
    80006bb0:	00813823          	sd	s0,16(sp)
    80006bb4:	00913423          	sd	s1,8(sp)
    80006bb8:	02010413          	addi	s0,sp,32
    80006bbc:	00050493          	mv	s1,a0
    putc('\n');
    80006bc0:	00a00513          	li	a0,10
    80006bc4:	ffffb097          	auipc	ra,0xffffb
    80006bc8:	ad0080e7          	jalr	-1328(ra) # 80001694 <putc>
    printString("Buffer deleted!\n");
    80006bcc:	00002517          	auipc	a0,0x2
    80006bd0:	70450513          	addi	a0,a0,1796 # 800092d0 <_ZZ13printInteger1mE6digits+0x200>
    80006bd4:	fffff097          	auipc	ra,0xfffff
    80006bd8:	e64080e7          	jalr	-412(ra) # 80005a38 <_Z11printStringPKc>
    while (getCnt() > 0) {
    80006bdc:	00048513          	mv	a0,s1
    80006be0:	00000097          	auipc	ra,0x0
    80006be4:	f40080e7          	jalr	-192(ra) # 80006b20 <_ZN6Buffer6getCntEv>
    80006be8:	02a05c63          	blez	a0,80006c20 <_ZN6BufferD1Ev+0x78>
        char ch = buffer[head];
    80006bec:	0084b783          	ld	a5,8(s1)
    80006bf0:	0104a703          	lw	a4,16(s1)
    80006bf4:	00271713          	slli	a4,a4,0x2
    80006bf8:	00e787b3          	add	a5,a5,a4
        putc(ch);
    80006bfc:	0007c503          	lbu	a0,0(a5)
    80006c00:	ffffb097          	auipc	ra,0xffffb
    80006c04:	a94080e7          	jalr	-1388(ra) # 80001694 <putc>
        head = (head + 1) % cap;
    80006c08:	0104a783          	lw	a5,16(s1)
    80006c0c:	0017879b          	addiw	a5,a5,1
    80006c10:	0004a703          	lw	a4,0(s1)
    80006c14:	02e7e7bb          	remw	a5,a5,a4
    80006c18:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    80006c1c:	fc1ff06f          	j	80006bdc <_ZN6BufferD1Ev+0x34>
    putc('!');
    80006c20:	02100513          	li	a0,33
    80006c24:	ffffb097          	auipc	ra,0xffffb
    80006c28:	a70080e7          	jalr	-1424(ra) # 80001694 <putc>
    putc('\n');
    80006c2c:	00a00513          	li	a0,10
    80006c30:	ffffb097          	auipc	ra,0xffffb
    80006c34:	a64080e7          	jalr	-1436(ra) # 80001694 <putc>
    mem_free(buffer);
    80006c38:	0084b503          	ld	a0,8(s1)
    80006c3c:	ffffa097          	auipc	ra,0xffffa
    80006c40:	710080e7          	jalr	1808(ra) # 8000134c <mem_free>
    sem_close(itemAvailable);
    80006c44:	0204b503          	ld	a0,32(s1)
    80006c48:	ffffb097          	auipc	ra,0xffffb
    80006c4c:	88c080e7          	jalr	-1908(ra) # 800014d4 <sem_close>
    sem_close(spaceAvailable);
    80006c50:	0184b503          	ld	a0,24(s1)
    80006c54:	ffffb097          	auipc	ra,0xffffb
    80006c58:	880080e7          	jalr	-1920(ra) # 800014d4 <sem_close>
    sem_close(mutexTail);
    80006c5c:	0304b503          	ld	a0,48(s1)
    80006c60:	ffffb097          	auipc	ra,0xffffb
    80006c64:	874080e7          	jalr	-1932(ra) # 800014d4 <sem_close>
    sem_close(mutexHead);
    80006c68:	0284b503          	ld	a0,40(s1)
    80006c6c:	ffffb097          	auipc	ra,0xffffb
    80006c70:	868080e7          	jalr	-1944(ra) # 800014d4 <sem_close>
}
    80006c74:	01813083          	ld	ra,24(sp)
    80006c78:	01013403          	ld	s0,16(sp)
    80006c7c:	00813483          	ld	s1,8(sp)
    80006c80:	02010113          	addi	sp,sp,32
    80006c84:	00008067          	ret

0000000080006c88 <start>:
    80006c88:	ff010113          	addi	sp,sp,-16
    80006c8c:	00813423          	sd	s0,8(sp)
    80006c90:	01010413          	addi	s0,sp,16
    80006c94:	300027f3          	csrr	a5,mstatus
    80006c98:	ffffe737          	lui	a4,0xffffe
    80006c9c:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff195f>
    80006ca0:	00e7f7b3          	and	a5,a5,a4
    80006ca4:	00001737          	lui	a4,0x1
    80006ca8:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80006cac:	00e7e7b3          	or	a5,a5,a4
    80006cb0:	30079073          	csrw	mstatus,a5
    80006cb4:	00000797          	auipc	a5,0x0
    80006cb8:	16078793          	addi	a5,a5,352 # 80006e14 <system_main>
    80006cbc:	34179073          	csrw	mepc,a5
    80006cc0:	00000793          	li	a5,0
    80006cc4:	18079073          	csrw	satp,a5
    80006cc8:	000107b7          	lui	a5,0x10
    80006ccc:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80006cd0:	30279073          	csrw	medeleg,a5
    80006cd4:	30379073          	csrw	mideleg,a5
    80006cd8:	104027f3          	csrr	a5,sie
    80006cdc:	2227e793          	ori	a5,a5,546
    80006ce0:	10479073          	csrw	sie,a5
    80006ce4:	fff00793          	li	a5,-1
    80006ce8:	00a7d793          	srli	a5,a5,0xa
    80006cec:	3b079073          	csrw	pmpaddr0,a5
    80006cf0:	00f00793          	li	a5,15
    80006cf4:	3a079073          	csrw	pmpcfg0,a5
    80006cf8:	f14027f3          	csrr	a5,mhartid
    80006cfc:	0200c737          	lui	a4,0x200c
    80006d00:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006d04:	0007869b          	sext.w	a3,a5
    80006d08:	00269713          	slli	a4,a3,0x2
    80006d0c:	000f4637          	lui	a2,0xf4
    80006d10:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006d14:	00d70733          	add	a4,a4,a3
    80006d18:	0037979b          	slliw	a5,a5,0x3
    80006d1c:	020046b7          	lui	a3,0x2004
    80006d20:	00d787b3          	add	a5,a5,a3
    80006d24:	00c585b3          	add	a1,a1,a2
    80006d28:	00371693          	slli	a3,a4,0x3
    80006d2c:	00005717          	auipc	a4,0x5
    80006d30:	f1470713          	addi	a4,a4,-236 # 8000bc40 <timer_scratch>
    80006d34:	00b7b023          	sd	a1,0(a5)
    80006d38:	00d70733          	add	a4,a4,a3
    80006d3c:	00f73c23          	sd	a5,24(a4)
    80006d40:	02c73023          	sd	a2,32(a4)
    80006d44:	34071073          	csrw	mscratch,a4
    80006d48:	00000797          	auipc	a5,0x0
    80006d4c:	6e878793          	addi	a5,a5,1768 # 80007430 <timervec>
    80006d50:	30579073          	csrw	mtvec,a5
    80006d54:	300027f3          	csrr	a5,mstatus
    80006d58:	0087e793          	ori	a5,a5,8
    80006d5c:	30079073          	csrw	mstatus,a5
    80006d60:	304027f3          	csrr	a5,mie
    80006d64:	0807e793          	ori	a5,a5,128
    80006d68:	30479073          	csrw	mie,a5
    80006d6c:	f14027f3          	csrr	a5,mhartid
    80006d70:	0007879b          	sext.w	a5,a5
    80006d74:	00078213          	mv	tp,a5
    80006d78:	30200073          	mret
    80006d7c:	00813403          	ld	s0,8(sp)
    80006d80:	01010113          	addi	sp,sp,16
    80006d84:	00008067          	ret

0000000080006d88 <timerinit>:
    80006d88:	ff010113          	addi	sp,sp,-16
    80006d8c:	00813423          	sd	s0,8(sp)
    80006d90:	01010413          	addi	s0,sp,16
    80006d94:	f14027f3          	csrr	a5,mhartid
    80006d98:	0200c737          	lui	a4,0x200c
    80006d9c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006da0:	0007869b          	sext.w	a3,a5
    80006da4:	00269713          	slli	a4,a3,0x2
    80006da8:	000f4637          	lui	a2,0xf4
    80006dac:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006db0:	00d70733          	add	a4,a4,a3
    80006db4:	0037979b          	slliw	a5,a5,0x3
    80006db8:	020046b7          	lui	a3,0x2004
    80006dbc:	00d787b3          	add	a5,a5,a3
    80006dc0:	00c585b3          	add	a1,a1,a2
    80006dc4:	00371693          	slli	a3,a4,0x3
    80006dc8:	00005717          	auipc	a4,0x5
    80006dcc:	e7870713          	addi	a4,a4,-392 # 8000bc40 <timer_scratch>
    80006dd0:	00b7b023          	sd	a1,0(a5)
    80006dd4:	00d70733          	add	a4,a4,a3
    80006dd8:	00f73c23          	sd	a5,24(a4)
    80006ddc:	02c73023          	sd	a2,32(a4)
    80006de0:	34071073          	csrw	mscratch,a4
    80006de4:	00000797          	auipc	a5,0x0
    80006de8:	64c78793          	addi	a5,a5,1612 # 80007430 <timervec>
    80006dec:	30579073          	csrw	mtvec,a5
    80006df0:	300027f3          	csrr	a5,mstatus
    80006df4:	0087e793          	ori	a5,a5,8
    80006df8:	30079073          	csrw	mstatus,a5
    80006dfc:	304027f3          	csrr	a5,mie
    80006e00:	0807e793          	ori	a5,a5,128
    80006e04:	30479073          	csrw	mie,a5
    80006e08:	00813403          	ld	s0,8(sp)
    80006e0c:	01010113          	addi	sp,sp,16
    80006e10:	00008067          	ret

0000000080006e14 <system_main>:
    80006e14:	fe010113          	addi	sp,sp,-32
    80006e18:	00813823          	sd	s0,16(sp)
    80006e1c:	00913423          	sd	s1,8(sp)
    80006e20:	00113c23          	sd	ra,24(sp)
    80006e24:	02010413          	addi	s0,sp,32
    80006e28:	00000097          	auipc	ra,0x0
    80006e2c:	0c4080e7          	jalr	196(ra) # 80006eec <cpuid>
    80006e30:	00005497          	auipc	s1,0x5
    80006e34:	cc048493          	addi	s1,s1,-832 # 8000baf0 <started>
    80006e38:	02050263          	beqz	a0,80006e5c <system_main+0x48>
    80006e3c:	0004a783          	lw	a5,0(s1)
    80006e40:	0007879b          	sext.w	a5,a5
    80006e44:	fe078ce3          	beqz	a5,80006e3c <system_main+0x28>
    80006e48:	0ff0000f          	fence
    80006e4c:	00002517          	auipc	a0,0x2
    80006e50:	75450513          	addi	a0,a0,1876 # 800095a0 <_ZZ13printInteger1mE6digits+0x4d0>
    80006e54:	00001097          	auipc	ra,0x1
    80006e58:	a78080e7          	jalr	-1416(ra) # 800078cc <panic>
    80006e5c:	00001097          	auipc	ra,0x1
    80006e60:	9cc080e7          	jalr	-1588(ra) # 80007828 <consoleinit>
    80006e64:	00001097          	auipc	ra,0x1
    80006e68:	158080e7          	jalr	344(ra) # 80007fbc <printfinit>
    80006e6c:	00002517          	auipc	a0,0x2
    80006e70:	5bc50513          	addi	a0,a0,1468 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006e74:	00001097          	auipc	ra,0x1
    80006e78:	ab4080e7          	jalr	-1356(ra) # 80007928 <__printf>
    80006e7c:	00002517          	auipc	a0,0x2
    80006e80:	6f450513          	addi	a0,a0,1780 # 80009570 <_ZZ13printInteger1mE6digits+0x4a0>
    80006e84:	00001097          	auipc	ra,0x1
    80006e88:	aa4080e7          	jalr	-1372(ra) # 80007928 <__printf>
    80006e8c:	00002517          	auipc	a0,0x2
    80006e90:	59c50513          	addi	a0,a0,1436 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80006e94:	00001097          	auipc	ra,0x1
    80006e98:	a94080e7          	jalr	-1388(ra) # 80007928 <__printf>
    80006e9c:	00001097          	auipc	ra,0x1
    80006ea0:	4ac080e7          	jalr	1196(ra) # 80008348 <kinit>
    80006ea4:	00000097          	auipc	ra,0x0
    80006ea8:	148080e7          	jalr	328(ra) # 80006fec <trapinit>
    80006eac:	00000097          	auipc	ra,0x0
    80006eb0:	16c080e7          	jalr	364(ra) # 80007018 <trapinithart>
    80006eb4:	00000097          	auipc	ra,0x0
    80006eb8:	5bc080e7          	jalr	1468(ra) # 80007470 <plicinit>
    80006ebc:	00000097          	auipc	ra,0x0
    80006ec0:	5dc080e7          	jalr	1500(ra) # 80007498 <plicinithart>
    80006ec4:	00000097          	auipc	ra,0x0
    80006ec8:	078080e7          	jalr	120(ra) # 80006f3c <userinit>
    80006ecc:	0ff0000f          	fence
    80006ed0:	00100793          	li	a5,1
    80006ed4:	00002517          	auipc	a0,0x2
    80006ed8:	6b450513          	addi	a0,a0,1716 # 80009588 <_ZZ13printInteger1mE6digits+0x4b8>
    80006edc:	00f4a023          	sw	a5,0(s1)
    80006ee0:	00001097          	auipc	ra,0x1
    80006ee4:	a48080e7          	jalr	-1464(ra) # 80007928 <__printf>
    80006ee8:	0000006f          	j	80006ee8 <system_main+0xd4>

0000000080006eec <cpuid>:
    80006eec:	ff010113          	addi	sp,sp,-16
    80006ef0:	00813423          	sd	s0,8(sp)
    80006ef4:	01010413          	addi	s0,sp,16
    80006ef8:	00020513          	mv	a0,tp
    80006efc:	00813403          	ld	s0,8(sp)
    80006f00:	0005051b          	sext.w	a0,a0
    80006f04:	01010113          	addi	sp,sp,16
    80006f08:	00008067          	ret

0000000080006f0c <mycpu>:
    80006f0c:	ff010113          	addi	sp,sp,-16
    80006f10:	00813423          	sd	s0,8(sp)
    80006f14:	01010413          	addi	s0,sp,16
    80006f18:	00020793          	mv	a5,tp
    80006f1c:	00813403          	ld	s0,8(sp)
    80006f20:	0007879b          	sext.w	a5,a5
    80006f24:	00779793          	slli	a5,a5,0x7
    80006f28:	00006517          	auipc	a0,0x6
    80006f2c:	d4850513          	addi	a0,a0,-696 # 8000cc70 <cpus>
    80006f30:	00f50533          	add	a0,a0,a5
    80006f34:	01010113          	addi	sp,sp,16
    80006f38:	00008067          	ret

0000000080006f3c <userinit>:
    80006f3c:	ff010113          	addi	sp,sp,-16
    80006f40:	00813423          	sd	s0,8(sp)
    80006f44:	01010413          	addi	s0,sp,16
    80006f48:	00813403          	ld	s0,8(sp)
    80006f4c:	01010113          	addi	sp,sp,16
    80006f50:	ffffb317          	auipc	t1,0xffffb
    80006f54:	a9830067          	jr	-1384(t1) # 800019e8 <main>

0000000080006f58 <either_copyout>:
    80006f58:	ff010113          	addi	sp,sp,-16
    80006f5c:	00813023          	sd	s0,0(sp)
    80006f60:	00113423          	sd	ra,8(sp)
    80006f64:	01010413          	addi	s0,sp,16
    80006f68:	02051663          	bnez	a0,80006f94 <either_copyout+0x3c>
    80006f6c:	00058513          	mv	a0,a1
    80006f70:	00060593          	mv	a1,a2
    80006f74:	0006861b          	sext.w	a2,a3
    80006f78:	00002097          	auipc	ra,0x2
    80006f7c:	c5c080e7          	jalr	-932(ra) # 80008bd4 <__memmove>
    80006f80:	00813083          	ld	ra,8(sp)
    80006f84:	00013403          	ld	s0,0(sp)
    80006f88:	00000513          	li	a0,0
    80006f8c:	01010113          	addi	sp,sp,16
    80006f90:	00008067          	ret
    80006f94:	00002517          	auipc	a0,0x2
    80006f98:	63450513          	addi	a0,a0,1588 # 800095c8 <_ZZ13printInteger1mE6digits+0x4f8>
    80006f9c:	00001097          	auipc	ra,0x1
    80006fa0:	930080e7          	jalr	-1744(ra) # 800078cc <panic>

0000000080006fa4 <either_copyin>:
    80006fa4:	ff010113          	addi	sp,sp,-16
    80006fa8:	00813023          	sd	s0,0(sp)
    80006fac:	00113423          	sd	ra,8(sp)
    80006fb0:	01010413          	addi	s0,sp,16
    80006fb4:	02059463          	bnez	a1,80006fdc <either_copyin+0x38>
    80006fb8:	00060593          	mv	a1,a2
    80006fbc:	0006861b          	sext.w	a2,a3
    80006fc0:	00002097          	auipc	ra,0x2
    80006fc4:	c14080e7          	jalr	-1004(ra) # 80008bd4 <__memmove>
    80006fc8:	00813083          	ld	ra,8(sp)
    80006fcc:	00013403          	ld	s0,0(sp)
    80006fd0:	00000513          	li	a0,0
    80006fd4:	01010113          	addi	sp,sp,16
    80006fd8:	00008067          	ret
    80006fdc:	00002517          	auipc	a0,0x2
    80006fe0:	61450513          	addi	a0,a0,1556 # 800095f0 <_ZZ13printInteger1mE6digits+0x520>
    80006fe4:	00001097          	auipc	ra,0x1
    80006fe8:	8e8080e7          	jalr	-1816(ra) # 800078cc <panic>

0000000080006fec <trapinit>:
    80006fec:	ff010113          	addi	sp,sp,-16
    80006ff0:	00813423          	sd	s0,8(sp)
    80006ff4:	01010413          	addi	s0,sp,16
    80006ff8:	00813403          	ld	s0,8(sp)
    80006ffc:	00002597          	auipc	a1,0x2
    80007000:	61c58593          	addi	a1,a1,1564 # 80009618 <_ZZ13printInteger1mE6digits+0x548>
    80007004:	00006517          	auipc	a0,0x6
    80007008:	cec50513          	addi	a0,a0,-788 # 8000ccf0 <tickslock>
    8000700c:	01010113          	addi	sp,sp,16
    80007010:	00001317          	auipc	t1,0x1
    80007014:	5c830067          	jr	1480(t1) # 800085d8 <initlock>

0000000080007018 <trapinithart>:
    80007018:	ff010113          	addi	sp,sp,-16
    8000701c:	00813423          	sd	s0,8(sp)
    80007020:	01010413          	addi	s0,sp,16
    80007024:	00000797          	auipc	a5,0x0
    80007028:	2fc78793          	addi	a5,a5,764 # 80007320 <kernelvec>
    8000702c:	10579073          	csrw	stvec,a5
    80007030:	00813403          	ld	s0,8(sp)
    80007034:	01010113          	addi	sp,sp,16
    80007038:	00008067          	ret

000000008000703c <usertrap>:
    8000703c:	ff010113          	addi	sp,sp,-16
    80007040:	00813423          	sd	s0,8(sp)
    80007044:	01010413          	addi	s0,sp,16
    80007048:	00813403          	ld	s0,8(sp)
    8000704c:	01010113          	addi	sp,sp,16
    80007050:	00008067          	ret

0000000080007054 <usertrapret>:
    80007054:	ff010113          	addi	sp,sp,-16
    80007058:	00813423          	sd	s0,8(sp)
    8000705c:	01010413          	addi	s0,sp,16
    80007060:	00813403          	ld	s0,8(sp)
    80007064:	01010113          	addi	sp,sp,16
    80007068:	00008067          	ret

000000008000706c <kerneltrap>:
    8000706c:	fe010113          	addi	sp,sp,-32
    80007070:	00813823          	sd	s0,16(sp)
    80007074:	00113c23          	sd	ra,24(sp)
    80007078:	00913423          	sd	s1,8(sp)
    8000707c:	02010413          	addi	s0,sp,32
    80007080:	142025f3          	csrr	a1,scause
    80007084:	100027f3          	csrr	a5,sstatus
    80007088:	0027f793          	andi	a5,a5,2
    8000708c:	10079c63          	bnez	a5,800071a4 <kerneltrap+0x138>
    80007090:	142027f3          	csrr	a5,scause
    80007094:	0207ce63          	bltz	a5,800070d0 <kerneltrap+0x64>
    80007098:	00002517          	auipc	a0,0x2
    8000709c:	5c850513          	addi	a0,a0,1480 # 80009660 <_ZZ13printInteger1mE6digits+0x590>
    800070a0:	00001097          	auipc	ra,0x1
    800070a4:	888080e7          	jalr	-1912(ra) # 80007928 <__printf>
    800070a8:	141025f3          	csrr	a1,sepc
    800070ac:	14302673          	csrr	a2,stval
    800070b0:	00002517          	auipc	a0,0x2
    800070b4:	5c050513          	addi	a0,a0,1472 # 80009670 <_ZZ13printInteger1mE6digits+0x5a0>
    800070b8:	00001097          	auipc	ra,0x1
    800070bc:	870080e7          	jalr	-1936(ra) # 80007928 <__printf>
    800070c0:	00002517          	auipc	a0,0x2
    800070c4:	5c850513          	addi	a0,a0,1480 # 80009688 <_ZZ13printInteger1mE6digits+0x5b8>
    800070c8:	00001097          	auipc	ra,0x1
    800070cc:	804080e7          	jalr	-2044(ra) # 800078cc <panic>
    800070d0:	0ff7f713          	andi	a4,a5,255
    800070d4:	00900693          	li	a3,9
    800070d8:	04d70063          	beq	a4,a3,80007118 <kerneltrap+0xac>
    800070dc:	fff00713          	li	a4,-1
    800070e0:	03f71713          	slli	a4,a4,0x3f
    800070e4:	00170713          	addi	a4,a4,1
    800070e8:	fae798e3          	bne	a5,a4,80007098 <kerneltrap+0x2c>
    800070ec:	00000097          	auipc	ra,0x0
    800070f0:	e00080e7          	jalr	-512(ra) # 80006eec <cpuid>
    800070f4:	06050663          	beqz	a0,80007160 <kerneltrap+0xf4>
    800070f8:	144027f3          	csrr	a5,sip
    800070fc:	ffd7f793          	andi	a5,a5,-3
    80007100:	14479073          	csrw	sip,a5
    80007104:	01813083          	ld	ra,24(sp)
    80007108:	01013403          	ld	s0,16(sp)
    8000710c:	00813483          	ld	s1,8(sp)
    80007110:	02010113          	addi	sp,sp,32
    80007114:	00008067          	ret
    80007118:	00000097          	auipc	ra,0x0
    8000711c:	3cc080e7          	jalr	972(ra) # 800074e4 <plic_claim>
    80007120:	00a00793          	li	a5,10
    80007124:	00050493          	mv	s1,a0
    80007128:	06f50863          	beq	a0,a5,80007198 <kerneltrap+0x12c>
    8000712c:	fc050ce3          	beqz	a0,80007104 <kerneltrap+0x98>
    80007130:	00050593          	mv	a1,a0
    80007134:	00002517          	auipc	a0,0x2
    80007138:	50c50513          	addi	a0,a0,1292 # 80009640 <_ZZ13printInteger1mE6digits+0x570>
    8000713c:	00000097          	auipc	ra,0x0
    80007140:	7ec080e7          	jalr	2028(ra) # 80007928 <__printf>
    80007144:	01013403          	ld	s0,16(sp)
    80007148:	01813083          	ld	ra,24(sp)
    8000714c:	00048513          	mv	a0,s1
    80007150:	00813483          	ld	s1,8(sp)
    80007154:	02010113          	addi	sp,sp,32
    80007158:	00000317          	auipc	t1,0x0
    8000715c:	3c430067          	jr	964(t1) # 8000751c <plic_complete>
    80007160:	00006517          	auipc	a0,0x6
    80007164:	b9050513          	addi	a0,a0,-1136 # 8000ccf0 <tickslock>
    80007168:	00001097          	auipc	ra,0x1
    8000716c:	494080e7          	jalr	1172(ra) # 800085fc <acquire>
    80007170:	00005717          	auipc	a4,0x5
    80007174:	98470713          	addi	a4,a4,-1660 # 8000baf4 <ticks>
    80007178:	00072783          	lw	a5,0(a4)
    8000717c:	00006517          	auipc	a0,0x6
    80007180:	b7450513          	addi	a0,a0,-1164 # 8000ccf0 <tickslock>
    80007184:	0017879b          	addiw	a5,a5,1
    80007188:	00f72023          	sw	a5,0(a4)
    8000718c:	00001097          	auipc	ra,0x1
    80007190:	53c080e7          	jalr	1340(ra) # 800086c8 <release>
    80007194:	f65ff06f          	j	800070f8 <kerneltrap+0x8c>
    80007198:	00001097          	auipc	ra,0x1
    8000719c:	098080e7          	jalr	152(ra) # 80008230 <uartintr>
    800071a0:	fa5ff06f          	j	80007144 <kerneltrap+0xd8>
    800071a4:	00002517          	auipc	a0,0x2
    800071a8:	47c50513          	addi	a0,a0,1148 # 80009620 <_ZZ13printInteger1mE6digits+0x550>
    800071ac:	00000097          	auipc	ra,0x0
    800071b0:	720080e7          	jalr	1824(ra) # 800078cc <panic>

00000000800071b4 <clockintr>:
    800071b4:	fe010113          	addi	sp,sp,-32
    800071b8:	00813823          	sd	s0,16(sp)
    800071bc:	00913423          	sd	s1,8(sp)
    800071c0:	00113c23          	sd	ra,24(sp)
    800071c4:	02010413          	addi	s0,sp,32
    800071c8:	00006497          	auipc	s1,0x6
    800071cc:	b2848493          	addi	s1,s1,-1240 # 8000ccf0 <tickslock>
    800071d0:	00048513          	mv	a0,s1
    800071d4:	00001097          	auipc	ra,0x1
    800071d8:	428080e7          	jalr	1064(ra) # 800085fc <acquire>
    800071dc:	00005717          	auipc	a4,0x5
    800071e0:	91870713          	addi	a4,a4,-1768 # 8000baf4 <ticks>
    800071e4:	00072783          	lw	a5,0(a4)
    800071e8:	01013403          	ld	s0,16(sp)
    800071ec:	01813083          	ld	ra,24(sp)
    800071f0:	00048513          	mv	a0,s1
    800071f4:	0017879b          	addiw	a5,a5,1
    800071f8:	00813483          	ld	s1,8(sp)
    800071fc:	00f72023          	sw	a5,0(a4)
    80007200:	02010113          	addi	sp,sp,32
    80007204:	00001317          	auipc	t1,0x1
    80007208:	4c430067          	jr	1220(t1) # 800086c8 <release>

000000008000720c <devintr>:
    8000720c:	142027f3          	csrr	a5,scause
    80007210:	00000513          	li	a0,0
    80007214:	0007c463          	bltz	a5,8000721c <devintr+0x10>
    80007218:	00008067          	ret
    8000721c:	fe010113          	addi	sp,sp,-32
    80007220:	00813823          	sd	s0,16(sp)
    80007224:	00113c23          	sd	ra,24(sp)
    80007228:	00913423          	sd	s1,8(sp)
    8000722c:	02010413          	addi	s0,sp,32
    80007230:	0ff7f713          	andi	a4,a5,255
    80007234:	00900693          	li	a3,9
    80007238:	04d70c63          	beq	a4,a3,80007290 <devintr+0x84>
    8000723c:	fff00713          	li	a4,-1
    80007240:	03f71713          	slli	a4,a4,0x3f
    80007244:	00170713          	addi	a4,a4,1
    80007248:	00e78c63          	beq	a5,a4,80007260 <devintr+0x54>
    8000724c:	01813083          	ld	ra,24(sp)
    80007250:	01013403          	ld	s0,16(sp)
    80007254:	00813483          	ld	s1,8(sp)
    80007258:	02010113          	addi	sp,sp,32
    8000725c:	00008067          	ret
    80007260:	00000097          	auipc	ra,0x0
    80007264:	c8c080e7          	jalr	-884(ra) # 80006eec <cpuid>
    80007268:	06050663          	beqz	a0,800072d4 <devintr+0xc8>
    8000726c:	144027f3          	csrr	a5,sip
    80007270:	ffd7f793          	andi	a5,a5,-3
    80007274:	14479073          	csrw	sip,a5
    80007278:	01813083          	ld	ra,24(sp)
    8000727c:	01013403          	ld	s0,16(sp)
    80007280:	00813483          	ld	s1,8(sp)
    80007284:	00200513          	li	a0,2
    80007288:	02010113          	addi	sp,sp,32
    8000728c:	00008067          	ret
    80007290:	00000097          	auipc	ra,0x0
    80007294:	254080e7          	jalr	596(ra) # 800074e4 <plic_claim>
    80007298:	00a00793          	li	a5,10
    8000729c:	00050493          	mv	s1,a0
    800072a0:	06f50663          	beq	a0,a5,8000730c <devintr+0x100>
    800072a4:	00100513          	li	a0,1
    800072a8:	fa0482e3          	beqz	s1,8000724c <devintr+0x40>
    800072ac:	00048593          	mv	a1,s1
    800072b0:	00002517          	auipc	a0,0x2
    800072b4:	39050513          	addi	a0,a0,912 # 80009640 <_ZZ13printInteger1mE6digits+0x570>
    800072b8:	00000097          	auipc	ra,0x0
    800072bc:	670080e7          	jalr	1648(ra) # 80007928 <__printf>
    800072c0:	00048513          	mv	a0,s1
    800072c4:	00000097          	auipc	ra,0x0
    800072c8:	258080e7          	jalr	600(ra) # 8000751c <plic_complete>
    800072cc:	00100513          	li	a0,1
    800072d0:	f7dff06f          	j	8000724c <devintr+0x40>
    800072d4:	00006517          	auipc	a0,0x6
    800072d8:	a1c50513          	addi	a0,a0,-1508 # 8000ccf0 <tickslock>
    800072dc:	00001097          	auipc	ra,0x1
    800072e0:	320080e7          	jalr	800(ra) # 800085fc <acquire>
    800072e4:	00005717          	auipc	a4,0x5
    800072e8:	81070713          	addi	a4,a4,-2032 # 8000baf4 <ticks>
    800072ec:	00072783          	lw	a5,0(a4)
    800072f0:	00006517          	auipc	a0,0x6
    800072f4:	a0050513          	addi	a0,a0,-1536 # 8000ccf0 <tickslock>
    800072f8:	0017879b          	addiw	a5,a5,1
    800072fc:	00f72023          	sw	a5,0(a4)
    80007300:	00001097          	auipc	ra,0x1
    80007304:	3c8080e7          	jalr	968(ra) # 800086c8 <release>
    80007308:	f65ff06f          	j	8000726c <devintr+0x60>
    8000730c:	00001097          	auipc	ra,0x1
    80007310:	f24080e7          	jalr	-220(ra) # 80008230 <uartintr>
    80007314:	fadff06f          	j	800072c0 <devintr+0xb4>
	...

0000000080007320 <kernelvec>:
    80007320:	f0010113          	addi	sp,sp,-256
    80007324:	00113023          	sd	ra,0(sp)
    80007328:	00213423          	sd	sp,8(sp)
    8000732c:	00313823          	sd	gp,16(sp)
    80007330:	00413c23          	sd	tp,24(sp)
    80007334:	02513023          	sd	t0,32(sp)
    80007338:	02613423          	sd	t1,40(sp)
    8000733c:	02713823          	sd	t2,48(sp)
    80007340:	02813c23          	sd	s0,56(sp)
    80007344:	04913023          	sd	s1,64(sp)
    80007348:	04a13423          	sd	a0,72(sp)
    8000734c:	04b13823          	sd	a1,80(sp)
    80007350:	04c13c23          	sd	a2,88(sp)
    80007354:	06d13023          	sd	a3,96(sp)
    80007358:	06e13423          	sd	a4,104(sp)
    8000735c:	06f13823          	sd	a5,112(sp)
    80007360:	07013c23          	sd	a6,120(sp)
    80007364:	09113023          	sd	a7,128(sp)
    80007368:	09213423          	sd	s2,136(sp)
    8000736c:	09313823          	sd	s3,144(sp)
    80007370:	09413c23          	sd	s4,152(sp)
    80007374:	0b513023          	sd	s5,160(sp)
    80007378:	0b613423          	sd	s6,168(sp)
    8000737c:	0b713823          	sd	s7,176(sp)
    80007380:	0b813c23          	sd	s8,184(sp)
    80007384:	0d913023          	sd	s9,192(sp)
    80007388:	0da13423          	sd	s10,200(sp)
    8000738c:	0db13823          	sd	s11,208(sp)
    80007390:	0dc13c23          	sd	t3,216(sp)
    80007394:	0fd13023          	sd	t4,224(sp)
    80007398:	0fe13423          	sd	t5,232(sp)
    8000739c:	0ff13823          	sd	t6,240(sp)
    800073a0:	ccdff0ef          	jal	ra,8000706c <kerneltrap>
    800073a4:	00013083          	ld	ra,0(sp)
    800073a8:	00813103          	ld	sp,8(sp)
    800073ac:	01013183          	ld	gp,16(sp)
    800073b0:	02013283          	ld	t0,32(sp)
    800073b4:	02813303          	ld	t1,40(sp)
    800073b8:	03013383          	ld	t2,48(sp)
    800073bc:	03813403          	ld	s0,56(sp)
    800073c0:	04013483          	ld	s1,64(sp)
    800073c4:	04813503          	ld	a0,72(sp)
    800073c8:	05013583          	ld	a1,80(sp)
    800073cc:	05813603          	ld	a2,88(sp)
    800073d0:	06013683          	ld	a3,96(sp)
    800073d4:	06813703          	ld	a4,104(sp)
    800073d8:	07013783          	ld	a5,112(sp)
    800073dc:	07813803          	ld	a6,120(sp)
    800073e0:	08013883          	ld	a7,128(sp)
    800073e4:	08813903          	ld	s2,136(sp)
    800073e8:	09013983          	ld	s3,144(sp)
    800073ec:	09813a03          	ld	s4,152(sp)
    800073f0:	0a013a83          	ld	s5,160(sp)
    800073f4:	0a813b03          	ld	s6,168(sp)
    800073f8:	0b013b83          	ld	s7,176(sp)
    800073fc:	0b813c03          	ld	s8,184(sp)
    80007400:	0c013c83          	ld	s9,192(sp)
    80007404:	0c813d03          	ld	s10,200(sp)
    80007408:	0d013d83          	ld	s11,208(sp)
    8000740c:	0d813e03          	ld	t3,216(sp)
    80007410:	0e013e83          	ld	t4,224(sp)
    80007414:	0e813f03          	ld	t5,232(sp)
    80007418:	0f013f83          	ld	t6,240(sp)
    8000741c:	10010113          	addi	sp,sp,256
    80007420:	10200073          	sret
    80007424:	00000013          	nop
    80007428:	00000013          	nop
    8000742c:	00000013          	nop

0000000080007430 <timervec>:
    80007430:	34051573          	csrrw	a0,mscratch,a0
    80007434:	00b53023          	sd	a1,0(a0)
    80007438:	00c53423          	sd	a2,8(a0)
    8000743c:	00d53823          	sd	a3,16(a0)
    80007440:	01853583          	ld	a1,24(a0)
    80007444:	02053603          	ld	a2,32(a0)
    80007448:	0005b683          	ld	a3,0(a1)
    8000744c:	00c686b3          	add	a3,a3,a2
    80007450:	00d5b023          	sd	a3,0(a1)
    80007454:	00200593          	li	a1,2
    80007458:	14459073          	csrw	sip,a1
    8000745c:	01053683          	ld	a3,16(a0)
    80007460:	00853603          	ld	a2,8(a0)
    80007464:	00053583          	ld	a1,0(a0)
    80007468:	34051573          	csrrw	a0,mscratch,a0
    8000746c:	30200073          	mret

0000000080007470 <plicinit>:
    80007470:	ff010113          	addi	sp,sp,-16
    80007474:	00813423          	sd	s0,8(sp)
    80007478:	01010413          	addi	s0,sp,16
    8000747c:	00813403          	ld	s0,8(sp)
    80007480:	0c0007b7          	lui	a5,0xc000
    80007484:	00100713          	li	a4,1
    80007488:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000748c:	00e7a223          	sw	a4,4(a5)
    80007490:	01010113          	addi	sp,sp,16
    80007494:	00008067          	ret

0000000080007498 <plicinithart>:
    80007498:	ff010113          	addi	sp,sp,-16
    8000749c:	00813023          	sd	s0,0(sp)
    800074a0:	00113423          	sd	ra,8(sp)
    800074a4:	01010413          	addi	s0,sp,16
    800074a8:	00000097          	auipc	ra,0x0
    800074ac:	a44080e7          	jalr	-1468(ra) # 80006eec <cpuid>
    800074b0:	0085171b          	slliw	a4,a0,0x8
    800074b4:	0c0027b7          	lui	a5,0xc002
    800074b8:	00e787b3          	add	a5,a5,a4
    800074bc:	40200713          	li	a4,1026
    800074c0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800074c4:	00813083          	ld	ra,8(sp)
    800074c8:	00013403          	ld	s0,0(sp)
    800074cc:	00d5151b          	slliw	a0,a0,0xd
    800074d0:	0c2017b7          	lui	a5,0xc201
    800074d4:	00a78533          	add	a0,a5,a0
    800074d8:	00052023          	sw	zero,0(a0)
    800074dc:	01010113          	addi	sp,sp,16
    800074e0:	00008067          	ret

00000000800074e4 <plic_claim>:
    800074e4:	ff010113          	addi	sp,sp,-16
    800074e8:	00813023          	sd	s0,0(sp)
    800074ec:	00113423          	sd	ra,8(sp)
    800074f0:	01010413          	addi	s0,sp,16
    800074f4:	00000097          	auipc	ra,0x0
    800074f8:	9f8080e7          	jalr	-1544(ra) # 80006eec <cpuid>
    800074fc:	00813083          	ld	ra,8(sp)
    80007500:	00013403          	ld	s0,0(sp)
    80007504:	00d5151b          	slliw	a0,a0,0xd
    80007508:	0c2017b7          	lui	a5,0xc201
    8000750c:	00a78533          	add	a0,a5,a0
    80007510:	00452503          	lw	a0,4(a0)
    80007514:	01010113          	addi	sp,sp,16
    80007518:	00008067          	ret

000000008000751c <plic_complete>:
    8000751c:	fe010113          	addi	sp,sp,-32
    80007520:	00813823          	sd	s0,16(sp)
    80007524:	00913423          	sd	s1,8(sp)
    80007528:	00113c23          	sd	ra,24(sp)
    8000752c:	02010413          	addi	s0,sp,32
    80007530:	00050493          	mv	s1,a0
    80007534:	00000097          	auipc	ra,0x0
    80007538:	9b8080e7          	jalr	-1608(ra) # 80006eec <cpuid>
    8000753c:	01813083          	ld	ra,24(sp)
    80007540:	01013403          	ld	s0,16(sp)
    80007544:	00d5179b          	slliw	a5,a0,0xd
    80007548:	0c201737          	lui	a4,0xc201
    8000754c:	00f707b3          	add	a5,a4,a5
    80007550:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80007554:	00813483          	ld	s1,8(sp)
    80007558:	02010113          	addi	sp,sp,32
    8000755c:	00008067          	ret

0000000080007560 <consolewrite>:
    80007560:	fb010113          	addi	sp,sp,-80
    80007564:	04813023          	sd	s0,64(sp)
    80007568:	04113423          	sd	ra,72(sp)
    8000756c:	02913c23          	sd	s1,56(sp)
    80007570:	03213823          	sd	s2,48(sp)
    80007574:	03313423          	sd	s3,40(sp)
    80007578:	03413023          	sd	s4,32(sp)
    8000757c:	01513c23          	sd	s5,24(sp)
    80007580:	05010413          	addi	s0,sp,80
    80007584:	06c05c63          	blez	a2,800075fc <consolewrite+0x9c>
    80007588:	00060993          	mv	s3,a2
    8000758c:	00050a13          	mv	s4,a0
    80007590:	00058493          	mv	s1,a1
    80007594:	00000913          	li	s2,0
    80007598:	fff00a93          	li	s5,-1
    8000759c:	01c0006f          	j	800075b8 <consolewrite+0x58>
    800075a0:	fbf44503          	lbu	a0,-65(s0)
    800075a4:	0019091b          	addiw	s2,s2,1
    800075a8:	00148493          	addi	s1,s1,1
    800075ac:	00001097          	auipc	ra,0x1
    800075b0:	a9c080e7          	jalr	-1380(ra) # 80008048 <uartputc>
    800075b4:	03298063          	beq	s3,s2,800075d4 <consolewrite+0x74>
    800075b8:	00048613          	mv	a2,s1
    800075bc:	00100693          	li	a3,1
    800075c0:	000a0593          	mv	a1,s4
    800075c4:	fbf40513          	addi	a0,s0,-65
    800075c8:	00000097          	auipc	ra,0x0
    800075cc:	9dc080e7          	jalr	-1572(ra) # 80006fa4 <either_copyin>
    800075d0:	fd5518e3          	bne	a0,s5,800075a0 <consolewrite+0x40>
    800075d4:	04813083          	ld	ra,72(sp)
    800075d8:	04013403          	ld	s0,64(sp)
    800075dc:	03813483          	ld	s1,56(sp)
    800075e0:	02813983          	ld	s3,40(sp)
    800075e4:	02013a03          	ld	s4,32(sp)
    800075e8:	01813a83          	ld	s5,24(sp)
    800075ec:	00090513          	mv	a0,s2
    800075f0:	03013903          	ld	s2,48(sp)
    800075f4:	05010113          	addi	sp,sp,80
    800075f8:	00008067          	ret
    800075fc:	00000913          	li	s2,0
    80007600:	fd5ff06f          	j	800075d4 <consolewrite+0x74>

0000000080007604 <consoleread>:
    80007604:	f9010113          	addi	sp,sp,-112
    80007608:	06813023          	sd	s0,96(sp)
    8000760c:	04913c23          	sd	s1,88(sp)
    80007610:	05213823          	sd	s2,80(sp)
    80007614:	05313423          	sd	s3,72(sp)
    80007618:	05413023          	sd	s4,64(sp)
    8000761c:	03513c23          	sd	s5,56(sp)
    80007620:	03613823          	sd	s6,48(sp)
    80007624:	03713423          	sd	s7,40(sp)
    80007628:	03813023          	sd	s8,32(sp)
    8000762c:	06113423          	sd	ra,104(sp)
    80007630:	01913c23          	sd	s9,24(sp)
    80007634:	07010413          	addi	s0,sp,112
    80007638:	00060b93          	mv	s7,a2
    8000763c:	00050913          	mv	s2,a0
    80007640:	00058c13          	mv	s8,a1
    80007644:	00060b1b          	sext.w	s6,a2
    80007648:	00005497          	auipc	s1,0x5
    8000764c:	6d048493          	addi	s1,s1,1744 # 8000cd18 <cons>
    80007650:	00400993          	li	s3,4
    80007654:	fff00a13          	li	s4,-1
    80007658:	00a00a93          	li	s5,10
    8000765c:	05705e63          	blez	s7,800076b8 <consoleread+0xb4>
    80007660:	09c4a703          	lw	a4,156(s1)
    80007664:	0984a783          	lw	a5,152(s1)
    80007668:	0007071b          	sext.w	a4,a4
    8000766c:	08e78463          	beq	a5,a4,800076f4 <consoleread+0xf0>
    80007670:	07f7f713          	andi	a4,a5,127
    80007674:	00e48733          	add	a4,s1,a4
    80007678:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000767c:	0017869b          	addiw	a3,a5,1
    80007680:	08d4ac23          	sw	a3,152(s1)
    80007684:	00070c9b          	sext.w	s9,a4
    80007688:	0b370663          	beq	a4,s3,80007734 <consoleread+0x130>
    8000768c:	00100693          	li	a3,1
    80007690:	f9f40613          	addi	a2,s0,-97
    80007694:	000c0593          	mv	a1,s8
    80007698:	00090513          	mv	a0,s2
    8000769c:	f8e40fa3          	sb	a4,-97(s0)
    800076a0:	00000097          	auipc	ra,0x0
    800076a4:	8b8080e7          	jalr	-1864(ra) # 80006f58 <either_copyout>
    800076a8:	01450863          	beq	a0,s4,800076b8 <consoleread+0xb4>
    800076ac:	001c0c13          	addi	s8,s8,1
    800076b0:	fffb8b9b          	addiw	s7,s7,-1
    800076b4:	fb5c94e3          	bne	s9,s5,8000765c <consoleread+0x58>
    800076b8:	000b851b          	sext.w	a0,s7
    800076bc:	06813083          	ld	ra,104(sp)
    800076c0:	06013403          	ld	s0,96(sp)
    800076c4:	05813483          	ld	s1,88(sp)
    800076c8:	05013903          	ld	s2,80(sp)
    800076cc:	04813983          	ld	s3,72(sp)
    800076d0:	04013a03          	ld	s4,64(sp)
    800076d4:	03813a83          	ld	s5,56(sp)
    800076d8:	02813b83          	ld	s7,40(sp)
    800076dc:	02013c03          	ld	s8,32(sp)
    800076e0:	01813c83          	ld	s9,24(sp)
    800076e4:	40ab053b          	subw	a0,s6,a0
    800076e8:	03013b03          	ld	s6,48(sp)
    800076ec:	07010113          	addi	sp,sp,112
    800076f0:	00008067          	ret
    800076f4:	00001097          	auipc	ra,0x1
    800076f8:	1d8080e7          	jalr	472(ra) # 800088cc <push_on>
    800076fc:	0984a703          	lw	a4,152(s1)
    80007700:	09c4a783          	lw	a5,156(s1)
    80007704:	0007879b          	sext.w	a5,a5
    80007708:	fef70ce3          	beq	a4,a5,80007700 <consoleread+0xfc>
    8000770c:	00001097          	auipc	ra,0x1
    80007710:	234080e7          	jalr	564(ra) # 80008940 <pop_on>
    80007714:	0984a783          	lw	a5,152(s1)
    80007718:	07f7f713          	andi	a4,a5,127
    8000771c:	00e48733          	add	a4,s1,a4
    80007720:	01874703          	lbu	a4,24(a4)
    80007724:	0017869b          	addiw	a3,a5,1
    80007728:	08d4ac23          	sw	a3,152(s1)
    8000772c:	00070c9b          	sext.w	s9,a4
    80007730:	f5371ee3          	bne	a4,s3,8000768c <consoleread+0x88>
    80007734:	000b851b          	sext.w	a0,s7
    80007738:	f96bf2e3          	bgeu	s7,s6,800076bc <consoleread+0xb8>
    8000773c:	08f4ac23          	sw	a5,152(s1)
    80007740:	f7dff06f          	j	800076bc <consoleread+0xb8>

0000000080007744 <consputc>:
    80007744:	10000793          	li	a5,256
    80007748:	00f50663          	beq	a0,a5,80007754 <consputc+0x10>
    8000774c:	00001317          	auipc	t1,0x1
    80007750:	9f430067          	jr	-1548(t1) # 80008140 <uartputc_sync>
    80007754:	ff010113          	addi	sp,sp,-16
    80007758:	00113423          	sd	ra,8(sp)
    8000775c:	00813023          	sd	s0,0(sp)
    80007760:	01010413          	addi	s0,sp,16
    80007764:	00800513          	li	a0,8
    80007768:	00001097          	auipc	ra,0x1
    8000776c:	9d8080e7          	jalr	-1576(ra) # 80008140 <uartputc_sync>
    80007770:	02000513          	li	a0,32
    80007774:	00001097          	auipc	ra,0x1
    80007778:	9cc080e7          	jalr	-1588(ra) # 80008140 <uartputc_sync>
    8000777c:	00013403          	ld	s0,0(sp)
    80007780:	00813083          	ld	ra,8(sp)
    80007784:	00800513          	li	a0,8
    80007788:	01010113          	addi	sp,sp,16
    8000778c:	00001317          	auipc	t1,0x1
    80007790:	9b430067          	jr	-1612(t1) # 80008140 <uartputc_sync>

0000000080007794 <consoleintr>:
    80007794:	fe010113          	addi	sp,sp,-32
    80007798:	00813823          	sd	s0,16(sp)
    8000779c:	00913423          	sd	s1,8(sp)
    800077a0:	01213023          	sd	s2,0(sp)
    800077a4:	00113c23          	sd	ra,24(sp)
    800077a8:	02010413          	addi	s0,sp,32
    800077ac:	00005917          	auipc	s2,0x5
    800077b0:	56c90913          	addi	s2,s2,1388 # 8000cd18 <cons>
    800077b4:	00050493          	mv	s1,a0
    800077b8:	00090513          	mv	a0,s2
    800077bc:	00001097          	auipc	ra,0x1
    800077c0:	e40080e7          	jalr	-448(ra) # 800085fc <acquire>
    800077c4:	02048c63          	beqz	s1,800077fc <consoleintr+0x68>
    800077c8:	0a092783          	lw	a5,160(s2)
    800077cc:	09892703          	lw	a4,152(s2)
    800077d0:	07f00693          	li	a3,127
    800077d4:	40e7873b          	subw	a4,a5,a4
    800077d8:	02e6e263          	bltu	a3,a4,800077fc <consoleintr+0x68>
    800077dc:	00d00713          	li	a4,13
    800077e0:	04e48063          	beq	s1,a4,80007820 <consoleintr+0x8c>
    800077e4:	07f7f713          	andi	a4,a5,127
    800077e8:	00e90733          	add	a4,s2,a4
    800077ec:	0017879b          	addiw	a5,a5,1
    800077f0:	0af92023          	sw	a5,160(s2)
    800077f4:	00970c23          	sb	s1,24(a4)
    800077f8:	08f92e23          	sw	a5,156(s2)
    800077fc:	01013403          	ld	s0,16(sp)
    80007800:	01813083          	ld	ra,24(sp)
    80007804:	00813483          	ld	s1,8(sp)
    80007808:	00013903          	ld	s2,0(sp)
    8000780c:	00005517          	auipc	a0,0x5
    80007810:	50c50513          	addi	a0,a0,1292 # 8000cd18 <cons>
    80007814:	02010113          	addi	sp,sp,32
    80007818:	00001317          	auipc	t1,0x1
    8000781c:	eb030067          	jr	-336(t1) # 800086c8 <release>
    80007820:	00a00493          	li	s1,10
    80007824:	fc1ff06f          	j	800077e4 <consoleintr+0x50>

0000000080007828 <consoleinit>:
    80007828:	fe010113          	addi	sp,sp,-32
    8000782c:	00113c23          	sd	ra,24(sp)
    80007830:	00813823          	sd	s0,16(sp)
    80007834:	00913423          	sd	s1,8(sp)
    80007838:	02010413          	addi	s0,sp,32
    8000783c:	00005497          	auipc	s1,0x5
    80007840:	4dc48493          	addi	s1,s1,1244 # 8000cd18 <cons>
    80007844:	00048513          	mv	a0,s1
    80007848:	00002597          	auipc	a1,0x2
    8000784c:	e5058593          	addi	a1,a1,-432 # 80009698 <_ZZ13printInteger1mE6digits+0x5c8>
    80007850:	00001097          	auipc	ra,0x1
    80007854:	d88080e7          	jalr	-632(ra) # 800085d8 <initlock>
    80007858:	00000097          	auipc	ra,0x0
    8000785c:	7ac080e7          	jalr	1964(ra) # 80008004 <uartinit>
    80007860:	01813083          	ld	ra,24(sp)
    80007864:	01013403          	ld	s0,16(sp)
    80007868:	00000797          	auipc	a5,0x0
    8000786c:	d9c78793          	addi	a5,a5,-612 # 80007604 <consoleread>
    80007870:	0af4bc23          	sd	a5,184(s1)
    80007874:	00000797          	auipc	a5,0x0
    80007878:	cec78793          	addi	a5,a5,-788 # 80007560 <consolewrite>
    8000787c:	0cf4b023          	sd	a5,192(s1)
    80007880:	00813483          	ld	s1,8(sp)
    80007884:	02010113          	addi	sp,sp,32
    80007888:	00008067          	ret

000000008000788c <console_read>:
    8000788c:	ff010113          	addi	sp,sp,-16
    80007890:	00813423          	sd	s0,8(sp)
    80007894:	01010413          	addi	s0,sp,16
    80007898:	00813403          	ld	s0,8(sp)
    8000789c:	00005317          	auipc	t1,0x5
    800078a0:	53433303          	ld	t1,1332(t1) # 8000cdd0 <devsw+0x10>
    800078a4:	01010113          	addi	sp,sp,16
    800078a8:	00030067          	jr	t1

00000000800078ac <console_write>:
    800078ac:	ff010113          	addi	sp,sp,-16
    800078b0:	00813423          	sd	s0,8(sp)
    800078b4:	01010413          	addi	s0,sp,16
    800078b8:	00813403          	ld	s0,8(sp)
    800078bc:	00005317          	auipc	t1,0x5
    800078c0:	51c33303          	ld	t1,1308(t1) # 8000cdd8 <devsw+0x18>
    800078c4:	01010113          	addi	sp,sp,16
    800078c8:	00030067          	jr	t1

00000000800078cc <panic>:
    800078cc:	fe010113          	addi	sp,sp,-32
    800078d0:	00113c23          	sd	ra,24(sp)
    800078d4:	00813823          	sd	s0,16(sp)
    800078d8:	00913423          	sd	s1,8(sp)
    800078dc:	02010413          	addi	s0,sp,32
    800078e0:	00050493          	mv	s1,a0
    800078e4:	00002517          	auipc	a0,0x2
    800078e8:	dbc50513          	addi	a0,a0,-580 # 800096a0 <_ZZ13printInteger1mE6digits+0x5d0>
    800078ec:	00005797          	auipc	a5,0x5
    800078f0:	5807a623          	sw	zero,1420(a5) # 8000ce78 <pr+0x18>
    800078f4:	00000097          	auipc	ra,0x0
    800078f8:	034080e7          	jalr	52(ra) # 80007928 <__printf>
    800078fc:	00048513          	mv	a0,s1
    80007900:	00000097          	auipc	ra,0x0
    80007904:	028080e7          	jalr	40(ra) # 80007928 <__printf>
    80007908:	00002517          	auipc	a0,0x2
    8000790c:	b2050513          	addi	a0,a0,-1248 # 80009428 <_ZZ13printInteger1mE6digits+0x358>
    80007910:	00000097          	auipc	ra,0x0
    80007914:	018080e7          	jalr	24(ra) # 80007928 <__printf>
    80007918:	00100793          	li	a5,1
    8000791c:	00004717          	auipc	a4,0x4
    80007920:	1cf72e23          	sw	a5,476(a4) # 8000baf8 <panicked>
    80007924:	0000006f          	j	80007924 <panic+0x58>

0000000080007928 <__printf>:
    80007928:	f3010113          	addi	sp,sp,-208
    8000792c:	08813023          	sd	s0,128(sp)
    80007930:	07313423          	sd	s3,104(sp)
    80007934:	09010413          	addi	s0,sp,144
    80007938:	05813023          	sd	s8,64(sp)
    8000793c:	08113423          	sd	ra,136(sp)
    80007940:	06913c23          	sd	s1,120(sp)
    80007944:	07213823          	sd	s2,112(sp)
    80007948:	07413023          	sd	s4,96(sp)
    8000794c:	05513c23          	sd	s5,88(sp)
    80007950:	05613823          	sd	s6,80(sp)
    80007954:	05713423          	sd	s7,72(sp)
    80007958:	03913c23          	sd	s9,56(sp)
    8000795c:	03a13823          	sd	s10,48(sp)
    80007960:	03b13423          	sd	s11,40(sp)
    80007964:	00005317          	auipc	t1,0x5
    80007968:	4fc30313          	addi	t1,t1,1276 # 8000ce60 <pr>
    8000796c:	01832c03          	lw	s8,24(t1)
    80007970:	00b43423          	sd	a1,8(s0)
    80007974:	00c43823          	sd	a2,16(s0)
    80007978:	00d43c23          	sd	a3,24(s0)
    8000797c:	02e43023          	sd	a4,32(s0)
    80007980:	02f43423          	sd	a5,40(s0)
    80007984:	03043823          	sd	a6,48(s0)
    80007988:	03143c23          	sd	a7,56(s0)
    8000798c:	00050993          	mv	s3,a0
    80007990:	4a0c1663          	bnez	s8,80007e3c <__printf+0x514>
    80007994:	60098c63          	beqz	s3,80007fac <__printf+0x684>
    80007998:	0009c503          	lbu	a0,0(s3)
    8000799c:	00840793          	addi	a5,s0,8
    800079a0:	f6f43c23          	sd	a5,-136(s0)
    800079a4:	00000493          	li	s1,0
    800079a8:	22050063          	beqz	a0,80007bc8 <__printf+0x2a0>
    800079ac:	00002a37          	lui	s4,0x2
    800079b0:	00018ab7          	lui	s5,0x18
    800079b4:	000f4b37          	lui	s6,0xf4
    800079b8:	00989bb7          	lui	s7,0x989
    800079bc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800079c0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800079c4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800079c8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800079cc:	00148c9b          	addiw	s9,s1,1
    800079d0:	02500793          	li	a5,37
    800079d4:	01998933          	add	s2,s3,s9
    800079d8:	38f51263          	bne	a0,a5,80007d5c <__printf+0x434>
    800079dc:	00094783          	lbu	a5,0(s2)
    800079e0:	00078c9b          	sext.w	s9,a5
    800079e4:	1e078263          	beqz	a5,80007bc8 <__printf+0x2a0>
    800079e8:	0024849b          	addiw	s1,s1,2
    800079ec:	07000713          	li	a4,112
    800079f0:	00998933          	add	s2,s3,s1
    800079f4:	38e78a63          	beq	a5,a4,80007d88 <__printf+0x460>
    800079f8:	20f76863          	bltu	a4,a5,80007c08 <__printf+0x2e0>
    800079fc:	42a78863          	beq	a5,a0,80007e2c <__printf+0x504>
    80007a00:	06400713          	li	a4,100
    80007a04:	40e79663          	bne	a5,a4,80007e10 <__printf+0x4e8>
    80007a08:	f7843783          	ld	a5,-136(s0)
    80007a0c:	0007a603          	lw	a2,0(a5)
    80007a10:	00878793          	addi	a5,a5,8
    80007a14:	f6f43c23          	sd	a5,-136(s0)
    80007a18:	42064a63          	bltz	a2,80007e4c <__printf+0x524>
    80007a1c:	00a00713          	li	a4,10
    80007a20:	02e677bb          	remuw	a5,a2,a4
    80007a24:	00002d97          	auipc	s11,0x2
    80007a28:	ca4d8d93          	addi	s11,s11,-860 # 800096c8 <digits>
    80007a2c:	00900593          	li	a1,9
    80007a30:	0006051b          	sext.w	a0,a2
    80007a34:	00000c93          	li	s9,0
    80007a38:	02079793          	slli	a5,a5,0x20
    80007a3c:	0207d793          	srli	a5,a5,0x20
    80007a40:	00fd87b3          	add	a5,s11,a5
    80007a44:	0007c783          	lbu	a5,0(a5)
    80007a48:	02e656bb          	divuw	a3,a2,a4
    80007a4c:	f8f40023          	sb	a5,-128(s0)
    80007a50:	14c5d863          	bge	a1,a2,80007ba0 <__printf+0x278>
    80007a54:	06300593          	li	a1,99
    80007a58:	00100c93          	li	s9,1
    80007a5c:	02e6f7bb          	remuw	a5,a3,a4
    80007a60:	02079793          	slli	a5,a5,0x20
    80007a64:	0207d793          	srli	a5,a5,0x20
    80007a68:	00fd87b3          	add	a5,s11,a5
    80007a6c:	0007c783          	lbu	a5,0(a5)
    80007a70:	02e6d73b          	divuw	a4,a3,a4
    80007a74:	f8f400a3          	sb	a5,-127(s0)
    80007a78:	12a5f463          	bgeu	a1,a0,80007ba0 <__printf+0x278>
    80007a7c:	00a00693          	li	a3,10
    80007a80:	00900593          	li	a1,9
    80007a84:	02d777bb          	remuw	a5,a4,a3
    80007a88:	02079793          	slli	a5,a5,0x20
    80007a8c:	0207d793          	srli	a5,a5,0x20
    80007a90:	00fd87b3          	add	a5,s11,a5
    80007a94:	0007c503          	lbu	a0,0(a5)
    80007a98:	02d757bb          	divuw	a5,a4,a3
    80007a9c:	f8a40123          	sb	a0,-126(s0)
    80007aa0:	48e5f263          	bgeu	a1,a4,80007f24 <__printf+0x5fc>
    80007aa4:	06300513          	li	a0,99
    80007aa8:	02d7f5bb          	remuw	a1,a5,a3
    80007aac:	02059593          	slli	a1,a1,0x20
    80007ab0:	0205d593          	srli	a1,a1,0x20
    80007ab4:	00bd85b3          	add	a1,s11,a1
    80007ab8:	0005c583          	lbu	a1,0(a1)
    80007abc:	02d7d7bb          	divuw	a5,a5,a3
    80007ac0:	f8b401a3          	sb	a1,-125(s0)
    80007ac4:	48e57263          	bgeu	a0,a4,80007f48 <__printf+0x620>
    80007ac8:	3e700513          	li	a0,999
    80007acc:	02d7f5bb          	remuw	a1,a5,a3
    80007ad0:	02059593          	slli	a1,a1,0x20
    80007ad4:	0205d593          	srli	a1,a1,0x20
    80007ad8:	00bd85b3          	add	a1,s11,a1
    80007adc:	0005c583          	lbu	a1,0(a1)
    80007ae0:	02d7d7bb          	divuw	a5,a5,a3
    80007ae4:	f8b40223          	sb	a1,-124(s0)
    80007ae8:	46e57663          	bgeu	a0,a4,80007f54 <__printf+0x62c>
    80007aec:	02d7f5bb          	remuw	a1,a5,a3
    80007af0:	02059593          	slli	a1,a1,0x20
    80007af4:	0205d593          	srli	a1,a1,0x20
    80007af8:	00bd85b3          	add	a1,s11,a1
    80007afc:	0005c583          	lbu	a1,0(a1)
    80007b00:	02d7d7bb          	divuw	a5,a5,a3
    80007b04:	f8b402a3          	sb	a1,-123(s0)
    80007b08:	46ea7863          	bgeu	s4,a4,80007f78 <__printf+0x650>
    80007b0c:	02d7f5bb          	remuw	a1,a5,a3
    80007b10:	02059593          	slli	a1,a1,0x20
    80007b14:	0205d593          	srli	a1,a1,0x20
    80007b18:	00bd85b3          	add	a1,s11,a1
    80007b1c:	0005c583          	lbu	a1,0(a1)
    80007b20:	02d7d7bb          	divuw	a5,a5,a3
    80007b24:	f8b40323          	sb	a1,-122(s0)
    80007b28:	3eeaf863          	bgeu	s5,a4,80007f18 <__printf+0x5f0>
    80007b2c:	02d7f5bb          	remuw	a1,a5,a3
    80007b30:	02059593          	slli	a1,a1,0x20
    80007b34:	0205d593          	srli	a1,a1,0x20
    80007b38:	00bd85b3          	add	a1,s11,a1
    80007b3c:	0005c583          	lbu	a1,0(a1)
    80007b40:	02d7d7bb          	divuw	a5,a5,a3
    80007b44:	f8b403a3          	sb	a1,-121(s0)
    80007b48:	42eb7e63          	bgeu	s6,a4,80007f84 <__printf+0x65c>
    80007b4c:	02d7f5bb          	remuw	a1,a5,a3
    80007b50:	02059593          	slli	a1,a1,0x20
    80007b54:	0205d593          	srli	a1,a1,0x20
    80007b58:	00bd85b3          	add	a1,s11,a1
    80007b5c:	0005c583          	lbu	a1,0(a1)
    80007b60:	02d7d7bb          	divuw	a5,a5,a3
    80007b64:	f8b40423          	sb	a1,-120(s0)
    80007b68:	42ebfc63          	bgeu	s7,a4,80007fa0 <__printf+0x678>
    80007b6c:	02079793          	slli	a5,a5,0x20
    80007b70:	0207d793          	srli	a5,a5,0x20
    80007b74:	00fd8db3          	add	s11,s11,a5
    80007b78:	000dc703          	lbu	a4,0(s11)
    80007b7c:	00a00793          	li	a5,10
    80007b80:	00900c93          	li	s9,9
    80007b84:	f8e404a3          	sb	a4,-119(s0)
    80007b88:	00065c63          	bgez	a2,80007ba0 <__printf+0x278>
    80007b8c:	f9040713          	addi	a4,s0,-112
    80007b90:	00f70733          	add	a4,a4,a5
    80007b94:	02d00693          	li	a3,45
    80007b98:	fed70823          	sb	a3,-16(a4)
    80007b9c:	00078c93          	mv	s9,a5
    80007ba0:	f8040793          	addi	a5,s0,-128
    80007ba4:	01978cb3          	add	s9,a5,s9
    80007ba8:	f7f40d13          	addi	s10,s0,-129
    80007bac:	000cc503          	lbu	a0,0(s9)
    80007bb0:	fffc8c93          	addi	s9,s9,-1
    80007bb4:	00000097          	auipc	ra,0x0
    80007bb8:	b90080e7          	jalr	-1136(ra) # 80007744 <consputc>
    80007bbc:	ffac98e3          	bne	s9,s10,80007bac <__printf+0x284>
    80007bc0:	00094503          	lbu	a0,0(s2)
    80007bc4:	e00514e3          	bnez	a0,800079cc <__printf+0xa4>
    80007bc8:	1a0c1663          	bnez	s8,80007d74 <__printf+0x44c>
    80007bcc:	08813083          	ld	ra,136(sp)
    80007bd0:	08013403          	ld	s0,128(sp)
    80007bd4:	07813483          	ld	s1,120(sp)
    80007bd8:	07013903          	ld	s2,112(sp)
    80007bdc:	06813983          	ld	s3,104(sp)
    80007be0:	06013a03          	ld	s4,96(sp)
    80007be4:	05813a83          	ld	s5,88(sp)
    80007be8:	05013b03          	ld	s6,80(sp)
    80007bec:	04813b83          	ld	s7,72(sp)
    80007bf0:	04013c03          	ld	s8,64(sp)
    80007bf4:	03813c83          	ld	s9,56(sp)
    80007bf8:	03013d03          	ld	s10,48(sp)
    80007bfc:	02813d83          	ld	s11,40(sp)
    80007c00:	0d010113          	addi	sp,sp,208
    80007c04:	00008067          	ret
    80007c08:	07300713          	li	a4,115
    80007c0c:	1ce78a63          	beq	a5,a4,80007de0 <__printf+0x4b8>
    80007c10:	07800713          	li	a4,120
    80007c14:	1ee79e63          	bne	a5,a4,80007e10 <__printf+0x4e8>
    80007c18:	f7843783          	ld	a5,-136(s0)
    80007c1c:	0007a703          	lw	a4,0(a5)
    80007c20:	00878793          	addi	a5,a5,8
    80007c24:	f6f43c23          	sd	a5,-136(s0)
    80007c28:	28074263          	bltz	a4,80007eac <__printf+0x584>
    80007c2c:	00002d97          	auipc	s11,0x2
    80007c30:	a9cd8d93          	addi	s11,s11,-1380 # 800096c8 <digits>
    80007c34:	00f77793          	andi	a5,a4,15
    80007c38:	00fd87b3          	add	a5,s11,a5
    80007c3c:	0007c683          	lbu	a3,0(a5)
    80007c40:	00f00613          	li	a2,15
    80007c44:	0007079b          	sext.w	a5,a4
    80007c48:	f8d40023          	sb	a3,-128(s0)
    80007c4c:	0047559b          	srliw	a1,a4,0x4
    80007c50:	0047569b          	srliw	a3,a4,0x4
    80007c54:	00000c93          	li	s9,0
    80007c58:	0ee65063          	bge	a2,a4,80007d38 <__printf+0x410>
    80007c5c:	00f6f693          	andi	a3,a3,15
    80007c60:	00dd86b3          	add	a3,s11,a3
    80007c64:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007c68:	0087d79b          	srliw	a5,a5,0x8
    80007c6c:	00100c93          	li	s9,1
    80007c70:	f8d400a3          	sb	a3,-127(s0)
    80007c74:	0cb67263          	bgeu	a2,a1,80007d38 <__printf+0x410>
    80007c78:	00f7f693          	andi	a3,a5,15
    80007c7c:	00dd86b3          	add	a3,s11,a3
    80007c80:	0006c583          	lbu	a1,0(a3)
    80007c84:	00f00613          	li	a2,15
    80007c88:	0047d69b          	srliw	a3,a5,0x4
    80007c8c:	f8b40123          	sb	a1,-126(s0)
    80007c90:	0047d593          	srli	a1,a5,0x4
    80007c94:	28f67e63          	bgeu	a2,a5,80007f30 <__printf+0x608>
    80007c98:	00f6f693          	andi	a3,a3,15
    80007c9c:	00dd86b3          	add	a3,s11,a3
    80007ca0:	0006c503          	lbu	a0,0(a3)
    80007ca4:	0087d813          	srli	a6,a5,0x8
    80007ca8:	0087d69b          	srliw	a3,a5,0x8
    80007cac:	f8a401a3          	sb	a0,-125(s0)
    80007cb0:	28b67663          	bgeu	a2,a1,80007f3c <__printf+0x614>
    80007cb4:	00f6f693          	andi	a3,a3,15
    80007cb8:	00dd86b3          	add	a3,s11,a3
    80007cbc:	0006c583          	lbu	a1,0(a3)
    80007cc0:	00c7d513          	srli	a0,a5,0xc
    80007cc4:	00c7d69b          	srliw	a3,a5,0xc
    80007cc8:	f8b40223          	sb	a1,-124(s0)
    80007ccc:	29067a63          	bgeu	a2,a6,80007f60 <__printf+0x638>
    80007cd0:	00f6f693          	andi	a3,a3,15
    80007cd4:	00dd86b3          	add	a3,s11,a3
    80007cd8:	0006c583          	lbu	a1,0(a3)
    80007cdc:	0107d813          	srli	a6,a5,0x10
    80007ce0:	0107d69b          	srliw	a3,a5,0x10
    80007ce4:	f8b402a3          	sb	a1,-123(s0)
    80007ce8:	28a67263          	bgeu	a2,a0,80007f6c <__printf+0x644>
    80007cec:	00f6f693          	andi	a3,a3,15
    80007cf0:	00dd86b3          	add	a3,s11,a3
    80007cf4:	0006c683          	lbu	a3,0(a3)
    80007cf8:	0147d79b          	srliw	a5,a5,0x14
    80007cfc:	f8d40323          	sb	a3,-122(s0)
    80007d00:	21067663          	bgeu	a2,a6,80007f0c <__printf+0x5e4>
    80007d04:	02079793          	slli	a5,a5,0x20
    80007d08:	0207d793          	srli	a5,a5,0x20
    80007d0c:	00fd8db3          	add	s11,s11,a5
    80007d10:	000dc683          	lbu	a3,0(s11)
    80007d14:	00800793          	li	a5,8
    80007d18:	00700c93          	li	s9,7
    80007d1c:	f8d403a3          	sb	a3,-121(s0)
    80007d20:	00075c63          	bgez	a4,80007d38 <__printf+0x410>
    80007d24:	f9040713          	addi	a4,s0,-112
    80007d28:	00f70733          	add	a4,a4,a5
    80007d2c:	02d00693          	li	a3,45
    80007d30:	fed70823          	sb	a3,-16(a4)
    80007d34:	00078c93          	mv	s9,a5
    80007d38:	f8040793          	addi	a5,s0,-128
    80007d3c:	01978cb3          	add	s9,a5,s9
    80007d40:	f7f40d13          	addi	s10,s0,-129
    80007d44:	000cc503          	lbu	a0,0(s9)
    80007d48:	fffc8c93          	addi	s9,s9,-1
    80007d4c:	00000097          	auipc	ra,0x0
    80007d50:	9f8080e7          	jalr	-1544(ra) # 80007744 <consputc>
    80007d54:	ff9d18e3          	bne	s10,s9,80007d44 <__printf+0x41c>
    80007d58:	0100006f          	j	80007d68 <__printf+0x440>
    80007d5c:	00000097          	auipc	ra,0x0
    80007d60:	9e8080e7          	jalr	-1560(ra) # 80007744 <consputc>
    80007d64:	000c8493          	mv	s1,s9
    80007d68:	00094503          	lbu	a0,0(s2)
    80007d6c:	c60510e3          	bnez	a0,800079cc <__printf+0xa4>
    80007d70:	e40c0ee3          	beqz	s8,80007bcc <__printf+0x2a4>
    80007d74:	00005517          	auipc	a0,0x5
    80007d78:	0ec50513          	addi	a0,a0,236 # 8000ce60 <pr>
    80007d7c:	00001097          	auipc	ra,0x1
    80007d80:	94c080e7          	jalr	-1716(ra) # 800086c8 <release>
    80007d84:	e49ff06f          	j	80007bcc <__printf+0x2a4>
    80007d88:	f7843783          	ld	a5,-136(s0)
    80007d8c:	03000513          	li	a0,48
    80007d90:	01000d13          	li	s10,16
    80007d94:	00878713          	addi	a4,a5,8
    80007d98:	0007bc83          	ld	s9,0(a5)
    80007d9c:	f6e43c23          	sd	a4,-136(s0)
    80007da0:	00000097          	auipc	ra,0x0
    80007da4:	9a4080e7          	jalr	-1628(ra) # 80007744 <consputc>
    80007da8:	07800513          	li	a0,120
    80007dac:	00000097          	auipc	ra,0x0
    80007db0:	998080e7          	jalr	-1640(ra) # 80007744 <consputc>
    80007db4:	00002d97          	auipc	s11,0x2
    80007db8:	914d8d93          	addi	s11,s11,-1772 # 800096c8 <digits>
    80007dbc:	03ccd793          	srli	a5,s9,0x3c
    80007dc0:	00fd87b3          	add	a5,s11,a5
    80007dc4:	0007c503          	lbu	a0,0(a5)
    80007dc8:	fffd0d1b          	addiw	s10,s10,-1
    80007dcc:	004c9c93          	slli	s9,s9,0x4
    80007dd0:	00000097          	auipc	ra,0x0
    80007dd4:	974080e7          	jalr	-1676(ra) # 80007744 <consputc>
    80007dd8:	fe0d12e3          	bnez	s10,80007dbc <__printf+0x494>
    80007ddc:	f8dff06f          	j	80007d68 <__printf+0x440>
    80007de0:	f7843783          	ld	a5,-136(s0)
    80007de4:	0007bc83          	ld	s9,0(a5)
    80007de8:	00878793          	addi	a5,a5,8
    80007dec:	f6f43c23          	sd	a5,-136(s0)
    80007df0:	000c9a63          	bnez	s9,80007e04 <__printf+0x4dc>
    80007df4:	1080006f          	j	80007efc <__printf+0x5d4>
    80007df8:	001c8c93          	addi	s9,s9,1
    80007dfc:	00000097          	auipc	ra,0x0
    80007e00:	948080e7          	jalr	-1720(ra) # 80007744 <consputc>
    80007e04:	000cc503          	lbu	a0,0(s9)
    80007e08:	fe0518e3          	bnez	a0,80007df8 <__printf+0x4d0>
    80007e0c:	f5dff06f          	j	80007d68 <__printf+0x440>
    80007e10:	02500513          	li	a0,37
    80007e14:	00000097          	auipc	ra,0x0
    80007e18:	930080e7          	jalr	-1744(ra) # 80007744 <consputc>
    80007e1c:	000c8513          	mv	a0,s9
    80007e20:	00000097          	auipc	ra,0x0
    80007e24:	924080e7          	jalr	-1756(ra) # 80007744 <consputc>
    80007e28:	f41ff06f          	j	80007d68 <__printf+0x440>
    80007e2c:	02500513          	li	a0,37
    80007e30:	00000097          	auipc	ra,0x0
    80007e34:	914080e7          	jalr	-1772(ra) # 80007744 <consputc>
    80007e38:	f31ff06f          	j	80007d68 <__printf+0x440>
    80007e3c:	00030513          	mv	a0,t1
    80007e40:	00000097          	auipc	ra,0x0
    80007e44:	7bc080e7          	jalr	1980(ra) # 800085fc <acquire>
    80007e48:	b4dff06f          	j	80007994 <__printf+0x6c>
    80007e4c:	40c0053b          	negw	a0,a2
    80007e50:	00a00713          	li	a4,10
    80007e54:	02e576bb          	remuw	a3,a0,a4
    80007e58:	00002d97          	auipc	s11,0x2
    80007e5c:	870d8d93          	addi	s11,s11,-1936 # 800096c8 <digits>
    80007e60:	ff700593          	li	a1,-9
    80007e64:	02069693          	slli	a3,a3,0x20
    80007e68:	0206d693          	srli	a3,a3,0x20
    80007e6c:	00dd86b3          	add	a3,s11,a3
    80007e70:	0006c683          	lbu	a3,0(a3)
    80007e74:	02e557bb          	divuw	a5,a0,a4
    80007e78:	f8d40023          	sb	a3,-128(s0)
    80007e7c:	10b65e63          	bge	a2,a1,80007f98 <__printf+0x670>
    80007e80:	06300593          	li	a1,99
    80007e84:	02e7f6bb          	remuw	a3,a5,a4
    80007e88:	02069693          	slli	a3,a3,0x20
    80007e8c:	0206d693          	srli	a3,a3,0x20
    80007e90:	00dd86b3          	add	a3,s11,a3
    80007e94:	0006c683          	lbu	a3,0(a3)
    80007e98:	02e7d73b          	divuw	a4,a5,a4
    80007e9c:	00200793          	li	a5,2
    80007ea0:	f8d400a3          	sb	a3,-127(s0)
    80007ea4:	bca5ece3          	bltu	a1,a0,80007a7c <__printf+0x154>
    80007ea8:	ce5ff06f          	j	80007b8c <__printf+0x264>
    80007eac:	40e007bb          	negw	a5,a4
    80007eb0:	00002d97          	auipc	s11,0x2
    80007eb4:	818d8d93          	addi	s11,s11,-2024 # 800096c8 <digits>
    80007eb8:	00f7f693          	andi	a3,a5,15
    80007ebc:	00dd86b3          	add	a3,s11,a3
    80007ec0:	0006c583          	lbu	a1,0(a3)
    80007ec4:	ff100613          	li	a2,-15
    80007ec8:	0047d69b          	srliw	a3,a5,0x4
    80007ecc:	f8b40023          	sb	a1,-128(s0)
    80007ed0:	0047d59b          	srliw	a1,a5,0x4
    80007ed4:	0ac75e63          	bge	a4,a2,80007f90 <__printf+0x668>
    80007ed8:	00f6f693          	andi	a3,a3,15
    80007edc:	00dd86b3          	add	a3,s11,a3
    80007ee0:	0006c603          	lbu	a2,0(a3)
    80007ee4:	00f00693          	li	a3,15
    80007ee8:	0087d79b          	srliw	a5,a5,0x8
    80007eec:	f8c400a3          	sb	a2,-127(s0)
    80007ef0:	d8b6e4e3          	bltu	a3,a1,80007c78 <__printf+0x350>
    80007ef4:	00200793          	li	a5,2
    80007ef8:	e2dff06f          	j	80007d24 <__printf+0x3fc>
    80007efc:	00001c97          	auipc	s9,0x1
    80007f00:	7acc8c93          	addi	s9,s9,1964 # 800096a8 <_ZZ13printInteger1mE6digits+0x5d8>
    80007f04:	02800513          	li	a0,40
    80007f08:	ef1ff06f          	j	80007df8 <__printf+0x4d0>
    80007f0c:	00700793          	li	a5,7
    80007f10:	00600c93          	li	s9,6
    80007f14:	e0dff06f          	j	80007d20 <__printf+0x3f8>
    80007f18:	00700793          	li	a5,7
    80007f1c:	00600c93          	li	s9,6
    80007f20:	c69ff06f          	j	80007b88 <__printf+0x260>
    80007f24:	00300793          	li	a5,3
    80007f28:	00200c93          	li	s9,2
    80007f2c:	c5dff06f          	j	80007b88 <__printf+0x260>
    80007f30:	00300793          	li	a5,3
    80007f34:	00200c93          	li	s9,2
    80007f38:	de9ff06f          	j	80007d20 <__printf+0x3f8>
    80007f3c:	00400793          	li	a5,4
    80007f40:	00300c93          	li	s9,3
    80007f44:	dddff06f          	j	80007d20 <__printf+0x3f8>
    80007f48:	00400793          	li	a5,4
    80007f4c:	00300c93          	li	s9,3
    80007f50:	c39ff06f          	j	80007b88 <__printf+0x260>
    80007f54:	00500793          	li	a5,5
    80007f58:	00400c93          	li	s9,4
    80007f5c:	c2dff06f          	j	80007b88 <__printf+0x260>
    80007f60:	00500793          	li	a5,5
    80007f64:	00400c93          	li	s9,4
    80007f68:	db9ff06f          	j	80007d20 <__printf+0x3f8>
    80007f6c:	00600793          	li	a5,6
    80007f70:	00500c93          	li	s9,5
    80007f74:	dadff06f          	j	80007d20 <__printf+0x3f8>
    80007f78:	00600793          	li	a5,6
    80007f7c:	00500c93          	li	s9,5
    80007f80:	c09ff06f          	j	80007b88 <__printf+0x260>
    80007f84:	00800793          	li	a5,8
    80007f88:	00700c93          	li	s9,7
    80007f8c:	bfdff06f          	j	80007b88 <__printf+0x260>
    80007f90:	00100793          	li	a5,1
    80007f94:	d91ff06f          	j	80007d24 <__printf+0x3fc>
    80007f98:	00100793          	li	a5,1
    80007f9c:	bf1ff06f          	j	80007b8c <__printf+0x264>
    80007fa0:	00900793          	li	a5,9
    80007fa4:	00800c93          	li	s9,8
    80007fa8:	be1ff06f          	j	80007b88 <__printf+0x260>
    80007fac:	00001517          	auipc	a0,0x1
    80007fb0:	70450513          	addi	a0,a0,1796 # 800096b0 <_ZZ13printInteger1mE6digits+0x5e0>
    80007fb4:	00000097          	auipc	ra,0x0
    80007fb8:	918080e7          	jalr	-1768(ra) # 800078cc <panic>

0000000080007fbc <printfinit>:
    80007fbc:	fe010113          	addi	sp,sp,-32
    80007fc0:	00813823          	sd	s0,16(sp)
    80007fc4:	00913423          	sd	s1,8(sp)
    80007fc8:	00113c23          	sd	ra,24(sp)
    80007fcc:	02010413          	addi	s0,sp,32
    80007fd0:	00005497          	auipc	s1,0x5
    80007fd4:	e9048493          	addi	s1,s1,-368 # 8000ce60 <pr>
    80007fd8:	00048513          	mv	a0,s1
    80007fdc:	00001597          	auipc	a1,0x1
    80007fe0:	6e458593          	addi	a1,a1,1764 # 800096c0 <_ZZ13printInteger1mE6digits+0x5f0>
    80007fe4:	00000097          	auipc	ra,0x0
    80007fe8:	5f4080e7          	jalr	1524(ra) # 800085d8 <initlock>
    80007fec:	01813083          	ld	ra,24(sp)
    80007ff0:	01013403          	ld	s0,16(sp)
    80007ff4:	0004ac23          	sw	zero,24(s1)
    80007ff8:	00813483          	ld	s1,8(sp)
    80007ffc:	02010113          	addi	sp,sp,32
    80008000:	00008067          	ret

0000000080008004 <uartinit>:
    80008004:	ff010113          	addi	sp,sp,-16
    80008008:	00813423          	sd	s0,8(sp)
    8000800c:	01010413          	addi	s0,sp,16
    80008010:	100007b7          	lui	a5,0x10000
    80008014:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80008018:	f8000713          	li	a4,-128
    8000801c:	00e781a3          	sb	a4,3(a5)
    80008020:	00300713          	li	a4,3
    80008024:	00e78023          	sb	a4,0(a5)
    80008028:	000780a3          	sb	zero,1(a5)
    8000802c:	00e781a3          	sb	a4,3(a5)
    80008030:	00700693          	li	a3,7
    80008034:	00d78123          	sb	a3,2(a5)
    80008038:	00e780a3          	sb	a4,1(a5)
    8000803c:	00813403          	ld	s0,8(sp)
    80008040:	01010113          	addi	sp,sp,16
    80008044:	00008067          	ret

0000000080008048 <uartputc>:
    80008048:	00004797          	auipc	a5,0x4
    8000804c:	ab07a783          	lw	a5,-1360(a5) # 8000baf8 <panicked>
    80008050:	00078463          	beqz	a5,80008058 <uartputc+0x10>
    80008054:	0000006f          	j	80008054 <uartputc+0xc>
    80008058:	fd010113          	addi	sp,sp,-48
    8000805c:	02813023          	sd	s0,32(sp)
    80008060:	00913c23          	sd	s1,24(sp)
    80008064:	01213823          	sd	s2,16(sp)
    80008068:	01313423          	sd	s3,8(sp)
    8000806c:	02113423          	sd	ra,40(sp)
    80008070:	03010413          	addi	s0,sp,48
    80008074:	00004917          	auipc	s2,0x4
    80008078:	a8c90913          	addi	s2,s2,-1396 # 8000bb00 <uart_tx_r>
    8000807c:	00093783          	ld	a5,0(s2)
    80008080:	00004497          	auipc	s1,0x4
    80008084:	a8848493          	addi	s1,s1,-1400 # 8000bb08 <uart_tx_w>
    80008088:	0004b703          	ld	a4,0(s1)
    8000808c:	02078693          	addi	a3,a5,32
    80008090:	00050993          	mv	s3,a0
    80008094:	02e69c63          	bne	a3,a4,800080cc <uartputc+0x84>
    80008098:	00001097          	auipc	ra,0x1
    8000809c:	834080e7          	jalr	-1996(ra) # 800088cc <push_on>
    800080a0:	00093783          	ld	a5,0(s2)
    800080a4:	0004b703          	ld	a4,0(s1)
    800080a8:	02078793          	addi	a5,a5,32
    800080ac:	00e79463          	bne	a5,a4,800080b4 <uartputc+0x6c>
    800080b0:	0000006f          	j	800080b0 <uartputc+0x68>
    800080b4:	00001097          	auipc	ra,0x1
    800080b8:	88c080e7          	jalr	-1908(ra) # 80008940 <pop_on>
    800080bc:	00093783          	ld	a5,0(s2)
    800080c0:	0004b703          	ld	a4,0(s1)
    800080c4:	02078693          	addi	a3,a5,32
    800080c8:	fce688e3          	beq	a3,a4,80008098 <uartputc+0x50>
    800080cc:	01f77693          	andi	a3,a4,31
    800080d0:	00005597          	auipc	a1,0x5
    800080d4:	db058593          	addi	a1,a1,-592 # 8000ce80 <uart_tx_buf>
    800080d8:	00d586b3          	add	a3,a1,a3
    800080dc:	00170713          	addi	a4,a4,1
    800080e0:	01368023          	sb	s3,0(a3)
    800080e4:	00e4b023          	sd	a4,0(s1)
    800080e8:	10000637          	lui	a2,0x10000
    800080ec:	02f71063          	bne	a4,a5,8000810c <uartputc+0xc4>
    800080f0:	0340006f          	j	80008124 <uartputc+0xdc>
    800080f4:	00074703          	lbu	a4,0(a4)
    800080f8:	00f93023          	sd	a5,0(s2)
    800080fc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80008100:	00093783          	ld	a5,0(s2)
    80008104:	0004b703          	ld	a4,0(s1)
    80008108:	00f70e63          	beq	a4,a5,80008124 <uartputc+0xdc>
    8000810c:	00564683          	lbu	a3,5(a2)
    80008110:	01f7f713          	andi	a4,a5,31
    80008114:	00e58733          	add	a4,a1,a4
    80008118:	0206f693          	andi	a3,a3,32
    8000811c:	00178793          	addi	a5,a5,1
    80008120:	fc069ae3          	bnez	a3,800080f4 <uartputc+0xac>
    80008124:	02813083          	ld	ra,40(sp)
    80008128:	02013403          	ld	s0,32(sp)
    8000812c:	01813483          	ld	s1,24(sp)
    80008130:	01013903          	ld	s2,16(sp)
    80008134:	00813983          	ld	s3,8(sp)
    80008138:	03010113          	addi	sp,sp,48
    8000813c:	00008067          	ret

0000000080008140 <uartputc_sync>:
    80008140:	ff010113          	addi	sp,sp,-16
    80008144:	00813423          	sd	s0,8(sp)
    80008148:	01010413          	addi	s0,sp,16
    8000814c:	00004717          	auipc	a4,0x4
    80008150:	9ac72703          	lw	a4,-1620(a4) # 8000baf8 <panicked>
    80008154:	02071663          	bnez	a4,80008180 <uartputc_sync+0x40>
    80008158:	00050793          	mv	a5,a0
    8000815c:	100006b7          	lui	a3,0x10000
    80008160:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80008164:	02077713          	andi	a4,a4,32
    80008168:	fe070ce3          	beqz	a4,80008160 <uartputc_sync+0x20>
    8000816c:	0ff7f793          	andi	a5,a5,255
    80008170:	00f68023          	sb	a5,0(a3)
    80008174:	00813403          	ld	s0,8(sp)
    80008178:	01010113          	addi	sp,sp,16
    8000817c:	00008067          	ret
    80008180:	0000006f          	j	80008180 <uartputc_sync+0x40>

0000000080008184 <uartstart>:
    80008184:	ff010113          	addi	sp,sp,-16
    80008188:	00813423          	sd	s0,8(sp)
    8000818c:	01010413          	addi	s0,sp,16
    80008190:	00004617          	auipc	a2,0x4
    80008194:	97060613          	addi	a2,a2,-1680 # 8000bb00 <uart_tx_r>
    80008198:	00004517          	auipc	a0,0x4
    8000819c:	97050513          	addi	a0,a0,-1680 # 8000bb08 <uart_tx_w>
    800081a0:	00063783          	ld	a5,0(a2)
    800081a4:	00053703          	ld	a4,0(a0)
    800081a8:	04f70263          	beq	a4,a5,800081ec <uartstart+0x68>
    800081ac:	100005b7          	lui	a1,0x10000
    800081b0:	00005817          	auipc	a6,0x5
    800081b4:	cd080813          	addi	a6,a6,-816 # 8000ce80 <uart_tx_buf>
    800081b8:	01c0006f          	j	800081d4 <uartstart+0x50>
    800081bc:	0006c703          	lbu	a4,0(a3)
    800081c0:	00f63023          	sd	a5,0(a2)
    800081c4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800081c8:	00063783          	ld	a5,0(a2)
    800081cc:	00053703          	ld	a4,0(a0)
    800081d0:	00f70e63          	beq	a4,a5,800081ec <uartstart+0x68>
    800081d4:	01f7f713          	andi	a4,a5,31
    800081d8:	00e806b3          	add	a3,a6,a4
    800081dc:	0055c703          	lbu	a4,5(a1)
    800081e0:	00178793          	addi	a5,a5,1
    800081e4:	02077713          	andi	a4,a4,32
    800081e8:	fc071ae3          	bnez	a4,800081bc <uartstart+0x38>
    800081ec:	00813403          	ld	s0,8(sp)
    800081f0:	01010113          	addi	sp,sp,16
    800081f4:	00008067          	ret

00000000800081f8 <uartgetc>:
    800081f8:	ff010113          	addi	sp,sp,-16
    800081fc:	00813423          	sd	s0,8(sp)
    80008200:	01010413          	addi	s0,sp,16
    80008204:	10000737          	lui	a4,0x10000
    80008208:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000820c:	0017f793          	andi	a5,a5,1
    80008210:	00078c63          	beqz	a5,80008228 <uartgetc+0x30>
    80008214:	00074503          	lbu	a0,0(a4)
    80008218:	0ff57513          	andi	a0,a0,255
    8000821c:	00813403          	ld	s0,8(sp)
    80008220:	01010113          	addi	sp,sp,16
    80008224:	00008067          	ret
    80008228:	fff00513          	li	a0,-1
    8000822c:	ff1ff06f          	j	8000821c <uartgetc+0x24>

0000000080008230 <uartintr>:
    80008230:	100007b7          	lui	a5,0x10000
    80008234:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80008238:	0017f793          	andi	a5,a5,1
    8000823c:	0a078463          	beqz	a5,800082e4 <uartintr+0xb4>
    80008240:	fe010113          	addi	sp,sp,-32
    80008244:	00813823          	sd	s0,16(sp)
    80008248:	00913423          	sd	s1,8(sp)
    8000824c:	00113c23          	sd	ra,24(sp)
    80008250:	02010413          	addi	s0,sp,32
    80008254:	100004b7          	lui	s1,0x10000
    80008258:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000825c:	0ff57513          	andi	a0,a0,255
    80008260:	fffff097          	auipc	ra,0xfffff
    80008264:	534080e7          	jalr	1332(ra) # 80007794 <consoleintr>
    80008268:	0054c783          	lbu	a5,5(s1)
    8000826c:	0017f793          	andi	a5,a5,1
    80008270:	fe0794e3          	bnez	a5,80008258 <uartintr+0x28>
    80008274:	00004617          	auipc	a2,0x4
    80008278:	88c60613          	addi	a2,a2,-1908 # 8000bb00 <uart_tx_r>
    8000827c:	00004517          	auipc	a0,0x4
    80008280:	88c50513          	addi	a0,a0,-1908 # 8000bb08 <uart_tx_w>
    80008284:	00063783          	ld	a5,0(a2)
    80008288:	00053703          	ld	a4,0(a0)
    8000828c:	04f70263          	beq	a4,a5,800082d0 <uartintr+0xa0>
    80008290:	100005b7          	lui	a1,0x10000
    80008294:	00005817          	auipc	a6,0x5
    80008298:	bec80813          	addi	a6,a6,-1044 # 8000ce80 <uart_tx_buf>
    8000829c:	01c0006f          	j	800082b8 <uartintr+0x88>
    800082a0:	0006c703          	lbu	a4,0(a3)
    800082a4:	00f63023          	sd	a5,0(a2)
    800082a8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800082ac:	00063783          	ld	a5,0(a2)
    800082b0:	00053703          	ld	a4,0(a0)
    800082b4:	00f70e63          	beq	a4,a5,800082d0 <uartintr+0xa0>
    800082b8:	01f7f713          	andi	a4,a5,31
    800082bc:	00e806b3          	add	a3,a6,a4
    800082c0:	0055c703          	lbu	a4,5(a1)
    800082c4:	00178793          	addi	a5,a5,1
    800082c8:	02077713          	andi	a4,a4,32
    800082cc:	fc071ae3          	bnez	a4,800082a0 <uartintr+0x70>
    800082d0:	01813083          	ld	ra,24(sp)
    800082d4:	01013403          	ld	s0,16(sp)
    800082d8:	00813483          	ld	s1,8(sp)
    800082dc:	02010113          	addi	sp,sp,32
    800082e0:	00008067          	ret
    800082e4:	00004617          	auipc	a2,0x4
    800082e8:	81c60613          	addi	a2,a2,-2020 # 8000bb00 <uart_tx_r>
    800082ec:	00004517          	auipc	a0,0x4
    800082f0:	81c50513          	addi	a0,a0,-2020 # 8000bb08 <uart_tx_w>
    800082f4:	00063783          	ld	a5,0(a2)
    800082f8:	00053703          	ld	a4,0(a0)
    800082fc:	04f70263          	beq	a4,a5,80008340 <uartintr+0x110>
    80008300:	100005b7          	lui	a1,0x10000
    80008304:	00005817          	auipc	a6,0x5
    80008308:	b7c80813          	addi	a6,a6,-1156 # 8000ce80 <uart_tx_buf>
    8000830c:	01c0006f          	j	80008328 <uartintr+0xf8>
    80008310:	0006c703          	lbu	a4,0(a3)
    80008314:	00f63023          	sd	a5,0(a2)
    80008318:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000831c:	00063783          	ld	a5,0(a2)
    80008320:	00053703          	ld	a4,0(a0)
    80008324:	02f70063          	beq	a4,a5,80008344 <uartintr+0x114>
    80008328:	01f7f713          	andi	a4,a5,31
    8000832c:	00e806b3          	add	a3,a6,a4
    80008330:	0055c703          	lbu	a4,5(a1)
    80008334:	00178793          	addi	a5,a5,1
    80008338:	02077713          	andi	a4,a4,32
    8000833c:	fc071ae3          	bnez	a4,80008310 <uartintr+0xe0>
    80008340:	00008067          	ret
    80008344:	00008067          	ret

0000000080008348 <kinit>:
    80008348:	fc010113          	addi	sp,sp,-64
    8000834c:	02913423          	sd	s1,40(sp)
    80008350:	fffff7b7          	lui	a5,0xfffff
    80008354:	00006497          	auipc	s1,0x6
    80008358:	b4b48493          	addi	s1,s1,-1205 # 8000de9f <end+0xfff>
    8000835c:	02813823          	sd	s0,48(sp)
    80008360:	01313c23          	sd	s3,24(sp)
    80008364:	00f4f4b3          	and	s1,s1,a5
    80008368:	02113c23          	sd	ra,56(sp)
    8000836c:	03213023          	sd	s2,32(sp)
    80008370:	01413823          	sd	s4,16(sp)
    80008374:	01513423          	sd	s5,8(sp)
    80008378:	04010413          	addi	s0,sp,64
    8000837c:	000017b7          	lui	a5,0x1
    80008380:	01100993          	li	s3,17
    80008384:	00f487b3          	add	a5,s1,a5
    80008388:	01b99993          	slli	s3,s3,0x1b
    8000838c:	06f9e063          	bltu	s3,a5,800083ec <kinit+0xa4>
    80008390:	00005a97          	auipc	s5,0x5
    80008394:	b10a8a93          	addi	s5,s5,-1264 # 8000cea0 <end>
    80008398:	0754ec63          	bltu	s1,s5,80008410 <kinit+0xc8>
    8000839c:	0734fa63          	bgeu	s1,s3,80008410 <kinit+0xc8>
    800083a0:	00088a37          	lui	s4,0x88
    800083a4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    800083a8:	00003917          	auipc	s2,0x3
    800083ac:	76890913          	addi	s2,s2,1896 # 8000bb10 <kmem>
    800083b0:	00ca1a13          	slli	s4,s4,0xc
    800083b4:	0140006f          	j	800083c8 <kinit+0x80>
    800083b8:	000017b7          	lui	a5,0x1
    800083bc:	00f484b3          	add	s1,s1,a5
    800083c0:	0554e863          	bltu	s1,s5,80008410 <kinit+0xc8>
    800083c4:	0534f663          	bgeu	s1,s3,80008410 <kinit+0xc8>
    800083c8:	00001637          	lui	a2,0x1
    800083cc:	00100593          	li	a1,1
    800083d0:	00048513          	mv	a0,s1
    800083d4:	00000097          	auipc	ra,0x0
    800083d8:	5e4080e7          	jalr	1508(ra) # 800089b8 <__memset>
    800083dc:	00093783          	ld	a5,0(s2)
    800083e0:	00f4b023          	sd	a5,0(s1)
    800083e4:	00993023          	sd	s1,0(s2)
    800083e8:	fd4498e3          	bne	s1,s4,800083b8 <kinit+0x70>
    800083ec:	03813083          	ld	ra,56(sp)
    800083f0:	03013403          	ld	s0,48(sp)
    800083f4:	02813483          	ld	s1,40(sp)
    800083f8:	02013903          	ld	s2,32(sp)
    800083fc:	01813983          	ld	s3,24(sp)
    80008400:	01013a03          	ld	s4,16(sp)
    80008404:	00813a83          	ld	s5,8(sp)
    80008408:	04010113          	addi	sp,sp,64
    8000840c:	00008067          	ret
    80008410:	00001517          	auipc	a0,0x1
    80008414:	2d050513          	addi	a0,a0,720 # 800096e0 <digits+0x18>
    80008418:	fffff097          	auipc	ra,0xfffff
    8000841c:	4b4080e7          	jalr	1204(ra) # 800078cc <panic>

0000000080008420 <freerange>:
    80008420:	fc010113          	addi	sp,sp,-64
    80008424:	000017b7          	lui	a5,0x1
    80008428:	02913423          	sd	s1,40(sp)
    8000842c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80008430:	009504b3          	add	s1,a0,s1
    80008434:	fffff537          	lui	a0,0xfffff
    80008438:	02813823          	sd	s0,48(sp)
    8000843c:	02113c23          	sd	ra,56(sp)
    80008440:	03213023          	sd	s2,32(sp)
    80008444:	01313c23          	sd	s3,24(sp)
    80008448:	01413823          	sd	s4,16(sp)
    8000844c:	01513423          	sd	s5,8(sp)
    80008450:	01613023          	sd	s6,0(sp)
    80008454:	04010413          	addi	s0,sp,64
    80008458:	00a4f4b3          	and	s1,s1,a0
    8000845c:	00f487b3          	add	a5,s1,a5
    80008460:	06f5e463          	bltu	a1,a5,800084c8 <freerange+0xa8>
    80008464:	00005a97          	auipc	s5,0x5
    80008468:	a3ca8a93          	addi	s5,s5,-1476 # 8000cea0 <end>
    8000846c:	0954e263          	bltu	s1,s5,800084f0 <freerange+0xd0>
    80008470:	01100993          	li	s3,17
    80008474:	01b99993          	slli	s3,s3,0x1b
    80008478:	0734fc63          	bgeu	s1,s3,800084f0 <freerange+0xd0>
    8000847c:	00058a13          	mv	s4,a1
    80008480:	00003917          	auipc	s2,0x3
    80008484:	69090913          	addi	s2,s2,1680 # 8000bb10 <kmem>
    80008488:	00002b37          	lui	s6,0x2
    8000848c:	0140006f          	j	800084a0 <freerange+0x80>
    80008490:	000017b7          	lui	a5,0x1
    80008494:	00f484b3          	add	s1,s1,a5
    80008498:	0554ec63          	bltu	s1,s5,800084f0 <freerange+0xd0>
    8000849c:	0534fa63          	bgeu	s1,s3,800084f0 <freerange+0xd0>
    800084a0:	00001637          	lui	a2,0x1
    800084a4:	00100593          	li	a1,1
    800084a8:	00048513          	mv	a0,s1
    800084ac:	00000097          	auipc	ra,0x0
    800084b0:	50c080e7          	jalr	1292(ra) # 800089b8 <__memset>
    800084b4:	00093703          	ld	a4,0(s2)
    800084b8:	016487b3          	add	a5,s1,s6
    800084bc:	00e4b023          	sd	a4,0(s1)
    800084c0:	00993023          	sd	s1,0(s2)
    800084c4:	fcfa76e3          	bgeu	s4,a5,80008490 <freerange+0x70>
    800084c8:	03813083          	ld	ra,56(sp)
    800084cc:	03013403          	ld	s0,48(sp)
    800084d0:	02813483          	ld	s1,40(sp)
    800084d4:	02013903          	ld	s2,32(sp)
    800084d8:	01813983          	ld	s3,24(sp)
    800084dc:	01013a03          	ld	s4,16(sp)
    800084e0:	00813a83          	ld	s5,8(sp)
    800084e4:	00013b03          	ld	s6,0(sp)
    800084e8:	04010113          	addi	sp,sp,64
    800084ec:	00008067          	ret
    800084f0:	00001517          	auipc	a0,0x1
    800084f4:	1f050513          	addi	a0,a0,496 # 800096e0 <digits+0x18>
    800084f8:	fffff097          	auipc	ra,0xfffff
    800084fc:	3d4080e7          	jalr	980(ra) # 800078cc <panic>

0000000080008500 <kfree>:
    80008500:	fe010113          	addi	sp,sp,-32
    80008504:	00813823          	sd	s0,16(sp)
    80008508:	00113c23          	sd	ra,24(sp)
    8000850c:	00913423          	sd	s1,8(sp)
    80008510:	02010413          	addi	s0,sp,32
    80008514:	03451793          	slli	a5,a0,0x34
    80008518:	04079c63          	bnez	a5,80008570 <kfree+0x70>
    8000851c:	00005797          	auipc	a5,0x5
    80008520:	98478793          	addi	a5,a5,-1660 # 8000cea0 <end>
    80008524:	00050493          	mv	s1,a0
    80008528:	04f56463          	bltu	a0,a5,80008570 <kfree+0x70>
    8000852c:	01100793          	li	a5,17
    80008530:	01b79793          	slli	a5,a5,0x1b
    80008534:	02f57e63          	bgeu	a0,a5,80008570 <kfree+0x70>
    80008538:	00001637          	lui	a2,0x1
    8000853c:	00100593          	li	a1,1
    80008540:	00000097          	auipc	ra,0x0
    80008544:	478080e7          	jalr	1144(ra) # 800089b8 <__memset>
    80008548:	00003797          	auipc	a5,0x3
    8000854c:	5c878793          	addi	a5,a5,1480 # 8000bb10 <kmem>
    80008550:	0007b703          	ld	a4,0(a5)
    80008554:	01813083          	ld	ra,24(sp)
    80008558:	01013403          	ld	s0,16(sp)
    8000855c:	00e4b023          	sd	a4,0(s1)
    80008560:	0097b023          	sd	s1,0(a5)
    80008564:	00813483          	ld	s1,8(sp)
    80008568:	02010113          	addi	sp,sp,32
    8000856c:	00008067          	ret
    80008570:	00001517          	auipc	a0,0x1
    80008574:	17050513          	addi	a0,a0,368 # 800096e0 <digits+0x18>
    80008578:	fffff097          	auipc	ra,0xfffff
    8000857c:	354080e7          	jalr	852(ra) # 800078cc <panic>

0000000080008580 <kalloc>:
    80008580:	fe010113          	addi	sp,sp,-32
    80008584:	00813823          	sd	s0,16(sp)
    80008588:	00913423          	sd	s1,8(sp)
    8000858c:	00113c23          	sd	ra,24(sp)
    80008590:	02010413          	addi	s0,sp,32
    80008594:	00003797          	auipc	a5,0x3
    80008598:	57c78793          	addi	a5,a5,1404 # 8000bb10 <kmem>
    8000859c:	0007b483          	ld	s1,0(a5)
    800085a0:	02048063          	beqz	s1,800085c0 <kalloc+0x40>
    800085a4:	0004b703          	ld	a4,0(s1)
    800085a8:	00001637          	lui	a2,0x1
    800085ac:	00500593          	li	a1,5
    800085b0:	00048513          	mv	a0,s1
    800085b4:	00e7b023          	sd	a4,0(a5)
    800085b8:	00000097          	auipc	ra,0x0
    800085bc:	400080e7          	jalr	1024(ra) # 800089b8 <__memset>
    800085c0:	01813083          	ld	ra,24(sp)
    800085c4:	01013403          	ld	s0,16(sp)
    800085c8:	00048513          	mv	a0,s1
    800085cc:	00813483          	ld	s1,8(sp)
    800085d0:	02010113          	addi	sp,sp,32
    800085d4:	00008067          	ret

00000000800085d8 <initlock>:
    800085d8:	ff010113          	addi	sp,sp,-16
    800085dc:	00813423          	sd	s0,8(sp)
    800085e0:	01010413          	addi	s0,sp,16
    800085e4:	00813403          	ld	s0,8(sp)
    800085e8:	00b53423          	sd	a1,8(a0)
    800085ec:	00052023          	sw	zero,0(a0)
    800085f0:	00053823          	sd	zero,16(a0)
    800085f4:	01010113          	addi	sp,sp,16
    800085f8:	00008067          	ret

00000000800085fc <acquire>:
    800085fc:	fe010113          	addi	sp,sp,-32
    80008600:	00813823          	sd	s0,16(sp)
    80008604:	00913423          	sd	s1,8(sp)
    80008608:	00113c23          	sd	ra,24(sp)
    8000860c:	01213023          	sd	s2,0(sp)
    80008610:	02010413          	addi	s0,sp,32
    80008614:	00050493          	mv	s1,a0
    80008618:	10002973          	csrr	s2,sstatus
    8000861c:	100027f3          	csrr	a5,sstatus
    80008620:	ffd7f793          	andi	a5,a5,-3
    80008624:	10079073          	csrw	sstatus,a5
    80008628:	fffff097          	auipc	ra,0xfffff
    8000862c:	8e4080e7          	jalr	-1820(ra) # 80006f0c <mycpu>
    80008630:	07852783          	lw	a5,120(a0)
    80008634:	06078e63          	beqz	a5,800086b0 <acquire+0xb4>
    80008638:	fffff097          	auipc	ra,0xfffff
    8000863c:	8d4080e7          	jalr	-1836(ra) # 80006f0c <mycpu>
    80008640:	07852783          	lw	a5,120(a0)
    80008644:	0004a703          	lw	a4,0(s1)
    80008648:	0017879b          	addiw	a5,a5,1
    8000864c:	06f52c23          	sw	a5,120(a0)
    80008650:	04071063          	bnez	a4,80008690 <acquire+0x94>
    80008654:	00100713          	li	a4,1
    80008658:	00070793          	mv	a5,a4
    8000865c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80008660:	0007879b          	sext.w	a5,a5
    80008664:	fe079ae3          	bnez	a5,80008658 <acquire+0x5c>
    80008668:	0ff0000f          	fence
    8000866c:	fffff097          	auipc	ra,0xfffff
    80008670:	8a0080e7          	jalr	-1888(ra) # 80006f0c <mycpu>
    80008674:	01813083          	ld	ra,24(sp)
    80008678:	01013403          	ld	s0,16(sp)
    8000867c:	00a4b823          	sd	a0,16(s1)
    80008680:	00013903          	ld	s2,0(sp)
    80008684:	00813483          	ld	s1,8(sp)
    80008688:	02010113          	addi	sp,sp,32
    8000868c:	00008067          	ret
    80008690:	0104b903          	ld	s2,16(s1)
    80008694:	fffff097          	auipc	ra,0xfffff
    80008698:	878080e7          	jalr	-1928(ra) # 80006f0c <mycpu>
    8000869c:	faa91ce3          	bne	s2,a0,80008654 <acquire+0x58>
    800086a0:	00001517          	auipc	a0,0x1
    800086a4:	04850513          	addi	a0,a0,72 # 800096e8 <digits+0x20>
    800086a8:	fffff097          	auipc	ra,0xfffff
    800086ac:	224080e7          	jalr	548(ra) # 800078cc <panic>
    800086b0:	00195913          	srli	s2,s2,0x1
    800086b4:	fffff097          	auipc	ra,0xfffff
    800086b8:	858080e7          	jalr	-1960(ra) # 80006f0c <mycpu>
    800086bc:	00197913          	andi	s2,s2,1
    800086c0:	07252e23          	sw	s2,124(a0)
    800086c4:	f75ff06f          	j	80008638 <acquire+0x3c>

00000000800086c8 <release>:
    800086c8:	fe010113          	addi	sp,sp,-32
    800086cc:	00813823          	sd	s0,16(sp)
    800086d0:	00113c23          	sd	ra,24(sp)
    800086d4:	00913423          	sd	s1,8(sp)
    800086d8:	01213023          	sd	s2,0(sp)
    800086dc:	02010413          	addi	s0,sp,32
    800086e0:	00052783          	lw	a5,0(a0)
    800086e4:	00079a63          	bnez	a5,800086f8 <release+0x30>
    800086e8:	00001517          	auipc	a0,0x1
    800086ec:	00850513          	addi	a0,a0,8 # 800096f0 <digits+0x28>
    800086f0:	fffff097          	auipc	ra,0xfffff
    800086f4:	1dc080e7          	jalr	476(ra) # 800078cc <panic>
    800086f8:	01053903          	ld	s2,16(a0)
    800086fc:	00050493          	mv	s1,a0
    80008700:	fffff097          	auipc	ra,0xfffff
    80008704:	80c080e7          	jalr	-2036(ra) # 80006f0c <mycpu>
    80008708:	fea910e3          	bne	s2,a0,800086e8 <release+0x20>
    8000870c:	0004b823          	sd	zero,16(s1)
    80008710:	0ff0000f          	fence
    80008714:	0f50000f          	fence	iorw,ow
    80008718:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000871c:	ffffe097          	auipc	ra,0xffffe
    80008720:	7f0080e7          	jalr	2032(ra) # 80006f0c <mycpu>
    80008724:	100027f3          	csrr	a5,sstatus
    80008728:	0027f793          	andi	a5,a5,2
    8000872c:	04079a63          	bnez	a5,80008780 <release+0xb8>
    80008730:	07852783          	lw	a5,120(a0)
    80008734:	02f05e63          	blez	a5,80008770 <release+0xa8>
    80008738:	fff7871b          	addiw	a4,a5,-1
    8000873c:	06e52c23          	sw	a4,120(a0)
    80008740:	00071c63          	bnez	a4,80008758 <release+0x90>
    80008744:	07c52783          	lw	a5,124(a0)
    80008748:	00078863          	beqz	a5,80008758 <release+0x90>
    8000874c:	100027f3          	csrr	a5,sstatus
    80008750:	0027e793          	ori	a5,a5,2
    80008754:	10079073          	csrw	sstatus,a5
    80008758:	01813083          	ld	ra,24(sp)
    8000875c:	01013403          	ld	s0,16(sp)
    80008760:	00813483          	ld	s1,8(sp)
    80008764:	00013903          	ld	s2,0(sp)
    80008768:	02010113          	addi	sp,sp,32
    8000876c:	00008067          	ret
    80008770:	00001517          	auipc	a0,0x1
    80008774:	fa050513          	addi	a0,a0,-96 # 80009710 <digits+0x48>
    80008778:	fffff097          	auipc	ra,0xfffff
    8000877c:	154080e7          	jalr	340(ra) # 800078cc <panic>
    80008780:	00001517          	auipc	a0,0x1
    80008784:	f7850513          	addi	a0,a0,-136 # 800096f8 <digits+0x30>
    80008788:	fffff097          	auipc	ra,0xfffff
    8000878c:	144080e7          	jalr	324(ra) # 800078cc <panic>

0000000080008790 <holding>:
    80008790:	00052783          	lw	a5,0(a0)
    80008794:	00079663          	bnez	a5,800087a0 <holding+0x10>
    80008798:	00000513          	li	a0,0
    8000879c:	00008067          	ret
    800087a0:	fe010113          	addi	sp,sp,-32
    800087a4:	00813823          	sd	s0,16(sp)
    800087a8:	00913423          	sd	s1,8(sp)
    800087ac:	00113c23          	sd	ra,24(sp)
    800087b0:	02010413          	addi	s0,sp,32
    800087b4:	01053483          	ld	s1,16(a0)
    800087b8:	ffffe097          	auipc	ra,0xffffe
    800087bc:	754080e7          	jalr	1876(ra) # 80006f0c <mycpu>
    800087c0:	01813083          	ld	ra,24(sp)
    800087c4:	01013403          	ld	s0,16(sp)
    800087c8:	40a48533          	sub	a0,s1,a0
    800087cc:	00153513          	seqz	a0,a0
    800087d0:	00813483          	ld	s1,8(sp)
    800087d4:	02010113          	addi	sp,sp,32
    800087d8:	00008067          	ret

00000000800087dc <push_off>:
    800087dc:	fe010113          	addi	sp,sp,-32
    800087e0:	00813823          	sd	s0,16(sp)
    800087e4:	00113c23          	sd	ra,24(sp)
    800087e8:	00913423          	sd	s1,8(sp)
    800087ec:	02010413          	addi	s0,sp,32
    800087f0:	100024f3          	csrr	s1,sstatus
    800087f4:	100027f3          	csrr	a5,sstatus
    800087f8:	ffd7f793          	andi	a5,a5,-3
    800087fc:	10079073          	csrw	sstatus,a5
    80008800:	ffffe097          	auipc	ra,0xffffe
    80008804:	70c080e7          	jalr	1804(ra) # 80006f0c <mycpu>
    80008808:	07852783          	lw	a5,120(a0)
    8000880c:	02078663          	beqz	a5,80008838 <push_off+0x5c>
    80008810:	ffffe097          	auipc	ra,0xffffe
    80008814:	6fc080e7          	jalr	1788(ra) # 80006f0c <mycpu>
    80008818:	07852783          	lw	a5,120(a0)
    8000881c:	01813083          	ld	ra,24(sp)
    80008820:	01013403          	ld	s0,16(sp)
    80008824:	0017879b          	addiw	a5,a5,1
    80008828:	06f52c23          	sw	a5,120(a0)
    8000882c:	00813483          	ld	s1,8(sp)
    80008830:	02010113          	addi	sp,sp,32
    80008834:	00008067          	ret
    80008838:	0014d493          	srli	s1,s1,0x1
    8000883c:	ffffe097          	auipc	ra,0xffffe
    80008840:	6d0080e7          	jalr	1744(ra) # 80006f0c <mycpu>
    80008844:	0014f493          	andi	s1,s1,1
    80008848:	06952e23          	sw	s1,124(a0)
    8000884c:	fc5ff06f          	j	80008810 <push_off+0x34>

0000000080008850 <pop_off>:
    80008850:	ff010113          	addi	sp,sp,-16
    80008854:	00813023          	sd	s0,0(sp)
    80008858:	00113423          	sd	ra,8(sp)
    8000885c:	01010413          	addi	s0,sp,16
    80008860:	ffffe097          	auipc	ra,0xffffe
    80008864:	6ac080e7          	jalr	1708(ra) # 80006f0c <mycpu>
    80008868:	100027f3          	csrr	a5,sstatus
    8000886c:	0027f793          	andi	a5,a5,2
    80008870:	04079663          	bnez	a5,800088bc <pop_off+0x6c>
    80008874:	07852783          	lw	a5,120(a0)
    80008878:	02f05a63          	blez	a5,800088ac <pop_off+0x5c>
    8000887c:	fff7871b          	addiw	a4,a5,-1
    80008880:	06e52c23          	sw	a4,120(a0)
    80008884:	00071c63          	bnez	a4,8000889c <pop_off+0x4c>
    80008888:	07c52783          	lw	a5,124(a0)
    8000888c:	00078863          	beqz	a5,8000889c <pop_off+0x4c>
    80008890:	100027f3          	csrr	a5,sstatus
    80008894:	0027e793          	ori	a5,a5,2
    80008898:	10079073          	csrw	sstatus,a5
    8000889c:	00813083          	ld	ra,8(sp)
    800088a0:	00013403          	ld	s0,0(sp)
    800088a4:	01010113          	addi	sp,sp,16
    800088a8:	00008067          	ret
    800088ac:	00001517          	auipc	a0,0x1
    800088b0:	e6450513          	addi	a0,a0,-412 # 80009710 <digits+0x48>
    800088b4:	fffff097          	auipc	ra,0xfffff
    800088b8:	018080e7          	jalr	24(ra) # 800078cc <panic>
    800088bc:	00001517          	auipc	a0,0x1
    800088c0:	e3c50513          	addi	a0,a0,-452 # 800096f8 <digits+0x30>
    800088c4:	fffff097          	auipc	ra,0xfffff
    800088c8:	008080e7          	jalr	8(ra) # 800078cc <panic>

00000000800088cc <push_on>:
    800088cc:	fe010113          	addi	sp,sp,-32
    800088d0:	00813823          	sd	s0,16(sp)
    800088d4:	00113c23          	sd	ra,24(sp)
    800088d8:	00913423          	sd	s1,8(sp)
    800088dc:	02010413          	addi	s0,sp,32
    800088e0:	100024f3          	csrr	s1,sstatus
    800088e4:	100027f3          	csrr	a5,sstatus
    800088e8:	0027e793          	ori	a5,a5,2
    800088ec:	10079073          	csrw	sstatus,a5
    800088f0:	ffffe097          	auipc	ra,0xffffe
    800088f4:	61c080e7          	jalr	1564(ra) # 80006f0c <mycpu>
    800088f8:	07852783          	lw	a5,120(a0)
    800088fc:	02078663          	beqz	a5,80008928 <push_on+0x5c>
    80008900:	ffffe097          	auipc	ra,0xffffe
    80008904:	60c080e7          	jalr	1548(ra) # 80006f0c <mycpu>
    80008908:	07852783          	lw	a5,120(a0)
    8000890c:	01813083          	ld	ra,24(sp)
    80008910:	01013403          	ld	s0,16(sp)
    80008914:	0017879b          	addiw	a5,a5,1
    80008918:	06f52c23          	sw	a5,120(a0)
    8000891c:	00813483          	ld	s1,8(sp)
    80008920:	02010113          	addi	sp,sp,32
    80008924:	00008067          	ret
    80008928:	0014d493          	srli	s1,s1,0x1
    8000892c:	ffffe097          	auipc	ra,0xffffe
    80008930:	5e0080e7          	jalr	1504(ra) # 80006f0c <mycpu>
    80008934:	0014f493          	andi	s1,s1,1
    80008938:	06952e23          	sw	s1,124(a0)
    8000893c:	fc5ff06f          	j	80008900 <push_on+0x34>

0000000080008940 <pop_on>:
    80008940:	ff010113          	addi	sp,sp,-16
    80008944:	00813023          	sd	s0,0(sp)
    80008948:	00113423          	sd	ra,8(sp)
    8000894c:	01010413          	addi	s0,sp,16
    80008950:	ffffe097          	auipc	ra,0xffffe
    80008954:	5bc080e7          	jalr	1468(ra) # 80006f0c <mycpu>
    80008958:	100027f3          	csrr	a5,sstatus
    8000895c:	0027f793          	andi	a5,a5,2
    80008960:	04078463          	beqz	a5,800089a8 <pop_on+0x68>
    80008964:	07852783          	lw	a5,120(a0)
    80008968:	02f05863          	blez	a5,80008998 <pop_on+0x58>
    8000896c:	fff7879b          	addiw	a5,a5,-1
    80008970:	06f52c23          	sw	a5,120(a0)
    80008974:	07853783          	ld	a5,120(a0)
    80008978:	00079863          	bnez	a5,80008988 <pop_on+0x48>
    8000897c:	100027f3          	csrr	a5,sstatus
    80008980:	ffd7f793          	andi	a5,a5,-3
    80008984:	10079073          	csrw	sstatus,a5
    80008988:	00813083          	ld	ra,8(sp)
    8000898c:	00013403          	ld	s0,0(sp)
    80008990:	01010113          	addi	sp,sp,16
    80008994:	00008067          	ret
    80008998:	00001517          	auipc	a0,0x1
    8000899c:	da050513          	addi	a0,a0,-608 # 80009738 <digits+0x70>
    800089a0:	fffff097          	auipc	ra,0xfffff
    800089a4:	f2c080e7          	jalr	-212(ra) # 800078cc <panic>
    800089a8:	00001517          	auipc	a0,0x1
    800089ac:	d7050513          	addi	a0,a0,-656 # 80009718 <digits+0x50>
    800089b0:	fffff097          	auipc	ra,0xfffff
    800089b4:	f1c080e7          	jalr	-228(ra) # 800078cc <panic>

00000000800089b8 <__memset>:
    800089b8:	ff010113          	addi	sp,sp,-16
    800089bc:	00813423          	sd	s0,8(sp)
    800089c0:	01010413          	addi	s0,sp,16
    800089c4:	1a060e63          	beqz	a2,80008b80 <__memset+0x1c8>
    800089c8:	40a007b3          	neg	a5,a0
    800089cc:	0077f793          	andi	a5,a5,7
    800089d0:	00778693          	addi	a3,a5,7
    800089d4:	00b00813          	li	a6,11
    800089d8:	0ff5f593          	andi	a1,a1,255
    800089dc:	fff6071b          	addiw	a4,a2,-1
    800089e0:	1b06e663          	bltu	a3,a6,80008b8c <__memset+0x1d4>
    800089e4:	1cd76463          	bltu	a4,a3,80008bac <__memset+0x1f4>
    800089e8:	1a078e63          	beqz	a5,80008ba4 <__memset+0x1ec>
    800089ec:	00b50023          	sb	a1,0(a0)
    800089f0:	00100713          	li	a4,1
    800089f4:	1ae78463          	beq	a5,a4,80008b9c <__memset+0x1e4>
    800089f8:	00b500a3          	sb	a1,1(a0)
    800089fc:	00200713          	li	a4,2
    80008a00:	1ae78a63          	beq	a5,a4,80008bb4 <__memset+0x1fc>
    80008a04:	00b50123          	sb	a1,2(a0)
    80008a08:	00300713          	li	a4,3
    80008a0c:	18e78463          	beq	a5,a4,80008b94 <__memset+0x1dc>
    80008a10:	00b501a3          	sb	a1,3(a0)
    80008a14:	00400713          	li	a4,4
    80008a18:	1ae78263          	beq	a5,a4,80008bbc <__memset+0x204>
    80008a1c:	00b50223          	sb	a1,4(a0)
    80008a20:	00500713          	li	a4,5
    80008a24:	1ae78063          	beq	a5,a4,80008bc4 <__memset+0x20c>
    80008a28:	00b502a3          	sb	a1,5(a0)
    80008a2c:	00700713          	li	a4,7
    80008a30:	18e79e63          	bne	a5,a4,80008bcc <__memset+0x214>
    80008a34:	00b50323          	sb	a1,6(a0)
    80008a38:	00700e93          	li	t4,7
    80008a3c:	00859713          	slli	a4,a1,0x8
    80008a40:	00e5e733          	or	a4,a1,a4
    80008a44:	01059e13          	slli	t3,a1,0x10
    80008a48:	01c76e33          	or	t3,a4,t3
    80008a4c:	01859313          	slli	t1,a1,0x18
    80008a50:	006e6333          	or	t1,t3,t1
    80008a54:	02059893          	slli	a7,a1,0x20
    80008a58:	40f60e3b          	subw	t3,a2,a5
    80008a5c:	011368b3          	or	a7,t1,a7
    80008a60:	02859813          	slli	a6,a1,0x28
    80008a64:	0108e833          	or	a6,a7,a6
    80008a68:	03059693          	slli	a3,a1,0x30
    80008a6c:	003e589b          	srliw	a7,t3,0x3
    80008a70:	00d866b3          	or	a3,a6,a3
    80008a74:	03859713          	slli	a4,a1,0x38
    80008a78:	00389813          	slli	a6,a7,0x3
    80008a7c:	00f507b3          	add	a5,a0,a5
    80008a80:	00e6e733          	or	a4,a3,a4
    80008a84:	000e089b          	sext.w	a7,t3
    80008a88:	00f806b3          	add	a3,a6,a5
    80008a8c:	00e7b023          	sd	a4,0(a5)
    80008a90:	00878793          	addi	a5,a5,8
    80008a94:	fed79ce3          	bne	a5,a3,80008a8c <__memset+0xd4>
    80008a98:	ff8e7793          	andi	a5,t3,-8
    80008a9c:	0007871b          	sext.w	a4,a5
    80008aa0:	01d787bb          	addw	a5,a5,t4
    80008aa4:	0ce88e63          	beq	a7,a4,80008b80 <__memset+0x1c8>
    80008aa8:	00f50733          	add	a4,a0,a5
    80008aac:	00b70023          	sb	a1,0(a4)
    80008ab0:	0017871b          	addiw	a4,a5,1
    80008ab4:	0cc77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008ab8:	00e50733          	add	a4,a0,a4
    80008abc:	00b70023          	sb	a1,0(a4)
    80008ac0:	0027871b          	addiw	a4,a5,2
    80008ac4:	0ac77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008ac8:	00e50733          	add	a4,a0,a4
    80008acc:	00b70023          	sb	a1,0(a4)
    80008ad0:	0037871b          	addiw	a4,a5,3
    80008ad4:	0ac77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008ad8:	00e50733          	add	a4,a0,a4
    80008adc:	00b70023          	sb	a1,0(a4)
    80008ae0:	0047871b          	addiw	a4,a5,4
    80008ae4:	08c77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008ae8:	00e50733          	add	a4,a0,a4
    80008aec:	00b70023          	sb	a1,0(a4)
    80008af0:	0057871b          	addiw	a4,a5,5
    80008af4:	08c77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008af8:	00e50733          	add	a4,a0,a4
    80008afc:	00b70023          	sb	a1,0(a4)
    80008b00:	0067871b          	addiw	a4,a5,6
    80008b04:	06c77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b08:	00e50733          	add	a4,a0,a4
    80008b0c:	00b70023          	sb	a1,0(a4)
    80008b10:	0077871b          	addiw	a4,a5,7
    80008b14:	06c77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b18:	00e50733          	add	a4,a0,a4
    80008b1c:	00b70023          	sb	a1,0(a4)
    80008b20:	0087871b          	addiw	a4,a5,8
    80008b24:	04c77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b28:	00e50733          	add	a4,a0,a4
    80008b2c:	00b70023          	sb	a1,0(a4)
    80008b30:	0097871b          	addiw	a4,a5,9
    80008b34:	04c77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b38:	00e50733          	add	a4,a0,a4
    80008b3c:	00b70023          	sb	a1,0(a4)
    80008b40:	00a7871b          	addiw	a4,a5,10
    80008b44:	02c77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b48:	00e50733          	add	a4,a0,a4
    80008b4c:	00b70023          	sb	a1,0(a4)
    80008b50:	00b7871b          	addiw	a4,a5,11
    80008b54:	02c77663          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b58:	00e50733          	add	a4,a0,a4
    80008b5c:	00b70023          	sb	a1,0(a4)
    80008b60:	00c7871b          	addiw	a4,a5,12
    80008b64:	00c77e63          	bgeu	a4,a2,80008b80 <__memset+0x1c8>
    80008b68:	00e50733          	add	a4,a0,a4
    80008b6c:	00b70023          	sb	a1,0(a4)
    80008b70:	00d7879b          	addiw	a5,a5,13
    80008b74:	00c7f663          	bgeu	a5,a2,80008b80 <__memset+0x1c8>
    80008b78:	00f507b3          	add	a5,a0,a5
    80008b7c:	00b78023          	sb	a1,0(a5)
    80008b80:	00813403          	ld	s0,8(sp)
    80008b84:	01010113          	addi	sp,sp,16
    80008b88:	00008067          	ret
    80008b8c:	00b00693          	li	a3,11
    80008b90:	e55ff06f          	j	800089e4 <__memset+0x2c>
    80008b94:	00300e93          	li	t4,3
    80008b98:	ea5ff06f          	j	80008a3c <__memset+0x84>
    80008b9c:	00100e93          	li	t4,1
    80008ba0:	e9dff06f          	j	80008a3c <__memset+0x84>
    80008ba4:	00000e93          	li	t4,0
    80008ba8:	e95ff06f          	j	80008a3c <__memset+0x84>
    80008bac:	00000793          	li	a5,0
    80008bb0:	ef9ff06f          	j	80008aa8 <__memset+0xf0>
    80008bb4:	00200e93          	li	t4,2
    80008bb8:	e85ff06f          	j	80008a3c <__memset+0x84>
    80008bbc:	00400e93          	li	t4,4
    80008bc0:	e7dff06f          	j	80008a3c <__memset+0x84>
    80008bc4:	00500e93          	li	t4,5
    80008bc8:	e75ff06f          	j	80008a3c <__memset+0x84>
    80008bcc:	00600e93          	li	t4,6
    80008bd0:	e6dff06f          	j	80008a3c <__memset+0x84>

0000000080008bd4 <__memmove>:
    80008bd4:	ff010113          	addi	sp,sp,-16
    80008bd8:	00813423          	sd	s0,8(sp)
    80008bdc:	01010413          	addi	s0,sp,16
    80008be0:	0e060863          	beqz	a2,80008cd0 <__memmove+0xfc>
    80008be4:	fff6069b          	addiw	a3,a2,-1
    80008be8:	0006881b          	sext.w	a6,a3
    80008bec:	0ea5e863          	bltu	a1,a0,80008cdc <__memmove+0x108>
    80008bf0:	00758713          	addi	a4,a1,7
    80008bf4:	00a5e7b3          	or	a5,a1,a0
    80008bf8:	40a70733          	sub	a4,a4,a0
    80008bfc:	0077f793          	andi	a5,a5,7
    80008c00:	00f73713          	sltiu	a4,a4,15
    80008c04:	00174713          	xori	a4,a4,1
    80008c08:	0017b793          	seqz	a5,a5
    80008c0c:	00e7f7b3          	and	a5,a5,a4
    80008c10:	10078863          	beqz	a5,80008d20 <__memmove+0x14c>
    80008c14:	00900793          	li	a5,9
    80008c18:	1107f463          	bgeu	a5,a6,80008d20 <__memmove+0x14c>
    80008c1c:	0036581b          	srliw	a6,a2,0x3
    80008c20:	fff8081b          	addiw	a6,a6,-1
    80008c24:	02081813          	slli	a6,a6,0x20
    80008c28:	01d85893          	srli	a7,a6,0x1d
    80008c2c:	00858813          	addi	a6,a1,8
    80008c30:	00058793          	mv	a5,a1
    80008c34:	00050713          	mv	a4,a0
    80008c38:	01088833          	add	a6,a7,a6
    80008c3c:	0007b883          	ld	a7,0(a5)
    80008c40:	00878793          	addi	a5,a5,8
    80008c44:	00870713          	addi	a4,a4,8
    80008c48:	ff173c23          	sd	a7,-8(a4)
    80008c4c:	ff0798e3          	bne	a5,a6,80008c3c <__memmove+0x68>
    80008c50:	ff867713          	andi	a4,a2,-8
    80008c54:	02071793          	slli	a5,a4,0x20
    80008c58:	0207d793          	srli	a5,a5,0x20
    80008c5c:	00f585b3          	add	a1,a1,a5
    80008c60:	40e686bb          	subw	a3,a3,a4
    80008c64:	00f507b3          	add	a5,a0,a5
    80008c68:	06e60463          	beq	a2,a4,80008cd0 <__memmove+0xfc>
    80008c6c:	0005c703          	lbu	a4,0(a1)
    80008c70:	00e78023          	sb	a4,0(a5)
    80008c74:	04068e63          	beqz	a3,80008cd0 <__memmove+0xfc>
    80008c78:	0015c603          	lbu	a2,1(a1)
    80008c7c:	00100713          	li	a4,1
    80008c80:	00c780a3          	sb	a2,1(a5)
    80008c84:	04e68663          	beq	a3,a4,80008cd0 <__memmove+0xfc>
    80008c88:	0025c603          	lbu	a2,2(a1)
    80008c8c:	00200713          	li	a4,2
    80008c90:	00c78123          	sb	a2,2(a5)
    80008c94:	02e68e63          	beq	a3,a4,80008cd0 <__memmove+0xfc>
    80008c98:	0035c603          	lbu	a2,3(a1)
    80008c9c:	00300713          	li	a4,3
    80008ca0:	00c781a3          	sb	a2,3(a5)
    80008ca4:	02e68663          	beq	a3,a4,80008cd0 <__memmove+0xfc>
    80008ca8:	0045c603          	lbu	a2,4(a1)
    80008cac:	00400713          	li	a4,4
    80008cb0:	00c78223          	sb	a2,4(a5)
    80008cb4:	00e68e63          	beq	a3,a4,80008cd0 <__memmove+0xfc>
    80008cb8:	0055c603          	lbu	a2,5(a1)
    80008cbc:	00500713          	li	a4,5
    80008cc0:	00c782a3          	sb	a2,5(a5)
    80008cc4:	00e68663          	beq	a3,a4,80008cd0 <__memmove+0xfc>
    80008cc8:	0065c703          	lbu	a4,6(a1)
    80008ccc:	00e78323          	sb	a4,6(a5)
    80008cd0:	00813403          	ld	s0,8(sp)
    80008cd4:	01010113          	addi	sp,sp,16
    80008cd8:	00008067          	ret
    80008cdc:	02061713          	slli	a4,a2,0x20
    80008ce0:	02075713          	srli	a4,a4,0x20
    80008ce4:	00e587b3          	add	a5,a1,a4
    80008ce8:	f0f574e3          	bgeu	a0,a5,80008bf0 <__memmove+0x1c>
    80008cec:	02069613          	slli	a2,a3,0x20
    80008cf0:	02065613          	srli	a2,a2,0x20
    80008cf4:	fff64613          	not	a2,a2
    80008cf8:	00e50733          	add	a4,a0,a4
    80008cfc:	00c78633          	add	a2,a5,a2
    80008d00:	fff7c683          	lbu	a3,-1(a5)
    80008d04:	fff78793          	addi	a5,a5,-1
    80008d08:	fff70713          	addi	a4,a4,-1
    80008d0c:	00d70023          	sb	a3,0(a4)
    80008d10:	fec798e3          	bne	a5,a2,80008d00 <__memmove+0x12c>
    80008d14:	00813403          	ld	s0,8(sp)
    80008d18:	01010113          	addi	sp,sp,16
    80008d1c:	00008067          	ret
    80008d20:	02069713          	slli	a4,a3,0x20
    80008d24:	02075713          	srli	a4,a4,0x20
    80008d28:	00170713          	addi	a4,a4,1
    80008d2c:	00e50733          	add	a4,a0,a4
    80008d30:	00050793          	mv	a5,a0
    80008d34:	0005c683          	lbu	a3,0(a1)
    80008d38:	00178793          	addi	a5,a5,1
    80008d3c:	00158593          	addi	a1,a1,1
    80008d40:	fed78fa3          	sb	a3,-1(a5)
    80008d44:	fee798e3          	bne	a5,a4,80008d34 <__memmove+0x160>
    80008d48:	f89ff06f          	j	80008cd0 <__memmove+0xfc>
	...
