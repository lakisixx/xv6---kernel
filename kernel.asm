
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	a2013103          	ld	sp,-1504(sp) # 8000ba20 <_GLOBAL_OFFSET_TABLE_+0x48>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	5a1060ef          	jal	ra,80006dbc <start>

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
    8000118c:	51c010ef          	jal	ra,800026a8 <handleSupervisorTrap>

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

00000000800016d0 <_ZN7_threadC1EPFvPvES0_Pm>:
uint64 _thread::timeSliceCounter = 0;

extern _thread* idle_thread;
extern void idle_thread_wrapper(void*);

_thread::_thread(_thread::Task task, void* argument, uint64* allocated_stack) {
    800016d0:	00052423          	sw	zero,8(a0) # 8008 <_entry-0x7fff7ff8>
    800016d4:	00053823          	sd	zero,16(a0)
    800016d8:	00053c23          	sd	zero,24(a0)
    800016dc:	02053023          	sd	zero,32(a0)
    800016e0:	02053423          	sd	zero,40(a0)
    800016e4:	02053823          	sd	zero,48(a0)
    800016e8:	02053c23          	sd	zero,56(a0)
    800016ec:	04050423          	sb	zero,72(a0)
    if (task == nullptr) return;
    800016f0:	06058c63          	beqz	a1,80001768 <_ZN7_threadC1EPFvPvES0_Pm+0x98>
_thread::_thread(_thread::Task task, void* argument, uint64* allocated_stack) {
    800016f4:	fe010113          	addi	sp,sp,-32
    800016f8:	00113c23          	sd	ra,24(sp)
    800016fc:	00813823          	sd	s0,16(sp)
    80001700:	00913423          	sd	s1,8(sp)
    80001704:	02010413          	addi	s0,sp,32
    80001708:	00050493          	mv	s1,a0

    this->timeSlice = DEFAULT_TIME_SLICE;
    8000170c:	00200793          	li	a5,2
    80001710:	00f53023          	sd	a5,0(a0)
    this->task = task;
    80001714:	02b53823          	sd	a1,48(a0)
    this->argument = argument;
    80001718:	04c53023          	sd	a2,64(a0)
    this->allocated_stack = allocated_stack;
    8000171c:	02d53c23          	sd	a3,56(a0)
    this->saved_context.sp = (uint64) (&allocated_stack[DEFAULT_STACK_SIZE]);
    80001720:	000087b7          	lui	a5,0x8
    80001724:	00f686b3          	add	a3,a3,a5
    80001728:	00d53c23          	sd	a3,24(a0)
    this->saved_context.ra = (uint64) _thread::thread_wrapper;
    8000172c:	00000797          	auipc	a5,0x0
    80001730:	23478793          	addi	a5,a5,564 # 80001960 <_ZN7_thread14thread_wrapperEv>
    80001734:	00f53823          	sd	a5,16(a0)
    this->state = ThreadState::READY;
    80001738:	00100793          	li	a5,1
    8000173c:	00f52423          	sw	a5,8(a0)
    Scheduler::getInstance().put(this);
    80001740:	00001097          	auipc	ra,0x1
    80001744:	7dc080e7          	jalr	2012(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    80001748:	00048513          	mv	a0,s1
    8000174c:	00002097          	auipc	ra,0x2
    80001750:	86c080e7          	jalr	-1940(ra) # 80002fb8 <_ZN9Scheduler3putEP7_thread>
}
    80001754:	01813083          	ld	ra,24(sp)
    80001758:	01013403          	ld	s0,16(sp)
    8000175c:	00813483          	ld	s1,8(sp)
    80001760:	02010113          	addi	sp,sp,32
    80001764:	00008067          	ret
    80001768:	00008067          	ret

000000008000176c <_ZN7_thread8dispatchEv>:

void _thread::dispatch(){
    8000176c:	fe010113          	addi	sp,sp,-32
    80001770:	00113c23          	sd	ra,24(sp)
    80001774:	00813823          	sd	s0,16(sp)
    80001778:	00913423          	sd	s1,8(sp)
    8000177c:	02010413          	addi	s0,sp,32
    Riscv::pushRegisters();
    80001780:	00000097          	auipc	ra,0x0
    80001784:	880080e7          	jalr	-1920(ra) # 80001000 <_ZN5Riscv13pushRegistersEv>
    _thread* old_running = _thread::running;
    80001788:	0000a497          	auipc	s1,0xa
    8000178c:	2f84b483          	ld	s1,760(s1) # 8000ba80 <_ZN7_thread7runningE>
    {
        is_user_mode_enabled = true;
    }
    bool is_finished() const
    {
        return this->state == ThreadState::FINISHED;
    80001790:	0084a783          	lw	a5,8(s1)
    if (!old_running->is_finished() && !old_running->is_suspended() && !old_running->is_blocked()){
    80001794:	00500713          	li	a4,5
    80001798:	00e78a63          	beq	a5,a4,800017ac <_ZN7_thread8dispatchEv+0x40>
    8000179c:	00300713          	li	a4,3
    800017a0:	00e78663          	beq	a5,a4,800017ac <_ZN7_thread8dispatchEv+0x40>
    800017a4:	00400713          	li	a4,4
    800017a8:	06e79063          	bne	a5,a4,80001808 <_ZN7_thread8dispatchEv+0x9c>
        Scheduler::getInstance().put(old_running);
        old_running->resume();
    }
    _thread::running = Scheduler::getInstance().get();
    800017ac:	00001097          	auipc	ra,0x1
    800017b0:	770080e7          	jalr	1904(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    800017b4:	00001097          	auipc	ra,0x1
    800017b8:	7c0080e7          	jalr	1984(ra) # 80002f74 <_ZN9Scheduler3getEv>
    800017bc:	0000a797          	auipc	a5,0xa
    800017c0:	2ca7b223          	sd	a0,708(a5) # 8000ba80 <_ZN7_thread7runningE>

    _thread::running->state = ThreadState::RUNNING;
    800017c4:	00200793          	li	a5,2
    800017c8:	00f52423          	sw	a5,8(a0)
    Riscv::w_sstatus(_thread::running->saved_context.sstatus);
    800017cc:	02053783          	ld	a5,32(a0)
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    800017d0:	10079073          	csrw	sstatus,a5
    Riscv::w_sepc(_thread::running->saved_context.sepc);
    800017d4:	02853783          	ld	a5,40(a0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    800017d8:	14179073          	csrw	sepc,a5
    context_switch(&old_running->saved_context, &_thread::running->saved_context);
    800017dc:	01050593          	addi	a1,a0,16
    800017e0:	01048513          	addi	a0,s1,16
    800017e4:	00000097          	auipc	ra,0x0
    800017e8:	acc080e7          	jalr	-1332(ra) # 800012b0 <_ZN7_thread14context_switchEPNS_12SavedContextES1_>
    Riscv::popRegisters();
    800017ec:	00000097          	auipc	ra,0x0
    800017f0:	890080e7          	jalr	-1904(ra) # 8000107c <_ZN5Riscv12popRegistersEv>
}
    800017f4:	01813083          	ld	ra,24(sp)
    800017f8:	01013403          	ld	s0,16(sp)
    800017fc:	00813483          	ld	s1,8(sp)
    80001800:	02010113          	addi	sp,sp,32
    80001804:	00008067          	ret
        Scheduler::getInstance().put(old_running);
    80001808:	00001097          	auipc	ra,0x1
    8000180c:	714080e7          	jalr	1812(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    80001810:	00048513          	mv	a0,s1
    80001814:	00001097          	auipc	ra,0x1
    80001818:	7a4080e7          	jalr	1956(ra) # 80002fb8 <_ZN9Scheduler3putEP7_thread>
    {
        return this->state == ThreadState::SUSPENDED;
    }
    void resume()
    {
        this->state = ThreadState::READY;
    8000181c:	00100793          	li	a5,1
    80001820:	00f4a423          	sw	a5,8(s1)
    }
    80001824:	f89ff06f          	j	800017ac <_ZN7_thread8dispatchEv+0x40>

0000000080001828 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm>:

int _thread::create_thread(_thread** handle, _thread::Task task, void* argument, uint64* allocatedStack){
    80001828:	fc010113          	addi	sp,sp,-64
    8000182c:	02113c23          	sd	ra,56(sp)
    80001830:	02813823          	sd	s0,48(sp)
    80001834:	02913423          	sd	s1,40(sp)
    80001838:	03213023          	sd	s2,32(sp)
    8000183c:	01313c23          	sd	s3,24(sp)
    80001840:	01413823          	sd	s4,16(sp)
    80001844:	01513423          	sd	s5,8(sp)
    80001848:	04010413          	addi	s0,sp,64
    8000184c:	00050913          	mv	s2,a0
    80001850:	00058993          	mv	s3,a1
    80001854:	00060a13          	mv	s4,a2
    80001858:	00068a93          	mv	s5,a3
        return MemoryAllocator::getInstance().mem_alloc(n);
    8000185c:	00002097          	auipc	ra,0x2
    80001860:	bc0080e7          	jalr	-1088(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80001864:	05000593          	li	a1,80
    80001868:	00002097          	auipc	ra,0x2
    8000186c:	c10080e7          	jalr	-1008(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
    80001870:	00050493          	mv	s1,a0
    _thread* created_thread = new _thread(task, argument, allocatedStack);
    80001874:	000a8693          	mv	a3,s5
    80001878:	000a0613          	mv	a2,s4
    8000187c:	00098593          	mv	a1,s3
    80001880:	00000097          	auipc	ra,0x0
    80001884:	e50080e7          	jalr	-432(ra) # 800016d0 <_ZN7_threadC1EPFvPvES0_Pm>
    if (handle != nullptr) *handle = created_thread;
    80001888:	00090463          	beqz	s2,80001890 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x68>
    8000188c:	00993023          	sd	s1,0(s2)
    if (created_thread == nullptr) return -1;
    80001890:	02048663          	beqz	s1,800018bc <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x94>
    return 0;
    80001894:	00000513          	li	a0,0
}
    80001898:	03813083          	ld	ra,56(sp)
    8000189c:	03013403          	ld	s0,48(sp)
    800018a0:	02813483          	ld	s1,40(sp)
    800018a4:	02013903          	ld	s2,32(sp)
    800018a8:	01813983          	ld	s3,24(sp)
    800018ac:	01013a03          	ld	s4,16(sp)
    800018b0:	00813a83          	ld	s5,8(sp)
    800018b4:	04010113          	addi	sp,sp,64
    800018b8:	00008067          	ret
    if (created_thread == nullptr) return -1;
    800018bc:	fff00513          	li	a0,-1
    800018c0:	fd9ff06f          	j	80001898 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm+0x70>
    800018c4:	00050913          	mv	s2,a0
        MemoryAllocator::getInstance().mem_free(p);
    800018c8:	00002097          	auipc	ra,0x2
    800018cc:	b54080e7          	jalr	-1196(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    800018d0:	00048593          	mv	a1,s1
    800018d4:	00002097          	auipc	ra,0x2
    800018d8:	c5c080e7          	jalr	-932(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
    800018dc:	00090513          	mv	a0,s2
    800018e0:	0000b097          	auipc	ra,0xb
    800018e4:	388080e7          	jalr	904(ra) # 8000cc68 <_Unwind_Resume>

00000000800018e8 <_ZN7_thread11exit_threadEv>:
    _thread::running->task(_thread::running->argument);
    thread_exit();
}

int _thread::exit_thread(){
    if (!_thread::running->is_running()) return -1;
    800018e8:	0000a797          	auipc	a5,0xa
    800018ec:	1987b783          	ld	a5,408(a5) # 8000ba80 <_ZN7_thread7runningE>
        return this->state == ThreadState::RUNNING;
    800018f0:	0087a683          	lw	a3,8(a5)
    800018f4:	00200713          	li	a4,2
    800018f8:	02e69c63          	bne	a3,a4,80001930 <_ZN7_thread11exit_threadEv+0x48>
int _thread::exit_thread(){
    800018fc:	ff010113          	addi	sp,sp,-16
    80001900:	00113423          	sd	ra,8(sp)
    80001904:	00813023          	sd	s0,0(sp)
    80001908:	01010413          	addi	s0,sp,16
        this->state = ThreadState::FINISHED;
    8000190c:	00500713          	li	a4,5
    80001910:	00e7a423          	sw	a4,8(a5)
    _thread::running->finish();
    _thread::dispatch();
    80001914:	00000097          	auipc	ra,0x0
    80001918:	e58080e7          	jalr	-424(ra) # 8000176c <_ZN7_thread8dispatchEv>
    return 0;
    8000191c:	00000513          	li	a0,0
}
    80001920:	00813083          	ld	ra,8(sp)
    80001924:	00013403          	ld	s0,0(sp)
    80001928:	01010113          	addi	sp,sp,16
    8000192c:	00008067          	ret
    if (!_thread::running->is_running()) return -1;
    80001930:	fff00513          	li	a0,-1
}
    80001934:	00008067          	ret

0000000080001938 <_ZN7_thread19switch_to_user_modeEv>:

bool _thread::switch_to_user_mode(){
    80001938:	ff010113          	addi	sp,sp,-16
    8000193c:	00813423          	sd	s0,8(sp)
    80001940:	01010413          	addi	s0,sp,16
}
inline void Riscv::w_a0(uint64 val) {
    __asm__ volatile ("mv a0, %[src]": : [src]"r"(val));
    80001944:	10000793          	li	a5,256
    80001948:	00078513          	mv	a0,a5
    __asm__ volatile ("ecall");
    8000194c:	00000073          	ecall
    Riscv::w_a0(SyscallID::SW_USR);
    Riscv::ecall();
    return true;
    80001950:	00100513          	li	a0,1
    80001954:	00813403          	ld	s0,8(sp)
    80001958:	01010113          	addi	sp,sp,16
    8000195c:	00008067          	ret

0000000080001960 <_ZN7_thread14thread_wrapperEv>:
void _thread::thread_wrapper() {
    80001960:	ff010113          	addi	sp,sp,-16
    80001964:	00113423          	sd	ra,8(sp)
    80001968:	00813023          	sd	s0,0(sp)
    8000196c:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80001970:	00001097          	auipc	ra,0x1
    80001974:	bbc080e7          	jalr	-1092(ra) # 8000252c <_ZN5Riscv10popSppSpieEv>
    if (is_user_mode_enabled){
    80001978:	0000a797          	auipc	a5,0xa
    8000197c:	1107c783          	lbu	a5,272(a5) # 8000ba88 <_ZN7_thread20is_user_mode_enabledE>
    80001980:	02079863          	bnez	a5,800019b0 <_ZN7_thread14thread_wrapperEv+0x50>
    _thread::running->task(_thread::running->argument);
    80001984:	0000a797          	auipc	a5,0xa
    80001988:	0fc7b783          	ld	a5,252(a5) # 8000ba80 <_ZN7_thread7runningE>
    8000198c:	0307b703          	ld	a4,48(a5)
    80001990:	0407b503          	ld	a0,64(a5)
    80001994:	000700e7          	jalr	a4
    thread_exit();
    80001998:	00000097          	auipc	ra,0x0
    8000199c:	a7c080e7          	jalr	-1412(ra) # 80001414 <thread_exit>
}
    800019a0:	00813083          	ld	ra,8(sp)
    800019a4:	00013403          	ld	s0,0(sp)
    800019a8:	01010113          	addi	sp,sp,16
    800019ac:	00008067          	ret
        _thread::switch_to_user_mode();
    800019b0:	00000097          	auipc	ra,0x0
    800019b4:	f88080e7          	jalr	-120(ra) # 80001938 <_ZN7_thread19switch_to_user_modeEv>
    800019b8:	fcdff06f          	j	80001984 <_ZN7_thread14thread_wrapperEv+0x24>

00000000800019bc <_ZL9fibonaccim>:
        //thread_dispatch();
    }
}

static uint64 fibonacci(uint64 n)
{
    800019bc:	fe010113          	addi	sp,sp,-32
    800019c0:	00113c23          	sd	ra,24(sp)
    800019c4:	00813823          	sd	s0,16(sp)
    800019c8:	00913423          	sd	s1,8(sp)
    800019cc:	01213023          	sd	s2,0(sp)
    800019d0:	02010413          	addi	s0,sp,32
    800019d4:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800019d8:	00100793          	li	a5,1
    800019dc:	02a7f863          	bgeu	a5,a0,80001a0c <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { _thread::dispatch(); }
    800019e0:	00a00793          	li	a5,10
    800019e4:	02f577b3          	remu	a5,a0,a5
    800019e8:	02078e63          	beqz	a5,80001a24 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800019ec:	fff48513          	addi	a0,s1,-1
    800019f0:	00000097          	auipc	ra,0x0
    800019f4:	fcc080e7          	jalr	-52(ra) # 800019bc <_ZL9fibonaccim>
    800019f8:	00050913          	mv	s2,a0
    800019fc:	ffe48513          	addi	a0,s1,-2
    80001a00:	00000097          	auipc	ra,0x0
    80001a04:	fbc080e7          	jalr	-68(ra) # 800019bc <_ZL9fibonaccim>
    80001a08:	00a90533          	add	a0,s2,a0
}
    80001a0c:	01813083          	ld	ra,24(sp)
    80001a10:	01013403          	ld	s0,16(sp)
    80001a14:	00813483          	ld	s1,8(sp)
    80001a18:	00013903          	ld	s2,0(sp)
    80001a1c:	02010113          	addi	sp,sp,32
    80001a20:	00008067          	ret
    if (n % 10 == 0) { _thread::dispatch(); }
    80001a24:	00000097          	auipc	ra,0x0
    80001a28:	d48080e7          	jalr	-696(ra) # 8000176c <_ZN7_thread8dispatchEv>
    80001a2c:	fc1ff06f          	j	800019ec <_ZL9fibonaccim+0x30>

0000000080001a30 <_Z11workerBodyAv>:
{
    80001a30:	fe010113          	addi	sp,sp,-32
    80001a34:	00113c23          	sd	ra,24(sp)
    80001a38:	00813823          	sd	s0,16(sp)
    80001a3c:	00913423          	sd	s1,8(sp)
    80001a40:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++)
    80001a44:	00000493          	li	s1,0
    80001a48:	0300006f          	j	80001a78 <_Z11workerBodyAv+0x48>
        for (uint64 j = 0; j < 10000; j++)
    80001a4c:	00168693          	addi	a3,a3,1
    80001a50:	000027b7          	lui	a5,0x2
    80001a54:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80001a58:	00d7ee63          	bltu	a5,a3,80001a74 <_Z11workerBodyAv+0x44>
            for (uint64 k = 0; k < 30000; k++)
    80001a5c:	00000713          	li	a4,0
    80001a60:	000077b7          	lui	a5,0x7
    80001a64:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80001a68:	fee7e2e3          	bltu	a5,a4,80001a4c <_Z11workerBodyAv+0x1c>
    80001a6c:	00170713          	addi	a4,a4,1
    80001a70:	ff1ff06f          	j	80001a60 <_Z11workerBodyAv+0x30>
    for (uint64 i = 0; i < 10; i++)
    80001a74:	00148493          	addi	s1,s1,1
    80001a78:	00900793          	li	a5,9
    80001a7c:	0297ec63          	bltu	a5,s1,80001ab4 <_Z11workerBodyAv+0x84>
        printString1("A: i=");
    80001a80:	00007517          	auipc	a0,0x7
    80001a84:	5a050513          	addi	a0,a0,1440 # 80009020 <CONSOLE_STATUS+0x10>
    80001a88:	00002097          	auipc	ra,0x2
    80001a8c:	b40080e7          	jalr	-1216(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001a90:	00048513          	mv	a0,s1
    80001a94:	00002097          	auipc	ra,0x2
    80001a98:	ba4080e7          	jalr	-1116(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001a9c:	00008517          	auipc	a0,0x8
    80001aa0:	9ac50513          	addi	a0,a0,-1620 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001aa4:	00002097          	auipc	ra,0x2
    80001aa8:	b24080e7          	jalr	-1244(ra) # 800035c8 <_Z12printString1PKc>
        for (uint64 j = 0; j < 10000; j++)
    80001aac:	00000693          	li	a3,0
    80001ab0:	fa1ff06f          	j	80001a50 <_Z11workerBodyAv+0x20>
}
    80001ab4:	01813083          	ld	ra,24(sp)
    80001ab8:	01013403          	ld	s0,16(sp)
    80001abc:	00813483          	ld	s1,8(sp)
    80001ac0:	02010113          	addi	sp,sp,32
    80001ac4:	00008067          	ret

0000000080001ac8 <_Z11workerBodyBv>:
{
    80001ac8:	fe010113          	addi	sp,sp,-32
    80001acc:	00113c23          	sd	ra,24(sp)
    80001ad0:	00813823          	sd	s0,16(sp)
    80001ad4:	00913423          	sd	s1,8(sp)
    80001ad8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++)
    80001adc:	00000493          	li	s1,0
    80001ae0:	0300006f          	j	80001b10 <_Z11workerBodyBv+0x48>
        for (uint64 j = 0; j < 10000; j++)
    80001ae4:	00168693          	addi	a3,a3,1
    80001ae8:	000027b7          	lui	a5,0x2
    80001aec:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80001af0:	00d7ee63          	bltu	a5,a3,80001b0c <_Z11workerBodyBv+0x44>
            for (uint64 k = 0; k < 30000; k++)
    80001af4:	00000713          	li	a4,0
    80001af8:	000077b7          	lui	a5,0x7
    80001afc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80001b00:	fee7e2e3          	bltu	a5,a4,80001ae4 <_Z11workerBodyBv+0x1c>
    80001b04:	00170713          	addi	a4,a4,1
    80001b08:	ff1ff06f          	j	80001af8 <_Z11workerBodyBv+0x30>
    for (uint64 i = 0; i < 16; i++)
    80001b0c:	00148493          	addi	s1,s1,1
    80001b10:	00f00793          	li	a5,15
    80001b14:	0297ec63          	bltu	a5,s1,80001b4c <_Z11workerBodyBv+0x84>
        printString1("B: i=");
    80001b18:	00007517          	auipc	a0,0x7
    80001b1c:	51050513          	addi	a0,a0,1296 # 80009028 <CONSOLE_STATUS+0x18>
    80001b20:	00002097          	auipc	ra,0x2
    80001b24:	aa8080e7          	jalr	-1368(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001b28:	00048513          	mv	a0,s1
    80001b2c:	00002097          	auipc	ra,0x2
    80001b30:	b0c080e7          	jalr	-1268(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001b34:	00008517          	auipc	a0,0x8
    80001b38:	91450513          	addi	a0,a0,-1772 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001b3c:	00002097          	auipc	ra,0x2
    80001b40:	a8c080e7          	jalr	-1396(ra) # 800035c8 <_Z12printString1PKc>
        for (uint64 j = 0; j < 10000; j++)
    80001b44:	00000693          	li	a3,0
    80001b48:	fa1ff06f          	j	80001ae8 <_Z11workerBodyBv+0x20>
}
    80001b4c:	01813083          	ld	ra,24(sp)
    80001b50:	01013403          	ld	s0,16(sp)
    80001b54:	00813483          	ld	s1,8(sp)
    80001b58:	02010113          	addi	sp,sp,32
    80001b5c:	00008067          	ret

0000000080001b60 <_Z11workerBodyCv>:

void workerBodyC()
{
    80001b60:	fe010113          	addi	sp,sp,-32
    80001b64:	00113c23          	sd	ra,24(sp)
    80001b68:	00813823          	sd	s0,16(sp)
    80001b6c:	00913423          	sd	s1,8(sp)
    80001b70:	01213023          	sd	s2,0(sp)
    80001b74:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80001b78:	00000493          	li	s1,0
    80001b7c:	0380006f          	j	80001bb4 <_Z11workerBodyCv+0x54>
    for (; i < 3; i++)
    {
        printString1("C: i=");
    80001b80:	00007517          	auipc	a0,0x7
    80001b84:	4b050513          	addi	a0,a0,1200 # 80009030 <CONSOLE_STATUS+0x20>
    80001b88:	00002097          	auipc	ra,0x2
    80001b8c:	a40080e7          	jalr	-1472(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001b90:	00048513          	mv	a0,s1
    80001b94:	00002097          	auipc	ra,0x2
    80001b98:	aa4080e7          	jalr	-1372(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001b9c:	00008517          	auipc	a0,0x8
    80001ba0:	8ac50513          	addi	a0,a0,-1876 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001ba4:	00002097          	auipc	ra,0x2
    80001ba8:	a24080e7          	jalr	-1500(ra) # 800035c8 <_Z12printString1PKc>
    for (; i < 3; i++)
    80001bac:	0014849b          	addiw	s1,s1,1
    80001bb0:	0ff4f493          	andi	s1,s1,255
    80001bb4:	00200793          	li	a5,2
    80001bb8:	fc97f4e3          	bgeu	a5,s1,80001b80 <_Z11workerBodyCv+0x20>
    }

    printString1("C: yield\n");
    80001bbc:	00007517          	auipc	a0,0x7
    80001bc0:	47c50513          	addi	a0,a0,1148 # 80009038 <CONSOLE_STATUS+0x28>
    80001bc4:	00002097          	auipc	ra,0x2
    80001bc8:	a04080e7          	jalr	-1532(ra) # 800035c8 <_Z12printString1PKc>
    __asm__ ("li t1, 7");
    80001bcc:	00700313          	li	t1,7
    _thread::dispatch();
    80001bd0:	00000097          	auipc	ra,0x0
    80001bd4:	b9c080e7          	jalr	-1124(ra) # 8000176c <_ZN7_thread8dispatchEv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80001bd8:	00030913          	mv	s2,t1

    printString1("C: t1=");
    80001bdc:	00007517          	auipc	a0,0x7
    80001be0:	46c50513          	addi	a0,a0,1132 # 80009048 <CONSOLE_STATUS+0x38>
    80001be4:	00002097          	auipc	ra,0x2
    80001be8:	9e4080e7          	jalr	-1564(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(t1);
    80001bec:	00090513          	mv	a0,s2
    80001bf0:	00002097          	auipc	ra,0x2
    80001bf4:	a48080e7          	jalr	-1464(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80001bf8:	00008517          	auipc	a0,0x8
    80001bfc:	85050513          	addi	a0,a0,-1968 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001c00:	00002097          	auipc	ra,0x2
    80001c04:	9c8080e7          	jalr	-1592(ra) # 800035c8 <_Z12printString1PKc>

    uint64 result = fibonacci(12);
    80001c08:	00c00513          	li	a0,12
    80001c0c:	00000097          	auipc	ra,0x0
    80001c10:	db0080e7          	jalr	-592(ra) # 800019bc <_ZL9fibonaccim>
    80001c14:	00050913          	mv	s2,a0
    printString1("C: fibonaci=");
    80001c18:	00007517          	auipc	a0,0x7
    80001c1c:	43850513          	addi	a0,a0,1080 # 80009050 <CONSOLE_STATUS+0x40>
    80001c20:	00002097          	auipc	ra,0x2
    80001c24:	9a8080e7          	jalr	-1624(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(result);
    80001c28:	00090513          	mv	a0,s2
    80001c2c:	00002097          	auipc	ra,0x2
    80001c30:	a0c080e7          	jalr	-1524(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80001c34:	00008517          	auipc	a0,0x8
    80001c38:	81450513          	addi	a0,a0,-2028 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001c3c:	00002097          	auipc	ra,0x2
    80001c40:	98c080e7          	jalr	-1652(ra) # 800035c8 <_Z12printString1PKc>
    80001c44:	0380006f          	j	80001c7c <_Z11workerBodyCv+0x11c>

    for (; i < 6; i++)
    {
        printString1("C: i=");
    80001c48:	00007517          	auipc	a0,0x7
    80001c4c:	3e850513          	addi	a0,a0,1000 # 80009030 <CONSOLE_STATUS+0x20>
    80001c50:	00002097          	auipc	ra,0x2
    80001c54:	978080e7          	jalr	-1672(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001c58:	00048513          	mv	a0,s1
    80001c5c:	00002097          	auipc	ra,0x2
    80001c60:	9dc080e7          	jalr	-1572(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001c64:	00007517          	auipc	a0,0x7
    80001c68:	7e450513          	addi	a0,a0,2020 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001c6c:	00002097          	auipc	ra,0x2
    80001c70:	95c080e7          	jalr	-1700(ra) # 800035c8 <_Z12printString1PKc>
    for (; i < 6; i++)
    80001c74:	0014849b          	addiw	s1,s1,1
    80001c78:	0ff4f493          	andi	s1,s1,255
    80001c7c:	00500793          	li	a5,5
    80001c80:	fc97f4e3          	bgeu	a5,s1,80001c48 <_Z11workerBodyCv+0xe8>
    }
//    _thread::yield();
}
    80001c84:	01813083          	ld	ra,24(sp)
    80001c88:	01013403          	ld	s0,16(sp)
    80001c8c:	00813483          	ld	s1,8(sp)
    80001c90:	00013903          	ld	s2,0(sp)
    80001c94:	02010113          	addi	sp,sp,32
    80001c98:	00008067          	ret

0000000080001c9c <_Z11workerBodyDv>:

void workerBodyD()
{
    80001c9c:	fe010113          	addi	sp,sp,-32
    80001ca0:	00113c23          	sd	ra,24(sp)
    80001ca4:	00813823          	sd	s0,16(sp)
    80001ca8:	00913423          	sd	s1,8(sp)
    80001cac:	01213023          	sd	s2,0(sp)
    80001cb0:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80001cb4:	00a00493          	li	s1,10
    80001cb8:	0380006f          	j	80001cf0 <_Z11workerBodyDv+0x54>
    for (; i < 13; i++)
    {
        printString1("D: i=");
    80001cbc:	00007517          	auipc	a0,0x7
    80001cc0:	3a450513          	addi	a0,a0,932 # 80009060 <CONSOLE_STATUS+0x50>
    80001cc4:	00002097          	auipc	ra,0x2
    80001cc8:	904080e7          	jalr	-1788(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001ccc:	00048513          	mv	a0,s1
    80001cd0:	00002097          	auipc	ra,0x2
    80001cd4:	968080e7          	jalr	-1688(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001cd8:	00007517          	auipc	a0,0x7
    80001cdc:	77050513          	addi	a0,a0,1904 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001ce0:	00002097          	auipc	ra,0x2
    80001ce4:	8e8080e7          	jalr	-1816(ra) # 800035c8 <_Z12printString1PKc>
    for (; i < 13; i++)
    80001ce8:	0014849b          	addiw	s1,s1,1
    80001cec:	0ff4f493          	andi	s1,s1,255
    80001cf0:	00c00793          	li	a5,12
    80001cf4:	fc97f4e3          	bgeu	a5,s1,80001cbc <_Z11workerBodyDv+0x20>
    }

    printString1("D: yield\n");
    80001cf8:	00007517          	auipc	a0,0x7
    80001cfc:	37050513          	addi	a0,a0,880 # 80009068 <CONSOLE_STATUS+0x58>
    80001d00:	00002097          	auipc	ra,0x2
    80001d04:	8c8080e7          	jalr	-1848(ra) # 800035c8 <_Z12printString1PKc>
    __asm__ ("li t1, 5");
    80001d08:	00500313          	li	t1,5
    _thread::dispatch();
    80001d0c:	00000097          	auipc	ra,0x0
    80001d10:	a60080e7          	jalr	-1440(ra) # 8000176c <_ZN7_thread8dispatchEv>

    uint64 result = fibonacci(16);
    80001d14:	01000513          	li	a0,16
    80001d18:	00000097          	auipc	ra,0x0
    80001d1c:	ca4080e7          	jalr	-860(ra) # 800019bc <_ZL9fibonaccim>
    80001d20:	00050913          	mv	s2,a0
    printString1("D: fibonaci=");
    80001d24:	00007517          	auipc	a0,0x7
    80001d28:	35450513          	addi	a0,a0,852 # 80009078 <CONSOLE_STATUS+0x68>
    80001d2c:	00002097          	auipc	ra,0x2
    80001d30:	89c080e7          	jalr	-1892(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(result);
    80001d34:	00090513          	mv	a0,s2
    80001d38:	00002097          	auipc	ra,0x2
    80001d3c:	900080e7          	jalr	-1792(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80001d40:	00007517          	auipc	a0,0x7
    80001d44:	70850513          	addi	a0,a0,1800 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001d48:	00002097          	auipc	ra,0x2
    80001d4c:	880080e7          	jalr	-1920(ra) # 800035c8 <_Z12printString1PKc>
    80001d50:	0380006f          	j	80001d88 <_Z11workerBodyDv+0xec>

    for (; i < 16; i++)
    {
        printString1("D: i=");
    80001d54:	00007517          	auipc	a0,0x7
    80001d58:	30c50513          	addi	a0,a0,780 # 80009060 <CONSOLE_STATUS+0x50>
    80001d5c:	00002097          	auipc	ra,0x2
    80001d60:	86c080e7          	jalr	-1940(ra) # 800035c8 <_Z12printString1PKc>
        printInteger1(i);
    80001d64:	00048513          	mv	a0,s1
    80001d68:	00002097          	auipc	ra,0x2
    80001d6c:	8d0080e7          	jalr	-1840(ra) # 80003638 <_Z13printInteger1m>
        printString1("\n");
    80001d70:	00007517          	auipc	a0,0x7
    80001d74:	6d850513          	addi	a0,a0,1752 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80001d78:	00002097          	auipc	ra,0x2
    80001d7c:	850080e7          	jalr	-1968(ra) # 800035c8 <_Z12printString1PKc>
    for (; i < 16; i++)
    80001d80:	0014849b          	addiw	s1,s1,1
    80001d84:	0ff4f493          	andi	s1,s1,255
    80001d88:	00f00793          	li	a5,15
    80001d8c:	fc97f4e3          	bgeu	a5,s1,80001d54 <_Z11workerBodyDv+0xb8>
    }
//    _thread::yield();
    80001d90:	01813083          	ld	ra,24(sp)
    80001d94:	01013403          	ld	s0,16(sp)
    80001d98:	00813483          	ld	s1,8(sp)
    80001d9c:	00013903          	ld	s2,0(sp)
    80001da0:	02010113          	addi	sp,sp,32
    80001da4:	00008067          	ret

0000000080001da8 <_Z19idle_thread_wrapperPv>:
#include "../test/Threads_C_API_test.hpp"

extern void userMain();
extern void testConsumerProducer();

void idle_thread_wrapper(void*){
    80001da8:	ff010113          	addi	sp,sp,-16
    80001dac:	00113423          	sd	ra,8(sp)
    80001db0:	00813023          	sd	s0,0(sp)
    80001db4:	01010413          	addi	s0,sp,16
    while(true){
        thread_dispatch();
    80001db8:	fffff097          	auipc	ra,0xfffff
    80001dbc:	69c080e7          	jalr	1692(ra) # 80001454 <thread_dispatch>
    while(true){
    80001dc0:	ff9ff06f          	j	80001db8 <_Z19idle_thread_wrapperPv+0x10>

0000000080001dc4 <_Z9a_wrapperPv>:
    }
}

void a_wrapper(void*){
    80001dc4:	ff010113          	addi	sp,sp,-16
    80001dc8:	00113423          	sd	ra,8(sp)
    80001dcc:	00813023          	sd	s0,0(sp)
    80001dd0:	01010413          	addi	s0,sp,16
    userMain();
    80001dd4:	00004097          	auipc	ra,0x4
    80001dd8:	460080e7          	jalr	1120(ra) # 80006234 <_Z8userMainv>
}
    80001ddc:	00813083          	ld	ra,8(sp)
    80001de0:	00013403          	ld	s0,0(sp)
    80001de4:	01010113          	addi	sp,sp,16
    80001de8:	00008067          	ret

0000000080001dec <main>:

_thread* idle_thread;

int main()
{
    80001dec:	fd010113          	addi	sp,sp,-48
    80001df0:	02113423          	sd	ra,40(sp)
    80001df4:	02813023          	sd	s0,32(sp)
    80001df8:	00913c23          	sd	s1,24(sp)
    80001dfc:	03010413          	addi	s0,sp,48
    Riscv::w_stvec((uint64) &Riscv::supervisorTrap);
    80001e00:	0000a797          	auipc	a5,0xa
    80001e04:	c087b783          	ld	a5,-1016(a5) # 8000ba08 <_GLOBAL_OFFSET_TABLE_+0x30>
    __asm__ volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80001e08:	10579073          	csrw	stvec,a5
    IO::init();
    80001e0c:	00001097          	auipc	ra,0x1
    80001e10:	274080e7          	jalr	628(ra) # 80003080 <_ZN2IO4initEv>
    _thread* kernel_thread, *a_thread;
    thread_create(&kernel_thread, nullptr, nullptr);
    80001e14:	00000613          	li	a2,0
    80001e18:	00000593          	li	a1,0
    80001e1c:	fd840513          	addi	a0,s0,-40
    80001e20:	fffff097          	auipc	ra,0xfffff
    80001e24:	56c080e7          	jalr	1388(ra) # 8000138c <thread_create>
    thread_create(&idle_thread, idle_thread_wrapper, nullptr);
    80001e28:	00000613          	li	a2,0
    80001e2c:	00000597          	auipc	a1,0x0
    80001e30:	f7c58593          	addi	a1,a1,-132 # 80001da8 <_Z19idle_thread_wrapperPv>
    80001e34:	0000a517          	auipc	a0,0xa
    80001e38:	c6450513          	addi	a0,a0,-924 # 8000ba98 <idle_thread>
    80001e3c:	fffff097          	auipc	ra,0xfffff
    80001e40:	550080e7          	jalr	1360(ra) # 8000138c <thread_create>
    _thread::running = kernel_thread;
    80001e44:	0000a797          	auipc	a5,0xa
    80001e48:	bbc7b783          	ld	a5,-1092(a5) # 8000ba00 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001e4c:	fd843703          	ld	a4,-40(s0)
    80001e50:	00e7b023          	sd	a4,0(a5)
    thread_create(&a_thread, a_wrapper, nullptr);
    80001e54:	00000613          	li	a2,0
    80001e58:	00000597          	auipc	a1,0x0
    80001e5c:	f6c58593          	addi	a1,a1,-148 # 80001dc4 <_Z9a_wrapperPv>
    80001e60:	fd040513          	addi	a0,s0,-48
    80001e64:	fffff097          	auipc	ra,0xfffff
    80001e68:	528080e7          	jalr	1320(ra) # 8000138c <thread_create>
        is_user_mode_enabled = true;
    80001e6c:	0000a797          	auipc	a5,0xa
    80001e70:	ba47b783          	ld	a5,-1116(a5) # 8000ba10 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001e74:	00100713          	li	a4,1
    80001e78:	00e78023          	sb	a4,0(a5)
    _thread::enable_user_mode();

    while(!a_thread->is_finished()) thread_dispatch();
    80001e7c:	fd043783          	ld	a5,-48(s0)
        return this->state == ThreadState::FINISHED;
    80001e80:	0087a703          	lw	a4,8(a5)
    80001e84:	00500793          	li	a5,5
    80001e88:	00f70863          	beq	a4,a5,80001e98 <main+0xac>
    80001e8c:	fffff097          	auipc	ra,0xfffff
    80001e90:	5c8080e7          	jalr	1480(ra) # 80001454 <thread_dispatch>
    80001e94:	fe9ff06f          	j	80001e7c <main+0x90>
    delete idle_thread;
    80001e98:	0000a497          	auipc	s1,0xa
    80001e9c:	c004b483          	ld	s1,-1024(s1) # 8000ba98 <idle_thread>
    80001ea0:	02048463          	beqz	s1,80001ec8 <main+0xdc>
        if(allocated_stack) mem_free(allocated_stack);
    80001ea4:	0384b503          	ld	a0,56(s1)
    80001ea8:	00050663          	beqz	a0,80001eb4 <main+0xc8>
    80001eac:	fffff097          	auipc	ra,0xfffff
    80001eb0:	4a0080e7          	jalr	1184(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001eb4:	00001097          	auipc	ra,0x1
    80001eb8:	568080e7          	jalr	1384(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80001ebc:	00048593          	mv	a1,s1
    80001ec0:	00001097          	auipc	ra,0x1
    80001ec4:	670080e7          	jalr	1648(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>

    T get();

    T &peek();

    inline bool is_empty() const { return this->size == 0; }
    80001ec8:	0000a797          	auipc	a5,0xa
    80001ecc:	b207b783          	ld	a5,-1248(a5) # 8000b9e8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001ed0:	0107a783          	lw	a5,16(a5)
    while(!IO::Output.is_empty()) thread_dispatch();
    80001ed4:	00078863          	beqz	a5,80001ee4 <main+0xf8>
    80001ed8:	fffff097          	auipc	ra,0xfffff
    80001edc:	57c080e7          	jalr	1404(ra) # 80001454 <thread_dispatch>
    80001ee0:	fe9ff06f          	j	80001ec8 <main+0xdc>

    delete a_thread;
    80001ee4:	fd043483          	ld	s1,-48(s0)
    80001ee8:	02048463          	beqz	s1,80001f10 <main+0x124>
        if(allocated_stack) mem_free(allocated_stack);
    80001eec:	0384b503          	ld	a0,56(s1)
    80001ef0:	00050663          	beqz	a0,80001efc <main+0x110>
    80001ef4:	fffff097          	auipc	ra,0xfffff
    80001ef8:	458080e7          	jalr	1112(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001efc:	00001097          	auipc	ra,0x1
    80001f00:	520080e7          	jalr	1312(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80001f04:	00048593          	mv	a1,s1
    80001f08:	00001097          	auipc	ra,0x1
    80001f0c:	628080e7          	jalr	1576(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
    delete kernel_thread;
    80001f10:	fd843483          	ld	s1,-40(s0)
    80001f14:	02048463          	beqz	s1,80001f3c <main+0x150>
        if(allocated_stack) mem_free(allocated_stack);
    80001f18:	0384b503          	ld	a0,56(s1)
    80001f1c:	00050663          	beqz	a0,80001f28 <main+0x13c>
    80001f20:	fffff097          	auipc	ra,0xfffff
    80001f24:	42c080e7          	jalr	1068(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    80001f28:	00001097          	auipc	ra,0x1
    80001f2c:	4f4080e7          	jalr	1268(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80001f30:	00048593          	mv	a1,s1
    80001f34:	00001097          	auipc	ra,0x1
    80001f38:	5fc080e7          	jalr	1532(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
    return 0;
}
    80001f3c:	00000513          	li	a0,0
    80001f40:	02813083          	ld	ra,40(sp)
    80001f44:	02013403          	ld	s0,32(sp)
    80001f48:	01813483          	ld	s1,24(sp)
    80001f4c:	03010113          	addi	sp,sp,48
    80001f50:	00008067          	ret

0000000080001f54 <_Znwm>:

//using size_t = decltype(sizeof(0));


void *operator new(size_t n)
{
    80001f54:	ff010113          	addi	sp,sp,-16
    80001f58:	00113423          	sd	ra,8(sp)
    80001f5c:	00813023          	sd	s0,0(sp)
    80001f60:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001f64:	fffff097          	auipc	ra,0xfffff
    80001f68:	3ac080e7          	jalr	940(ra) # 80001310 <mem_alloc>
}
    80001f6c:	00813083          	ld	ra,8(sp)
    80001f70:	00013403          	ld	s0,0(sp)
    80001f74:	01010113          	addi	sp,sp,16
    80001f78:	00008067          	ret

0000000080001f7c <_Znam>:

void *operator new[](size_t n)
{
    80001f7c:	ff010113          	addi	sp,sp,-16
    80001f80:	00113423          	sd	ra,8(sp)
    80001f84:	00813023          	sd	s0,0(sp)
    80001f88:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001f8c:	fffff097          	auipc	ra,0xfffff
    80001f90:	384080e7          	jalr	900(ra) # 80001310 <mem_alloc>
}
    80001f94:	00813083          	ld	ra,8(sp)
    80001f98:	00013403          	ld	s0,0(sp)
    80001f9c:	01010113          	addi	sp,sp,16
    80001fa0:	00008067          	ret

0000000080001fa4 <_ZdlPv>:

void operator delete(void *p) noexcept
{
    80001fa4:	ff010113          	addi	sp,sp,-16
    80001fa8:	00113423          	sd	ra,8(sp)
    80001fac:	00813023          	sd	s0,0(sp)
    80001fb0:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001fb4:	fffff097          	auipc	ra,0xfffff
    80001fb8:	398080e7          	jalr	920(ra) # 8000134c <mem_free>
}
    80001fbc:	00813083          	ld	ra,8(sp)
    80001fc0:	00013403          	ld	s0,0(sp)
    80001fc4:	01010113          	addi	sp,sp,16
    80001fc8:	00008067          	ret

0000000080001fcc <_ZdaPv>:

void operator delete[](void *p) noexcept
{
    80001fcc:	ff010113          	addi	sp,sp,-16
    80001fd0:	00113423          	sd	ra,8(sp)
    80001fd4:	00813023          	sd	s0,0(sp)
    80001fd8:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001fdc:	fffff097          	auipc	ra,0xfffff
    80001fe0:	370080e7          	jalr	880(ra) # 8000134c <mem_free>
    80001fe4:	00813083          	ld	ra,8(sp)
    80001fe8:	00013403          	ld	s0,0(sp)
    80001fec:	01010113          	addi	sp,sp,16
    80001ff0:	00008067          	ret

0000000080001ff4 <_ZN6ThreadD1Ev>:
    this->body = body;
    this->arg = arg;
    this->myHandle = nullptr;
}

Thread::~Thread()
    80001ff4:	fe010113          	addi	sp,sp,-32
    80001ff8:	00113c23          	sd	ra,24(sp)
    80001ffc:	00813823          	sd	s0,16(sp)
    80002000:	00913423          	sd	s1,8(sp)
    80002004:	02010413          	addi	s0,sp,32
    80002008:	00009797          	auipc	a5,0x9
    8000200c:	7f078793          	addi	a5,a5,2032 # 8000b7f8 <_ZTV6Thread+0x10>
    80002010:	00f53023          	sd	a5,0(a0)
{
    delete myHandle;
    80002014:	00853483          	ld	s1,8(a0)
    80002018:	02048463          	beqz	s1,80002040 <_ZN6ThreadD1Ev+0x4c>
        if(allocated_stack) mem_free(allocated_stack);
    8000201c:	0384b503          	ld	a0,56(s1)
    80002020:	00050663          	beqz	a0,8000202c <_ZN6ThreadD1Ev+0x38>
    80002024:	fffff097          	auipc	ra,0xfffff
    80002028:	328080e7          	jalr	808(ra) # 8000134c <mem_free>
        MemoryAllocator::getInstance().mem_free(p);
    8000202c:	00001097          	auipc	ra,0x1
    80002030:	3f0080e7          	jalr	1008(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002034:	00048593          	mv	a1,s1
    80002038:	00001097          	auipc	ra,0x1
    8000203c:	4f8080e7          	jalr	1272(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
}
    80002040:	01813083          	ld	ra,24(sp)
    80002044:	01013403          	ld	s0,16(sp)
    80002048:	00813483          	ld	s1,8(sp)
    8000204c:	02010113          	addi	sp,sp,32
    80002050:	00008067          	ret

0000000080002054 <_ZN6ThreadD0Ev>:
Thread::~Thread()
    80002054:	fe010113          	addi	sp,sp,-32
    80002058:	00113c23          	sd	ra,24(sp)
    8000205c:	00813823          	sd	s0,16(sp)
    80002060:	00913423          	sd	s1,8(sp)
    80002064:	02010413          	addi	s0,sp,32
    80002068:	00050493          	mv	s1,a0
}
    8000206c:	00000097          	auipc	ra,0x0
    80002070:	f88080e7          	jalr	-120(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80002074:	00048513          	mv	a0,s1
    80002078:	00000097          	auipc	ra,0x0
    8000207c:	f2c080e7          	jalr	-212(ra) # 80001fa4 <_ZdlPv>
    80002080:	01813083          	ld	ra,24(sp)
    80002084:	01013403          	ld	s0,16(sp)
    80002088:	00813483          	ld	s1,8(sp)
    8000208c:	02010113          	addi	sp,sp,32
    80002090:	00008067          	ret

0000000080002094 <_ZN9SemaphoreD1Ev>:
Semaphore::Semaphore(unsigned int init)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
    80002094:	ff010113          	addi	sp,sp,-16
    80002098:	00113423          	sd	ra,8(sp)
    8000209c:	00813023          	sd	s0,0(sp)
    800020a0:	01010413          	addi	s0,sp,16
    800020a4:	00009797          	auipc	a5,0x9
    800020a8:	77c78793          	addi	a5,a5,1916 # 8000b820 <_ZTV9Semaphore+0x10>
    800020ac:	00f53023          	sd	a5,0(a0)
{
    sem_close(myHandle);
    800020b0:	00853503          	ld	a0,8(a0)
    800020b4:	fffff097          	auipc	ra,0xfffff
    800020b8:	420080e7          	jalr	1056(ra) # 800014d4 <sem_close>
}
    800020bc:	00813083          	ld	ra,8(sp)
    800020c0:	00013403          	ld	s0,0(sp)
    800020c4:	01010113          	addi	sp,sp,16
    800020c8:	00008067          	ret

00000000800020cc <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore()
    800020cc:	fe010113          	addi	sp,sp,-32
    800020d0:	00113c23          	sd	ra,24(sp)
    800020d4:	00813823          	sd	s0,16(sp)
    800020d8:	00913423          	sd	s1,8(sp)
    800020dc:	02010413          	addi	s0,sp,32
    800020e0:	00050493          	mv	s1,a0
}
    800020e4:	00000097          	auipc	ra,0x0
    800020e8:	fb0080e7          	jalr	-80(ra) # 80002094 <_ZN9SemaphoreD1Ev>
    800020ec:	00048513          	mv	a0,s1
    800020f0:	00000097          	auipc	ra,0x0
    800020f4:	eb4080e7          	jalr	-332(ra) # 80001fa4 <_ZdlPv>
    800020f8:	01813083          	ld	ra,24(sp)
    800020fc:	01013403          	ld	s0,16(sp)
    80002100:	00813483          	ld	s1,8(sp)
    80002104:	02010113          	addi	sp,sp,32
    80002108:	00008067          	ret

000000008000210c <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (* body)(void*), void* arg)
    8000210c:	ff010113          	addi	sp,sp,-16
    80002110:	00813423          	sd	s0,8(sp)
    80002114:	01010413          	addi	s0,sp,16
    80002118:	00009797          	auipc	a5,0x9
    8000211c:	6e078793          	addi	a5,a5,1760 # 8000b7f8 <_ZTV6Thread+0x10>
    80002120:	00f53023          	sd	a5,0(a0)
    this->body = body;
    80002124:	00b53823          	sd	a1,16(a0)
    this->arg = arg;
    80002128:	00c53c23          	sd	a2,24(a0)
    this->myHandle = nullptr;
    8000212c:	00053423          	sd	zero,8(a0)
}
    80002130:	00813403          	ld	s0,8(sp)
    80002134:	01010113          	addi	sp,sp,16
    80002138:	00008067          	ret

000000008000213c <_ZN6Thread5startEv>:
{
    8000213c:	ff010113          	addi	sp,sp,-16
    80002140:	00113423          	sd	ra,8(sp)
    80002144:	00813023          	sd	s0,0(sp)
    80002148:	01010413          	addi	s0,sp,16
            this->body== nullptr?RunWrapper::runWrapper:this->body;
    8000214c:	01053783          	ld	a5,16(a0)
    80002150:	02078663          	beqz	a5,8000217c <_ZN6Thread5startEv+0x40>
    80002154:	00078593          	mv	a1,a5
    void* argument = this->body== nullptr?this:this->arg;
    80002158:	02078863          	beqz	a5,80002188 <_ZN6Thread5startEv+0x4c>
    8000215c:	01853603          	ld	a2,24(a0)
    return thread_create(&myHandle, task_to_run, argument);
    80002160:	00850513          	addi	a0,a0,8
    80002164:	fffff097          	auipc	ra,0xfffff
    80002168:	228080e7          	jalr	552(ra) # 8000138c <thread_create>
}
    8000216c:	00813083          	ld	ra,8(sp)
    80002170:	00013403          	ld	s0,0(sp)
    80002174:	01010113          	addi	sp,sp,16
    80002178:	00008067          	ret
            this->body== nullptr?RunWrapper::runWrapper:this->body;
    8000217c:	00000597          	auipc	a1,0x0
    80002180:	18c58593          	addi	a1,a1,396 # 80002308 <_ZN10RunWrapper10runWrapperEPv>
    80002184:	fd5ff06f          	j	80002158 <_ZN6Thread5startEv+0x1c>
    void* argument = this->body== nullptr?this:this->arg;
    80002188:	00050613          	mv	a2,a0
    8000218c:	fd5ff06f          	j	80002160 <_ZN6Thread5startEv+0x24>

0000000080002190 <_ZN6Thread8dispatchEv>:
{
    80002190:	ff010113          	addi	sp,sp,-16
    80002194:	00113423          	sd	ra,8(sp)
    80002198:	00813023          	sd	s0,0(sp)
    8000219c:	01010413          	addi	s0,sp,16
    thread_dispatch();
    800021a0:	fffff097          	auipc	ra,0xfffff
    800021a4:	2b4080e7          	jalr	692(ra) # 80001454 <thread_dispatch>
}
    800021a8:	00813083          	ld	ra,8(sp)
    800021ac:	00013403          	ld	s0,0(sp)
    800021b0:	01010113          	addi	sp,sp,16
    800021b4:	00008067          	ret

00000000800021b8 <_ZN6ThreadC1Ev>:
Thread::Thread()
    800021b8:	ff010113          	addi	sp,sp,-16
    800021bc:	00813423          	sd	s0,8(sp)
    800021c0:	01010413          	addi	s0,sp,16
    800021c4:	00009797          	auipc	a5,0x9
    800021c8:	63478793          	addi	a5,a5,1588 # 8000b7f8 <_ZTV6Thread+0x10>
    800021cc:	00f53023          	sd	a5,0(a0)
    this->myHandle = nullptr;
    800021d0:	00053423          	sd	zero,8(a0)
    this->body = nullptr;
    800021d4:	00053823          	sd	zero,16(a0)
    this->arg  = nullptr;
    800021d8:	00053c23          	sd	zero,24(a0)
}
    800021dc:	00813403          	ld	s0,8(sp)
    800021e0:	01010113          	addi	sp,sp,16
    800021e4:	00008067          	ret

00000000800021e8 <_ZN6Thread5sleepEm>:
{
    800021e8:	ff010113          	addi	sp,sp,-16
    800021ec:	00113423          	sd	ra,8(sp)
    800021f0:	00813023          	sd	s0,0(sp)
    800021f4:	01010413          	addi	s0,sp,16
    return time_sleep(t);
    800021f8:	fffff097          	auipc	ra,0xfffff
    800021fc:	41c080e7          	jalr	1052(ra) # 80001614 <time_sleep>
}
    80002200:	00813083          	ld	ra,8(sp)
    80002204:	00013403          	ld	s0,0(sp)
    80002208:	01010113          	addi	sp,sp,16
    8000220c:	00008067          	ret

0000000080002210 <_ZN9SemaphoreC1Ej>:
Semaphore::Semaphore(unsigned int init)
    80002210:	ff010113          	addi	sp,sp,-16
    80002214:	00113423          	sd	ra,8(sp)
    80002218:	00813023          	sd	s0,0(sp)
    8000221c:	01010413          	addi	s0,sp,16
    80002220:	00009797          	auipc	a5,0x9
    80002224:	60078793          	addi	a5,a5,1536 # 8000b820 <_ZTV9Semaphore+0x10>
    80002228:	00f53023          	sd	a5,0(a0)
    sem_open(&myHandle, init);
    8000222c:	00850513          	addi	a0,a0,8
    80002230:	fffff097          	auipc	ra,0xfffff
    80002234:	260080e7          	jalr	608(ra) # 80001490 <sem_open>
}
    80002238:	00813083          	ld	ra,8(sp)
    8000223c:	00013403          	ld	s0,0(sp)
    80002240:	01010113          	addi	sp,sp,16
    80002244:	00008067          	ret

0000000080002248 <_ZN9Semaphore4waitEv>:

int Semaphore::wait()
{
    80002248:	ff010113          	addi	sp,sp,-16
    8000224c:	00113423          	sd	ra,8(sp)
    80002250:	00813023          	sd	s0,0(sp)
    80002254:	01010413          	addi	s0,sp,16
    return sem_wait(myHandle);
    80002258:	00853503          	ld	a0,8(a0)
    8000225c:	fffff097          	auipc	ra,0xfffff
    80002260:	2b8080e7          	jalr	696(ra) # 80001514 <sem_wait>
}
    80002264:	00813083          	ld	ra,8(sp)
    80002268:	00013403          	ld	s0,0(sp)
    8000226c:	01010113          	addi	sp,sp,16
    80002270:	00008067          	ret

0000000080002274 <_ZN9Semaphore6signalEv>:

int Semaphore::signal()
{
    80002274:	ff010113          	addi	sp,sp,-16
    80002278:	00113423          	sd	ra,8(sp)
    8000227c:	00813023          	sd	s0,0(sp)
    80002280:	01010413          	addi	s0,sp,16
    return sem_signal(this->myHandle);
    80002284:	00853503          	ld	a0,8(a0)
    80002288:	fffff097          	auipc	ra,0xfffff
    8000228c:	2cc080e7          	jalr	716(ra) # 80001554 <sem_signal>
}
    80002290:	00813083          	ld	ra,8(sp)
    80002294:	00013403          	ld	s0,0(sp)
    80002298:	01010113          	addi	sp,sp,16
    8000229c:	00008067          	ret

00000000800022a0 <_ZN7Console4getcEv>:

char Console::getc()
{
    800022a0:	ff010113          	addi	sp,sp,-16
    800022a4:	00113423          	sd	ra,8(sp)
    800022a8:	00813023          	sd	s0,0(sp)
    800022ac:	01010413          	addi	s0,sp,16
    return ::getc();
    800022b0:	fffff097          	auipc	ra,0xfffff
    800022b4:	3a4080e7          	jalr	932(ra) # 80001654 <getc>
}
    800022b8:	00813083          	ld	ra,8(sp)
    800022bc:	00013403          	ld	s0,0(sp)
    800022c0:	01010113          	addi	sp,sp,16
    800022c4:	00008067          	ret

00000000800022c8 <_ZN7Console4putcEc>:

void Console::putc(char c)
{
    800022c8:	ff010113          	addi	sp,sp,-16
    800022cc:	00113423          	sd	ra,8(sp)
    800022d0:	00813023          	sd	s0,0(sp)
    800022d4:	01010413          	addi	s0,sp,16
    ::putc(c);
    800022d8:	fffff097          	auipc	ra,0xfffff
    800022dc:	3bc080e7          	jalr	956(ra) # 80001694 <putc>
    800022e0:	00813083          	ld	ra,8(sp)
    800022e4:	00013403          	ld	s0,0(sp)
    800022e8:	01010113          	addi	sp,sp,16
    800022ec:	00008067          	ret

00000000800022f0 <_ZN6Thread3runEv>:
    int start();
    static void dispatch();
    static int sleep(time_t);
protected:
    Thread();
    virtual void run() {}
    800022f0:	ff010113          	addi	sp,sp,-16
    800022f4:	00813423          	sd	s0,8(sp)
    800022f8:	01010413          	addi	s0,sp,16
    800022fc:	00813403          	ld	s0,8(sp)
    80002300:	01010113          	addi	sp,sp,16
    80002304:	00008067          	ret

0000000080002308 <_ZN10RunWrapper10runWrapperEPv>:
    static void runWrapper(void* arg) {
    80002308:	ff010113          	addi	sp,sp,-16
    8000230c:	00113423          	sd	ra,8(sp)
    80002310:	00813023          	sd	s0,0(sp)
    80002314:	01010413          	addi	s0,sp,16
        thread->run();
    80002318:	00053783          	ld	a5,0(a0)
    8000231c:	0107b783          	ld	a5,16(a5)
    80002320:	000780e7          	jalr	a5
    }
    80002324:	00813083          	ld	ra,8(sp)
    80002328:	00013403          	ld	s0,0(sp)
    8000232c:	01010113          	addi	sp,sp,16
    80002330:	00008067          	ret

0000000080002334 <_ZN10SleepQueue11getInstanceEv>:
//

#include "../h/SleepQueue.hpp"

SleepQueue &SleepQueue::getInstance() {
    static SleepQueue instance;
    80002334:	00009797          	auipc	a5,0x9
    80002338:	76c7c783          	lbu	a5,1900(a5) # 8000baa0 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    8000233c:	00078863          	beqz	a5,8000234c <_ZN10SleepQueue11getInstanceEv+0x18>
    return instance;
}
    80002340:	00009517          	auipc	a0,0x9
    80002344:	76850513          	addi	a0,a0,1896 # 8000baa8 <_ZZN10SleepQueue11getInstanceEvE8instance>
    80002348:	00008067          	ret
SleepQueue &SleepQueue::getInstance() {
    8000234c:	ff010113          	addi	sp,sp,-16
    80002350:	00113423          	sd	ra,8(sp)
    80002354:	00813023          	sd	s0,0(sp)
    80002358:	01010413          	addi	s0,sp,16
            MemoryAllocator::getInstance().mem_free(p);
        }

    };
    Elem* array;
    SleepQueue() : cnt(0){
    8000235c:	00009797          	auipc	a5,0x9
    80002360:	74478793          	addi	a5,a5,1860 # 8000baa0 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    80002364:	0007a823          	sw	zero,16(a5)
    80002368:	00a00713          	li	a4,10
    8000236c:	00e7aa23          	sw	a4,20(a5)
            return MemoryAllocator::getInstance().mem_alloc(n);
    80002370:	00001097          	auipc	ra,0x1
    80002374:	0ac080e7          	jalr	172(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002378:	0a000593          	li	a1,160
    8000237c:	00001097          	auipc	ra,0x1
    80002380:	0fc080e7          	jalr	252(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
        array = new Elem[length];
    80002384:	00050793          	mv	a5,a0
    80002388:	00900713          	li	a4,9
    8000238c:	00074c63          	bltz	a4,800023a4 <_ZN10SleepQueue11getInstanceEv+0x70>
        Elem(_thread *data, time_t t) : data(data),relTime(t) {}
    80002390:	0007b023          	sd	zero,0(a5)
    80002394:	0007b423          	sd	zero,8(a5)
        array = new Elem[length];
    80002398:	01078793          	addi	a5,a5,16
    8000239c:	fff70713          	addi	a4,a4,-1
    800023a0:	fedff06f          	j	8000238c <_ZN10SleepQueue11getInstanceEv+0x58>
    800023a4:	00009797          	auipc	a5,0x9
    800023a8:	6fc78793          	addi	a5,a5,1788 # 8000baa0 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    800023ac:	00a7b423          	sd	a0,8(a5)
    static SleepQueue instance;
    800023b0:	00100713          	li	a4,1
    800023b4:	00e78023          	sb	a4,0(a5)
}
    800023b8:	00009517          	auipc	a0,0x9
    800023bc:	6f050513          	addi	a0,a0,1776 # 8000baa8 <_ZZN10SleepQueue11getInstanceEvE8instance>
    800023c0:	00813083          	ld	ra,8(sp)
    800023c4:	00013403          	ld	s0,0(sp)
    800023c8:	01010113          	addi	sp,sp,16
    800023cc:	00008067          	ret

00000000800023d0 <_ZN10SleepQueue6insertEm>:

int SleepQueue::insert(time_t time) {
    if(time<1) return 0;
    800023d0:	08058463          	beqz	a1,80002458 <_ZN10SleepQueue6insertEm+0x88>
int SleepQueue::insert(time_t time) {
    800023d4:	ff010113          	addi	sp,sp,-16
    800023d8:	00113423          	sd	ra,8(sp)
    800023dc:	00813023          	sd	s0,0(sp)
    800023e0:	01010413          	addi	s0,sp,16
    _thread::running->suspend();
    800023e4:	00009797          	auipc	a5,0x9
    800023e8:	61c7b783          	ld	a5,1564(a5) # 8000ba00 <_GLOBAL_OFFSET_TABLE_+0x28>
    800023ec:	0007b803          	ld	a6,0(a5)
        this->state = ThreadState::SUSPENDED;
    800023f0:	00300793          	li	a5,3
    800023f4:	00f82423          	sw	a5,8(a6)
    for(int i = 0; i < length; i++){
    800023f8:	00000793          	li	a5,0
    800023fc:	00c52703          	lw	a4,12(a0)
    80002400:	02e7de63          	bge	a5,a4,8000243c <_ZN10SleepQueue6insertEm+0x6c>
        if(array[i].data == nullptr){
    80002404:	00053703          	ld	a4,0(a0)
    80002408:	00479693          	slli	a3,a5,0x4
    8000240c:	00d70733          	add	a4,a4,a3
    80002410:	00073603          	ld	a2,0(a4)
    80002414:	00060663          	beqz	a2,80002420 <_ZN10SleepQueue6insertEm+0x50>
    for(int i = 0; i < length; i++){
    80002418:	0017879b          	addiw	a5,a5,1
    8000241c:	fe1ff06f          	j	800023fc <_ZN10SleepQueue6insertEm+0x2c>
            array[i].data = _thread::running;
    80002420:	01073023          	sd	a6,0(a4)
            array[i].relTime = time;
    80002424:	00053783          	ld	a5,0(a0)
    80002428:	00d786b3          	add	a3,a5,a3
    8000242c:	00b6b423          	sd	a1,8(a3)
            cnt++;
    80002430:	00852783          	lw	a5,8(a0)
    80002434:	0017879b          	addiw	a5,a5,1
    80002438:	00f52423          	sw	a5,8(a0)
            break;
        }
    }
    _thread::dispatch();
    8000243c:	fffff097          	auipc	ra,0xfffff
    80002440:	330080e7          	jalr	816(ra) # 8000176c <_ZN7_thread8dispatchEv>
    return 0;
}
    80002444:	00000513          	li	a0,0
    80002448:	00813083          	ld	ra,8(sp)
    8000244c:	00013403          	ld	s0,0(sp)
    80002450:	01010113          	addi	sp,sp,16
    80002454:	00008067          	ret
    80002458:	00000513          	li	a0,0
    8000245c:	00008067          	ret

0000000080002460 <_ZN10SleepQueue6updateEv>:

void SleepQueue::update() {
    80002460:	fd010113          	addi	sp,sp,-48
    80002464:	02113423          	sd	ra,40(sp)
    80002468:	02813023          	sd	s0,32(sp)
    8000246c:	00913c23          	sd	s1,24(sp)
    80002470:	01213823          	sd	s2,16(sp)
    80002474:	01313423          	sd	s3,8(sp)
    80002478:	03010413          	addi	s0,sp,48
    8000247c:	00050493          	mv	s1,a0
    for(int i = 0; i < length && cnt != 0; i++){
    80002480:	00000913          	li	s2,0
    80002484:	0100006f          	j	80002494 <_ZN10SleepQueue6updateEv+0x34>
                Scheduler::getInstance().put(array[i].data);
                array[i].data = nullptr;
                array[i].relTime = 0;
                cnt--;
            }
            else array[i].relTime--;
    80002488:	fff70713          	addi	a4,a4,-1
    8000248c:	00e7b423          	sd	a4,8(a5)
    for(int i = 0; i < length && cnt != 0; i++){
    80002490:	0019091b          	addiw	s2,s2,1
    80002494:	00c4a783          	lw	a5,12(s1)
    80002498:	06f95c63          	bge	s2,a5,80002510 <_ZN10SleepQueue6updateEv+0xb0>
    8000249c:	0084a783          	lw	a5,8(s1)
    800024a0:	06078863          	beqz	a5,80002510 <_ZN10SleepQueue6updateEv+0xb0>
        if(array[i].data != nullptr){
    800024a4:	0004b783          	ld	a5,0(s1)
    800024a8:	00491993          	slli	s3,s2,0x4
    800024ac:	013787b3          	add	a5,a5,s3
    800024b0:	0007b683          	ld	a3,0(a5)
    800024b4:	fc068ee3          	beqz	a3,80002490 <_ZN10SleepQueue6updateEv+0x30>
            if(array[i].relTime<=1){
    800024b8:	0087b703          	ld	a4,8(a5)
    800024bc:	00100613          	li	a2,1
    800024c0:	fce664e3          	bltu	a2,a4,80002488 <_ZN10SleepQueue6updateEv+0x28>
        this->state = ThreadState::READY;
    800024c4:	00100793          	li	a5,1
    800024c8:	00f6a423          	sw	a5,8(a3)
                Scheduler::getInstance().put(array[i].data);
    800024cc:	00001097          	auipc	ra,0x1
    800024d0:	a50080e7          	jalr	-1456(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    800024d4:	0004b783          	ld	a5,0(s1)
    800024d8:	013787b3          	add	a5,a5,s3
    800024dc:	0007b503          	ld	a0,0(a5)
    800024e0:	00001097          	auipc	ra,0x1
    800024e4:	ad8080e7          	jalr	-1320(ra) # 80002fb8 <_ZN9Scheduler3putEP7_thread>
                array[i].data = nullptr;
    800024e8:	0004b783          	ld	a5,0(s1)
    800024ec:	013787b3          	add	a5,a5,s3
    800024f0:	0007b023          	sd	zero,0(a5)
                array[i].relTime = 0;
    800024f4:	0004b783          	ld	a5,0(s1)
    800024f8:	013789b3          	add	s3,a5,s3
    800024fc:	0009b423          	sd	zero,8(s3)
                cnt--;
    80002500:	0084a783          	lw	a5,8(s1)
    80002504:	fff7879b          	addiw	a5,a5,-1
    80002508:	00f4a423          	sw	a5,8(s1)
    8000250c:	f85ff06f          	j	80002490 <_ZN10SleepQueue6updateEv+0x30>
        }
    }
    80002510:	02813083          	ld	ra,40(sp)
    80002514:	02013403          	ld	s0,32(sp)
    80002518:	01813483          	ld	s1,24(sp)
    8000251c:	01013903          	ld	s2,16(sp)
    80002520:	00813983          	ld	s3,8(sp)
    80002524:	03010113          	addi	sp,sp,48
    80002528:	00008067          	ret

000000008000252c <_ZN5Riscv10popSppSpieEv>:
#include "../h/SleepQueue.hpp"
#include "../h/_console.hpp"

static int counter = 0;

void Riscv::popSppSpie(){
    8000252c:	ff010113          	addi	sp,sp,-16
    80002530:	00813423          	sd	s0,8(sp)
    80002534:	01010413          	addi	s0,sp,16
    __asm__ volatile("csrw sepc, ra");
    80002538:	14109073          	csrw	sepc,ra
    __asm__ volatile("sret");
    8000253c:	10200073          	sret
}
    80002540:	00813403          	ld	s0,8(sp)
    80002544:	01010113          	addi	sp,sp,16
    80002548:	00008067          	ret

000000008000254c <_Z8diagnosev>:

void diagnose(){
    8000254c:	fa010113          	addi	sp,sp,-96
    80002550:	04113c23          	sd	ra,88(sp)
    80002554:	04813823          	sd	s0,80(sp)
    80002558:	06010413          	addi	s0,sp,96
    printString1("\n");
    8000255c:	00007517          	auipc	a0,0x7
    80002560:	eec50513          	addi	a0,a0,-276 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80002564:	00001097          	auipc	ra,0x1
    80002568:	064080e7          	jalr	100(ra) # 800035c8 <_Z12printString1PKc>
    __asm__ volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    8000256c:	142027f3          	csrr	a5,scause
    80002570:	fcf43023          	sd	a5,-64(s0)
    return scause;
    80002574:	fc043783          	ld	a5,-64(s0)
    const uint64 volatile scause = Riscv::r_scause();
    80002578:	fef43423          	sd	a5,-24(s0)
    __asm__ volatile ("csrr %[stval], stval" : [stval] "=r"(stval));
    8000257c:	143027f3          	csrr	a5,stval
    80002580:	faf43c23          	sd	a5,-72(s0)
    return stval;
    80002584:	fb843783          	ld	a5,-72(s0)
    const uint64 volatile stval = Riscv::r_stval();
    80002588:	fef43023          	sd	a5,-32(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    8000258c:	100027f3          	csrr	a5,sstatus
    80002590:	faf43823          	sd	a5,-80(s0)
    return sstatus;
    80002594:	fb043783          	ld	a5,-80(s0)
    const uint64 volatile sstatus = Riscv::r_sstatus();
    80002598:	fcf43c23          	sd	a5,-40(s0)
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    8000259c:	141027f3          	csrr	a5,sepc
    800025a0:	faf43423          	sd	a5,-88(s0)
    return sepc;
    800025a4:	fa843783          	ld	a5,-88(s0)
    const uint64 volatile sepc = Riscv::r_sepc();
    800025a8:	fcf43823          	sd	a5,-48(s0)
}

inline long Riscv::r_s0() {
    long volatile val;
    __asm__ volatile ("mv %[dst], s0":[dst]"=r"(val));
    800025ac:	00040793          	mv	a5,s0
    800025b0:	faf43023          	sd	a5,-96(s0)
    return val;
    800025b4:	fa043783          	ld	a5,-96(s0)
    const long volatile s0 = Riscv::r_s0();
    800025b8:	fcf43423          	sd	a5,-56(s0)
    printString1("stval: ");
    800025bc:	00007517          	auipc	a0,0x7
    800025c0:	acc50513          	addi	a0,a0,-1332 # 80009088 <CONSOLE_STATUS+0x78>
    800025c4:	00001097          	auipc	ra,0x1
    800025c8:	004080e7          	jalr	4(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(stval);
    800025cc:	fe043503          	ld	a0,-32(s0)
    800025d0:	00001097          	auipc	ra,0x1
    800025d4:	068080e7          	jalr	104(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    800025d8:	00007517          	auipc	a0,0x7
    800025dc:	e7050513          	addi	a0,a0,-400 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    800025e0:	00001097          	auipc	ra,0x1
    800025e4:	fe8080e7          	jalr	-24(ra) # 800035c8 <_Z12printString1PKc>
    printString1("scause: ");
    800025e8:	00007517          	auipc	a0,0x7
    800025ec:	aa850513          	addi	a0,a0,-1368 # 80009090 <CONSOLE_STATUS+0x80>
    800025f0:	00001097          	auipc	ra,0x1
    800025f4:	fd8080e7          	jalr	-40(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(scause);
    800025f8:	fe843503          	ld	a0,-24(s0)
    800025fc:	00001097          	auipc	ra,0x1
    80002600:	03c080e7          	jalr	60(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80002604:	00007517          	auipc	a0,0x7
    80002608:	e4450513          	addi	a0,a0,-444 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    8000260c:	00001097          	auipc	ra,0x1
    80002610:	fbc080e7          	jalr	-68(ra) # 800035c8 <_Z12printString1PKc>
    printString1("sstatus: ");
    80002614:	00007517          	auipc	a0,0x7
    80002618:	a8c50513          	addi	a0,a0,-1396 # 800090a0 <CONSOLE_STATUS+0x90>
    8000261c:	00001097          	auipc	ra,0x1
    80002620:	fac080e7          	jalr	-84(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(sstatus);
    80002624:	fd843503          	ld	a0,-40(s0)
    80002628:	00001097          	auipc	ra,0x1
    8000262c:	010080e7          	jalr	16(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80002630:	00007517          	auipc	a0,0x7
    80002634:	e1850513          	addi	a0,a0,-488 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80002638:	00001097          	auipc	ra,0x1
    8000263c:	f90080e7          	jalr	-112(ra) # 800035c8 <_Z12printString1PKc>
    printString1("sepc: ");
    80002640:	00007517          	auipc	a0,0x7
    80002644:	a7050513          	addi	a0,a0,-1424 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002648:	00001097          	auipc	ra,0x1
    8000264c:	f80080e7          	jalr	-128(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(sepc);
    80002650:	fd043503          	ld	a0,-48(s0)
    80002654:	00001097          	auipc	ra,0x1
    80002658:	fe4080e7          	jalr	-28(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    8000265c:	00007517          	auipc	a0,0x7
    80002660:	dec50513          	addi	a0,a0,-532 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80002664:	00001097          	auipc	ra,0x1
    80002668:	f64080e7          	jalr	-156(ra) # 800035c8 <_Z12printString1PKc>
    printString1("s0: ");
    8000266c:	00007517          	auipc	a0,0x7
    80002670:	a4c50513          	addi	a0,a0,-1460 # 800090b8 <CONSOLE_STATUS+0xa8>
    80002674:	00001097          	auipc	ra,0x1
    80002678:	f54080e7          	jalr	-172(ra) # 800035c8 <_Z12printString1PKc>
    printInteger1(s0);
    8000267c:	fc843503          	ld	a0,-56(s0)
    80002680:	00001097          	auipc	ra,0x1
    80002684:	fb8080e7          	jalr	-72(ra) # 80003638 <_Z13printInteger1m>
    printString1("\n");
    80002688:	00007517          	auipc	a0,0x7
    8000268c:	dc050513          	addi	a0,a0,-576 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80002690:	00001097          	auipc	ra,0x1
    80002694:	f38080e7          	jalr	-200(ra) # 800035c8 <_Z12printString1PKc>
}
    80002698:	05813083          	ld	ra,88(sp)
    8000269c:	05013403          	ld	s0,80(sp)
    800026a0:	06010113          	addi	sp,sp,96
    800026a4:	00008067          	ret

00000000800026a8 <handleSupervisorTrap>:

extern "C" void halt();


extern "C" uint64 handleSupervisorTrap(uint64 s_id, void* a1, void* a2, void* a3, void* a4)
{
    800026a8:	f6010113          	addi	sp,sp,-160
    800026ac:	08113c23          	sd	ra,152(sp)
    800026b0:	08813823          	sd	s0,144(sp)
    800026b4:	08913423          	sd	s1,136(sp)
    800026b8:	09213023          	sd	s2,128(sp)
    800026bc:	07313c23          	sd	s3,120(sp)
    800026c0:	07413823          	sd	s4,112(sp)
    800026c4:	07513423          	sd	s5,104(sp)
    800026c8:	07613023          	sd	s6,96(sp)
    800026cc:	05713c23          	sd	s7,88(sp)
    800026d0:	0a010413          	addi	s0,sp,160
    800026d4:	00050993          	mv	s3,a0
    800026d8:	00058a13          	mv	s4,a1
    800026dc:	00060a93          	mv	s5,a2
    800026e0:	00068b13          	mv	s6,a3
    800026e4:	00070b93          	mv	s7,a4
    __asm__ volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    800026e8:	142027f3          	csrr	a5,scause
    800026ec:	f6f43c23          	sd	a5,-136(s0)
    return scause;
    800026f0:	f7843903          	ld	s2,-136(s0)
    uint64 scause = Riscv::r_scause();
    uint64 ret_value = 0;
    if (scause == 0x0000000000000002UL) {
    800026f4:	00200793          	li	a5,2
    800026f8:	08f90063          	beq	s2,a5,80002778 <handleSupervisorTrap+0xd0>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000005UL) {
    800026fc:	00500793          	li	a5,5
    80002700:	0cf90c63          	beq	s2,a5,800027d8 <handleSupervisorTrap+0x130>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000007UL) {
    80002704:	00700793          	li	a5,7
    80002708:	12f90863          	beq	s2,a5,80002838 <handleSupervisorTrap+0x190>
            counter++;
            return 0;
        }
        else halt();
    }
    if (scause == 0x0000000000000008UL || scause == 0x0000000000000009UL) {
    8000270c:	ff890793          	addi	a5,s2,-8
    80002710:	00100713          	li	a4,1
    80002714:	18f77263          	bgeu	a4,a5,80002898 <handleSupervisorTrap+0x1f0>
        }
        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
        return ret_value;
    }
    else if (scause == 0x8000000000000001UL){
    80002718:	fff00793          	li	a5,-1
    8000271c:	03f79793          	slli	a5,a5,0x3f
    80002720:	00178793          	addi	a5,a5,1
    80002724:	32f90063          	beq	s2,a5,80002a44 <handleSupervisorTrap+0x39c>
                Riscv::w_sstatus(sstatus);
                Riscv::w_sepc(sepc);
            }

    }
    else if (scause == 0x8000000000000009UL) {
    80002728:	fff00793          	li	a5,-1
    8000272c:	03f79793          	slli	a5,a5,0x3f
    80002730:	00978793          	addi	a5,a5,9
    80002734:	3ef90063          	beq	s2,a5,80002b14 <handleSupervisorTrap+0x46c>
        Riscv::w_sepc(sepc);
        Riscv::w_sstatus(sstatuc);
    }
    else
    {
        diagnose();
    80002738:	00000097          	auipc	ra,0x0
    8000273c:	e14080e7          	jalr	-492(ra) # 8000254c <_Z8diagnosev>
        halt();
    80002740:	fffff097          	auipc	ra,0xfffff
    80002744:	b84080e7          	jalr	-1148(ra) # 800012c4 <halt>
    }
    return ret_value;
    80002748:	00000513          	li	a0,0
    8000274c:	09813083          	ld	ra,152(sp)
    80002750:	09013403          	ld	s0,144(sp)
    80002754:	08813483          	ld	s1,136(sp)
    80002758:	08013903          	ld	s2,128(sp)
    8000275c:	07813983          	ld	s3,120(sp)
    80002760:	07013a03          	ld	s4,112(sp)
    80002764:	06813a83          	ld	s5,104(sp)
    80002768:	06013b03          	ld	s6,96(sp)
    8000276c:	05813b83          	ld	s7,88(sp)
    80002770:	0a010113          	addi	sp,sp,160
    80002774:	00008067          	ret
        printString1("\nException: Illegal instruction!");
    80002778:	00007517          	auipc	a0,0x7
    8000277c:	94850513          	addi	a0,a0,-1720 # 800090c0 <CONSOLE_STATUS+0xb0>
    80002780:	00001097          	auipc	ra,0x1
    80002784:	e48080e7          	jalr	-440(ra) # 800035c8 <_Z12printString1PKc>
        if(counter==0){
    80002788:	00009497          	auipc	s1,0x9
    8000278c:	3304a483          	lw	s1,816(s1) # 8000bab8 <_ZL7counter>
    80002790:	00048863          	beqz	s1,800027a0 <handleSupervisorTrap+0xf8>
        else halt();
    80002794:	fffff097          	auipc	ra,0xfffff
    80002798:	b30080e7          	jalr	-1232(ra) # 800012c4 <halt>
    8000279c:	f61ff06f          	j	800026fc <handleSupervisorTrap+0x54>
            diagnose();
    800027a0:	00000097          	auipc	ra,0x0
    800027a4:	dac080e7          	jalr	-596(ra) # 8000254c <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    800027a8:	05f5e7b7          	lui	a5,0x5f5e
    800027ac:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    800027b0:	0097c663          	blt	a5,s1,800027bc <handleSupervisorTrap+0x114>
    800027b4:	0014849b          	addiw	s1,s1,1
    800027b8:	ff1ff06f          	j	800027a8 <handleSupervisorTrap+0x100>
            counter++;
    800027bc:	00009717          	auipc	a4,0x9
    800027c0:	2fc70713          	addi	a4,a4,764 # 8000bab8 <_ZL7counter>
    800027c4:	00072783          	lw	a5,0(a4)
    800027c8:	0017879b          	addiw	a5,a5,1
    800027cc:	00f72023          	sw	a5,0(a4)
            return 0;
    800027d0:	00000513          	li	a0,0
    800027d4:	f79ff06f          	j	8000274c <handleSupervisorTrap+0xa4>
        printString1("\nException: Illegal read address!");
    800027d8:	00007517          	auipc	a0,0x7
    800027dc:	91050513          	addi	a0,a0,-1776 # 800090e8 <CONSOLE_STATUS+0xd8>
    800027e0:	00001097          	auipc	ra,0x1
    800027e4:	de8080e7          	jalr	-536(ra) # 800035c8 <_Z12printString1PKc>
        if(counter==0){
    800027e8:	00009497          	auipc	s1,0x9
    800027ec:	2d04a483          	lw	s1,720(s1) # 8000bab8 <_ZL7counter>
    800027f0:	00048863          	beqz	s1,80002800 <handleSupervisorTrap+0x158>
        else halt();
    800027f4:	fffff097          	auipc	ra,0xfffff
    800027f8:	ad0080e7          	jalr	-1328(ra) # 800012c4 <halt>
    800027fc:	f09ff06f          	j	80002704 <handleSupervisorTrap+0x5c>
            diagnose();
    80002800:	00000097          	auipc	ra,0x0
    80002804:	d4c080e7          	jalr	-692(ra) # 8000254c <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    80002808:	05f5e7b7          	lui	a5,0x5f5e
    8000280c:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    80002810:	0097c663          	blt	a5,s1,8000281c <handleSupervisorTrap+0x174>
    80002814:	0014849b          	addiw	s1,s1,1
    80002818:	ff1ff06f          	j	80002808 <handleSupervisorTrap+0x160>
            counter++;
    8000281c:	00009717          	auipc	a4,0x9
    80002820:	29c70713          	addi	a4,a4,668 # 8000bab8 <_ZL7counter>
    80002824:	00072783          	lw	a5,0(a4)
    80002828:	0017879b          	addiw	a5,a5,1
    8000282c:	00f72023          	sw	a5,0(a4)
            return 0;
    80002830:	00000513          	li	a0,0
    80002834:	f19ff06f          	j	8000274c <handleSupervisorTrap+0xa4>
        printString1("\nException: Illegal write address!");
    80002838:	00007517          	auipc	a0,0x7
    8000283c:	8d850513          	addi	a0,a0,-1832 # 80009110 <CONSOLE_STATUS+0x100>
    80002840:	00001097          	auipc	ra,0x1
    80002844:	d88080e7          	jalr	-632(ra) # 800035c8 <_Z12printString1PKc>
        if(counter==0){
    80002848:	00009497          	auipc	s1,0x9
    8000284c:	2704a483          	lw	s1,624(s1) # 8000bab8 <_ZL7counter>
    80002850:	00048863          	beqz	s1,80002860 <handleSupervisorTrap+0x1b8>
        else halt();
    80002854:	fffff097          	auipc	ra,0xfffff
    80002858:	a70080e7          	jalr	-1424(ra) # 800012c4 <halt>
    8000285c:	eb1ff06f          	j	8000270c <handleSupervisorTrap+0x64>
            diagnose();
    80002860:	00000097          	auipc	ra,0x0
    80002864:	cec080e7          	jalr	-788(ra) # 8000254c <_Z8diagnosev>
            for(int i = 0; i < 100000000; i++);
    80002868:	05f5e7b7          	lui	a5,0x5f5e
    8000286c:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <_entry-0x7a0a1f01>
    80002870:	0097c663          	blt	a5,s1,8000287c <handleSupervisorTrap+0x1d4>
    80002874:	0014849b          	addiw	s1,s1,1
    80002878:	ff1ff06f          	j	80002868 <handleSupervisorTrap+0x1c0>
            counter++;
    8000287c:	00009717          	auipc	a4,0x9
    80002880:	23c70713          	addi	a4,a4,572 # 8000bab8 <_ZL7counter>
    80002884:	00072783          	lw	a5,0(a4)
    80002888:	0017879b          	addiw	a5,a5,1
    8000288c:	00f72023          	sw	a5,0(a4)
            return 0;
    80002890:	00000513          	li	a0,0
    80002894:	eb9ff06f          	j	8000274c <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002898:	141027f3          	csrr	a5,sepc
    8000289c:	f8f43423          	sd	a5,-120(s0)
    return sepc;
    800028a0:	f8843783          	ld	a5,-120(s0)
        uint64 volatile sepc = Riscv::r_sepc() + 4;
    800028a4:	00478793          	addi	a5,a5,4
    800028a8:	f6f43423          	sd	a5,-152(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800028ac:	100027f3          	csrr	a5,sstatus
    800028b0:	f8f43023          	sd	a5,-128(s0)
    return sstatus;
    800028b4:	f8043783          	ld	a5,-128(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
    800028b8:	f6f43823          	sd	a5,-144(s0)
        if (s_id == MEM_ALLOC) {
    800028bc:	00100793          	li	a5,1
    800028c0:	06f98663          	beq	s3,a5,8000292c <handleSupervisorTrap+0x284>
        } else if (s_id == MEM_FREE) {
    800028c4:	00200793          	li	a5,2
    800028c8:	08f98663          	beq	s3,a5,80002954 <handleSupervisorTrap+0x2ac>
        } else if (s_id == THREAD_CREATE) {
    800028cc:	01100793          	li	a5,17
    800028d0:	08f98e63          	beq	s3,a5,8000296c <handleSupervisorTrap+0x2c4>
        } else if (s_id == THREAD_EXIT)
    800028d4:	01200793          	li	a5,18
    800028d8:	0af98863          	beq	s3,a5,80002988 <handleSupervisorTrap+0x2e0>
        else if (s_id == THREAD_DISPATCH) {
    800028dc:	01300793          	li	a5,19
    800028e0:	0af98a63          	beq	s3,a5,80002994 <handleSupervisorTrap+0x2ec>
        } else if (s_id == SEM_OPEN) {
    800028e4:	02100793          	li	a5,33
    800028e8:	0af98e63          	beq	s3,a5,800029a4 <handleSupervisorTrap+0x2fc>
        } else if (s_id == SEM_CLOSE) {
    800028ec:	02200793          	li	a5,34
    800028f0:	0cf98463          	beq	s3,a5,800029b8 <handleSupervisorTrap+0x310>
        } else if (s_id == SEM_WAIT) {
    800028f4:	02300793          	li	a5,35
    800028f8:	0ef98263          	beq	s3,a5,800029dc <handleSupervisorTrap+0x334>
        } else if (s_id == SEM_SIGNAL) {
    800028fc:	02400793          	li	a5,36
    80002900:	0ef98663          	beq	s3,a5,800029ec <handleSupervisorTrap+0x344>
        } else if (s_id == SW_USR) {
    80002904:	10000793          	li	a5,256
    80002908:	0ef98a63          	beq	s3,a5,800029fc <handleSupervisorTrap+0x354>
        } else if (s_id == PUTC) {
    8000290c:	04200793          	li	a5,66
    80002910:	0ef98e63          	beq	s3,a5,80002a0c <handleSupervisorTrap+0x364>
        } else if (s_id == GETC) {
    80002914:	04100793          	li	a5,65
    80002918:	10f98463          	beq	s3,a5,80002a20 <handleSupervisorTrap+0x378>
        } else if (s_id == TIME_SLEEP) {
    8000291c:	03100793          	li	a5,49
    80002920:	10f98663          	beq	s3,a5,80002a2c <handleSupervisorTrap+0x384>
    uint64 ret_value = 0;
    80002924:	00000513          	li	a0,0
    80002928:	0180006f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) MemoryAllocator::getInstance().mem_alloc((size_t) a1);
    8000292c:	00001097          	auipc	ra,0x1
    80002930:	af0080e7          	jalr	-1296(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002934:	000a0593          	mv	a1,s4
    80002938:	00001097          	auipc	ra,0x1
    8000293c:	b40080e7          	jalr	-1216(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
        Riscv::w_sstatus(sstatus);
    80002940:	f7043783          	ld	a5,-144(s0)
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002944:	10079073          	csrw	sstatus,a5
        Riscv::w_sepc(sepc);
    80002948:	f6843783          	ld	a5,-152(s0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    8000294c:	14179073          	csrw	sepc,a5
        return ret_value;
    80002950:	dfdff06f          	j	8000274c <handleSupervisorTrap+0xa4>
            ret_value = (uint64) MemoryAllocator::getInstance().mem_free(a1);
    80002954:	00001097          	auipc	ra,0x1
    80002958:	ac8080e7          	jalr	-1336(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    8000295c:	000a0593          	mv	a1,s4
    80002960:	00001097          	auipc	ra,0x1
    80002964:	bd0080e7          	jalr	-1072(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
    80002968:	fd9ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) _thread::create_thread((_thread **) a1, (_thread::Task) a2, a3, (uint64 *) a4);
    8000296c:	000b8693          	mv	a3,s7
    80002970:	000b0613          	mv	a2,s6
    80002974:	000a8593          	mv	a1,s5
    80002978:	000a0513          	mv	a0,s4
    8000297c:	fffff097          	auipc	ra,0xfffff
    80002980:	eac080e7          	jalr	-340(ra) # 80001828 <_ZN7_thread13create_threadEPPS_PFvPvES2_Pm>
    80002984:	fbdff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) _thread::exit_thread();
    80002988:	fffff097          	auipc	ra,0xfffff
    8000298c:	f60080e7          	jalr	-160(ra) # 800018e8 <_ZN7_thread11exit_threadEv>
    80002990:	fb1ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            _thread::dispatch();
    80002994:	fffff097          	auipc	ra,0xfffff
    80002998:	dd8080e7          	jalr	-552(ra) # 8000176c <_ZN7_thread8dispatchEv>
    uint64 ret_value = 0;
    8000299c:	00000513          	li	a0,0
    800029a0:	fa1ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) _sem::open_sem((_sem **) a1, (unsigned int) ((uint64) a2));
    800029a4:	000a859b          	sext.w	a1,s5
    800029a8:	000a0513          	mv	a0,s4
    800029ac:	00000097          	auipc	ra,0x0
    800029b0:	1f8080e7          	jalr	504(ra) # 80002ba4 <_ZN4_sem8open_semEPPS_j>
    800029b4:	f8dff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ((sem_t) a1)->close_sem();
    800029b8:	000a0513          	mv	a0,s4
    800029bc:	00000097          	auipc	ra,0x0
    800029c0:	29c080e7          	jalr	668(ra) # 80002c58 <_ZN4_sem9close_semEv>
            ret_value = MemoryAllocator::getInstance().mem_free((sem_t) a1);
    800029c4:	00001097          	auipc	ra,0x1
    800029c8:	a58080e7          	jalr	-1448(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    800029cc:	000a0593          	mv	a1,s4
    800029d0:	00001097          	auipc	ra,0x1
    800029d4:	b60080e7          	jalr	-1184(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
    800029d8:	f69ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) ((sem_t) a1)->wait_sem();
    800029dc:	000a0513          	mv	a0,s4
    800029e0:	00000097          	auipc	ra,0x0
    800029e4:	3f4080e7          	jalr	1012(ra) # 80002dd4 <_ZN4_sem8wait_semEv>
    800029e8:	f59ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) ((sem_t) a1)->signal_sem();
    800029ec:	000a0513          	mv	a0,s4
    800029f0:	00000097          	auipc	ra,0x0
    800029f4:	340080e7          	jalr	832(ra) # 80002d30 <_ZN4_sem10signal_semEv>
    800029f8:	f49ff06f          	j	80002940 <handleSupervisorTrap+0x298>
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800029fc:	00200793          	li	a5,2
    80002a00:	1007a073          	csrs	sstatus,a5
    uint64 ret_value = 0;
    80002a04:	00000513          	li	a0,0
}
    80002a08:	f39ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            IO::_putc((uint64) a1);
    80002a0c:	0ffa7513          	andi	a0,s4,255
    80002a10:	00000097          	auipc	ra,0x0
    80002a14:	764080e7          	jalr	1892(ra) # 80003174 <_ZN2IO5_putcEc>
    uint64 ret_value = 0;
    80002a18:	00000513          	li	a0,0
    80002a1c:	f25ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) IO::_getc();
    80002a20:	00000097          	auipc	ra,0x0
    80002a24:	6e4080e7          	jalr	1764(ra) # 80003104 <_ZN2IO5_getcEv>
    80002a28:	f19ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            ret_value = (uint64) SleepQueue::getInstance().insert((time_t) a1);
    80002a2c:	00000097          	auipc	ra,0x0
    80002a30:	908080e7          	jalr	-1784(ra) # 80002334 <_ZN10SleepQueue11getInstanceEv>
    80002a34:	000a0593          	mv	a1,s4
    80002a38:	00000097          	auipc	ra,0x0
    80002a3c:	998080e7          	jalr	-1640(ra) # 800023d0 <_ZN10SleepQueue6insertEm>
    80002a40:	f01ff06f          	j	80002940 <handleSupervisorTrap+0x298>
            while ((*((char *) CONSOLE_STATUS) & CONSOLE_TX_STATUS_BIT) && !IO::Output.is_empty()) {
    80002a44:	00009797          	auipc	a5,0x9
    80002a48:	fac7b783          	ld	a5,-84(a5) # 8000b9f0 <_GLOBAL_OFFSET_TABLE_+0x18>
    80002a4c:	0007b783          	ld	a5,0(a5)
    80002a50:	0007c783          	lbu	a5,0(a5)
    80002a54:	0207f793          	andi	a5,a5,32
    80002a58:	02078c63          	beqz	a5,80002a90 <handleSupervisorTrap+0x3e8>
    80002a5c:	00009797          	auipc	a5,0x9
    80002a60:	f8c7b783          	ld	a5,-116(a5) # 8000b9e8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002a64:	0107a783          	lw	a5,16(a5)
    80002a68:	02078463          	beqz	a5,80002a90 <handleSupervisorTrap+0x3e8>
                char c = IO::Output.get();
    80002a6c:	00009517          	auipc	a0,0x9
    80002a70:	f7c53503          	ld	a0,-132(a0) # 8000b9e8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002a74:	00000097          	auipc	ra,0x0
    80002a78:	64c080e7          	jalr	1612(ra) # 800030c0 <_ZN8IOBuffer3getEv>
                *(volatile char *) CONSOLE_TX_DATA = c;
    80002a7c:	00009797          	auipc	a5,0x9
    80002a80:	f9c7b783          	ld	a5,-100(a5) # 8000ba18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80002a84:	0007b783          	ld	a5,0(a5)
    80002a88:	00a78023          	sb	a0,0(a5)
            while ((*((char *) CONSOLE_STATUS) & CONSOLE_TX_STATUS_BIT) && !IO::Output.is_empty()) {
    80002a8c:	fb9ff06f          	j	80002a44 <handleSupervisorTrap+0x39c>
    __asm__ volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80002a90:	00200793          	li	a5,2
    80002a94:	1447b073          	csrc	sip,a5
            SleepQueue::getInstance().update();
    80002a98:	00000097          	auipc	ra,0x0
    80002a9c:	89c080e7          	jalr	-1892(ra) # 80002334 <_ZN10SleepQueue11getInstanceEv>
    80002aa0:	00000097          	auipc	ra,0x0
    80002aa4:	9c0080e7          	jalr	-1600(ra) # 80002460 <_ZN10SleepQueue6updateEv>
            _thread::timeSliceCounter++;
    80002aa8:	00009717          	auipc	a4,0x9
    80002aac:	f9073703          	ld	a4,-112(a4) # 8000ba38 <_GLOBAL_OFFSET_TABLE_+0x60>
    80002ab0:	00073783          	ld	a5,0(a4)
    80002ab4:	00178793          	addi	a5,a5,1
    80002ab8:	00f73023          	sd	a5,0(a4)
            if (_thread::timeSliceCounter >= _thread::running->getTimeSlice()) {
    80002abc:	00009717          	auipc	a4,0x9
    80002ac0:	f4473703          	ld	a4,-188(a4) # 8000ba00 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002ac4:	00073703          	ld	a4,0(a4)
    uint64 getTimeSlice() const {return timeSlice;}
    80002ac8:	00073703          	ld	a4,0(a4)
    80002acc:	00e7f663          	bgeu	a5,a4,80002ad8 <handleSupervisorTrap+0x430>
    return ret_value;
    80002ad0:	00000513          	li	a0,0
    80002ad4:	c79ff06f          	j	8000274c <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002ad8:	141027f3          	csrr	a5,sepc
    80002adc:	f8f43c23          	sd	a5,-104(s0)
    return sepc;
    80002ae0:	f9843483          	ld	s1,-104(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002ae4:	100027f3          	csrr	a5,sstatus
    80002ae8:	f8f43823          	sd	a5,-112(s0)
    return sstatus;
    80002aec:	f9043903          	ld	s2,-112(s0)
                _thread::timeSliceCounter = 0;
    80002af0:	00009797          	auipc	a5,0x9
    80002af4:	f487b783          	ld	a5,-184(a5) # 8000ba38 <_GLOBAL_OFFSET_TABLE_+0x60>
    80002af8:	0007b023          	sd	zero,0(a5)
                _thread::dispatch();
    80002afc:	fffff097          	auipc	ra,0xfffff
    80002b00:	c70080e7          	jalr	-912(ra) # 8000176c <_ZN7_thread8dispatchEv>
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002b04:	10091073          	csrw	sstatus,s2
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002b08:	14149073          	csrw	sepc,s1
    return ret_value;
    80002b0c:	00000513          	li	a0,0
}
    80002b10:	c3dff06f          	j	8000274c <handleSupervisorTrap+0xa4>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002b14:	141027f3          	csrr	a5,sepc
    80002b18:	faf43423          	sd	a5,-88(s0)
    return sepc;
    80002b1c:	fa843903          	ld	s2,-88(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002b20:	100027f3          	csrr	a5,sstatus
    80002b24:	faf43023          	sd	a5,-96(s0)
    return sstatus;
    80002b28:	fa043483          	ld	s1,-96(s0)
        if (plic_claim() == CONSOLE_IRQ) {
    80002b2c:	00005097          	auipc	ra,0x5
    80002b30:	ae8080e7          	jalr	-1304(ra) # 80007614 <plic_claim>
    80002b34:	00a00793          	li	a5,10
    80002b38:	00f50a63          	beq	a0,a5,80002b4c <handleSupervisorTrap+0x4a4>
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002b3c:	14191073          	csrw	sepc,s2
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002b40:	10049073          	csrw	sstatus,s1
    return ret_value;
    80002b44:	00000513          	li	a0,0
}
    80002b48:	c05ff06f          	j	8000274c <handleSupervisorTrap+0xa4>
            if ((*((char *) CONSOLE_STATUS) & CONSOLE_RX_STATUS_BIT)) {
    80002b4c:	00009797          	auipc	a5,0x9
    80002b50:	ea47b783          	ld	a5,-348(a5) # 8000b9f0 <_GLOBAL_OFFSET_TABLE_+0x18>
    80002b54:	0007b783          	ld	a5,0(a5)
    80002b58:	0007c783          	lbu	a5,0(a5)
    80002b5c:	0017f793          	andi	a5,a5,1
    80002b60:	00079a63          	bnez	a5,80002b74 <handleSupervisorTrap+0x4cc>
            plic_complete(CONSOLE_IRQ);
    80002b64:	00a00513          	li	a0,10
    80002b68:	00005097          	auipc	ra,0x5
    80002b6c:	ae4080e7          	jalr	-1308(ra) # 8000764c <plic_complete>
    80002b70:	fcdff06f          	j	80002b3c <handleSupervisorTrap+0x494>
                volatile char c = *(char *) CONSOLE_RX_DATA;
    80002b74:	00009797          	auipc	a5,0x9
    80002b78:	e6c7b783          	ld	a5,-404(a5) # 8000b9e0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80002b7c:	0007b783          	ld	a5,0(a5)
    80002b80:	0007c783          	lbu	a5,0(a5)
    80002b84:	f6f403a3          	sb	a5,-153(s0)
                IO::Input.put(c);
    80002b88:	f6744583          	lbu	a1,-153(s0)
    80002b8c:	0ff5f593          	andi	a1,a1,255
    80002b90:	00009517          	auipc	a0,0x9
    80002b94:	e9853503          	ld	a0,-360(a0) # 8000ba28 <_GLOBAL_OFFSET_TABLE_+0x50>
    80002b98:	00000097          	auipc	ra,0x0
    80002b9c:	59c080e7          	jalr	1436(ra) # 80003134 <_ZN8IOBuffer3putEc>
    80002ba0:	fc5ff06f          	j	80002b64 <handleSupervisorTrap+0x4bc>

0000000080002ba4 <_ZN4_sem8open_semEPPS_j>:
// Created by os on 5/16/24.
//
extern "C" void halt();
#include "../h/_sem.hpp"

int _sem::open_sem(sem_t* handle, uint32 init) {
    80002ba4:	fe010113          	addi	sp,sp,-32
    80002ba8:	00113c23          	sd	ra,24(sp)
    80002bac:	00813823          	sd	s0,16(sp)
    80002bb0:	00913423          	sd	s1,8(sp)
    80002bb4:	01213023          	sd	s2,0(sp)
    80002bb8:	02010413          	addi	s0,sp,32
    80002bbc:	00050493          	mv	s1,a0
    80002bc0:	00058913          	mv	s2,a1
    int signal_sem();
    int timedwait_sem(time_t);
    int trywait_sem();
    void *operator new(size_t n)
    {
        return MemoryAllocator::getInstance().mem_alloc(n);
    80002bc4:	00001097          	auipc	ra,0x1
    80002bc8:	858080e7          	jalr	-1960(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002bcc:	01800593          	li	a1,24
    80002bd0:	00001097          	auipc	ra,0x1
    80002bd4:	8a8080e7          	jalr	-1880(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
    }
protected:
    void block();
    void unblock();
private:
    _sem(uint32 val = 1) : val(val){}
    80002bd8:	01252023          	sw	s2,0(a0)
    };

    Node* head = nullptr;
    Node* tail = nullptr;

    Dequeue() = default;
    80002bdc:	00053423          	sd	zero,8(a0)
    80002be0:	00053823          	sd	zero,16(a0)
    auto sem_cr = new _sem(init);
    if (handle != nullptr) *handle = sem_cr;
    80002be4:	02048263          	beqz	s1,80002c08 <_ZN4_sem8open_semEPPS_j+0x64>
    80002be8:	00a4b023          	sd	a0,0(s1)
    else return -1;
    return 0;
    80002bec:	00000513          	li	a0,0
}
    80002bf0:	01813083          	ld	ra,24(sp)
    80002bf4:	01013403          	ld	s0,16(sp)
    80002bf8:	00813483          	ld	s1,8(sp)
    80002bfc:	00013903          	ld	s2,0(sp)
    80002c00:	02010113          	addi	sp,sp,32
    80002c04:	00008067          	ret
    else return -1;
    80002c08:	fff00513          	li	a0,-1
    80002c0c:	fe5ff06f          	j	80002bf0 <_ZN4_sem8open_semEPPS_j+0x4c>

0000000080002c10 <_ZN4_sem13timedwait_semEm>:
    if (blocked.front() != nullptr) unblock();
    else ++val;
    return 0;
}

int _sem::timedwait_sem(time_t) {
    80002c10:	ff010113          	addi	sp,sp,-16
    80002c14:	00813423          	sd	s0,8(sp)
    80002c18:	01010413          	addi	s0,sp,16
    return 0;
}
    80002c1c:	00000513          	li	a0,0
    80002c20:	00813403          	ld	s0,8(sp)
    80002c24:	01010113          	addi	sp,sp,16
    80002c28:	00008067          	ret

0000000080002c2c <_ZN4_sem11trywait_semEv>:

int _sem::trywait_sem() {
    80002c2c:	ff010113          	addi	sp,sp,-16
    80002c30:	00813423          	sd	s0,8(sp)
    80002c34:	01010413          	addi	s0,sp,16
    if(val == 0) return 0;
    80002c38:	00052783          	lw	a5,0(a0)
    80002c3c:	00079a63          	bnez	a5,80002c50 <_ZN4_sem11trywait_semEv+0x24>
    80002c40:	00000513          	li	a0,0
    else if(val > 0) return 1;
    return -1;
}
    80002c44:	00813403          	ld	s0,8(sp)
    80002c48:	01010113          	addi	sp,sp,16
    80002c4c:	00008067          	ret
    else if(val > 0) return 1;
    80002c50:	00100513          	li	a0,1
    80002c54:	ff1ff06f          	j	80002c44 <_ZN4_sem11trywait_semEv+0x18>

0000000080002c58 <_ZN4_sem9close_semEv>:
int _sem::close_sem() {
    80002c58:	fe010113          	addi	sp,sp,-32
    80002c5c:	00113c23          	sd	ra,24(sp)
    80002c60:	00813823          	sd	s0,16(sp)
    80002c64:	00913423          	sd	s1,8(sp)
    80002c68:	01213023          	sd	s2,0(sp)
    80002c6c:	02010413          	addi	s0,sp,32
    80002c70:	00050913          	mv	s2,a0
    while (blocked.front() != nullptr)
    80002c74:	00890493          	addi	s1,s2,8
    80002c78:	00048513          	mv	a0,s1
    80002c7c:	00000097          	auipc	ra,0x0
    80002c80:	19c080e7          	jalr	412(ra) # 80002e18 <_ZNK7DequeueI7_threadE5frontEv>
    80002c84:	02050c63          	beqz	a0,80002cbc <_ZN4_sem9close_semEv+0x64>
        _thread* t = blocked.pop_front();
    80002c88:	00048513          	mv	a0,s1
    80002c8c:	00000097          	auipc	ra,0x0
    80002c90:	1b0080e7          	jalr	432(ra) # 80002e3c <_ZN7DequeueI7_threadE9pop_frontEv>
    80002c94:	00050493          	mv	s1,a0
        this->state = ThreadState::READY;
    80002c98:	00100793          	li	a5,1
    80002c9c:	00f52423          	sw	a5,8(a0)
        t->wait_returns_error = true;
    80002ca0:	04f50423          	sb	a5,72(a0)
        Scheduler::getInstance().put(t);
    80002ca4:	00000097          	auipc	ra,0x0
    80002ca8:	278080e7          	jalr	632(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    80002cac:	00048513          	mv	a0,s1
    80002cb0:	00000097          	auipc	ra,0x0
    80002cb4:	308080e7          	jalr	776(ra) # 80002fb8 <_ZN9Scheduler3putEP7_thread>
    while (blocked.front() != nullptr)
    80002cb8:	fbdff06f          	j	80002c74 <_ZN4_sem9close_semEv+0x1c>
}
    80002cbc:	00000513          	li	a0,0
    80002cc0:	01813083          	ld	ra,24(sp)
    80002cc4:	01013403          	ld	s0,16(sp)
    80002cc8:	00813483          	ld	s1,8(sp)
    80002ccc:	00013903          	ld	s2,0(sp)
    80002cd0:	02010113          	addi	sp,sp,32
    80002cd4:	00008067          	ret

0000000080002cd8 <_ZN4_sem7unblockEv>:
void _sem::unblock() {
    80002cd8:	fe010113          	addi	sp,sp,-32
    80002cdc:	00113c23          	sd	ra,24(sp)
    80002ce0:	00813823          	sd	s0,16(sp)
    80002ce4:	00913423          	sd	s1,8(sp)
    80002ce8:	02010413          	addi	s0,sp,32
    _thread* t = blocked.pop_front();
    80002cec:	00850513          	addi	a0,a0,8
    80002cf0:	00000097          	auipc	ra,0x0
    80002cf4:	14c080e7          	jalr	332(ra) # 80002e3c <_ZN7DequeueI7_threadE9pop_frontEv>
    if(t!=nullptr){
    80002cf8:	02050263          	beqz	a0,80002d1c <_ZN4_sem7unblockEv+0x44>
    80002cfc:	00050493          	mv	s1,a0
    80002d00:	00100793          	li	a5,1
    80002d04:	00f52423          	sw	a5,8(a0)
        Scheduler::getInstance().put(t);
    80002d08:	00000097          	auipc	ra,0x0
    80002d0c:	214080e7          	jalr	532(ra) # 80002f1c <_ZN9Scheduler11getInstanceEv>
    80002d10:	00048513          	mv	a0,s1
    80002d14:	00000097          	auipc	ra,0x0
    80002d18:	2a4080e7          	jalr	676(ra) # 80002fb8 <_ZN9Scheduler3putEP7_thread>
}
    80002d1c:	01813083          	ld	ra,24(sp)
    80002d20:	01013403          	ld	s0,16(sp)
    80002d24:	00813483          	ld	s1,8(sp)
    80002d28:	02010113          	addi	sp,sp,32
    80002d2c:	00008067          	ret

0000000080002d30 <_ZN4_sem10signal_semEv>:
int _sem::signal_sem() {
    80002d30:	fe010113          	addi	sp,sp,-32
    80002d34:	00113c23          	sd	ra,24(sp)
    80002d38:	00813823          	sd	s0,16(sp)
    80002d3c:	00913423          	sd	s1,8(sp)
    80002d40:	02010413          	addi	s0,sp,32
    80002d44:	00050493          	mv	s1,a0
    if (blocked.front() != nullptr) unblock();
    80002d48:	00850513          	addi	a0,a0,8
    80002d4c:	00000097          	auipc	ra,0x0
    80002d50:	0cc080e7          	jalr	204(ra) # 80002e18 <_ZNK7DequeueI7_threadE5frontEv>
    80002d54:	02050463          	beqz	a0,80002d7c <_ZN4_sem10signal_semEv+0x4c>
    80002d58:	00048513          	mv	a0,s1
    80002d5c:	00000097          	auipc	ra,0x0
    80002d60:	f7c080e7          	jalr	-132(ra) # 80002cd8 <_ZN4_sem7unblockEv>
}
    80002d64:	00000513          	li	a0,0
    80002d68:	01813083          	ld	ra,24(sp)
    80002d6c:	01013403          	ld	s0,16(sp)
    80002d70:	00813483          	ld	s1,8(sp)
    80002d74:	02010113          	addi	sp,sp,32
    80002d78:	00008067          	ret
    else ++val;
    80002d7c:	0004a783          	lw	a5,0(s1)
    80002d80:	0017879b          	addiw	a5,a5,1
    80002d84:	00f4a023          	sw	a5,0(s1)
    80002d88:	fddff06f          	j	80002d64 <_ZN4_sem10signal_semEv+0x34>

0000000080002d8c <_ZN4_sem5blockEv>:
void _sem::block() {
    80002d8c:	ff010113          	addi	sp,sp,-16
    80002d90:	00113423          	sd	ra,8(sp)
    80002d94:	00813023          	sd	s0,0(sp)
    80002d98:	01010413          	addi	s0,sp,16
    _thread::running->block();
    80002d9c:	00009797          	auipc	a5,0x9
    80002da0:	c647b783          	ld	a5,-924(a5) # 8000ba00 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002da4:	0007b583          	ld	a1,0(a5)
        this->state = ThreadState::BLOCKED;
    80002da8:	00400793          	li	a5,4
    80002dac:	00f5a423          	sw	a5,8(a1)
    blocked.push_back(_thread::running);
    80002db0:	00850513          	addi	a0,a0,8
    80002db4:	00000097          	auipc	ra,0x0
    80002db8:	0f8080e7          	jalr	248(ra) # 80002eac <_ZN7DequeueI7_threadE9push_backEPS0_>
    _thread::dispatch();
    80002dbc:	fffff097          	auipc	ra,0xfffff
    80002dc0:	9b0080e7          	jalr	-1616(ra) # 8000176c <_ZN7_thread8dispatchEv>
}
    80002dc4:	00813083          	ld	ra,8(sp)
    80002dc8:	00013403          	ld	s0,0(sp)
    80002dcc:	01010113          	addi	sp,sp,16
    80002dd0:	00008067          	ret

0000000080002dd4 <_ZN4_sem8wait_semEv>:
    if (val == 0) block();
    80002dd4:	00052783          	lw	a5,0(a0)
    80002dd8:	00078a63          	beqz	a5,80002dec <_ZN4_sem8wait_semEv+0x18>
    else --val;
    80002ddc:	fff7879b          	addiw	a5,a5,-1
    80002de0:	00f52023          	sw	a5,0(a0)
}
    80002de4:	00000513          	li	a0,0
    80002de8:	00008067          	ret
int _sem::wait_sem() {
    80002dec:	ff010113          	addi	sp,sp,-16
    80002df0:	00113423          	sd	ra,8(sp)
    80002df4:	00813023          	sd	s0,0(sp)
    80002df8:	01010413          	addi	s0,sp,16
    if (val == 0) block();
    80002dfc:	00000097          	auipc	ra,0x0
    80002e00:	f90080e7          	jalr	-112(ra) # 80002d8c <_ZN4_sem5blockEv>
}
    80002e04:	00000513          	li	a0,0
    80002e08:	00813083          	ld	ra,8(sp)
    80002e0c:	00013403          	ld	s0,0(sp)
    80002e10:	01010113          	addi	sp,sp,16
    80002e14:	00008067          	ret

0000000080002e18 <_ZNK7DequeueI7_threadE5frontEv>:
    delete node;
    return data;
}

template<typename T>
T* Dequeue<T>::front() const
    80002e18:	ff010113          	addi	sp,sp,-16
    80002e1c:	00813423          	sd	s0,8(sp)
    80002e20:	01010413          	addi	s0,sp,16
{
    if (this->head == nullptr)
    80002e24:	00053503          	ld	a0,0(a0)
    80002e28:	00050463          	beqz	a0,80002e30 <_ZNK7DequeueI7_threadE5frontEv+0x18>
        return nullptr;
    else
        return this->head->data;
    80002e2c:	00853503          	ld	a0,8(a0)
}
    80002e30:	00813403          	ld	s0,8(sp)
    80002e34:	01010113          	addi	sp,sp,16
    80002e38:	00008067          	ret

0000000080002e3c <_ZN7DequeueI7_threadE9pop_frontEv>:
T* Dequeue<T>::pop_front()
    80002e3c:	fe010113          	addi	sp,sp,-32
    80002e40:	00113c23          	sd	ra,24(sp)
    80002e44:	00813823          	sd	s0,16(sp)
    80002e48:	00913423          	sd	s1,8(sp)
    80002e4c:	01213023          	sd	s2,0(sp)
    80002e50:	02010413          	addi	s0,sp,32
    if (this->head == nullptr)
    80002e54:	00053483          	ld	s1,0(a0)
    80002e58:	04048663          	beqz	s1,80002ea4 <_ZN7DequeueI7_threadE9pop_frontEv+0x68>
    this->head = this->head->next;
    80002e5c:	0004b783          	ld	a5,0(s1)
    80002e60:	00f53023          	sd	a5,0(a0)
    if (this->head == nullptr)
    80002e64:	02078c63          	beqz	a5,80002e9c <_ZN7DequeueI7_threadE9pop_frontEv+0x60>
    T* data = node->data;
    80002e68:	0084b903          	ld	s2,8(s1)
            MemoryAllocator::getInstance().mem_free(p);
    80002e6c:	00000097          	auipc	ra,0x0
    80002e70:	5b0080e7          	jalr	1456(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002e74:	00048593          	mv	a1,s1
    80002e78:	00000097          	auipc	ra,0x0
    80002e7c:	6b8080e7          	jalr	1720(ra) # 80003530 <_ZN15MemoryAllocator8mem_freeEPv>
}
    80002e80:	00090513          	mv	a0,s2
    80002e84:	01813083          	ld	ra,24(sp)
    80002e88:	01013403          	ld	s0,16(sp)
    80002e8c:	00813483          	ld	s1,8(sp)
    80002e90:	00013903          	ld	s2,0(sp)
    80002e94:	02010113          	addi	sp,sp,32
    80002e98:	00008067          	ret
        this->tail = nullptr;
    80002e9c:	00053423          	sd	zero,8(a0)
    80002ea0:	fc9ff06f          	j	80002e68 <_ZN7DequeueI7_threadE9pop_frontEv+0x2c>
        return nullptr;
    80002ea4:	00048913          	mv	s2,s1
    80002ea8:	fd9ff06f          	j	80002e80 <_ZN7DequeueI7_threadE9pop_frontEv+0x44>

0000000080002eac <_ZN7DequeueI7_threadE9push_backEPS0_>:
void Dequeue<T>::push_back(T* element)
    80002eac:	fe010113          	addi	sp,sp,-32
    80002eb0:	00113c23          	sd	ra,24(sp)
    80002eb4:	00813823          	sd	s0,16(sp)
    80002eb8:	00913423          	sd	s1,8(sp)
    80002ebc:	01213023          	sd	s2,0(sp)
    80002ec0:	02010413          	addi	s0,sp,32
    80002ec4:	00050493          	mv	s1,a0
    80002ec8:	00058913          	mv	s2,a1
            return MemoryAllocator::getInstance().mem_alloc(n);
    80002ecc:	00000097          	auipc	ra,0x0
    80002ed0:	550080e7          	jalr	1360(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80002ed4:	01000593          	li	a1,16
    80002ed8:	00000097          	auipc	ra,0x0
    80002edc:	5a0080e7          	jalr	1440(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
            this->data = data;
    80002ee0:	01253423          	sd	s2,8(a0)
            this->next = next;
    80002ee4:	00053023          	sd	zero,0(a0)
    if (this->tail != nullptr)
    80002ee8:	0084b783          	ld	a5,8(s1)
    80002eec:	02078263          	beqz	a5,80002f10 <_ZN7DequeueI7_threadE9push_backEPS0_+0x64>
        this->tail->next = node;
    80002ef0:	00a7b023          	sd	a0,0(a5)
        this->tail = node;
    80002ef4:	00a4b423          	sd	a0,8(s1)
}
    80002ef8:	01813083          	ld	ra,24(sp)
    80002efc:	01013403          	ld	s0,16(sp)
    80002f00:	00813483          	ld	s1,8(sp)
    80002f04:	00013903          	ld	s2,0(sp)
    80002f08:	02010113          	addi	sp,sp,32
    80002f0c:	00008067          	ret
        this->tail = this->head = node;
    80002f10:	00a4b023          	sd	a0,0(s1)
    80002f14:	00a4b423          	sd	a0,8(s1)
}
    80002f18:	fe1ff06f          	j	80002ef8 <_ZN7DequeueI7_threadE9push_backEPS0_+0x4c>

0000000080002f1c <_ZN9Scheduler11getInstanceEv>:
{
    readyThreadQueue.push_back(ccb);
    count++;
}

Scheduler &Scheduler::getInstance() {
    80002f1c:	ff010113          	addi	sp,sp,-16
    80002f20:	00813423          	sd	s0,8(sp)
    80002f24:	01010413          	addi	s0,sp,16
    static Scheduler s;
    80002f28:	00009797          	auipc	a5,0x9
    80002f2c:	b987c783          	lbu	a5,-1128(a5) # 8000bac0 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002f30:	00079863          	bnez	a5,80002f40 <_ZN9Scheduler11getInstanceEv+0x24>
    80002f34:	00100793          	li	a5,1
    80002f38:	00009717          	auipc	a4,0x9
    80002f3c:	b8f70423          	sb	a5,-1144(a4) # 8000bac0 <_ZGVZN9Scheduler11getInstanceEvE1s>
    return s;
}
    80002f40:	00009517          	auipc	a0,0x9
    80002f44:	b8850513          	addi	a0,a0,-1144 # 8000bac8 <_ZZN9Scheduler11getInstanceEvE1s>
    80002f48:	00813403          	ld	s0,8(sp)
    80002f4c:	01010113          	addi	sp,sp,16
    80002f50:	00008067          	ret

0000000080002f54 <_ZN9Scheduler13numOfElementsEv>:

bool Scheduler::isEmpty() {
    return readyThreadQueue.front()==nullptr;
}

int Scheduler::numOfElements() {
    80002f54:	ff010113          	addi	sp,sp,-16
    80002f58:	00813423          	sd	s0,8(sp)
    80002f5c:	01010413          	addi	s0,sp,16
    return count;
}
    80002f60:	00009517          	auipc	a0,0x9
    80002f64:	b6c52503          	lw	a0,-1172(a0) # 8000bacc <_ZN9Scheduler5countE>
    80002f68:	00813403          	ld	s0,8(sp)
    80002f6c:	01010113          	addi	sp,sp,16
    80002f70:	00008067          	ret

0000000080002f74 <_ZN9Scheduler3getEv>:
{
    80002f74:	ff010113          	addi	sp,sp,-16
    80002f78:	00113423          	sd	ra,8(sp)
    80002f7c:	00813023          	sd	s0,0(sp)
    80002f80:	01010413          	addi	s0,sp,16
    count--;
    80002f84:	00009717          	auipc	a4,0x9
    80002f88:	b3c70713          	addi	a4,a4,-1220 # 8000bac0 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002f8c:	00c72783          	lw	a5,12(a4)
    80002f90:	fff7879b          	addiw	a5,a5,-1
    80002f94:	00f72623          	sw	a5,12(a4)
    return readyThreadQueue.pop_front();
    80002f98:	00009517          	auipc	a0,0x9
    80002f9c:	b3850513          	addi	a0,a0,-1224 # 8000bad0 <_ZN9Scheduler16readyThreadQueueE>
    80002fa0:	00000097          	auipc	ra,0x0
    80002fa4:	e9c080e7          	jalr	-356(ra) # 80002e3c <_ZN7DequeueI7_threadE9pop_frontEv>
}
    80002fa8:	00813083          	ld	ra,8(sp)
    80002fac:	00013403          	ld	s0,0(sp)
    80002fb0:	01010113          	addi	sp,sp,16
    80002fb4:	00008067          	ret

0000000080002fb8 <_ZN9Scheduler3putEP7_thread>:
{
    80002fb8:	fe010113          	addi	sp,sp,-32
    80002fbc:	00113c23          	sd	ra,24(sp)
    80002fc0:	00813823          	sd	s0,16(sp)
    80002fc4:	00913423          	sd	s1,8(sp)
    80002fc8:	02010413          	addi	s0,sp,32
    80002fcc:	00050593          	mv	a1,a0
    readyThreadQueue.push_back(ccb);
    80002fd0:	00009497          	auipc	s1,0x9
    80002fd4:	af048493          	addi	s1,s1,-1296 # 8000bac0 <_ZGVZN9Scheduler11getInstanceEvE1s>
    80002fd8:	00009517          	auipc	a0,0x9
    80002fdc:	af850513          	addi	a0,a0,-1288 # 8000bad0 <_ZN9Scheduler16readyThreadQueueE>
    80002fe0:	00000097          	auipc	ra,0x0
    80002fe4:	ecc080e7          	jalr	-308(ra) # 80002eac <_ZN7DequeueI7_threadE9push_backEPS0_>
    count++;
    80002fe8:	00c4a783          	lw	a5,12(s1)
    80002fec:	0017879b          	addiw	a5,a5,1
    80002ff0:	00f4a623          	sw	a5,12(s1)
}
    80002ff4:	01813083          	ld	ra,24(sp)
    80002ff8:	01013403          	ld	s0,16(sp)
    80002ffc:	00813483          	ld	s1,8(sp)
    80003000:	02010113          	addi	sp,sp,32
    80003004:	00008067          	ret

0000000080003008 <_ZN9Scheduler7isEmptyEv>:
bool Scheduler::isEmpty() {
    80003008:	ff010113          	addi	sp,sp,-16
    8000300c:	00113423          	sd	ra,8(sp)
    80003010:	00813023          	sd	s0,0(sp)
    80003014:	01010413          	addi	s0,sp,16
    return readyThreadQueue.front()==nullptr;
    80003018:	00009517          	auipc	a0,0x9
    8000301c:	ab850513          	addi	a0,a0,-1352 # 8000bad0 <_ZN9Scheduler16readyThreadQueueE>
    80003020:	00000097          	auipc	ra,0x0
    80003024:	df8080e7          	jalr	-520(ra) # 80002e18 <_ZNK7DequeueI7_threadE5frontEv>
}
    80003028:	00153513          	seqz	a0,a0
    8000302c:	00813083          	ld	ra,8(sp)
    80003030:	00013403          	ld	s0,0(sp)
    80003034:	01010113          	addi	sp,sp,16
    80003038:	00008067          	ret

000000008000303c <_ZN8IOBuffer4initEv>:
#include "../h/_console.hpp"

IOBuffer IO::Input{};
IOBuffer IO::Output{};

void IOBuffer::init() {
    8000303c:	fe010113          	addi	sp,sp,-32
    80003040:	00113c23          	sd	ra,24(sp)
    80003044:	00813823          	sd	s0,16(sp)
    80003048:	00913423          	sd	s1,8(sp)
    8000304c:	02010413          	addi	s0,sp,32
    80003050:	00050493          	mv	s1,a0
    this->buffer.init();
    80003054:	00000097          	auipc	ra,0x0
    80003058:	1a0080e7          	jalr	416(ra) # 800031f4 <_ZN14CircularBufferIcE4initEv>
    empty->open_sem(&empty,0);
    8000305c:	00000593          	li	a1,0
    80003060:	01848513          	addi	a0,s1,24
    80003064:	00000097          	auipc	ra,0x0
    80003068:	b40080e7          	jalr	-1216(ra) # 80002ba4 <_ZN4_sem8open_semEPPS_j>
}
    8000306c:	01813083          	ld	ra,24(sp)
    80003070:	01013403          	ld	s0,16(sp)
    80003074:	00813483          	ld	s1,8(sp)
    80003078:	02010113          	addi	sp,sp,32
    8000307c:	00008067          	ret

0000000080003080 <_ZN2IO4initEv>:
    empty->wait_sem();
    char ret = this->buffer.get();
    return ret;
}

void IO::init() {
    80003080:	ff010113          	addi	sp,sp,-16
    80003084:	00113423          	sd	ra,8(sp)
    80003088:	00813023          	sd	s0,0(sp)
    8000308c:	01010413          	addi	s0,sp,16
    Input.init();
    80003090:	00009517          	auipc	a0,0x9
    80003094:	a5050513          	addi	a0,a0,-1456 # 8000bae0 <_ZN2IO5InputE>
    80003098:	00000097          	auipc	ra,0x0
    8000309c:	fa4080e7          	jalr	-92(ra) # 8000303c <_ZN8IOBuffer4initEv>
    Output.init();
    800030a0:	00009517          	auipc	a0,0x9
    800030a4:	a6050513          	addi	a0,a0,-1440 # 8000bb00 <_ZN2IO6OutputE>
    800030a8:	00000097          	auipc	ra,0x0
    800030ac:	f94080e7          	jalr	-108(ra) # 8000303c <_ZN8IOBuffer4initEv>
}
    800030b0:	00813083          	ld	ra,8(sp)
    800030b4:	00013403          	ld	s0,0(sp)
    800030b8:	01010113          	addi	sp,sp,16
    800030bc:	00008067          	ret

00000000800030c0 <_ZN8IOBuffer3getEv>:
char IOBuffer::get() {
    800030c0:	fe010113          	addi	sp,sp,-32
    800030c4:	00113c23          	sd	ra,24(sp)
    800030c8:	00813823          	sd	s0,16(sp)
    800030cc:	00913423          	sd	s1,8(sp)
    800030d0:	02010413          	addi	s0,sp,32
    800030d4:	00050493          	mv	s1,a0
    empty->wait_sem();
    800030d8:	01853503          	ld	a0,24(a0)
    800030dc:	00000097          	auipc	ra,0x0
    800030e0:	cf8080e7          	jalr	-776(ra) # 80002dd4 <_ZN4_sem8wait_semEv>
    char ret = this->buffer.get();
    800030e4:	00048513          	mv	a0,s1
    800030e8:	00000097          	auipc	ra,0x0
    800030ec:	164080e7          	jalr	356(ra) # 8000324c <_ZN14CircularBufferIcE3getEv>
}
    800030f0:	01813083          	ld	ra,24(sp)
    800030f4:	01013403          	ld	s0,16(sp)
    800030f8:	00813483          	ld	s1,8(sp)
    800030fc:	02010113          	addi	sp,sp,32
    80003100:	00008067          	ret

0000000080003104 <_ZN2IO5_getcEv>:

char IO::_getc() {
    80003104:	ff010113          	addi	sp,sp,-16
    80003108:	00113423          	sd	ra,8(sp)
    8000310c:	00813023          	sd	s0,0(sp)
    80003110:	01010413          	addi	s0,sp,16
    return Input.get();
    80003114:	00009517          	auipc	a0,0x9
    80003118:	9cc50513          	addi	a0,a0,-1588 # 8000bae0 <_ZN2IO5InputE>
    8000311c:	00000097          	auipc	ra,0x0
    80003120:	fa4080e7          	jalr	-92(ra) # 800030c0 <_ZN8IOBuffer3getEv>
}
    80003124:	00813083          	ld	ra,8(sp)
    80003128:	00013403          	ld	s0,0(sp)
    8000312c:	01010113          	addi	sp,sp,16
    80003130:	00008067          	ret

0000000080003134 <_ZN8IOBuffer3putEc>:
void IOBuffer::put(char c) {
    80003134:	fe010113          	addi	sp,sp,-32
    80003138:	00113c23          	sd	ra,24(sp)
    8000313c:	00813823          	sd	s0,16(sp)
    80003140:	00913423          	sd	s1,8(sp)
    80003144:	02010413          	addi	s0,sp,32
    80003148:	00050493          	mv	s1,a0
    this->buffer.put(c);
    8000314c:	00000097          	auipc	ra,0x0
    80003150:	1f4080e7          	jalr	500(ra) # 80003340 <_ZN14CircularBufferIcE3putEc>
    empty->signal_sem();
    80003154:	0184b503          	ld	a0,24(s1)
    80003158:	00000097          	auipc	ra,0x0
    8000315c:	bd8080e7          	jalr	-1064(ra) # 80002d30 <_ZN4_sem10signal_semEv>
}
    80003160:	01813083          	ld	ra,24(sp)
    80003164:	01013403          	ld	s0,16(sp)
    80003168:	00813483          	ld	s1,8(sp)
    8000316c:	02010113          	addi	sp,sp,32
    80003170:	00008067          	ret

0000000080003174 <_ZN2IO5_putcEc>:

void IO::_putc(char c) {
    80003174:	fe010113          	addi	sp,sp,-32
    80003178:	00113c23          	sd	ra,24(sp)
    8000317c:	00813823          	sd	s0,16(sp)
    80003180:	00913423          	sd	s1,8(sp)
    80003184:	02010413          	addi	s0,sp,32
    if (c == 127) {
    80003188:	07f00793          	li	a5,127
    8000318c:	02f50663          	beq	a0,a5,800031b8 <_ZN2IO5_putcEc+0x44>
    80003190:	00050593          	mv	a1,a0
        Output.put(8);
        Output.put(' ');
        Output.put(8);
    } else {
        Output.put(c);
    80003194:	00009517          	auipc	a0,0x9
    80003198:	96c50513          	addi	a0,a0,-1684 # 8000bb00 <_ZN2IO6OutputE>
    8000319c:	00000097          	auipc	ra,0x0
    800031a0:	f98080e7          	jalr	-104(ra) # 80003134 <_ZN8IOBuffer3putEc>
    }
}
    800031a4:	01813083          	ld	ra,24(sp)
    800031a8:	01013403          	ld	s0,16(sp)
    800031ac:	00813483          	ld	s1,8(sp)
    800031b0:	02010113          	addi	sp,sp,32
    800031b4:	00008067          	ret
        Output.put(8);
    800031b8:	00009497          	auipc	s1,0x9
    800031bc:	94848493          	addi	s1,s1,-1720 # 8000bb00 <_ZN2IO6OutputE>
    800031c0:	00800593          	li	a1,8
    800031c4:	00048513          	mv	a0,s1
    800031c8:	00000097          	auipc	ra,0x0
    800031cc:	f6c080e7          	jalr	-148(ra) # 80003134 <_ZN8IOBuffer3putEc>
        Output.put(' ');
    800031d0:	02000593          	li	a1,32
    800031d4:	00048513          	mv	a0,s1
    800031d8:	00000097          	auipc	ra,0x0
    800031dc:	f5c080e7          	jalr	-164(ra) # 80003134 <_ZN8IOBuffer3putEc>
        Output.put(8);
    800031e0:	00800593          	li	a1,8
    800031e4:	00048513          	mv	a0,s1
    800031e8:	00000097          	auipc	ra,0x0
    800031ec:	f4c080e7          	jalr	-180(ra) # 80003134 <_ZN8IOBuffer3putEc>
    800031f0:	fb5ff06f          	j	800031a4 <_ZN2IO5_putcEc+0x30>

00000000800031f4 <_ZN14CircularBufferIcE4initEv>:
    int size;
    int capacity;
};

template<typename T>
void CircularBuffer<T>::init() {
    800031f4:	fe010113          	addi	sp,sp,-32
    800031f8:	00113c23          	sd	ra,24(sp)
    800031fc:	00813823          	sd	s0,16(sp)
    80003200:	00913423          	sd	s1,8(sp)
    80003204:	02010413          	addi	s0,sp,32
    80003208:	00050493          	mv	s1,a0
    this->head = 0;
    8000320c:	00052423          	sw	zero,8(a0)
    this->tail = 0;
    80003210:	00052623          	sw	zero,12(a0)
    this->size = 0;
    80003214:	00052823          	sw	zero,16(a0)
    this->capacity = CAPACITY;
    80003218:	01000793          	li	a5,16
    8000321c:	00f52a23          	sw	a5,20(a0)
    this->queue = (T *) MemoryAllocator::getInstance().mem_alloc(sizeof(T) * CAPACITY);
    80003220:	00000097          	auipc	ra,0x0
    80003224:	1fc080e7          	jalr	508(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    80003228:	01000593          	li	a1,16
    8000322c:	00000097          	auipc	ra,0x0
    80003230:	24c080e7          	jalr	588(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
    80003234:	00a4b023          	sd	a0,0(s1)
}
    80003238:	01813083          	ld	ra,24(sp)
    8000323c:	01013403          	ld	s0,16(sp)
    80003240:	00813483          	ld	s1,8(sp)
    80003244:	02010113          	addi	sp,sp,32
    80003248:	00008067          	ret

000000008000324c <_ZN14CircularBufferIcE3getEv>:
    this->tail = (this->tail + 1) % this->capacity;
    this->size++;
}

template<typename T>
T CircularBuffer<T>::get() {
    8000324c:	ff010113          	addi	sp,sp,-16
    80003250:	00813423          	sd	s0,8(sp)
    80003254:	01010413          	addi	s0,sp,16
    80003258:	00050793          	mv	a5,a0
    T ret = this->queue[this->head];
    8000325c:	00053683          	ld	a3,0(a0)
    80003260:	00852703          	lw	a4,8(a0)
    80003264:	00e686b3          	add	a3,a3,a4
    80003268:	0006c503          	lbu	a0,0(a3)
    this->head = (this->head + 1) % this->capacity;
    8000326c:	0017071b          	addiw	a4,a4,1
    80003270:	0147a683          	lw	a3,20(a5)
    80003274:	02d7673b          	remw	a4,a4,a3
    80003278:	00e7a423          	sw	a4,8(a5)
    this->size--;
    8000327c:	0107a703          	lw	a4,16(a5)
    80003280:	fff7071b          	addiw	a4,a4,-1
    80003284:	00e7a823          	sw	a4,16(a5)
    return ret;
}
    80003288:	00813403          	ld	s0,8(sp)
    8000328c:	01010113          	addi	sp,sp,16
    80003290:	00008067          	ret

0000000080003294 <_ZN14CircularBufferIcE6extendEv>:
T &CircularBuffer<T>::peek() {
    return this->queue[this->head];
}

template<typename T>
void CircularBuffer<T>::extend() {
    80003294:	fe010113          	addi	sp,sp,-32
    80003298:	00113c23          	sd	ra,24(sp)
    8000329c:	00813823          	sd	s0,16(sp)
    800032a0:	00913423          	sd	s1,8(sp)
    800032a4:	01213023          	sd	s2,0(sp)
    800032a8:	02010413          	addi	s0,sp,32
    800032ac:	00050493          	mv	s1,a0
    T *new_queue = (T *) MemoryAllocator::getInstance().mem_alloc(sizeof(T *) * this->capacity * 2);
    800032b0:	00000097          	auipc	ra,0x0
    800032b4:	16c080e7          	jalr	364(ra) # 8000341c <_ZN15MemoryAllocator11getInstanceEv>
    800032b8:	0144a583          	lw	a1,20(s1)
    800032bc:	00459593          	slli	a1,a1,0x4
    800032c0:	00000097          	auipc	ra,0x0
    800032c4:	1b8080e7          	jalr	440(ra) # 80003478 <_ZN15MemoryAllocator9mem_allocEm>
    800032c8:	00050913          	mv	s2,a0
    for (int i = 0, j = this->head; i < this->capacity; i++, j = (j + 1) % this->capacity)
    800032cc:	0084a783          	lw	a5,8(s1)
    800032d0:	00000713          	li	a4,0
    800032d4:	0144a683          	lw	a3,20(s1)
    800032d8:	02d75663          	bge	a4,a3,80003304 <_ZN14CircularBufferIcE6extendEv+0x70>
        new_queue[i] = this->queue[j];
    800032dc:	0004b683          	ld	a3,0(s1)
    800032e0:	00e90633          	add	a2,s2,a4
    800032e4:	00f686b3          	add	a3,a3,a5
    800032e8:	0006c683          	lbu	a3,0(a3)
    800032ec:	00d60023          	sb	a3,0(a2)
    for (int i = 0, j = this->head; i < this->capacity; i++, j = (j + 1) % this->capacity)
    800032f0:	0017071b          	addiw	a4,a4,1
    800032f4:	0017879b          	addiw	a5,a5,1
    800032f8:	0144a683          	lw	a3,20(s1)
    800032fc:	02d7e7bb          	remw	a5,a5,a3
    80003300:	fd5ff06f          	j	800032d4 <_ZN14CircularBufferIcE6extendEv+0x40>
    mem_free(queue);
    80003304:	0004b503          	ld	a0,0(s1)
    80003308:	ffffe097          	auipc	ra,0xffffe
    8000330c:	044080e7          	jalr	68(ra) # 8000134c <mem_free>
    this->queue = new_queue;
    80003310:	0124b023          	sd	s2,0(s1)
    this->head = 0;
    80003314:	0004a423          	sw	zero,8(s1)
    this->tail = this->capacity;
    80003318:	0144a783          	lw	a5,20(s1)
    8000331c:	00f4a623          	sw	a5,12(s1)
    this->capacity *= 2;
    80003320:	0017979b          	slliw	a5,a5,0x1
    80003324:	00f4aa23          	sw	a5,20(s1)
}
    80003328:	01813083          	ld	ra,24(sp)
    8000332c:	01013403          	ld	s0,16(sp)
    80003330:	00813483          	ld	s1,8(sp)
    80003334:	00013903          	ld	s2,0(sp)
    80003338:	02010113          	addi	sp,sp,32
    8000333c:	00008067          	ret

0000000080003340 <_ZN14CircularBufferIcE3putEc>:
void CircularBuffer<T>::put(T element) {
    80003340:	fe010113          	addi	sp,sp,-32
    80003344:	00113c23          	sd	ra,24(sp)
    80003348:	00813823          	sd	s0,16(sp)
    8000334c:	00913423          	sd	s1,8(sp)
    80003350:	01213023          	sd	s2,0(sp)
    80003354:	02010413          	addi	s0,sp,32
    80003358:	00050493          	mv	s1,a0
    8000335c:	00058913          	mv	s2,a1
    if (this->size == this->capacity) {
    80003360:	01052703          	lw	a4,16(a0)
    80003364:	01452783          	lw	a5,20(a0)
    80003368:	04f70663          	beq	a4,a5,800033b4 <_ZN14CircularBufferIcE3putEc+0x74>
    this->queue[this->tail] = element;
    8000336c:	0004b783          	ld	a5,0(s1)
    80003370:	00c4a703          	lw	a4,12(s1)
    80003374:	00e787b3          	add	a5,a5,a4
    80003378:	01278023          	sb	s2,0(a5)
    this->tail = (this->tail + 1) % this->capacity;
    8000337c:	00c4a783          	lw	a5,12(s1)
    80003380:	0017879b          	addiw	a5,a5,1
    80003384:	0144a703          	lw	a4,20(s1)
    80003388:	02e7e7bb          	remw	a5,a5,a4
    8000338c:	00f4a623          	sw	a5,12(s1)
    this->size++;
    80003390:	0104a783          	lw	a5,16(s1)
    80003394:	0017879b          	addiw	a5,a5,1
    80003398:	00f4a823          	sw	a5,16(s1)
}
    8000339c:	01813083          	ld	ra,24(sp)
    800033a0:	01013403          	ld	s0,16(sp)
    800033a4:	00813483          	ld	s1,8(sp)
    800033a8:	00013903          	ld	s2,0(sp)
    800033ac:	02010113          	addi	sp,sp,32
    800033b0:	00008067          	ret
        this->extend();
    800033b4:	00000097          	auipc	ra,0x0
    800033b8:	ee0080e7          	jalr	-288(ra) # 80003294 <_ZN14CircularBufferIcE6extendEv>
    800033bc:	fb1ff06f          	j	8000336c <_ZN14CircularBufferIcE3putEc+0x2c>

00000000800033c0 <_ZN15MemoryAllocatorC1Ev>:
// Created by os on 4/20/24.
//

#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator(){
    800033c0:	ff010113          	addi	sp,sp,-16
    800033c4:	00813423          	sd	s0,8(sp)
    800033c8:	01010413          	addi	s0,sp,16
    start_address = (size_t) HEAP_START_ADDR;
    800033cc:	00008797          	auipc	a5,0x8
    800033d0:	62c7b783          	ld	a5,1580(a5) # 8000b9f8 <_GLOBAL_OFFSET_TABLE_+0x20>
    800033d4:	0007b703          	ld	a4,0(a5)
    start_address = start_address-start_address%MEM_BLOCK_SIZE+MEM_BLOCK_SIZE;
    800033d8:	fc077713          	andi	a4,a4,-64
    800033dc:	04070693          	addi	a3,a4,64
    800033e0:	00d53023          	sd	a3,0(a0)
    end_address = (size_t) HEAP_END_ADDR;
    800033e4:	00008797          	auipc	a5,0x8
    800033e8:	64c7b783          	ld	a5,1612(a5) # 8000ba30 <_GLOBAL_OFFSET_TABLE_+0x58>
    800033ec:	0007b783          	ld	a5,0(a5)
    800033f0:	00f53423          	sd	a5,8(a0)
    free_mem =end_address-start_address;
    800033f4:	40d787b3          	sub	a5,a5,a3
    800033f8:	00f53823          	sd	a5,16(a0)
    head = (BlockList*) start_address;
    800033fc:	00d53c23          	sd	a3,24(a0)
    head->size = this->end_address - this->start_address - sizeof(BlockList);
    80003400:	ff078793          	addi	a5,a5,-16
    80003404:	04f73023          	sd	a5,64(a4)
    head->next = nullptr;
    80003408:	01853783          	ld	a5,24(a0)
    8000340c:	0007b423          	sd	zero,8(a5)
}
    80003410:	00813403          	ld	s0,8(sp)
    80003414:	01010113          	addi	sp,sp,16
    80003418:	00008067          	ret

000000008000341c <_ZN15MemoryAllocator11getInstanceEv>:

MemoryAllocator &MemoryAllocator::getInstance() {
    static MemoryAllocator instance;
    8000341c:	00008797          	auipc	a5,0x8
    80003420:	7047c783          	lbu	a5,1796(a5) # 8000bb20 <_ZGVZN15MemoryAllocator11getInstanceEvE8instance>
    80003424:	00078863          	beqz	a5,80003434 <_ZN15MemoryAllocator11getInstanceEv+0x18>
    return instance;
}
    80003428:	00008517          	auipc	a0,0x8
    8000342c:	70050513          	addi	a0,a0,1792 # 8000bb28 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    80003430:	00008067          	ret
MemoryAllocator &MemoryAllocator::getInstance() {
    80003434:	ff010113          	addi	sp,sp,-16
    80003438:	00113423          	sd	ra,8(sp)
    8000343c:	00813023          	sd	s0,0(sp)
    80003440:	01010413          	addi	s0,sp,16
    static MemoryAllocator instance;
    80003444:	00008517          	auipc	a0,0x8
    80003448:	6e450513          	addi	a0,a0,1764 # 8000bb28 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    8000344c:	00000097          	auipc	ra,0x0
    80003450:	f74080e7          	jalr	-140(ra) # 800033c0 <_ZN15MemoryAllocatorC1Ev>
    80003454:	00100793          	li	a5,1
    80003458:	00008717          	auipc	a4,0x8
    8000345c:	6cf70423          	sb	a5,1736(a4) # 8000bb20 <_ZGVZN15MemoryAllocator11getInstanceEvE8instance>
}
    80003460:	00008517          	auipc	a0,0x8
    80003464:	6c850513          	addi	a0,a0,1736 # 8000bb28 <_ZZN15MemoryAllocator11getInstanceEvE8instance>
    80003468:	00813083          	ld	ra,8(sp)
    8000346c:	00013403          	ld	s0,0(sp)
    80003470:	01010113          	addi	sp,sp,16
    80003474:	00008067          	ret

0000000080003478 <_ZN15MemoryAllocator9mem_allocEm>:

void *MemoryAllocator::mem_alloc(size_t size) {
    80003478:	ff010113          	addi	sp,sp,-16
    8000347c:	00813423          	sd	s0,8(sp)
    80003480:	01010413          	addi	s0,sp,16
    80003484:	00050613          	mv	a2,a0
    if (!head || size <= 0) return nullptr;
    80003488:	01853503          	ld	a0,24(a0)
    8000348c:	06050663          	beqz	a0,800034f8 <_ZN15MemoryAllocator9mem_allocEm+0x80>
    80003490:	08058c63          	beqz	a1,80003528 <_ZN15MemoryAllocator9mem_allocEm+0xb0>
    size_t number_of_blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80003494:	03f58693          	addi	a3,a1,63
    size_t rounded_number_of_bytes = number_of_blocks * MEM_BLOCK_SIZE;
    80003498:	fc06f693          	andi	a3,a3,-64
    BlockList *current = head, *previous = nullptr;
    8000349c:	00000713          	li	a4,0
    800034a0:	00c0006f          	j	800034ac <_ZN15MemoryAllocator9mem_allocEm+0x34>

    for(;current!=nullptr;previous=current,current=current->next) {
    800034a4:	00050713          	mv	a4,a0
    800034a8:	00853503          	ld	a0,8(a0)
    800034ac:	00050663          	beqz	a0,800034b8 <_ZN15MemoryAllocator9mem_allocEm+0x40>
        if(current->size>=size) break;
    800034b0:	00053783          	ld	a5,0(a0)
    800034b4:	feb7e8e3          	bltu	a5,a1,800034a4 <_ZN15MemoryAllocator9mem_allocEm+0x2c>
    }

    if (!current) return nullptr;
    800034b8:	04050063          	beqz	a0,800034f8 <_ZN15MemoryAllocator9mem_allocEm+0x80>

    size_t remaining_size = current->size- rounded_number_of_bytes;
    800034bc:	00053783          	ld	a5,0(a0)
    800034c0:	40d787b3          	sub	a5,a5,a3
    if (remaining_size > sizeof(BlockList) + MEM_BLOCK_SIZE) {
    800034c4:	05000593          	li	a1,80
    800034c8:	04f5f263          	bgeu	a1,a5,8000350c <_ZN15MemoryAllocator9mem_allocEm+0x94>
        current->size = rounded_number_of_bytes;
    800034cc:	00d53023          	sd	a3,0(a0)
        auto *new_header = (BlockList*)((char *) current + sizeof(BlockList) + rounded_number_of_bytes);
    800034d0:	01068693          	addi	a3,a3,16
    800034d4:	00d506b3          	add	a3,a0,a3
        if (previous) previous->next = new_header;
    800034d8:	02070663          	beqz	a4,80003504 <_ZN15MemoryAllocator9mem_allocEm+0x8c>
    800034dc:	00d73423          	sd	a3,8(a4)
        else this->head = new_header;
        new_header->next = current->next;
    800034e0:	00853703          	ld	a4,8(a0)
    800034e4:	00e6b423          	sd	a4,8(a3)
        new_header->size = remaining_size - sizeof(BlockList);
    800034e8:	ff078793          	addi	a5,a5,-16
    800034ec:	00f6b023          	sd	a5,0(a3)
    }
    else {
        if (previous) previous->next = current->next;
        else this->head = current->next;
    }
    current->next = nullptr;
    800034f0:	00053423          	sd	zero,8(a0)
    return (char *) current + sizeof(BlockList);
    800034f4:	01050513          	addi	a0,a0,16
}
    800034f8:	00813403          	ld	s0,8(sp)
    800034fc:	01010113          	addi	sp,sp,16
    80003500:	00008067          	ret
        else this->head = new_header;
    80003504:	00d63c23          	sd	a3,24(a2)
    80003508:	fd9ff06f          	j	800034e0 <_ZN15MemoryAllocator9mem_allocEm+0x68>
        if (previous) previous->next = current->next;
    8000350c:	00070863          	beqz	a4,8000351c <_ZN15MemoryAllocator9mem_allocEm+0xa4>
    80003510:	00853783          	ld	a5,8(a0)
    80003514:	00f73423          	sd	a5,8(a4)
    80003518:	fd9ff06f          	j	800034f0 <_ZN15MemoryAllocator9mem_allocEm+0x78>
        else this->head = current->next;
    8000351c:	00853783          	ld	a5,8(a0)
    80003520:	00f63c23          	sd	a5,24(a2)
    80003524:	fcdff06f          	j	800034f0 <_ZN15MemoryAllocator9mem_allocEm+0x78>
    if (!head || size <= 0) return nullptr;
    80003528:	00000513          	li	a0,0
    8000352c:	fcdff06f          	j	800034f8 <_ZN15MemoryAllocator9mem_allocEm+0x80>

0000000080003530 <_ZN15MemoryAllocator8mem_freeEPv>:


int MemoryAllocator::mem_free(void *ptr) {
    80003530:	ff010113          	addi	sp,sp,-16
    80003534:	00813423          	sd	s0,8(sp)
    80003538:	01010413          	addi	s0,sp,16
    if(ptr == nullptr) return -1;
    8000353c:	06058a63          	beqz	a1,800035b0 <_ZN15MemoryAllocator8mem_freeEPv+0x80>
    auto address = (size_t) ptr;
    if(address<start_address or address>=end_address) return -1;
    80003540:	00053783          	ld	a5,0(a0)
    80003544:	06f5ea63          	bltu	a1,a5,800035b8 <_ZN15MemoryAllocator8mem_freeEPv+0x88>
    80003548:	00853783          	ld	a5,8(a0)
    8000354c:	06f5fa63          	bgeu	a1,a5,800035c0 <_ZN15MemoryAllocator8mem_freeEPv+0x90>
    auto header = (BlockList*)((char *) ptr-sizeof(BlockList));
    80003550:	ff058693          	addi	a3,a1,-16
    BlockList *current = head > header ? nullptr: head;
    80003554:	01853603          	ld	a2,24(a0)
    80003558:	00c6f663          	bgeu	a3,a2,80003564 <_ZN15MemoryAllocator8mem_freeEPv+0x34>
    8000355c:	00000713          	li	a4,0
    80003560:	0100006f          	j	80003570 <_ZN15MemoryAllocator8mem_freeEPv+0x40>
    80003564:	00060713          	mv	a4,a2
    80003568:	0080006f          	j	80003570 <_ZN15MemoryAllocator8mem_freeEPv+0x40>

    while (current && current->next != nullptr && current->next < header){
        current = current->next;
    8000356c:	00078713          	mv	a4,a5
    while (current && current->next != nullptr && current->next < header){
    80003570:	00070863          	beqz	a4,80003580 <_ZN15MemoryAllocator8mem_freeEPv+0x50>
    80003574:	00873783          	ld	a5,8(a4)
    80003578:	00078463          	beqz	a5,80003580 <_ZN15MemoryAllocator8mem_freeEPv+0x50>
    8000357c:	fed7e8e3          	bltu	a5,a3,8000356c <_ZN15MemoryAllocator8mem_freeEPv+0x3c>
    }
    if (current == nullptr) {
    80003580:	02070063          	beqz	a4,800035a0 <_ZN15MemoryAllocator8mem_freeEPv+0x70>
        header->next = head;
        head = header;
    }
    else {
        header->next = current->next;
    80003584:	00873783          	ld	a5,8(a4)
    80003588:	fef5bc23          	sd	a5,-8(a1)
        current->next = header;
    8000358c:	00d73423          	sd	a3,8(a4)
    }
    return 0;
    80003590:	00000513          	li	a0,0
}
    80003594:	00813403          	ld	s0,8(sp)
    80003598:	01010113          	addi	sp,sp,16
    8000359c:	00008067          	ret
        header->next = head;
    800035a0:	fec5bc23          	sd	a2,-8(a1)
        head = header;
    800035a4:	00d53c23          	sd	a3,24(a0)
    return 0;
    800035a8:	00000513          	li	a0,0
    800035ac:	fe9ff06f          	j	80003594 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    if(ptr == nullptr) return -1;
    800035b0:	fff00513          	li	a0,-1
    800035b4:	fe1ff06f          	j	80003594 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    if(address<start_address or address>=end_address) return -1;
    800035b8:	fff00513          	li	a0,-1
    800035bc:	fd9ff06f          	j	80003594 <_ZN15MemoryAllocator8mem_freeEPv+0x64>
    800035c0:	fff00513          	li	a0,-1
    800035c4:	fd1ff06f          	j	80003594 <_ZN15MemoryAllocator8mem_freeEPv+0x64>

00000000800035c8 <_Z12printString1PKc>:
#include "../h/riscv.hpp"
#include "../h/_console.hpp"
#include "../h/syscall_c.hpp"

void printString1(char const *string)
{
    800035c8:	fd010113          	addi	sp,sp,-48
    800035cc:	02113423          	sd	ra,40(sp)
    800035d0:	02813023          	sd	s0,32(sp)
    800035d4:	00913c23          	sd	s1,24(sp)
    800035d8:	01213823          	sd	s2,16(sp)
    800035dc:	03010413          	addi	s0,sp,48
    800035e0:	00050493          	mv	s1,a0
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800035e4:	100027f3          	csrr	a5,sstatus
    800035e8:	fcf43c23          	sd	a5,-40(s0)
    return sstatus;
    800035ec:	fd843903          	ld	s2,-40(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    800035f0:	00200793          	li	a5,2
    800035f4:	1007b073          	csrc	sstatus,a5
    uint64 sstatus = Riscv::r_sstatus();
    Riscv::mc_sstatus(Riscv::SSTATUS_SIE);
    while (*string != '\0')
    800035f8:	0004c503          	lbu	a0,0(s1)
    800035fc:	00050a63          	beqz	a0,80003610 <_Z12printString1PKc+0x48>
    {
        IO::_putc(*string);
    80003600:	00000097          	auipc	ra,0x0
    80003604:	b74080e7          	jalr	-1164(ra) # 80003174 <_ZN2IO5_putcEc>
        string++;
    80003608:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    8000360c:	fedff06f          	j	800035f8 <_Z12printString1PKc+0x30>
    }
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    80003610:	0009091b          	sext.w	s2,s2
    80003614:	00297913          	andi	s2,s2,2
    80003618:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    8000361c:	10092073          	csrs	sstatus,s2
}
    80003620:	02813083          	ld	ra,40(sp)
    80003624:	02013403          	ld	s0,32(sp)
    80003628:	01813483          	ld	s1,24(sp)
    8000362c:	01013903          	ld	s2,16(sp)
    80003630:	03010113          	addi	sp,sp,48
    80003634:	00008067          	ret

0000000080003638 <_Z13printInteger1m>:

void printInteger1(uint64 integer)
{
    80003638:	fc010113          	addi	sp,sp,-64
    8000363c:	02113c23          	sd	ra,56(sp)
    80003640:	02813823          	sd	s0,48(sp)
    80003644:	02913423          	sd	s1,40(sp)
    80003648:	03213023          	sd	s2,32(sp)
    8000364c:	04010413          	addi	s0,sp,64
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80003650:	100027f3          	csrr	a5,sstatus
    80003654:	fcf43423          	sd	a5,-56(s0)
    return sstatus;
    80003658:	fc843903          	ld	s2,-56(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    8000365c:	00200793          	li	a5,2
    80003660:	1007b073          	csrc	sstatus,a5
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80003664:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80003668:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % 10];
    8000366c:	00a00613          	li	a2,10
    80003670:	02c5773b          	remuw	a4,a0,a2
    80003674:	02071693          	slli	a3,a4,0x20
    80003678:	0206d693          	srli	a3,a3,0x20
    8000367c:	00006717          	auipc	a4,0x6
    80003680:	abc70713          	addi	a4,a4,-1348 # 80009138 <_ZZ13printInteger1mE6digits>
    80003684:	00d70733          	add	a4,a4,a3
    80003688:	00074703          	lbu	a4,0(a4)
    8000368c:	fe040693          	addi	a3,s0,-32
    80003690:	009687b3          	add	a5,a3,s1
    80003694:	0014849b          	addiw	s1,s1,1
    80003698:	fee78823          	sb	a4,-16(a5)
    } while ((x /= 10) != 0);
    8000369c:	0005071b          	sext.w	a4,a0
    800036a0:	02c5553b          	divuw	a0,a0,a2
    800036a4:	00900793          	li	a5,9
    800036a8:	fce7e2e3          	bltu	a5,a4,8000366c <_Z13printInteger1m+0x34>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { IO::_putc(buf[i]); }
    800036ac:	fff4849b          	addiw	s1,s1,-1
    800036b0:	0004ce63          	bltz	s1,800036cc <_Z13printInteger1m+0x94>
    800036b4:	fe040793          	addi	a5,s0,-32
    800036b8:	009787b3          	add	a5,a5,s1
    800036bc:	ff07c503          	lbu	a0,-16(a5)
    800036c0:	00000097          	auipc	ra,0x0
    800036c4:	ab4080e7          	jalr	-1356(ra) # 80003174 <_ZN2IO5_putcEc>
    800036c8:	fe5ff06f          	j	800036ac <_Z13printInteger1m+0x74>
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    800036cc:	0009091b          	sext.w	s2,s2
    800036d0:	00297913          	andi	s2,s2,2
    800036d4:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800036d8:	10092073          	csrs	sstatus,s2
    800036dc:	03813083          	ld	ra,56(sp)
    800036e0:	03013403          	ld	s0,48(sp)
    800036e4:	02813483          	ld	s1,40(sp)
    800036e8:	02013903          	ld	s2,32(sp)
    800036ec:	04010113          	addi	sp,sp,64
    800036f0:	00008067          	ret

00000000800036f4 <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    800036f4:	fe010113          	addi	sp,sp,-32
    800036f8:	00113c23          	sd	ra,24(sp)
    800036fc:	00813823          	sd	s0,16(sp)
    80003700:	00913423          	sd	s1,8(sp)
    80003704:	01213023          	sd	s2,0(sp)
    80003708:	02010413          	addi	s0,sp,32
    8000370c:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;
    int key;
    int i = 0;
    80003710:	00000913          	li	s2,0
    80003714:	00c0006f          	j	80003720 <_ZL16producerKeyboardPv+0x2c>
    while ((key = getc()) != 49) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    80003718:	ffffe097          	auipc	ra,0xffffe
    8000371c:	d3c080e7          	jalr	-708(ra) # 80001454 <thread_dispatch>
    while ((key = getc()) != 49) {
    80003720:	ffffe097          	auipc	ra,0xffffe
    80003724:	f34080e7          	jalr	-204(ra) # 80001654 <getc>
    80003728:	0005059b          	sext.w	a1,a0
    8000372c:	03100793          	li	a5,49
    80003730:	02f58a63          	beq	a1,a5,80003764 <_ZL16producerKeyboardPv+0x70>
        data->buffer->put(key);
    80003734:	0084b503          	ld	a0,8(s1)
    80003738:	00003097          	auipc	ra,0x3
    8000373c:	400080e7          	jalr	1024(ra) # 80006b38 <_ZN6Buffer3putEi>
        i++;
    80003740:	0019071b          	addiw	a4,s2,1
    80003744:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80003748:	0004a683          	lw	a3,0(s1)
    8000374c:	0026979b          	slliw	a5,a3,0x2
    80003750:	00d787bb          	addw	a5,a5,a3
    80003754:	0017979b          	slliw	a5,a5,0x1
    80003758:	02f767bb          	remw	a5,a4,a5
    8000375c:	fc0792e3          	bnez	a5,80003720 <_ZL16producerKeyboardPv+0x2c>
    80003760:	fb9ff06f          	j	80003718 <_ZL16producerKeyboardPv+0x24>
        }
    }

    threadEnd = 1;
    80003764:	00100793          	li	a5,1
    80003768:	00008717          	auipc	a4,0x8
    8000376c:	3ef72023          	sw	a5,992(a4) # 8000bb48 <_ZL9threadEnd>
    data->buffer->put('!');
    80003770:	02100593          	li	a1,33
    80003774:	0084b503          	ld	a0,8(s1)
    80003778:	00003097          	auipc	ra,0x3
    8000377c:	3c0080e7          	jalr	960(ra) # 80006b38 <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    80003780:	0104b503          	ld	a0,16(s1)
    80003784:	ffffe097          	auipc	ra,0xffffe
    80003788:	dd0080e7          	jalr	-560(ra) # 80001554 <sem_signal>
}
    8000378c:	01813083          	ld	ra,24(sp)
    80003790:	01013403          	ld	s0,16(sp)
    80003794:	00813483          	ld	s1,8(sp)
    80003798:	00013903          	ld	s2,0(sp)
    8000379c:	02010113          	addi	sp,sp,32
    800037a0:	00008067          	ret

00000000800037a4 <_ZL8producerPv>:

static void producer(void *arg) {
    800037a4:	fe010113          	addi	sp,sp,-32
    800037a8:	00113c23          	sd	ra,24(sp)
    800037ac:	00813823          	sd	s0,16(sp)
    800037b0:	00913423          	sd	s1,8(sp)
    800037b4:	01213023          	sd	s2,0(sp)
    800037b8:	02010413          	addi	s0,sp,32
    800037bc:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;
    int i = 0;
    800037c0:	00000913          	li	s2,0
    800037c4:	00c0006f          	j	800037d0 <_ZL8producerPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    800037c8:	ffffe097          	auipc	ra,0xffffe
    800037cc:	c8c080e7          	jalr	-884(ra) # 80001454 <thread_dispatch>
    while (!threadEnd) {
    800037d0:	00008797          	auipc	a5,0x8
    800037d4:	3787a783          	lw	a5,888(a5) # 8000bb48 <_ZL9threadEnd>
    800037d8:	02079e63          	bnez	a5,80003814 <_ZL8producerPv+0x70>
        data->buffer->put(data->id + '0');
    800037dc:	0004a583          	lw	a1,0(s1)
    800037e0:	0305859b          	addiw	a1,a1,48
    800037e4:	0084b503          	ld	a0,8(s1)
    800037e8:	00003097          	auipc	ra,0x3
    800037ec:	350080e7          	jalr	848(ra) # 80006b38 <_ZN6Buffer3putEi>
        i++;
    800037f0:	0019071b          	addiw	a4,s2,1
    800037f4:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    800037f8:	0004a683          	lw	a3,0(s1)
    800037fc:	0026979b          	slliw	a5,a3,0x2
    80003800:	00d787bb          	addw	a5,a5,a3
    80003804:	0017979b          	slliw	a5,a5,0x1
    80003808:	02f767bb          	remw	a5,a4,a5
    8000380c:	fc0792e3          	bnez	a5,800037d0 <_ZL8producerPv+0x2c>
    80003810:	fb9ff06f          	j	800037c8 <_ZL8producerPv+0x24>
        }
    }

    sem_signal(data->wait);
    80003814:	0104b503          	ld	a0,16(s1)
    80003818:	ffffe097          	auipc	ra,0xffffe
    8000381c:	d3c080e7          	jalr	-708(ra) # 80001554 <sem_signal>
}
    80003820:	01813083          	ld	ra,24(sp)
    80003824:	01013403          	ld	s0,16(sp)
    80003828:	00813483          	ld	s1,8(sp)
    8000382c:	00013903          	ld	s2,0(sp)
    80003830:	02010113          	addi	sp,sp,32
    80003834:	00008067          	ret

0000000080003838 <_ZL8consumerPv>:

static void consumer(void *arg) {
    80003838:	fd010113          	addi	sp,sp,-48
    8000383c:	02113423          	sd	ra,40(sp)
    80003840:	02813023          	sd	s0,32(sp)
    80003844:	00913c23          	sd	s1,24(sp)
    80003848:	01213823          	sd	s2,16(sp)
    8000384c:	01313423          	sd	s3,8(sp)
    80003850:	03010413          	addi	s0,sp,48
    80003854:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;
    int i = 0;
    80003858:	00000993          	li	s3,0
    8000385c:	01c0006f          	j	80003878 <_ZL8consumerPv+0x40>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            thread_dispatch();
    80003860:	ffffe097          	auipc	ra,0xffffe
    80003864:	bf4080e7          	jalr	-1036(ra) # 80001454 <thread_dispatch>
    80003868:	0500006f          	j	800038b8 <_ZL8consumerPv+0x80>
        }

        if (i % 80 == 0) {
            putc('\n');
    8000386c:	00a00513          	li	a0,10
    80003870:	ffffe097          	auipc	ra,0xffffe
    80003874:	e24080e7          	jalr	-476(ra) # 80001694 <putc>
    while (!threadEnd) {
    80003878:	00008797          	auipc	a5,0x8
    8000387c:	2d07a783          	lw	a5,720(a5) # 8000bb48 <_ZL9threadEnd>
    80003880:	06079063          	bnez	a5,800038e0 <_ZL8consumerPv+0xa8>
        int key = data->buffer->get();
    80003884:	00893503          	ld	a0,8(s2)
    80003888:	00003097          	auipc	ra,0x3
    8000388c:	340080e7          	jalr	832(ra) # 80006bc8 <_ZN6Buffer3getEv>
        i++;
    80003890:	0019849b          	addiw	s1,s3,1
    80003894:	0004899b          	sext.w	s3,s1
        putc(key);
    80003898:	0ff57513          	andi	a0,a0,255
    8000389c:	ffffe097          	auipc	ra,0xffffe
    800038a0:	df8080e7          	jalr	-520(ra) # 80001694 <putc>
        if (i % (5 * data->id) == 0) {
    800038a4:	00092703          	lw	a4,0(s2)
    800038a8:	0027179b          	slliw	a5,a4,0x2
    800038ac:	00e787bb          	addw	a5,a5,a4
    800038b0:	02f4e7bb          	remw	a5,s1,a5
    800038b4:	fa0786e3          	beqz	a5,80003860 <_ZL8consumerPv+0x28>
        if (i % 80 == 0) {
    800038b8:	05000793          	li	a5,80
    800038bc:	02f4e4bb          	remw	s1,s1,a5
    800038c0:	fa049ce3          	bnez	s1,80003878 <_ZL8consumerPv+0x40>
    800038c4:	fa9ff06f          	j	8000386c <_ZL8consumerPv+0x34>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    800038c8:	00893503          	ld	a0,8(s2)
    800038cc:	00003097          	auipc	ra,0x3
    800038d0:	2fc080e7          	jalr	764(ra) # 80006bc8 <_ZN6Buffer3getEv>
        putc(key);
    800038d4:	0ff57513          	andi	a0,a0,255
    800038d8:	ffffe097          	auipc	ra,0xffffe
    800038dc:	dbc080e7          	jalr	-580(ra) # 80001694 <putc>
    while (data->buffer->getCnt() > 0) {
    800038e0:	00893503          	ld	a0,8(s2)
    800038e4:	00003097          	auipc	ra,0x3
    800038e8:	370080e7          	jalr	880(ra) # 80006c54 <_ZN6Buffer6getCntEv>
    800038ec:	fca04ee3          	bgtz	a0,800038c8 <_ZL8consumerPv+0x90>
    }

    sem_signal(data->wait);
    800038f0:	01093503          	ld	a0,16(s2)
    800038f4:	ffffe097          	auipc	ra,0xffffe
    800038f8:	c60080e7          	jalr	-928(ra) # 80001554 <sem_signal>
}
    800038fc:	02813083          	ld	ra,40(sp)
    80003900:	02013403          	ld	s0,32(sp)
    80003904:	01813483          	ld	s1,24(sp)
    80003908:	01013903          	ld	s2,16(sp)
    8000390c:	00813983          	ld	s3,8(sp)
    80003910:	03010113          	addi	sp,sp,48
    80003914:	00008067          	ret

0000000080003918 <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    80003918:	f9010113          	addi	sp,sp,-112
    8000391c:	06113423          	sd	ra,104(sp)
    80003920:	06813023          	sd	s0,96(sp)
    80003924:	04913c23          	sd	s1,88(sp)
    80003928:	05213823          	sd	s2,80(sp)
    8000392c:	05313423          	sd	s3,72(sp)
    80003930:	05413023          	sd	s4,64(sp)
    80003934:	03513c23          	sd	s5,56(sp)
    80003938:	03613823          	sd	s6,48(sp)
    8000393c:	07010413          	addi	s0,sp,112
    for (int i = 0; i <= threadNum; i++) {
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);
    delete buffer;
    80003940:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    80003944:	00006517          	auipc	a0,0x6
    80003948:	80450513          	addi	a0,a0,-2044 # 80009148 <_ZZ13printInteger1mE6digits+0x10>
    8000394c:	00002097          	auipc	ra,0x2
    80003950:	220080e7          	jalr	544(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    80003954:	01e00593          	li	a1,30
    80003958:	fa040493          	addi	s1,s0,-96
    8000395c:	00048513          	mv	a0,s1
    80003960:	00002097          	auipc	ra,0x2
    80003964:	294080e7          	jalr	660(ra) # 80005bf4 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80003968:	00048513          	mv	a0,s1
    8000396c:	00002097          	auipc	ra,0x2
    80003970:	360080e7          	jalr	864(ra) # 80005ccc <_Z11stringToIntPKc>
    80003974:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80003978:	00005517          	auipc	a0,0x5
    8000397c:	7f050513          	addi	a0,a0,2032 # 80009168 <_ZZ13printInteger1mE6digits+0x30>
    80003980:	00002097          	auipc	ra,0x2
    80003984:	1ec080e7          	jalr	492(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    80003988:	01e00593          	li	a1,30
    8000398c:	00048513          	mv	a0,s1
    80003990:	00002097          	auipc	ra,0x2
    80003994:	264080e7          	jalr	612(ra) # 80005bf4 <_Z9getStringPci>
    n = stringToInt(input);
    80003998:	00048513          	mv	a0,s1
    8000399c:	00002097          	auipc	ra,0x2
    800039a0:	330080e7          	jalr	816(ra) # 80005ccc <_Z11stringToIntPKc>
    800039a4:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800039a8:	00005517          	auipc	a0,0x5
    800039ac:	7e050513          	addi	a0,a0,2016 # 80009188 <_ZZ13printInteger1mE6digits+0x50>
    800039b0:	00002097          	auipc	ra,0x2
    800039b4:	1bc080e7          	jalr	444(ra) # 80005b6c <_Z11printStringPKc>
    800039b8:	00000613          	li	a2,0
    800039bc:	00a00593          	li	a1,10
    800039c0:	00090513          	mv	a0,s2
    800039c4:	00002097          	auipc	ra,0x2
    800039c8:	358080e7          	jalr	856(ra) # 80005d1c <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800039cc:	00005517          	auipc	a0,0x5
    800039d0:	7d450513          	addi	a0,a0,2004 # 800091a0 <_ZZ13printInteger1mE6digits+0x68>
    800039d4:	00002097          	auipc	ra,0x2
    800039d8:	198080e7          	jalr	408(ra) # 80005b6c <_Z11printStringPKc>
    800039dc:	00000613          	li	a2,0
    800039e0:	00a00593          	li	a1,10
    800039e4:	00048513          	mv	a0,s1
    800039e8:	00002097          	auipc	ra,0x2
    800039ec:	334080e7          	jalr	820(ra) # 80005d1c <_Z8printIntiii>
    printString(".\n");
    800039f0:	00005517          	auipc	a0,0x5
    800039f4:	7c850513          	addi	a0,a0,1992 # 800091b8 <_ZZ13printInteger1mE6digits+0x80>
    800039f8:	00002097          	auipc	ra,0x2
    800039fc:	174080e7          	jalr	372(ra) # 80005b6c <_Z11printStringPKc>
    if(threadNum > n) {
    80003a00:	0324c463          	blt	s1,s2,80003a28 <_Z22producerConsumer_C_APIv+0x110>
    } else if (threadNum < 1) {
    80003a04:	03205c63          	blez	s2,80003a3c <_Z22producerConsumer_C_APIv+0x124>
    Buffer *buffer = new Buffer(n);
    80003a08:	03800513          	li	a0,56
    80003a0c:	ffffe097          	auipc	ra,0xffffe
    80003a10:	548080e7          	jalr	1352(ra) # 80001f54 <_Znwm>
    80003a14:	00050a13          	mv	s4,a0
    80003a18:	00048593          	mv	a1,s1
    80003a1c:	00003097          	auipc	ra,0x3
    80003a20:	080080e7          	jalr	128(ra) # 80006a9c <_ZN6BufferC1Ei>
    80003a24:	0300006f          	j	80003a54 <_Z22producerConsumer_C_APIv+0x13c>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80003a28:	00005517          	auipc	a0,0x5
    80003a2c:	79850513          	addi	a0,a0,1944 # 800091c0 <_ZZ13printInteger1mE6digits+0x88>
    80003a30:	00002097          	auipc	ra,0x2
    80003a34:	13c080e7          	jalr	316(ra) # 80005b6c <_Z11printStringPKc>
        return;
    80003a38:	0140006f          	j	80003a4c <_Z22producerConsumer_C_APIv+0x134>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80003a3c:	00005517          	auipc	a0,0x5
    80003a40:	7c450513          	addi	a0,a0,1988 # 80009200 <_ZZ13printInteger1mE6digits+0xc8>
    80003a44:	00002097          	auipc	ra,0x2
    80003a48:	128080e7          	jalr	296(ra) # 80005b6c <_Z11printStringPKc>
        return;
    80003a4c:	000b0113          	mv	sp,s6
    80003a50:	1500006f          	j	80003ba0 <_Z22producerConsumer_C_APIv+0x288>
    sem_open(&waitForAll, 0);
    80003a54:	00000593          	li	a1,0
    80003a58:	00008517          	auipc	a0,0x8
    80003a5c:	0f850513          	addi	a0,a0,248 # 8000bb50 <_ZL10waitForAll>
    80003a60:	ffffe097          	auipc	ra,0xffffe
    80003a64:	a30080e7          	jalr	-1488(ra) # 80001490 <sem_open>
    thread_t threads[threadNum];
    80003a68:	00391793          	slli	a5,s2,0x3
    80003a6c:	00f78793          	addi	a5,a5,15
    80003a70:	ff07f793          	andi	a5,a5,-16
    80003a74:	40f10133          	sub	sp,sp,a5
    80003a78:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    80003a7c:	0019071b          	addiw	a4,s2,1
    80003a80:	00171793          	slli	a5,a4,0x1
    80003a84:	00e787b3          	add	a5,a5,a4
    80003a88:	00379793          	slli	a5,a5,0x3
    80003a8c:	00f78793          	addi	a5,a5,15
    80003a90:	ff07f793          	andi	a5,a5,-16
    80003a94:	40f10133          	sub	sp,sp,a5
    80003a98:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    80003a9c:	00191613          	slli	a2,s2,0x1
    80003aa0:	012607b3          	add	a5,a2,s2
    80003aa4:	00379793          	slli	a5,a5,0x3
    80003aa8:	00f987b3          	add	a5,s3,a5
    80003aac:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    80003ab0:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    80003ab4:	00008717          	auipc	a4,0x8
    80003ab8:	09c73703          	ld	a4,156(a4) # 8000bb50 <_ZL10waitForAll>
    80003abc:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80003ac0:	00078613          	mv	a2,a5
    80003ac4:	00000597          	auipc	a1,0x0
    80003ac8:	d7458593          	addi	a1,a1,-652 # 80003838 <_ZL8consumerPv>
    80003acc:	f9840513          	addi	a0,s0,-104
    80003ad0:	ffffe097          	auipc	ra,0xffffe
    80003ad4:	8bc080e7          	jalr	-1860(ra) # 8000138c <thread_create>
    for (int i = 0; i < threadNum; i++) {
    80003ad8:	00000493          	li	s1,0
    80003adc:	0280006f          	j	80003b04 <_Z22producerConsumer_C_APIv+0x1ec>
        thread_create(threads + i,i > 0 ? producer : producerKeyboard,data + i);
    80003ae0:	00000597          	auipc	a1,0x0
    80003ae4:	c1458593          	addi	a1,a1,-1004 # 800036f4 <_ZL16producerKeyboardPv>
    80003ae8:	00179613          	slli	a2,a5,0x1
    80003aec:	00f60633          	add	a2,a2,a5
    80003af0:	00361613          	slli	a2,a2,0x3
    80003af4:	00c98633          	add	a2,s3,a2
    80003af8:	ffffe097          	auipc	ra,0xffffe
    80003afc:	894080e7          	jalr	-1900(ra) # 8000138c <thread_create>
    for (int i = 0; i < threadNum; i++) {
    80003b00:	0014849b          	addiw	s1,s1,1
    80003b04:	0524d263          	bge	s1,s2,80003b48 <_Z22producerConsumer_C_APIv+0x230>
        data[i].id = i;
    80003b08:	00149793          	slli	a5,s1,0x1
    80003b0c:	009787b3          	add	a5,a5,s1
    80003b10:	00379793          	slli	a5,a5,0x3
    80003b14:	00f987b3          	add	a5,s3,a5
    80003b18:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80003b1c:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    80003b20:	00008717          	auipc	a4,0x8
    80003b24:	03073703          	ld	a4,48(a4) # 8000bb50 <_ZL10waitForAll>
    80003b28:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,i > 0 ? producer : producerKeyboard,data + i);
    80003b2c:	00048793          	mv	a5,s1
    80003b30:	00349513          	slli	a0,s1,0x3
    80003b34:	00aa8533          	add	a0,s5,a0
    80003b38:	fa9054e3          	blez	s1,80003ae0 <_Z22producerConsumer_C_APIv+0x1c8>
    80003b3c:	00000597          	auipc	a1,0x0
    80003b40:	c6858593          	addi	a1,a1,-920 # 800037a4 <_ZL8producerPv>
    80003b44:	fa5ff06f          	j	80003ae8 <_Z22producerConsumer_C_APIv+0x1d0>
    thread_dispatch();
    80003b48:	ffffe097          	auipc	ra,0xffffe
    80003b4c:	90c080e7          	jalr	-1780(ra) # 80001454 <thread_dispatch>
    for (int i = 0; i <= threadNum; i++) {
    80003b50:	00000493          	li	s1,0
    80003b54:	00994e63          	blt	s2,s1,80003b70 <_Z22producerConsumer_C_APIv+0x258>
        sem_wait(waitForAll);
    80003b58:	00008517          	auipc	a0,0x8
    80003b5c:	ff853503          	ld	a0,-8(a0) # 8000bb50 <_ZL10waitForAll>
    80003b60:	ffffe097          	auipc	ra,0xffffe
    80003b64:	9b4080e7          	jalr	-1612(ra) # 80001514 <sem_wait>
    for (int i = 0; i <= threadNum; i++) {
    80003b68:	0014849b          	addiw	s1,s1,1
    80003b6c:	fe9ff06f          	j	80003b54 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80003b70:	00008517          	auipc	a0,0x8
    80003b74:	fe053503          	ld	a0,-32(a0) # 8000bb50 <_ZL10waitForAll>
    80003b78:	ffffe097          	auipc	ra,0xffffe
    80003b7c:	95c080e7          	jalr	-1700(ra) # 800014d4 <sem_close>
    delete buffer;
    80003b80:	000a0e63          	beqz	s4,80003b9c <_Z22producerConsumer_C_APIv+0x284>
    80003b84:	000a0513          	mv	a0,s4
    80003b88:	00003097          	auipc	ra,0x3
    80003b8c:	154080e7          	jalr	340(ra) # 80006cdc <_ZN6BufferD1Ev>
    80003b90:	000a0513          	mv	a0,s4
    80003b94:	ffffe097          	auipc	ra,0xffffe
    80003b98:	410080e7          	jalr	1040(ra) # 80001fa4 <_ZdlPv>
    80003b9c:	000b0113          	mv	sp,s6

}
    80003ba0:	f9040113          	addi	sp,s0,-112
    80003ba4:	06813083          	ld	ra,104(sp)
    80003ba8:	06013403          	ld	s0,96(sp)
    80003bac:	05813483          	ld	s1,88(sp)
    80003bb0:	05013903          	ld	s2,80(sp)
    80003bb4:	04813983          	ld	s3,72(sp)
    80003bb8:	04013a03          	ld	s4,64(sp)
    80003bbc:	03813a83          	ld	s5,56(sp)
    80003bc0:	03013b03          	ld	s6,48(sp)
    80003bc4:	07010113          	addi	sp,sp,112
    80003bc8:	00008067          	ret
    80003bcc:	00050493          	mv	s1,a0
    Buffer *buffer = new Buffer(n);
    80003bd0:	000a0513          	mv	a0,s4
    80003bd4:	ffffe097          	auipc	ra,0xffffe
    80003bd8:	3d0080e7          	jalr	976(ra) # 80001fa4 <_ZdlPv>
    80003bdc:	00048513          	mv	a0,s1
    80003be0:	00009097          	auipc	ra,0x9
    80003be4:	088080e7          	jalr	136(ra) # 8000cc68 <_Unwind_Resume>

0000000080003be8 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003be8:	fe010113          	addi	sp,sp,-32
    80003bec:	00113c23          	sd	ra,24(sp)
    80003bf0:	00813823          	sd	s0,16(sp)
    80003bf4:	00913423          	sd	s1,8(sp)
    80003bf8:	01213023          	sd	s2,0(sp)
    80003bfc:	02010413          	addi	s0,sp,32
    80003c00:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003c04:	00100793          	li	a5,1
    80003c08:	02a7f863          	bgeu	a5,a0,80003c38 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003c0c:	00a00793          	li	a5,10
    80003c10:	02f577b3          	remu	a5,a0,a5
    80003c14:	02078e63          	beqz	a5,80003c50 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003c18:	fff48513          	addi	a0,s1,-1
    80003c1c:	00000097          	auipc	ra,0x0
    80003c20:	fcc080e7          	jalr	-52(ra) # 80003be8 <_ZL9fibonaccim>
    80003c24:	00050913          	mv	s2,a0
    80003c28:	ffe48513          	addi	a0,s1,-2
    80003c2c:	00000097          	auipc	ra,0x0
    80003c30:	fbc080e7          	jalr	-68(ra) # 80003be8 <_ZL9fibonaccim>
    80003c34:	00a90533          	add	a0,s2,a0
}
    80003c38:	01813083          	ld	ra,24(sp)
    80003c3c:	01013403          	ld	s0,16(sp)
    80003c40:	00813483          	ld	s1,8(sp)
    80003c44:	00013903          	ld	s2,0(sp)
    80003c48:	02010113          	addi	sp,sp,32
    80003c4c:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003c50:	ffffe097          	auipc	ra,0xffffe
    80003c54:	804080e7          	jalr	-2044(ra) # 80001454 <thread_dispatch>
    80003c58:	fc1ff06f          	j	80003c18 <_ZL9fibonaccim+0x30>

0000000080003c5c <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80003c5c:	fe010113          	addi	sp,sp,-32
    80003c60:	00113c23          	sd	ra,24(sp)
    80003c64:	00813823          	sd	s0,16(sp)
    80003c68:	00913423          	sd	s1,8(sp)
    80003c6c:	01213023          	sd	s2,0(sp)
    80003c70:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003c74:	00000913          	li	s2,0
    80003c78:	0380006f          	j	80003cb0 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003c7c:	ffffd097          	auipc	ra,0xffffd
    80003c80:	7d8080e7          	jalr	2008(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80003c84:	00148493          	addi	s1,s1,1
    80003c88:	000027b7          	lui	a5,0x2
    80003c8c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003c90:	0097ee63          	bltu	a5,s1,80003cac <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c94:	00000713          	li	a4,0
    80003c98:	000077b7          	lui	a5,0x7
    80003c9c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003ca0:	fce7eee3          	bltu	a5,a4,80003c7c <_ZN7WorkerA11workerBodyAEPv+0x20>
    80003ca4:	00170713          	addi	a4,a4,1
    80003ca8:	ff1ff06f          	j	80003c98 <_ZN7WorkerA11workerBodyAEPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80003cac:	00190913          	addi	s2,s2,1
    80003cb0:	00900793          	li	a5,9
    80003cb4:	0527e063          	bltu	a5,s2,80003cf4 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003cb8:	00005517          	auipc	a0,0x5
    80003cbc:	36850513          	addi	a0,a0,872 # 80009020 <CONSOLE_STATUS+0x10>
    80003cc0:	00002097          	auipc	ra,0x2
    80003cc4:	eac080e7          	jalr	-340(ra) # 80005b6c <_Z11printStringPKc>
    80003cc8:	00000613          	li	a2,0
    80003ccc:	00a00593          	li	a1,10
    80003cd0:	0009051b          	sext.w	a0,s2
    80003cd4:	00002097          	auipc	ra,0x2
    80003cd8:	048080e7          	jalr	72(ra) # 80005d1c <_Z8printIntiii>
    80003cdc:	00005517          	auipc	a0,0x5
    80003ce0:	76c50513          	addi	a0,a0,1900 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003ce4:	00002097          	auipc	ra,0x2
    80003ce8:	e88080e7          	jalr	-376(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003cec:	00000493          	li	s1,0
    80003cf0:	f99ff06f          	j	80003c88 <_ZN7WorkerA11workerBodyAEPv+0x2c>
        }
    }
    printString("A finished!\n");
    80003cf4:	00005517          	auipc	a0,0x5
    80003cf8:	53c50513          	addi	a0,a0,1340 # 80009230 <_ZZ13printInteger1mE6digits+0xf8>
    80003cfc:	00002097          	auipc	ra,0x2
    80003d00:	e70080e7          	jalr	-400(ra) # 80005b6c <_Z11printStringPKc>
    finishedA = true;
    80003d04:	00100793          	li	a5,1
    80003d08:	00008717          	auipc	a4,0x8
    80003d0c:	e4f70823          	sb	a5,-432(a4) # 8000bb58 <_ZL9finishedA>
}
    80003d10:	01813083          	ld	ra,24(sp)
    80003d14:	01013403          	ld	s0,16(sp)
    80003d18:	00813483          	ld	s1,8(sp)
    80003d1c:	00013903          	ld	s2,0(sp)
    80003d20:	02010113          	addi	sp,sp,32
    80003d24:	00008067          	ret

0000000080003d28 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003d28:	fe010113          	addi	sp,sp,-32
    80003d2c:	00113c23          	sd	ra,24(sp)
    80003d30:	00813823          	sd	s0,16(sp)
    80003d34:	00913423          	sd	s1,8(sp)
    80003d38:	01213023          	sd	s2,0(sp)
    80003d3c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003d40:	00000913          	li	s2,0
    80003d44:	0380006f          	j	80003d7c <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003d48:	ffffd097          	auipc	ra,0xffffd
    80003d4c:	70c080e7          	jalr	1804(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80003d50:	00148493          	addi	s1,s1,1
    80003d54:	000027b7          	lui	a5,0x2
    80003d58:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003d5c:	0097ee63          	bltu	a5,s1,80003d78 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d60:	00000713          	li	a4,0
    80003d64:	000077b7          	lui	a5,0x7
    80003d68:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003d6c:	fce7eee3          	bltu	a5,a4,80003d48 <_ZN7WorkerB11workerBodyBEPv+0x20>
    80003d70:	00170713          	addi	a4,a4,1
    80003d74:	ff1ff06f          	j	80003d64 <_ZN7WorkerB11workerBodyBEPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80003d78:	00190913          	addi	s2,s2,1
    80003d7c:	00f00793          	li	a5,15
    80003d80:	0527e063          	bltu	a5,s2,80003dc0 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80003d84:	00005517          	auipc	a0,0x5
    80003d88:	2a450513          	addi	a0,a0,676 # 80009028 <CONSOLE_STATUS+0x18>
    80003d8c:	00002097          	auipc	ra,0x2
    80003d90:	de0080e7          	jalr	-544(ra) # 80005b6c <_Z11printStringPKc>
    80003d94:	00000613          	li	a2,0
    80003d98:	00a00593          	li	a1,10
    80003d9c:	0009051b          	sext.w	a0,s2
    80003da0:	00002097          	auipc	ra,0x2
    80003da4:	f7c080e7          	jalr	-132(ra) # 80005d1c <_Z8printIntiii>
    80003da8:	00005517          	auipc	a0,0x5
    80003dac:	6a050513          	addi	a0,a0,1696 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003db0:	00002097          	auipc	ra,0x2
    80003db4:	dbc080e7          	jalr	-580(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003db8:	00000493          	li	s1,0
    80003dbc:	f99ff06f          	j	80003d54 <_ZN7WorkerB11workerBodyBEPv+0x2c>
        }
    }
    printString("B finished!\n");
    80003dc0:	00005517          	auipc	a0,0x5
    80003dc4:	48050513          	addi	a0,a0,1152 # 80009240 <_ZZ13printInteger1mE6digits+0x108>
    80003dc8:	00002097          	auipc	ra,0x2
    80003dcc:	da4080e7          	jalr	-604(ra) # 80005b6c <_Z11printStringPKc>
    finishedB = true;
    80003dd0:	00100793          	li	a5,1
    80003dd4:	00008717          	auipc	a4,0x8
    80003dd8:	d8f702a3          	sb	a5,-635(a4) # 8000bb59 <_ZL9finishedB>
    thread_dispatch();
    80003ddc:	ffffd097          	auipc	ra,0xffffd
    80003de0:	678080e7          	jalr	1656(ra) # 80001454 <thread_dispatch>
}
    80003de4:	01813083          	ld	ra,24(sp)
    80003de8:	01013403          	ld	s0,16(sp)
    80003dec:	00813483          	ld	s1,8(sp)
    80003df0:	00013903          	ld	s2,0(sp)
    80003df4:	02010113          	addi	sp,sp,32
    80003df8:	00008067          	ret

0000000080003dfc <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003dfc:	fe010113          	addi	sp,sp,-32
    80003e00:	00113c23          	sd	ra,24(sp)
    80003e04:	00813823          	sd	s0,16(sp)
    80003e08:	00913423          	sd	s1,8(sp)
    80003e0c:	01213023          	sd	s2,0(sp)
    80003e10:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003e14:	00000493          	li	s1,0
    80003e18:	0400006f          	j	80003e58 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003e1c:	00005517          	auipc	a0,0x5
    80003e20:	21450513          	addi	a0,a0,532 # 80009030 <CONSOLE_STATUS+0x20>
    80003e24:	00002097          	auipc	ra,0x2
    80003e28:	d48080e7          	jalr	-696(ra) # 80005b6c <_Z11printStringPKc>
    80003e2c:	00000613          	li	a2,0
    80003e30:	00a00593          	li	a1,10
    80003e34:	00048513          	mv	a0,s1
    80003e38:	00002097          	auipc	ra,0x2
    80003e3c:	ee4080e7          	jalr	-284(ra) # 80005d1c <_Z8printIntiii>
    80003e40:	00005517          	auipc	a0,0x5
    80003e44:	60850513          	addi	a0,a0,1544 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003e48:	00002097          	auipc	ra,0x2
    80003e4c:	d24080e7          	jalr	-732(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003e50:	0014849b          	addiw	s1,s1,1
    80003e54:	0ff4f493          	andi	s1,s1,255
    80003e58:	00200793          	li	a5,2
    80003e5c:	fc97f0e3          	bgeu	a5,s1,80003e1c <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80003e60:	00005517          	auipc	a0,0x5
    80003e64:	3f050513          	addi	a0,a0,1008 # 80009250 <_ZZ13printInteger1mE6digits+0x118>
    80003e68:	00002097          	auipc	ra,0x2
    80003e6c:	d04080e7          	jalr	-764(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003e70:	00700313          	li	t1,7
    thread_dispatch();
    80003e74:	ffffd097          	auipc	ra,0xffffd
    80003e78:	5e0080e7          	jalr	1504(ra) # 80001454 <thread_dispatch>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003e7c:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80003e80:	00005517          	auipc	a0,0x5
    80003e84:	1c850513          	addi	a0,a0,456 # 80009048 <CONSOLE_STATUS+0x38>
    80003e88:	00002097          	auipc	ra,0x2
    80003e8c:	ce4080e7          	jalr	-796(ra) # 80005b6c <_Z11printStringPKc>
    80003e90:	00000613          	li	a2,0
    80003e94:	00a00593          	li	a1,10
    80003e98:	0009051b          	sext.w	a0,s2
    80003e9c:	00002097          	auipc	ra,0x2
    80003ea0:	e80080e7          	jalr	-384(ra) # 80005d1c <_Z8printIntiii>
    80003ea4:	00005517          	auipc	a0,0x5
    80003ea8:	5a450513          	addi	a0,a0,1444 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003eac:	00002097          	auipc	ra,0x2
    80003eb0:	cc0080e7          	jalr	-832(ra) # 80005b6c <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003eb4:	00c00513          	li	a0,12
    80003eb8:	00000097          	auipc	ra,0x0
    80003ebc:	d30080e7          	jalr	-720(ra) # 80003be8 <_ZL9fibonaccim>
    80003ec0:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003ec4:	00005517          	auipc	a0,0x5
    80003ec8:	18c50513          	addi	a0,a0,396 # 80009050 <CONSOLE_STATUS+0x40>
    80003ecc:	00002097          	auipc	ra,0x2
    80003ed0:	ca0080e7          	jalr	-864(ra) # 80005b6c <_Z11printStringPKc>
    80003ed4:	00000613          	li	a2,0
    80003ed8:	00a00593          	li	a1,10
    80003edc:	0009051b          	sext.w	a0,s2
    80003ee0:	00002097          	auipc	ra,0x2
    80003ee4:	e3c080e7          	jalr	-452(ra) # 80005d1c <_Z8printIntiii>
    80003ee8:	00005517          	auipc	a0,0x5
    80003eec:	56050513          	addi	a0,a0,1376 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003ef0:	00002097          	auipc	ra,0x2
    80003ef4:	c7c080e7          	jalr	-900(ra) # 80005b6c <_Z11printStringPKc>
    80003ef8:	0400006f          	j	80003f38 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003efc:	00005517          	auipc	a0,0x5
    80003f00:	13450513          	addi	a0,a0,308 # 80009030 <CONSOLE_STATUS+0x20>
    80003f04:	00002097          	auipc	ra,0x2
    80003f08:	c68080e7          	jalr	-920(ra) # 80005b6c <_Z11printStringPKc>
    80003f0c:	00000613          	li	a2,0
    80003f10:	00a00593          	li	a1,10
    80003f14:	00048513          	mv	a0,s1
    80003f18:	00002097          	auipc	ra,0x2
    80003f1c:	e04080e7          	jalr	-508(ra) # 80005d1c <_Z8printIntiii>
    80003f20:	00005517          	auipc	a0,0x5
    80003f24:	52850513          	addi	a0,a0,1320 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003f28:	00002097          	auipc	ra,0x2
    80003f2c:	c44080e7          	jalr	-956(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003f30:	0014849b          	addiw	s1,s1,1
    80003f34:	0ff4f493          	andi	s1,s1,255
    80003f38:	00500793          	li	a5,5
    80003f3c:	fc97f0e3          	bgeu	a5,s1,80003efc <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("C finished!\n");
    80003f40:	00005517          	auipc	a0,0x5
    80003f44:	32050513          	addi	a0,a0,800 # 80009260 <_ZZ13printInteger1mE6digits+0x128>
    80003f48:	00002097          	auipc	ra,0x2
    80003f4c:	c24080e7          	jalr	-988(ra) # 80005b6c <_Z11printStringPKc>
    finishedC = true;
    80003f50:	00100793          	li	a5,1
    80003f54:	00008717          	auipc	a4,0x8
    80003f58:	c0f70323          	sb	a5,-1018(a4) # 8000bb5a <_ZL9finishedC>
    thread_dispatch();
    80003f5c:	ffffd097          	auipc	ra,0xffffd
    80003f60:	4f8080e7          	jalr	1272(ra) # 80001454 <thread_dispatch>
}
    80003f64:	01813083          	ld	ra,24(sp)
    80003f68:	01013403          	ld	s0,16(sp)
    80003f6c:	00813483          	ld	s1,8(sp)
    80003f70:	00013903          	ld	s2,0(sp)
    80003f74:	02010113          	addi	sp,sp,32
    80003f78:	00008067          	ret

0000000080003f7c <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003f7c:	fe010113          	addi	sp,sp,-32
    80003f80:	00113c23          	sd	ra,24(sp)
    80003f84:	00813823          	sd	s0,16(sp)
    80003f88:	00913423          	sd	s1,8(sp)
    80003f8c:	01213023          	sd	s2,0(sp)
    80003f90:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003f94:	00a00493          	li	s1,10
    80003f98:	0400006f          	j	80003fd8 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003f9c:	00005517          	auipc	a0,0x5
    80003fa0:	0c450513          	addi	a0,a0,196 # 80009060 <CONSOLE_STATUS+0x50>
    80003fa4:	00002097          	auipc	ra,0x2
    80003fa8:	bc8080e7          	jalr	-1080(ra) # 80005b6c <_Z11printStringPKc>
    80003fac:	00000613          	li	a2,0
    80003fb0:	00a00593          	li	a1,10
    80003fb4:	00048513          	mv	a0,s1
    80003fb8:	00002097          	auipc	ra,0x2
    80003fbc:	d64080e7          	jalr	-668(ra) # 80005d1c <_Z8printIntiii>
    80003fc0:	00005517          	auipc	a0,0x5
    80003fc4:	48850513          	addi	a0,a0,1160 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80003fc8:	00002097          	auipc	ra,0x2
    80003fcc:	ba4080e7          	jalr	-1116(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003fd0:	0014849b          	addiw	s1,s1,1
    80003fd4:	0ff4f493          	andi	s1,s1,255
    80003fd8:	00c00793          	li	a5,12
    80003fdc:	fc97f0e3          	bgeu	a5,s1,80003f9c <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003fe0:	00005517          	auipc	a0,0x5
    80003fe4:	29050513          	addi	a0,a0,656 # 80009270 <_ZZ13printInteger1mE6digits+0x138>
    80003fe8:	00002097          	auipc	ra,0x2
    80003fec:	b84080e7          	jalr	-1148(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003ff0:	00500313          	li	t1,5
    thread_dispatch();
    80003ff4:	ffffd097          	auipc	ra,0xffffd
    80003ff8:	460080e7          	jalr	1120(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    80003ffc:	01000513          	li	a0,16
    80004000:	00000097          	auipc	ra,0x0
    80004004:	be8080e7          	jalr	-1048(ra) # 80003be8 <_ZL9fibonaccim>
    80004008:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    8000400c:	00005517          	auipc	a0,0x5
    80004010:	06c50513          	addi	a0,a0,108 # 80009078 <CONSOLE_STATUS+0x68>
    80004014:	00002097          	auipc	ra,0x2
    80004018:	b58080e7          	jalr	-1192(ra) # 80005b6c <_Z11printStringPKc>
    8000401c:	00000613          	li	a2,0
    80004020:	00a00593          	li	a1,10
    80004024:	0009051b          	sext.w	a0,s2
    80004028:	00002097          	auipc	ra,0x2
    8000402c:	cf4080e7          	jalr	-780(ra) # 80005d1c <_Z8printIntiii>
    80004030:	00005517          	auipc	a0,0x5
    80004034:	41850513          	addi	a0,a0,1048 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004038:	00002097          	auipc	ra,0x2
    8000403c:	b34080e7          	jalr	-1228(ra) # 80005b6c <_Z11printStringPKc>
    80004040:	0400006f          	j	80004080 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004044:	00005517          	auipc	a0,0x5
    80004048:	01c50513          	addi	a0,a0,28 # 80009060 <CONSOLE_STATUS+0x50>
    8000404c:	00002097          	auipc	ra,0x2
    80004050:	b20080e7          	jalr	-1248(ra) # 80005b6c <_Z11printStringPKc>
    80004054:	00000613          	li	a2,0
    80004058:	00a00593          	li	a1,10
    8000405c:	00048513          	mv	a0,s1
    80004060:	00002097          	auipc	ra,0x2
    80004064:	cbc080e7          	jalr	-836(ra) # 80005d1c <_Z8printIntiii>
    80004068:	00005517          	auipc	a0,0x5
    8000406c:	3e050513          	addi	a0,a0,992 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004070:	00002097          	auipc	ra,0x2
    80004074:	afc080e7          	jalr	-1284(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004078:	0014849b          	addiw	s1,s1,1
    8000407c:	0ff4f493          	andi	s1,s1,255
    80004080:	00f00793          	li	a5,15
    80004084:	fc97f0e3          	bgeu	a5,s1,80004044 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80004088:	00005517          	auipc	a0,0x5
    8000408c:	1f850513          	addi	a0,a0,504 # 80009280 <_ZZ13printInteger1mE6digits+0x148>
    80004090:	00002097          	auipc	ra,0x2
    80004094:	adc080e7          	jalr	-1316(ra) # 80005b6c <_Z11printStringPKc>
    finishedD = true;
    80004098:	00100793          	li	a5,1
    8000409c:	00008717          	auipc	a4,0x8
    800040a0:	aaf70fa3          	sb	a5,-1345(a4) # 8000bb5b <_ZL9finishedD>
    thread_dispatch();
    800040a4:	ffffd097          	auipc	ra,0xffffd
    800040a8:	3b0080e7          	jalr	944(ra) # 80001454 <thread_dispatch>
}
    800040ac:	01813083          	ld	ra,24(sp)
    800040b0:	01013403          	ld	s0,16(sp)
    800040b4:	00813483          	ld	s1,8(sp)
    800040b8:	00013903          	ld	s2,0(sp)
    800040bc:	02010113          	addi	sp,sp,32
    800040c0:	00008067          	ret

00000000800040c4 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    800040c4:	fc010113          	addi	sp,sp,-64
    800040c8:	02113c23          	sd	ra,56(sp)
    800040cc:	02813823          	sd	s0,48(sp)
    800040d0:	02913423          	sd	s1,40(sp)
    800040d4:	03213023          	sd	s2,32(sp)
    800040d8:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    800040dc:	02000513          	li	a0,32
    800040e0:	ffffe097          	auipc	ra,0xffffe
    800040e4:	e74080e7          	jalr	-396(ra) # 80001f54 <_Znwm>
    800040e8:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    800040ec:	ffffe097          	auipc	ra,0xffffe
    800040f0:	0cc080e7          	jalr	204(ra) # 800021b8 <_ZN6ThreadC1Ev>
    800040f4:	00007797          	auipc	a5,0x7
    800040f8:	74c78793          	addi	a5,a5,1868 # 8000b840 <_ZTV7WorkerA+0x10>
    800040fc:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80004100:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80004104:	00005517          	auipc	a0,0x5
    80004108:	18c50513          	addi	a0,a0,396 # 80009290 <_ZZ13printInteger1mE6digits+0x158>
    8000410c:	00002097          	auipc	ra,0x2
    80004110:	a60080e7          	jalr	-1440(ra) # 80005b6c <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80004114:	02000513          	li	a0,32
    80004118:	ffffe097          	auipc	ra,0xffffe
    8000411c:	e3c080e7          	jalr	-452(ra) # 80001f54 <_Znwm>
    80004120:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80004124:	ffffe097          	auipc	ra,0xffffe
    80004128:	094080e7          	jalr	148(ra) # 800021b8 <_ZN6ThreadC1Ev>
    8000412c:	00007797          	auipc	a5,0x7
    80004130:	73c78793          	addi	a5,a5,1852 # 8000b868 <_ZTV7WorkerB+0x10>
    80004134:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80004138:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    8000413c:	00005517          	auipc	a0,0x5
    80004140:	16c50513          	addi	a0,a0,364 # 800092a8 <_ZZ13printInteger1mE6digits+0x170>
    80004144:	00002097          	auipc	ra,0x2
    80004148:	a28080e7          	jalr	-1496(ra) # 80005b6c <_Z11printStringPKc>

    threads[2] = new WorkerC();
    8000414c:	02000513          	li	a0,32
    80004150:	ffffe097          	auipc	ra,0xffffe
    80004154:	e04080e7          	jalr	-508(ra) # 80001f54 <_Znwm>
    80004158:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    8000415c:	ffffe097          	auipc	ra,0xffffe
    80004160:	05c080e7          	jalr	92(ra) # 800021b8 <_ZN6ThreadC1Ev>
    80004164:	00007797          	auipc	a5,0x7
    80004168:	72c78793          	addi	a5,a5,1836 # 8000b890 <_ZTV7WorkerC+0x10>
    8000416c:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80004170:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80004174:	00005517          	auipc	a0,0x5
    80004178:	14c50513          	addi	a0,a0,332 # 800092c0 <_ZZ13printInteger1mE6digits+0x188>
    8000417c:	00002097          	auipc	ra,0x2
    80004180:	9f0080e7          	jalr	-1552(ra) # 80005b6c <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80004184:	02000513          	li	a0,32
    80004188:	ffffe097          	auipc	ra,0xffffe
    8000418c:	dcc080e7          	jalr	-564(ra) # 80001f54 <_Znwm>
    80004190:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80004194:	ffffe097          	auipc	ra,0xffffe
    80004198:	024080e7          	jalr	36(ra) # 800021b8 <_ZN6ThreadC1Ev>
    8000419c:	00007797          	auipc	a5,0x7
    800041a0:	71c78793          	addi	a5,a5,1820 # 8000b8b8 <_ZTV7WorkerD+0x10>
    800041a4:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    800041a8:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    800041ac:	00005517          	auipc	a0,0x5
    800041b0:	12c50513          	addi	a0,a0,300 # 800092d8 <_ZZ13printInteger1mE6digits+0x1a0>
    800041b4:	00002097          	auipc	ra,0x2
    800041b8:	9b8080e7          	jalr	-1608(ra) # 80005b6c <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    800041bc:	00000493          	li	s1,0
    800041c0:	00300793          	li	a5,3
    800041c4:	0297c663          	blt	a5,s1,800041f0 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    800041c8:	00349793          	slli	a5,s1,0x3
    800041cc:	fe040713          	addi	a4,s0,-32
    800041d0:	00f707b3          	add	a5,a4,a5
    800041d4:	fe07b503          	ld	a0,-32(a5)
    800041d8:	ffffe097          	auipc	ra,0xffffe
    800041dc:	f64080e7          	jalr	-156(ra) # 8000213c <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    800041e0:	0014849b          	addiw	s1,s1,1
    800041e4:	fddff06f          	j	800041c0 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    800041e8:	ffffe097          	auipc	ra,0xffffe
    800041ec:	fa8080e7          	jalr	-88(ra) # 80002190 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800041f0:	00008797          	auipc	a5,0x8
    800041f4:	9687c783          	lbu	a5,-1688(a5) # 8000bb58 <_ZL9finishedA>
    800041f8:	fe0788e3          	beqz	a5,800041e8 <_Z20Threads_CPP_API_testv+0x124>
    800041fc:	00008797          	auipc	a5,0x8
    80004200:	95d7c783          	lbu	a5,-1699(a5) # 8000bb59 <_ZL9finishedB>
    80004204:	fe0782e3          	beqz	a5,800041e8 <_Z20Threads_CPP_API_testv+0x124>
    80004208:	00008797          	auipc	a5,0x8
    8000420c:	9527c783          	lbu	a5,-1710(a5) # 8000bb5a <_ZL9finishedC>
    80004210:	fc078ce3          	beqz	a5,800041e8 <_Z20Threads_CPP_API_testv+0x124>
    80004214:	00008797          	auipc	a5,0x8
    80004218:	9477c783          	lbu	a5,-1721(a5) # 8000bb5b <_ZL9finishedD>
    8000421c:	fc0786e3          	beqz	a5,800041e8 <_Z20Threads_CPP_API_testv+0x124>
    80004220:	fc040493          	addi	s1,s0,-64
    80004224:	0080006f          	j	8000422c <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80004228:	00848493          	addi	s1,s1,8
    8000422c:	fe040793          	addi	a5,s0,-32
    80004230:	08f48663          	beq	s1,a5,800042bc <_Z20Threads_CPP_API_testv+0x1f8>
    80004234:	0004b503          	ld	a0,0(s1)
    80004238:	fe0508e3          	beqz	a0,80004228 <_Z20Threads_CPP_API_testv+0x164>
    8000423c:	00053783          	ld	a5,0(a0)
    80004240:	0087b783          	ld	a5,8(a5)
    80004244:	000780e7          	jalr	a5
    80004248:	fe1ff06f          	j	80004228 <_Z20Threads_CPP_API_testv+0x164>
    8000424c:	00050913          	mv	s2,a0
    threads[0] = new WorkerA();
    80004250:	00048513          	mv	a0,s1
    80004254:	ffffe097          	auipc	ra,0xffffe
    80004258:	d50080e7          	jalr	-688(ra) # 80001fa4 <_ZdlPv>
    8000425c:	00090513          	mv	a0,s2
    80004260:	00009097          	auipc	ra,0x9
    80004264:	a08080e7          	jalr	-1528(ra) # 8000cc68 <_Unwind_Resume>
    80004268:	00050913          	mv	s2,a0
    threads[1] = new WorkerB();
    8000426c:	00048513          	mv	a0,s1
    80004270:	ffffe097          	auipc	ra,0xffffe
    80004274:	d34080e7          	jalr	-716(ra) # 80001fa4 <_ZdlPv>
    80004278:	00090513          	mv	a0,s2
    8000427c:	00009097          	auipc	ra,0x9
    80004280:	9ec080e7          	jalr	-1556(ra) # 8000cc68 <_Unwind_Resume>
    80004284:	00050913          	mv	s2,a0
    threads[2] = new WorkerC();
    80004288:	00048513          	mv	a0,s1
    8000428c:	ffffe097          	auipc	ra,0xffffe
    80004290:	d18080e7          	jalr	-744(ra) # 80001fa4 <_ZdlPv>
    80004294:	00090513          	mv	a0,s2
    80004298:	00009097          	auipc	ra,0x9
    8000429c:	9d0080e7          	jalr	-1584(ra) # 8000cc68 <_Unwind_Resume>
    800042a0:	00050913          	mv	s2,a0
    threads[3] = new WorkerD();
    800042a4:	00048513          	mv	a0,s1
    800042a8:	ffffe097          	auipc	ra,0xffffe
    800042ac:	cfc080e7          	jalr	-772(ra) # 80001fa4 <_ZdlPv>
    800042b0:	00090513          	mv	a0,s2
    800042b4:	00009097          	auipc	ra,0x9
    800042b8:	9b4080e7          	jalr	-1612(ra) # 8000cc68 <_Unwind_Resume>
}
    800042bc:	03813083          	ld	ra,56(sp)
    800042c0:	03013403          	ld	s0,48(sp)
    800042c4:	02813483          	ld	s1,40(sp)
    800042c8:	02013903          	ld	s2,32(sp)
    800042cc:	04010113          	addi	sp,sp,64
    800042d0:	00008067          	ret

00000000800042d4 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800042d4:	ff010113          	addi	sp,sp,-16
    800042d8:	00113423          	sd	ra,8(sp)
    800042dc:	00813023          	sd	s0,0(sp)
    800042e0:	01010413          	addi	s0,sp,16
    800042e4:	00007797          	auipc	a5,0x7
    800042e8:	55c78793          	addi	a5,a5,1372 # 8000b840 <_ZTV7WorkerA+0x10>
    800042ec:	00f53023          	sd	a5,0(a0)
    800042f0:	ffffe097          	auipc	ra,0xffffe
    800042f4:	d04080e7          	jalr	-764(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    800042f8:	00813083          	ld	ra,8(sp)
    800042fc:	00013403          	ld	s0,0(sp)
    80004300:	01010113          	addi	sp,sp,16
    80004304:	00008067          	ret

0000000080004308 <_ZN7WorkerAD0Ev>:
    80004308:	fe010113          	addi	sp,sp,-32
    8000430c:	00113c23          	sd	ra,24(sp)
    80004310:	00813823          	sd	s0,16(sp)
    80004314:	00913423          	sd	s1,8(sp)
    80004318:	02010413          	addi	s0,sp,32
    8000431c:	00050493          	mv	s1,a0
    80004320:	00007797          	auipc	a5,0x7
    80004324:	52078793          	addi	a5,a5,1312 # 8000b840 <_ZTV7WorkerA+0x10>
    80004328:	00f53023          	sd	a5,0(a0)
    8000432c:	ffffe097          	auipc	ra,0xffffe
    80004330:	cc8080e7          	jalr	-824(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004334:	00048513          	mv	a0,s1
    80004338:	ffffe097          	auipc	ra,0xffffe
    8000433c:	c6c080e7          	jalr	-916(ra) # 80001fa4 <_ZdlPv>
    80004340:	01813083          	ld	ra,24(sp)
    80004344:	01013403          	ld	s0,16(sp)
    80004348:	00813483          	ld	s1,8(sp)
    8000434c:	02010113          	addi	sp,sp,32
    80004350:	00008067          	ret

0000000080004354 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80004354:	ff010113          	addi	sp,sp,-16
    80004358:	00113423          	sd	ra,8(sp)
    8000435c:	00813023          	sd	s0,0(sp)
    80004360:	01010413          	addi	s0,sp,16
    80004364:	00007797          	auipc	a5,0x7
    80004368:	50478793          	addi	a5,a5,1284 # 8000b868 <_ZTV7WorkerB+0x10>
    8000436c:	00f53023          	sd	a5,0(a0)
    80004370:	ffffe097          	auipc	ra,0xffffe
    80004374:	c84080e7          	jalr	-892(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004378:	00813083          	ld	ra,8(sp)
    8000437c:	00013403          	ld	s0,0(sp)
    80004380:	01010113          	addi	sp,sp,16
    80004384:	00008067          	ret

0000000080004388 <_ZN7WorkerBD0Ev>:
    80004388:	fe010113          	addi	sp,sp,-32
    8000438c:	00113c23          	sd	ra,24(sp)
    80004390:	00813823          	sd	s0,16(sp)
    80004394:	00913423          	sd	s1,8(sp)
    80004398:	02010413          	addi	s0,sp,32
    8000439c:	00050493          	mv	s1,a0
    800043a0:	00007797          	auipc	a5,0x7
    800043a4:	4c878793          	addi	a5,a5,1224 # 8000b868 <_ZTV7WorkerB+0x10>
    800043a8:	00f53023          	sd	a5,0(a0)
    800043ac:	ffffe097          	auipc	ra,0xffffe
    800043b0:	c48080e7          	jalr	-952(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    800043b4:	00048513          	mv	a0,s1
    800043b8:	ffffe097          	auipc	ra,0xffffe
    800043bc:	bec080e7          	jalr	-1044(ra) # 80001fa4 <_ZdlPv>
    800043c0:	01813083          	ld	ra,24(sp)
    800043c4:	01013403          	ld	s0,16(sp)
    800043c8:	00813483          	ld	s1,8(sp)
    800043cc:	02010113          	addi	sp,sp,32
    800043d0:	00008067          	ret

00000000800043d4 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800043d4:	ff010113          	addi	sp,sp,-16
    800043d8:	00113423          	sd	ra,8(sp)
    800043dc:	00813023          	sd	s0,0(sp)
    800043e0:	01010413          	addi	s0,sp,16
    800043e4:	00007797          	auipc	a5,0x7
    800043e8:	4ac78793          	addi	a5,a5,1196 # 8000b890 <_ZTV7WorkerC+0x10>
    800043ec:	00f53023          	sd	a5,0(a0)
    800043f0:	ffffe097          	auipc	ra,0xffffe
    800043f4:	c04080e7          	jalr	-1020(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    800043f8:	00813083          	ld	ra,8(sp)
    800043fc:	00013403          	ld	s0,0(sp)
    80004400:	01010113          	addi	sp,sp,16
    80004404:	00008067          	ret

0000000080004408 <_ZN7WorkerCD0Ev>:
    80004408:	fe010113          	addi	sp,sp,-32
    8000440c:	00113c23          	sd	ra,24(sp)
    80004410:	00813823          	sd	s0,16(sp)
    80004414:	00913423          	sd	s1,8(sp)
    80004418:	02010413          	addi	s0,sp,32
    8000441c:	00050493          	mv	s1,a0
    80004420:	00007797          	auipc	a5,0x7
    80004424:	47078793          	addi	a5,a5,1136 # 8000b890 <_ZTV7WorkerC+0x10>
    80004428:	00f53023          	sd	a5,0(a0)
    8000442c:	ffffe097          	auipc	ra,0xffffe
    80004430:	bc8080e7          	jalr	-1080(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004434:	00048513          	mv	a0,s1
    80004438:	ffffe097          	auipc	ra,0xffffe
    8000443c:	b6c080e7          	jalr	-1172(ra) # 80001fa4 <_ZdlPv>
    80004440:	01813083          	ld	ra,24(sp)
    80004444:	01013403          	ld	s0,16(sp)
    80004448:	00813483          	ld	s1,8(sp)
    8000444c:	02010113          	addi	sp,sp,32
    80004450:	00008067          	ret

0000000080004454 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80004454:	ff010113          	addi	sp,sp,-16
    80004458:	00113423          	sd	ra,8(sp)
    8000445c:	00813023          	sd	s0,0(sp)
    80004460:	01010413          	addi	s0,sp,16
    80004464:	00007797          	auipc	a5,0x7
    80004468:	45478793          	addi	a5,a5,1108 # 8000b8b8 <_ZTV7WorkerD+0x10>
    8000446c:	00f53023          	sd	a5,0(a0)
    80004470:	ffffe097          	auipc	ra,0xffffe
    80004474:	b84080e7          	jalr	-1148(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004478:	00813083          	ld	ra,8(sp)
    8000447c:	00013403          	ld	s0,0(sp)
    80004480:	01010113          	addi	sp,sp,16
    80004484:	00008067          	ret

0000000080004488 <_ZN7WorkerDD0Ev>:
    80004488:	fe010113          	addi	sp,sp,-32
    8000448c:	00113c23          	sd	ra,24(sp)
    80004490:	00813823          	sd	s0,16(sp)
    80004494:	00913423          	sd	s1,8(sp)
    80004498:	02010413          	addi	s0,sp,32
    8000449c:	00050493          	mv	s1,a0
    800044a0:	00007797          	auipc	a5,0x7
    800044a4:	41878793          	addi	a5,a5,1048 # 8000b8b8 <_ZTV7WorkerD+0x10>
    800044a8:	00f53023          	sd	a5,0(a0)
    800044ac:	ffffe097          	auipc	ra,0xffffe
    800044b0:	b48080e7          	jalr	-1208(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    800044b4:	00048513          	mv	a0,s1
    800044b8:	ffffe097          	auipc	ra,0xffffe
    800044bc:	aec080e7          	jalr	-1300(ra) # 80001fa4 <_ZdlPv>
    800044c0:	01813083          	ld	ra,24(sp)
    800044c4:	01013403          	ld	s0,16(sp)
    800044c8:	00813483          	ld	s1,8(sp)
    800044cc:	02010113          	addi	sp,sp,32
    800044d0:	00008067          	ret

00000000800044d4 <_ZN7WorkerA3runEv>:
    void run() override {
    800044d4:	ff010113          	addi	sp,sp,-16
    800044d8:	00113423          	sd	ra,8(sp)
    800044dc:	00813023          	sd	s0,0(sp)
    800044e0:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    800044e4:	00000593          	li	a1,0
    800044e8:	fffff097          	auipc	ra,0xfffff
    800044ec:	774080e7          	jalr	1908(ra) # 80003c5c <_ZN7WorkerA11workerBodyAEPv>
    }
    800044f0:	00813083          	ld	ra,8(sp)
    800044f4:	00013403          	ld	s0,0(sp)
    800044f8:	01010113          	addi	sp,sp,16
    800044fc:	00008067          	ret

0000000080004500 <_ZN7WorkerB3runEv>:
    void run() override {
    80004500:	ff010113          	addi	sp,sp,-16
    80004504:	00113423          	sd	ra,8(sp)
    80004508:	00813023          	sd	s0,0(sp)
    8000450c:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004510:	00000593          	li	a1,0
    80004514:	00000097          	auipc	ra,0x0
    80004518:	814080e7          	jalr	-2028(ra) # 80003d28 <_ZN7WorkerB11workerBodyBEPv>
    }
    8000451c:	00813083          	ld	ra,8(sp)
    80004520:	00013403          	ld	s0,0(sp)
    80004524:	01010113          	addi	sp,sp,16
    80004528:	00008067          	ret

000000008000452c <_ZN7WorkerC3runEv>:
    void run() override {
    8000452c:	ff010113          	addi	sp,sp,-16
    80004530:	00113423          	sd	ra,8(sp)
    80004534:	00813023          	sd	s0,0(sp)
    80004538:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    8000453c:	00000593          	li	a1,0
    80004540:	00000097          	auipc	ra,0x0
    80004544:	8bc080e7          	jalr	-1860(ra) # 80003dfc <_ZN7WorkerC11workerBodyCEPv>
    }
    80004548:	00813083          	ld	ra,8(sp)
    8000454c:	00013403          	ld	s0,0(sp)
    80004550:	01010113          	addi	sp,sp,16
    80004554:	00008067          	ret

0000000080004558 <_ZN7WorkerD3runEv>:
    void run() override {
    80004558:	ff010113          	addi	sp,sp,-16
    8000455c:	00113423          	sd	ra,8(sp)
    80004560:	00813023          	sd	s0,0(sp)
    80004564:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004568:	00000593          	li	a1,0
    8000456c:	00000097          	auipc	ra,0x0
    80004570:	a10080e7          	jalr	-1520(ra) # 80003f7c <_ZN7WorkerD11workerBodyDEPv>
    }
    80004574:	00813083          	ld	ra,8(sp)
    80004578:	00013403          	ld	s0,0(sp)
    8000457c:	01010113          	addi	sp,sp,16
    80004580:	00008067          	ret

0000000080004584 <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    80004584:	f8010113          	addi	sp,sp,-128
    80004588:	06113c23          	sd	ra,120(sp)
    8000458c:	06813823          	sd	s0,112(sp)
    80004590:	06913423          	sd	s1,104(sp)
    80004594:	07213023          	sd	s2,96(sp)
    80004598:	05313c23          	sd	s3,88(sp)
    8000459c:	05413823          	sd	s4,80(sp)
    800045a0:	05513423          	sd	s5,72(sp)
    800045a4:	05613023          	sd	s6,64(sp)
    800045a8:	03713c23          	sd	s7,56(sp)
    800045ac:	03813823          	sd	s8,48(sp)
    800045b0:	03913423          	sd	s9,40(sp)
    800045b4:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    800045b8:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    800045bc:	00005517          	auipc	a0,0x5
    800045c0:	b8c50513          	addi	a0,a0,-1140 # 80009148 <_ZZ13printInteger1mE6digits+0x10>
    800045c4:	00001097          	auipc	ra,0x1
    800045c8:	5a8080e7          	jalr	1448(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    800045cc:	01e00593          	li	a1,30
    800045d0:	f8040493          	addi	s1,s0,-128
    800045d4:	00048513          	mv	a0,s1
    800045d8:	00001097          	auipc	ra,0x1
    800045dc:	61c080e7          	jalr	1564(ra) # 80005bf4 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800045e0:	00048513          	mv	a0,s1
    800045e4:	00001097          	auipc	ra,0x1
    800045e8:	6e8080e7          	jalr	1768(ra) # 80005ccc <_Z11stringToIntPKc>
    800045ec:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800045f0:	00005517          	auipc	a0,0x5
    800045f4:	b7850513          	addi	a0,a0,-1160 # 80009168 <_ZZ13printInteger1mE6digits+0x30>
    800045f8:	00001097          	auipc	ra,0x1
    800045fc:	574080e7          	jalr	1396(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    80004600:	01e00593          	li	a1,30
    80004604:	00048513          	mv	a0,s1
    80004608:	00001097          	auipc	ra,0x1
    8000460c:	5ec080e7          	jalr	1516(ra) # 80005bf4 <_Z9getStringPci>
    n = stringToInt(input);
    80004610:	00048513          	mv	a0,s1
    80004614:	00001097          	auipc	ra,0x1
    80004618:	6b8080e7          	jalr	1720(ra) # 80005ccc <_Z11stringToIntPKc>
    8000461c:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80004620:	00005517          	auipc	a0,0x5
    80004624:	b6850513          	addi	a0,a0,-1176 # 80009188 <_ZZ13printInteger1mE6digits+0x50>
    80004628:	00001097          	auipc	ra,0x1
    8000462c:	544080e7          	jalr	1348(ra) # 80005b6c <_Z11printStringPKc>
    printInt(threadNum);
    80004630:	00000613          	li	a2,0
    80004634:	00a00593          	li	a1,10
    80004638:	00098513          	mv	a0,s3
    8000463c:	00001097          	auipc	ra,0x1
    80004640:	6e0080e7          	jalr	1760(ra) # 80005d1c <_Z8printIntiii>
    printString(" i velicina bafera ");
    80004644:	00005517          	auipc	a0,0x5
    80004648:	b5c50513          	addi	a0,a0,-1188 # 800091a0 <_ZZ13printInteger1mE6digits+0x68>
    8000464c:	00001097          	auipc	ra,0x1
    80004650:	520080e7          	jalr	1312(ra) # 80005b6c <_Z11printStringPKc>
    printInt(n);
    80004654:	00000613          	li	a2,0
    80004658:	00a00593          	li	a1,10
    8000465c:	00048513          	mv	a0,s1
    80004660:	00001097          	auipc	ra,0x1
    80004664:	6bc080e7          	jalr	1724(ra) # 80005d1c <_Z8printIntiii>
    printString(".\n");
    80004668:	00005517          	auipc	a0,0x5
    8000466c:	b5050513          	addi	a0,a0,-1200 # 800091b8 <_ZZ13printInteger1mE6digits+0x80>
    80004670:	00001097          	auipc	ra,0x1
    80004674:	4fc080e7          	jalr	1276(ra) # 80005b6c <_Z11printStringPKc>
    if (threadNum > n) {
    80004678:	0334c463          	blt	s1,s3,800046a0 <_Z20testConsumerProducerv+0x11c>
    } else if (threadNum < 1) {
    8000467c:	03305c63          	blez	s3,800046b4 <_Z20testConsumerProducerv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80004680:	03800513          	li	a0,56
    80004684:	ffffe097          	auipc	ra,0xffffe
    80004688:	8d0080e7          	jalr	-1840(ra) # 80001f54 <_Znwm>
    8000468c:	00050a93          	mv	s5,a0
    80004690:	00048593          	mv	a1,s1
    80004694:	00001097          	auipc	ra,0x1
    80004698:	7a8080e7          	jalr	1960(ra) # 80005e3c <_ZN9BufferCPPC1Ei>
    8000469c:	0300006f          	j	800046cc <_Z20testConsumerProducerv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    800046a0:	00005517          	auipc	a0,0x5
    800046a4:	b2050513          	addi	a0,a0,-1248 # 800091c0 <_ZZ13printInteger1mE6digits+0x88>
    800046a8:	00001097          	auipc	ra,0x1
    800046ac:	4c4080e7          	jalr	1220(ra) # 80005b6c <_Z11printStringPKc>
        return;
    800046b0:	0140006f          	j	800046c4 <_Z20testConsumerProducerv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    800046b4:	00005517          	auipc	a0,0x5
    800046b8:	b4c50513          	addi	a0,a0,-1204 # 80009200 <_ZZ13printInteger1mE6digits+0xc8>
    800046bc:	00001097          	auipc	ra,0x1
    800046c0:	4b0080e7          	jalr	1200(ra) # 80005b6c <_Z11printStringPKc>
        return;
    800046c4:	000c0113          	mv	sp,s8
    800046c8:	2140006f          	j	800048dc <_Z20testConsumerProducerv+0x358>
    waitForAll = new Semaphore(0);
    800046cc:	01000513          	li	a0,16
    800046d0:	ffffe097          	auipc	ra,0xffffe
    800046d4:	884080e7          	jalr	-1916(ra) # 80001f54 <_Znwm>
    800046d8:	00050913          	mv	s2,a0
    800046dc:	00000593          	li	a1,0
    800046e0:	ffffe097          	auipc	ra,0xffffe
    800046e4:	b30080e7          	jalr	-1232(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    800046e8:	00007797          	auipc	a5,0x7
    800046ec:	4927b023          	sd	s2,1152(a5) # 8000bb68 <_ZL10waitForAll>
    Thread *producers[threadNum];
    800046f0:	00399793          	slli	a5,s3,0x3
    800046f4:	00f78793          	addi	a5,a5,15
    800046f8:	ff07f793          	andi	a5,a5,-16
    800046fc:	40f10133          	sub	sp,sp,a5
    80004700:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    80004704:	0019871b          	addiw	a4,s3,1
    80004708:	00171793          	slli	a5,a4,0x1
    8000470c:	00e787b3          	add	a5,a5,a4
    80004710:	00379793          	slli	a5,a5,0x3
    80004714:	00f78793          	addi	a5,a5,15
    80004718:	ff07f793          	andi	a5,a5,-16
    8000471c:	40f10133          	sub	sp,sp,a5
    80004720:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    80004724:	00199493          	slli	s1,s3,0x1
    80004728:	013484b3          	add	s1,s1,s3
    8000472c:	00349493          	slli	s1,s1,0x3
    80004730:	009b04b3          	add	s1,s6,s1
    80004734:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    80004738:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    8000473c:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80004740:	02800513          	li	a0,40
    80004744:	ffffe097          	auipc	ra,0xffffe
    80004748:	810080e7          	jalr	-2032(ra) # 80001f54 <_Znwm>
    8000474c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80004750:	ffffe097          	auipc	ra,0xffffe
    80004754:	a68080e7          	jalr	-1432(ra) # 800021b8 <_ZN6ThreadC1Ev>
    80004758:	00007797          	auipc	a5,0x7
    8000475c:	1d878793          	addi	a5,a5,472 # 8000b930 <_ZTV8Consumer+0x10>
    80004760:	00fbb023          	sd	a5,0(s7)
    80004764:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80004768:	000b8513          	mv	a0,s7
    8000476c:	ffffe097          	auipc	ra,0xffffe
    80004770:	9d0080e7          	jalr	-1584(ra) # 8000213c <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80004774:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80004778:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    8000477c:	00007797          	auipc	a5,0x7
    80004780:	3ec7b783          	ld	a5,1004(a5) # 8000bb68 <_ZL10waitForAll>
    80004784:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004788:	02800513          	li	a0,40
    8000478c:	ffffd097          	auipc	ra,0xffffd
    80004790:	7c8080e7          	jalr	1992(ra) # 80001f54 <_Znwm>
    80004794:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80004798:	ffffe097          	auipc	ra,0xffffe
    8000479c:	a20080e7          	jalr	-1504(ra) # 800021b8 <_ZN6ThreadC1Ev>
    800047a0:	00007797          	auipc	a5,0x7
    800047a4:	14078793          	addi	a5,a5,320 # 8000b8e0 <_ZTV16ProducerKeyborad+0x10>
    800047a8:	00f4b023          	sd	a5,0(s1)
    800047ac:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800047b0:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    800047b4:	00048513          	mv	a0,s1
    800047b8:	ffffe097          	auipc	ra,0xffffe
    800047bc:	984080e7          	jalr	-1660(ra) # 8000213c <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    800047c0:	00100913          	li	s2,1
    800047c4:	0300006f          	j	800047f4 <_Z20testConsumerProducerv+0x270>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    800047c8:	00007797          	auipc	a5,0x7
    800047cc:	14078793          	addi	a5,a5,320 # 8000b908 <_ZTV8Producer+0x10>
    800047d0:	00fcb023          	sd	a5,0(s9)
    800047d4:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    800047d8:	00391793          	slli	a5,s2,0x3
    800047dc:	00fa07b3          	add	a5,s4,a5
    800047e0:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    800047e4:	000c8513          	mv	a0,s9
    800047e8:	ffffe097          	auipc	ra,0xffffe
    800047ec:	954080e7          	jalr	-1708(ra) # 8000213c <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    800047f0:	0019091b          	addiw	s2,s2,1
    800047f4:	05395263          	bge	s2,s3,80004838 <_Z20testConsumerProducerv+0x2b4>
        threadData[i].id = i;
    800047f8:	00191493          	slli	s1,s2,0x1
    800047fc:	012484b3          	add	s1,s1,s2
    80004800:	00349493          	slli	s1,s1,0x3
    80004804:	009b04b3          	add	s1,s6,s1
    80004808:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    8000480c:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    80004810:	00007797          	auipc	a5,0x7
    80004814:	3587b783          	ld	a5,856(a5) # 8000bb68 <_ZL10waitForAll>
    80004818:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    8000481c:	02800513          	li	a0,40
    80004820:	ffffd097          	auipc	ra,0xffffd
    80004824:	734080e7          	jalr	1844(ra) # 80001f54 <_Znwm>
    80004828:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    8000482c:	ffffe097          	auipc	ra,0xffffe
    80004830:	98c080e7          	jalr	-1652(ra) # 800021b8 <_ZN6ThreadC1Ev>
    80004834:	f95ff06f          	j	800047c8 <_Z20testConsumerProducerv+0x244>
    Thread::dispatch();
    80004838:	ffffe097          	auipc	ra,0xffffe
    8000483c:	958080e7          	jalr	-1704(ra) # 80002190 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80004840:	00000493          	li	s1,0
    80004844:	0099ce63          	blt	s3,s1,80004860 <_Z20testConsumerProducerv+0x2dc>
        waitForAll->wait();
    80004848:	00007517          	auipc	a0,0x7
    8000484c:	32053503          	ld	a0,800(a0) # 8000bb68 <_ZL10waitForAll>
    80004850:	ffffe097          	auipc	ra,0xffffe
    80004854:	9f8080e7          	jalr	-1544(ra) # 80002248 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80004858:	0014849b          	addiw	s1,s1,1
    8000485c:	fe9ff06f          	j	80004844 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80004860:	00007517          	auipc	a0,0x7
    80004864:	30853503          	ld	a0,776(a0) # 8000bb68 <_ZL10waitForAll>
    80004868:	00050863          	beqz	a0,80004878 <_Z20testConsumerProducerv+0x2f4>
    8000486c:	00053783          	ld	a5,0(a0)
    80004870:	0087b783          	ld	a5,8(a5)
    80004874:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    80004878:	00000493          	li	s1,0
    8000487c:	0080006f          	j	80004884 <_Z20testConsumerProducerv+0x300>
    for (int i = 0; i < threadNum; i++) {
    80004880:	0014849b          	addiw	s1,s1,1
    80004884:	0334d263          	bge	s1,s3,800048a8 <_Z20testConsumerProducerv+0x324>
        delete producers[i];
    80004888:	00349793          	slli	a5,s1,0x3
    8000488c:	00fa07b3          	add	a5,s4,a5
    80004890:	0007b503          	ld	a0,0(a5)
    80004894:	fe0506e3          	beqz	a0,80004880 <_Z20testConsumerProducerv+0x2fc>
    80004898:	00053783          	ld	a5,0(a0)
    8000489c:	0087b783          	ld	a5,8(a5)
    800048a0:	000780e7          	jalr	a5
    800048a4:	fddff06f          	j	80004880 <_Z20testConsumerProducerv+0x2fc>
    delete consumer;
    800048a8:	000b8a63          	beqz	s7,800048bc <_Z20testConsumerProducerv+0x338>
    800048ac:	000bb783          	ld	a5,0(s7)
    800048b0:	0087b783          	ld	a5,8(a5)
    800048b4:	000b8513          	mv	a0,s7
    800048b8:	000780e7          	jalr	a5
    delete buffer;
    800048bc:	000a8e63          	beqz	s5,800048d8 <_Z20testConsumerProducerv+0x354>
    800048c0:	000a8513          	mv	a0,s5
    800048c4:	00002097          	auipc	ra,0x2
    800048c8:	870080e7          	jalr	-1936(ra) # 80006134 <_ZN9BufferCPPD1Ev>
    800048cc:	000a8513          	mv	a0,s5
    800048d0:	ffffd097          	auipc	ra,0xffffd
    800048d4:	6d4080e7          	jalr	1748(ra) # 80001fa4 <_ZdlPv>
    800048d8:	000c0113          	mv	sp,s8
}
    800048dc:	f8040113          	addi	sp,s0,-128
    800048e0:	07813083          	ld	ra,120(sp)
    800048e4:	07013403          	ld	s0,112(sp)
    800048e8:	06813483          	ld	s1,104(sp)
    800048ec:	06013903          	ld	s2,96(sp)
    800048f0:	05813983          	ld	s3,88(sp)
    800048f4:	05013a03          	ld	s4,80(sp)
    800048f8:	04813a83          	ld	s5,72(sp)
    800048fc:	04013b03          	ld	s6,64(sp)
    80004900:	03813b83          	ld	s7,56(sp)
    80004904:	03013c03          	ld	s8,48(sp)
    80004908:	02813c83          	ld	s9,40(sp)
    8000490c:	08010113          	addi	sp,sp,128
    80004910:	00008067          	ret
    80004914:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    80004918:	000a8513          	mv	a0,s5
    8000491c:	ffffd097          	auipc	ra,0xffffd
    80004920:	688080e7          	jalr	1672(ra) # 80001fa4 <_ZdlPv>
    80004924:	00048513          	mv	a0,s1
    80004928:	00008097          	auipc	ra,0x8
    8000492c:	340080e7          	jalr	832(ra) # 8000cc68 <_Unwind_Resume>
    80004930:	00050493          	mv	s1,a0
    waitForAll = new Semaphore(0);
    80004934:	00090513          	mv	a0,s2
    80004938:	ffffd097          	auipc	ra,0xffffd
    8000493c:	66c080e7          	jalr	1644(ra) # 80001fa4 <_ZdlPv>
    80004940:	00048513          	mv	a0,s1
    80004944:	00008097          	auipc	ra,0x8
    80004948:	324080e7          	jalr	804(ra) # 8000cc68 <_Unwind_Resume>
    8000494c:	00050493          	mv	s1,a0
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80004950:	000b8513          	mv	a0,s7
    80004954:	ffffd097          	auipc	ra,0xffffd
    80004958:	650080e7          	jalr	1616(ra) # 80001fa4 <_ZdlPv>
    8000495c:	00048513          	mv	a0,s1
    80004960:	00008097          	auipc	ra,0x8
    80004964:	308080e7          	jalr	776(ra) # 8000cc68 <_Unwind_Resume>
    80004968:	00050913          	mv	s2,a0
    producers[0] = new ProducerKeyborad(&threadData[0]);
    8000496c:	00048513          	mv	a0,s1
    80004970:	ffffd097          	auipc	ra,0xffffd
    80004974:	634080e7          	jalr	1588(ra) # 80001fa4 <_ZdlPv>
    80004978:	00090513          	mv	a0,s2
    8000497c:	00008097          	auipc	ra,0x8
    80004980:	2ec080e7          	jalr	748(ra) # 8000cc68 <_Unwind_Resume>
    80004984:	00050493          	mv	s1,a0
        producers[i] = new Producer(&threadData[i]);
    80004988:	000c8513          	mv	a0,s9
    8000498c:	ffffd097          	auipc	ra,0xffffd
    80004990:	618080e7          	jalr	1560(ra) # 80001fa4 <_ZdlPv>
    80004994:	00048513          	mv	a0,s1
    80004998:	00008097          	auipc	ra,0x8
    8000499c:	2d0080e7          	jalr	720(ra) # 8000cc68 <_Unwind_Resume>

00000000800049a0 <_ZN8Consumer3runEv>:
    void run() override {
    800049a0:	fd010113          	addi	sp,sp,-48
    800049a4:	02113423          	sd	ra,40(sp)
    800049a8:	02813023          	sd	s0,32(sp)
    800049ac:	00913c23          	sd	s1,24(sp)
    800049b0:	01213823          	sd	s2,16(sp)
    800049b4:	01313423          	sd	s3,8(sp)
    800049b8:	03010413          	addi	s0,sp,48
    800049bc:	00050913          	mv	s2,a0
        int i = 0;
    800049c0:	00000993          	li	s3,0
    800049c4:	0100006f          	j	800049d4 <_ZN8Consumer3runEv+0x34>
                Console::putc('\n');
    800049c8:	00a00513          	li	a0,10
    800049cc:	ffffe097          	auipc	ra,0xffffe
    800049d0:	8fc080e7          	jalr	-1796(ra) # 800022c8 <_ZN7Console4putcEc>
        while (!threadEnd) {
    800049d4:	00007797          	auipc	a5,0x7
    800049d8:	18c7a783          	lw	a5,396(a5) # 8000bb60 <_ZL9threadEnd>
    800049dc:	04079a63          	bnez	a5,80004a30 <_ZN8Consumer3runEv+0x90>
            int key = td->buffer->get();
    800049e0:	02093783          	ld	a5,32(s2)
    800049e4:	0087b503          	ld	a0,8(a5)
    800049e8:	00001097          	auipc	ra,0x1
    800049ec:	638080e7          	jalr	1592(ra) # 80006020 <_ZN9BufferCPP3getEv>
            i++;
    800049f0:	0019849b          	addiw	s1,s3,1
    800049f4:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    800049f8:	0ff57513          	andi	a0,a0,255
    800049fc:	ffffe097          	auipc	ra,0xffffe
    80004a00:	8cc080e7          	jalr	-1844(ra) # 800022c8 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80004a04:	05000793          	li	a5,80
    80004a08:	02f4e4bb          	remw	s1,s1,a5
    80004a0c:	fc0494e3          	bnez	s1,800049d4 <_ZN8Consumer3runEv+0x34>
    80004a10:	fb9ff06f          	j	800049c8 <_ZN8Consumer3runEv+0x28>
            int key = td->buffer->get();
    80004a14:	02093783          	ld	a5,32(s2)
    80004a18:	0087b503          	ld	a0,8(a5)
    80004a1c:	00001097          	auipc	ra,0x1
    80004a20:	604080e7          	jalr	1540(ra) # 80006020 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80004a24:	0ff57513          	andi	a0,a0,255
    80004a28:	ffffe097          	auipc	ra,0xffffe
    80004a2c:	8a0080e7          	jalr	-1888(ra) # 800022c8 <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    80004a30:	02093783          	ld	a5,32(s2)
    80004a34:	0087b503          	ld	a0,8(a5)
    80004a38:	00001097          	auipc	ra,0x1
    80004a3c:	674080e7          	jalr	1652(ra) # 800060ac <_ZN9BufferCPP6getCntEv>
    80004a40:	fca04ae3          	bgtz	a0,80004a14 <_ZN8Consumer3runEv+0x74>
        td->sem->signal();
    80004a44:	02093783          	ld	a5,32(s2)
    80004a48:	0107b503          	ld	a0,16(a5)
    80004a4c:	ffffe097          	auipc	ra,0xffffe
    80004a50:	828080e7          	jalr	-2008(ra) # 80002274 <_ZN9Semaphore6signalEv>
    }
    80004a54:	02813083          	ld	ra,40(sp)
    80004a58:	02013403          	ld	s0,32(sp)
    80004a5c:	01813483          	ld	s1,24(sp)
    80004a60:	01013903          	ld	s2,16(sp)
    80004a64:	00813983          	ld	s3,8(sp)
    80004a68:	03010113          	addi	sp,sp,48
    80004a6c:	00008067          	ret

0000000080004a70 <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    80004a70:	ff010113          	addi	sp,sp,-16
    80004a74:	00113423          	sd	ra,8(sp)
    80004a78:	00813023          	sd	s0,0(sp)
    80004a7c:	01010413          	addi	s0,sp,16
    80004a80:	00007797          	auipc	a5,0x7
    80004a84:	eb078793          	addi	a5,a5,-336 # 8000b930 <_ZTV8Consumer+0x10>
    80004a88:	00f53023          	sd	a5,0(a0)
    80004a8c:	ffffd097          	auipc	ra,0xffffd
    80004a90:	568080e7          	jalr	1384(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004a94:	00813083          	ld	ra,8(sp)
    80004a98:	00013403          	ld	s0,0(sp)
    80004a9c:	01010113          	addi	sp,sp,16
    80004aa0:	00008067          	ret

0000000080004aa4 <_ZN8ConsumerD0Ev>:
    80004aa4:	fe010113          	addi	sp,sp,-32
    80004aa8:	00113c23          	sd	ra,24(sp)
    80004aac:	00813823          	sd	s0,16(sp)
    80004ab0:	00913423          	sd	s1,8(sp)
    80004ab4:	02010413          	addi	s0,sp,32
    80004ab8:	00050493          	mv	s1,a0
    80004abc:	00007797          	auipc	a5,0x7
    80004ac0:	e7478793          	addi	a5,a5,-396 # 8000b930 <_ZTV8Consumer+0x10>
    80004ac4:	00f53023          	sd	a5,0(a0)
    80004ac8:	ffffd097          	auipc	ra,0xffffd
    80004acc:	52c080e7          	jalr	1324(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004ad0:	00048513          	mv	a0,s1
    80004ad4:	ffffd097          	auipc	ra,0xffffd
    80004ad8:	4d0080e7          	jalr	1232(ra) # 80001fa4 <_ZdlPv>
    80004adc:	01813083          	ld	ra,24(sp)
    80004ae0:	01013403          	ld	s0,16(sp)
    80004ae4:	00813483          	ld	s1,8(sp)
    80004ae8:	02010113          	addi	sp,sp,32
    80004aec:	00008067          	ret

0000000080004af0 <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    80004af0:	ff010113          	addi	sp,sp,-16
    80004af4:	00113423          	sd	ra,8(sp)
    80004af8:	00813023          	sd	s0,0(sp)
    80004afc:	01010413          	addi	s0,sp,16
    80004b00:	00007797          	auipc	a5,0x7
    80004b04:	de078793          	addi	a5,a5,-544 # 8000b8e0 <_ZTV16ProducerKeyborad+0x10>
    80004b08:	00f53023          	sd	a5,0(a0)
    80004b0c:	ffffd097          	auipc	ra,0xffffd
    80004b10:	4e8080e7          	jalr	1256(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004b14:	00813083          	ld	ra,8(sp)
    80004b18:	00013403          	ld	s0,0(sp)
    80004b1c:	01010113          	addi	sp,sp,16
    80004b20:	00008067          	ret

0000000080004b24 <_ZN16ProducerKeyboradD0Ev>:
    80004b24:	fe010113          	addi	sp,sp,-32
    80004b28:	00113c23          	sd	ra,24(sp)
    80004b2c:	00813823          	sd	s0,16(sp)
    80004b30:	00913423          	sd	s1,8(sp)
    80004b34:	02010413          	addi	s0,sp,32
    80004b38:	00050493          	mv	s1,a0
    80004b3c:	00007797          	auipc	a5,0x7
    80004b40:	da478793          	addi	a5,a5,-604 # 8000b8e0 <_ZTV16ProducerKeyborad+0x10>
    80004b44:	00f53023          	sd	a5,0(a0)
    80004b48:	ffffd097          	auipc	ra,0xffffd
    80004b4c:	4ac080e7          	jalr	1196(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004b50:	00048513          	mv	a0,s1
    80004b54:	ffffd097          	auipc	ra,0xffffd
    80004b58:	450080e7          	jalr	1104(ra) # 80001fa4 <_ZdlPv>
    80004b5c:	01813083          	ld	ra,24(sp)
    80004b60:	01013403          	ld	s0,16(sp)
    80004b64:	00813483          	ld	s1,8(sp)
    80004b68:	02010113          	addi	sp,sp,32
    80004b6c:	00008067          	ret

0000000080004b70 <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    80004b70:	ff010113          	addi	sp,sp,-16
    80004b74:	00113423          	sd	ra,8(sp)
    80004b78:	00813023          	sd	s0,0(sp)
    80004b7c:	01010413          	addi	s0,sp,16
    80004b80:	00007797          	auipc	a5,0x7
    80004b84:	d8878793          	addi	a5,a5,-632 # 8000b908 <_ZTV8Producer+0x10>
    80004b88:	00f53023          	sd	a5,0(a0)
    80004b8c:	ffffd097          	auipc	ra,0xffffd
    80004b90:	468080e7          	jalr	1128(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004b94:	00813083          	ld	ra,8(sp)
    80004b98:	00013403          	ld	s0,0(sp)
    80004b9c:	01010113          	addi	sp,sp,16
    80004ba0:	00008067          	ret

0000000080004ba4 <_ZN8ProducerD0Ev>:
    80004ba4:	fe010113          	addi	sp,sp,-32
    80004ba8:	00113c23          	sd	ra,24(sp)
    80004bac:	00813823          	sd	s0,16(sp)
    80004bb0:	00913423          	sd	s1,8(sp)
    80004bb4:	02010413          	addi	s0,sp,32
    80004bb8:	00050493          	mv	s1,a0
    80004bbc:	00007797          	auipc	a5,0x7
    80004bc0:	d4c78793          	addi	a5,a5,-692 # 8000b908 <_ZTV8Producer+0x10>
    80004bc4:	00f53023          	sd	a5,0(a0)
    80004bc8:	ffffd097          	auipc	ra,0xffffd
    80004bcc:	42c080e7          	jalr	1068(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80004bd0:	00048513          	mv	a0,s1
    80004bd4:	ffffd097          	auipc	ra,0xffffd
    80004bd8:	3d0080e7          	jalr	976(ra) # 80001fa4 <_ZdlPv>
    80004bdc:	01813083          	ld	ra,24(sp)
    80004be0:	01013403          	ld	s0,16(sp)
    80004be4:	00813483          	ld	s1,8(sp)
    80004be8:	02010113          	addi	sp,sp,32
    80004bec:	00008067          	ret

0000000080004bf0 <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    80004bf0:	fe010113          	addi	sp,sp,-32
    80004bf4:	00113c23          	sd	ra,24(sp)
    80004bf8:	00813823          	sd	s0,16(sp)
    80004bfc:	00913423          	sd	s1,8(sp)
    80004c00:	02010413          	addi	s0,sp,32
    80004c04:	00050493          	mv	s1,a0
        while ((key = getc()) != 49) {
    80004c08:	ffffd097          	auipc	ra,0xffffd
    80004c0c:	a4c080e7          	jalr	-1460(ra) # 80001654 <getc>
    80004c10:	0005059b          	sext.w	a1,a0
    80004c14:	03100793          	li	a5,49
    80004c18:	00f58c63          	beq	a1,a5,80004c30 <_ZN16ProducerKeyborad3runEv+0x40>
            td->buffer->put(key);
    80004c1c:	0204b783          	ld	a5,32(s1)
    80004c20:	0087b503          	ld	a0,8(a5)
    80004c24:	00001097          	auipc	ra,0x1
    80004c28:	36c080e7          	jalr	876(ra) # 80005f90 <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 49) {
    80004c2c:	fddff06f          	j	80004c08 <_ZN16ProducerKeyborad3runEv+0x18>
        threadEnd = 1;
    80004c30:	00100793          	li	a5,1
    80004c34:	00007717          	auipc	a4,0x7
    80004c38:	f2f72623          	sw	a5,-212(a4) # 8000bb60 <_ZL9threadEnd>
        td->buffer->put('!');
    80004c3c:	0204b783          	ld	a5,32(s1)
    80004c40:	02100593          	li	a1,33
    80004c44:	0087b503          	ld	a0,8(a5)
    80004c48:	00001097          	auipc	ra,0x1
    80004c4c:	348080e7          	jalr	840(ra) # 80005f90 <_ZN9BufferCPP3putEi>
        td->sem->signal();
    80004c50:	0204b783          	ld	a5,32(s1)
    80004c54:	0107b503          	ld	a0,16(a5)
    80004c58:	ffffd097          	auipc	ra,0xffffd
    80004c5c:	61c080e7          	jalr	1564(ra) # 80002274 <_ZN9Semaphore6signalEv>
    }
    80004c60:	01813083          	ld	ra,24(sp)
    80004c64:	01013403          	ld	s0,16(sp)
    80004c68:	00813483          	ld	s1,8(sp)
    80004c6c:	02010113          	addi	sp,sp,32
    80004c70:	00008067          	ret

0000000080004c74 <_ZN8Producer3runEv>:
    void run() override {
    80004c74:	fe010113          	addi	sp,sp,-32
    80004c78:	00113c23          	sd	ra,24(sp)
    80004c7c:	00813823          	sd	s0,16(sp)
    80004c80:	00913423          	sd	s1,8(sp)
    80004c84:	01213023          	sd	s2,0(sp)
    80004c88:	02010413          	addi	s0,sp,32
    80004c8c:	00050493          	mv	s1,a0
        int i = 0;
    80004c90:	00000913          	li	s2,0
        while (!threadEnd) {
    80004c94:	00007797          	auipc	a5,0x7
    80004c98:	ecc7a783          	lw	a5,-308(a5) # 8000bb60 <_ZL9threadEnd>
    80004c9c:	04079263          	bnez	a5,80004ce0 <_ZN8Producer3runEv+0x6c>
            td->buffer->put(td->id + '0');
    80004ca0:	0204b783          	ld	a5,32(s1)
    80004ca4:	0007a583          	lw	a1,0(a5)
    80004ca8:	0305859b          	addiw	a1,a1,48
    80004cac:	0087b503          	ld	a0,8(a5)
    80004cb0:	00001097          	auipc	ra,0x1
    80004cb4:	2e0080e7          	jalr	736(ra) # 80005f90 <_ZN9BufferCPP3putEi>
            i++;
    80004cb8:	0019071b          	addiw	a4,s2,1
    80004cbc:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    80004cc0:	0204b783          	ld	a5,32(s1)
    80004cc4:	0007a783          	lw	a5,0(a5)
    80004cc8:	00e787bb          	addw	a5,a5,a4
    80004ccc:	00500513          	li	a0,5
    80004cd0:	02a7e53b          	remw	a0,a5,a0
    80004cd4:	ffffd097          	auipc	ra,0xffffd
    80004cd8:	514080e7          	jalr	1300(ra) # 800021e8 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80004cdc:	fb9ff06f          	j	80004c94 <_ZN8Producer3runEv+0x20>
        td->sem->signal();
    80004ce0:	0204b783          	ld	a5,32(s1)
    80004ce4:	0107b503          	ld	a0,16(a5)
    80004ce8:	ffffd097          	auipc	ra,0xffffd
    80004cec:	58c080e7          	jalr	1420(ra) # 80002274 <_ZN9Semaphore6signalEv>
    }
    80004cf0:	01813083          	ld	ra,24(sp)
    80004cf4:	01013403          	ld	s0,16(sp)
    80004cf8:	00813483          	ld	s1,8(sp)
    80004cfc:	00013903          	ld	s2,0(sp)
    80004d00:	02010113          	addi	sp,sp,32
    80004d04:	00008067          	ret

0000000080004d08 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004d08:	fe010113          	addi	sp,sp,-32
    80004d0c:	00113c23          	sd	ra,24(sp)
    80004d10:	00813823          	sd	s0,16(sp)
    80004d14:	00913423          	sd	s1,8(sp)
    80004d18:	01213023          	sd	s2,0(sp)
    80004d1c:	02010413          	addi	s0,sp,32
    80004d20:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004d24:	00100793          	li	a5,1
    80004d28:	02a7f863          	bgeu	a5,a0,80004d58 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004d2c:	00a00793          	li	a5,10
    80004d30:	02f577b3          	remu	a5,a0,a5
    80004d34:	02078e63          	beqz	a5,80004d70 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004d38:	fff48513          	addi	a0,s1,-1
    80004d3c:	00000097          	auipc	ra,0x0
    80004d40:	fcc080e7          	jalr	-52(ra) # 80004d08 <_ZL9fibonaccim>
    80004d44:	00050913          	mv	s2,a0
    80004d48:	ffe48513          	addi	a0,s1,-2
    80004d4c:	00000097          	auipc	ra,0x0
    80004d50:	fbc080e7          	jalr	-68(ra) # 80004d08 <_ZL9fibonaccim>
    80004d54:	00a90533          	add	a0,s2,a0
}
    80004d58:	01813083          	ld	ra,24(sp)
    80004d5c:	01013403          	ld	s0,16(sp)
    80004d60:	00813483          	ld	s1,8(sp)
    80004d64:	00013903          	ld	s2,0(sp)
    80004d68:	02010113          	addi	sp,sp,32
    80004d6c:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004d70:	ffffc097          	auipc	ra,0xffffc
    80004d74:	6e4080e7          	jalr	1764(ra) # 80001454 <thread_dispatch>
    80004d78:	fc1ff06f          	j	80004d38 <_ZL9fibonaccim+0x30>

0000000080004d7c <_ZL11workerBodyDPv>:
    printString("C finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004d7c:	fe010113          	addi	sp,sp,-32
    80004d80:	00113c23          	sd	ra,24(sp)
    80004d84:	00813823          	sd	s0,16(sp)
    80004d88:	00913423          	sd	s1,8(sp)
    80004d8c:	01213023          	sd	s2,0(sp)
    80004d90:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004d94:	00a00493          	li	s1,10
    80004d98:	0400006f          	j	80004dd8 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004d9c:	00004517          	auipc	a0,0x4
    80004da0:	2c450513          	addi	a0,a0,708 # 80009060 <CONSOLE_STATUS+0x50>
    80004da4:	00001097          	auipc	ra,0x1
    80004da8:	dc8080e7          	jalr	-568(ra) # 80005b6c <_Z11printStringPKc>
    80004dac:	00000613          	li	a2,0
    80004db0:	00a00593          	li	a1,10
    80004db4:	00048513          	mv	a0,s1
    80004db8:	00001097          	auipc	ra,0x1
    80004dbc:	f64080e7          	jalr	-156(ra) # 80005d1c <_Z8printIntiii>
    80004dc0:	00004517          	auipc	a0,0x4
    80004dc4:	68850513          	addi	a0,a0,1672 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004dc8:	00001097          	auipc	ra,0x1
    80004dcc:	da4080e7          	jalr	-604(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004dd0:	0014849b          	addiw	s1,s1,1
    80004dd4:	0ff4f493          	andi	s1,s1,255
    80004dd8:	00c00793          	li	a5,12
    80004ddc:	fc97f0e3          	bgeu	a5,s1,80004d9c <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004de0:	00004517          	auipc	a0,0x4
    80004de4:	49050513          	addi	a0,a0,1168 # 80009270 <_ZZ13printInteger1mE6digits+0x138>
    80004de8:	00001097          	auipc	ra,0x1
    80004dec:	d84080e7          	jalr	-636(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004df0:	00500313          	li	t1,5
    thread_dispatch();
    80004df4:	ffffc097          	auipc	ra,0xffffc
    80004df8:	660080e7          	jalr	1632(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    80004dfc:	01000513          	li	a0,16
    80004e00:	00000097          	auipc	ra,0x0
    80004e04:	f08080e7          	jalr	-248(ra) # 80004d08 <_ZL9fibonaccim>
    80004e08:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004e0c:	00004517          	auipc	a0,0x4
    80004e10:	26c50513          	addi	a0,a0,620 # 80009078 <CONSOLE_STATUS+0x68>
    80004e14:	00001097          	auipc	ra,0x1
    80004e18:	d58080e7          	jalr	-680(ra) # 80005b6c <_Z11printStringPKc>
    80004e1c:	00000613          	li	a2,0
    80004e20:	00a00593          	li	a1,10
    80004e24:	0009051b          	sext.w	a0,s2
    80004e28:	00001097          	auipc	ra,0x1
    80004e2c:	ef4080e7          	jalr	-268(ra) # 80005d1c <_Z8printIntiii>
    80004e30:	00004517          	auipc	a0,0x4
    80004e34:	61850513          	addi	a0,a0,1560 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004e38:	00001097          	auipc	ra,0x1
    80004e3c:	d34080e7          	jalr	-716(ra) # 80005b6c <_Z11printStringPKc>
    80004e40:	0400006f          	j	80004e80 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004e44:	00004517          	auipc	a0,0x4
    80004e48:	21c50513          	addi	a0,a0,540 # 80009060 <CONSOLE_STATUS+0x50>
    80004e4c:	00001097          	auipc	ra,0x1
    80004e50:	d20080e7          	jalr	-736(ra) # 80005b6c <_Z11printStringPKc>
    80004e54:	00000613          	li	a2,0
    80004e58:	00a00593          	li	a1,10
    80004e5c:	00048513          	mv	a0,s1
    80004e60:	00001097          	auipc	ra,0x1
    80004e64:	ebc080e7          	jalr	-324(ra) # 80005d1c <_Z8printIntiii>
    80004e68:	00004517          	auipc	a0,0x4
    80004e6c:	5e050513          	addi	a0,a0,1504 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004e70:	00001097          	auipc	ra,0x1
    80004e74:	cfc080e7          	jalr	-772(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004e78:	0014849b          	addiw	s1,s1,1
    80004e7c:	0ff4f493          	andi	s1,s1,255
    80004e80:	00f00793          	li	a5,15
    80004e84:	fc97f0e3          	bgeu	a5,s1,80004e44 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004e88:	00004517          	auipc	a0,0x4
    80004e8c:	3f850513          	addi	a0,a0,1016 # 80009280 <_ZZ13printInteger1mE6digits+0x148>
    80004e90:	00001097          	auipc	ra,0x1
    80004e94:	cdc080e7          	jalr	-804(ra) # 80005b6c <_Z11printStringPKc>
    finishedD = true;
    80004e98:	00100793          	li	a5,1
    80004e9c:	00007717          	auipc	a4,0x7
    80004ea0:	ccf70a23          	sb	a5,-812(a4) # 8000bb70 <_ZL9finishedD>
    thread_dispatch();
    80004ea4:	ffffc097          	auipc	ra,0xffffc
    80004ea8:	5b0080e7          	jalr	1456(ra) # 80001454 <thread_dispatch>
}
    80004eac:	01813083          	ld	ra,24(sp)
    80004eb0:	01013403          	ld	s0,16(sp)
    80004eb4:	00813483          	ld	s1,8(sp)
    80004eb8:	00013903          	ld	s2,0(sp)
    80004ebc:	02010113          	addi	sp,sp,32
    80004ec0:	00008067          	ret

0000000080004ec4 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004ec4:	fe010113          	addi	sp,sp,-32
    80004ec8:	00113c23          	sd	ra,24(sp)
    80004ecc:	00813823          	sd	s0,16(sp)
    80004ed0:	00913423          	sd	s1,8(sp)
    80004ed4:	01213023          	sd	s2,0(sp)
    80004ed8:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004edc:	00000493          	li	s1,0
    80004ee0:	0400006f          	j	80004f20 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004ee4:	00004517          	auipc	a0,0x4
    80004ee8:	14c50513          	addi	a0,a0,332 # 80009030 <CONSOLE_STATUS+0x20>
    80004eec:	00001097          	auipc	ra,0x1
    80004ef0:	c80080e7          	jalr	-896(ra) # 80005b6c <_Z11printStringPKc>
    80004ef4:	00000613          	li	a2,0
    80004ef8:	00a00593          	li	a1,10
    80004efc:	00048513          	mv	a0,s1
    80004f00:	00001097          	auipc	ra,0x1
    80004f04:	e1c080e7          	jalr	-484(ra) # 80005d1c <_Z8printIntiii>
    80004f08:	00004517          	auipc	a0,0x4
    80004f0c:	54050513          	addi	a0,a0,1344 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004f10:	00001097          	auipc	ra,0x1
    80004f14:	c5c080e7          	jalr	-932(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004f18:	0014849b          	addiw	s1,s1,1
    80004f1c:	0ff4f493          	andi	s1,s1,255
    80004f20:	00200793          	li	a5,2
    80004f24:	fc97f0e3          	bgeu	a5,s1,80004ee4 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004f28:	00004517          	auipc	a0,0x4
    80004f2c:	32850513          	addi	a0,a0,808 # 80009250 <_ZZ13printInteger1mE6digits+0x118>
    80004f30:	00001097          	auipc	ra,0x1
    80004f34:	c3c080e7          	jalr	-964(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004f38:	00700313          	li	t1,7
    thread_dispatch();
    80004f3c:	ffffc097          	auipc	ra,0xffffc
    80004f40:	518080e7          	jalr	1304(ra) # 80001454 <thread_dispatch>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004f44:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004f48:	00004517          	auipc	a0,0x4
    80004f4c:	10050513          	addi	a0,a0,256 # 80009048 <CONSOLE_STATUS+0x38>
    80004f50:	00001097          	auipc	ra,0x1
    80004f54:	c1c080e7          	jalr	-996(ra) # 80005b6c <_Z11printStringPKc>
    80004f58:	00000613          	li	a2,0
    80004f5c:	00a00593          	li	a1,10
    80004f60:	0009051b          	sext.w	a0,s2
    80004f64:	00001097          	auipc	ra,0x1
    80004f68:	db8080e7          	jalr	-584(ra) # 80005d1c <_Z8printIntiii>
    80004f6c:	00004517          	auipc	a0,0x4
    80004f70:	4dc50513          	addi	a0,a0,1244 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004f74:	00001097          	auipc	ra,0x1
    80004f78:	bf8080e7          	jalr	-1032(ra) # 80005b6c <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004f7c:	00c00513          	li	a0,12
    80004f80:	00000097          	auipc	ra,0x0
    80004f84:	d88080e7          	jalr	-632(ra) # 80004d08 <_ZL9fibonaccim>
    80004f88:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004f8c:	00004517          	auipc	a0,0x4
    80004f90:	0c450513          	addi	a0,a0,196 # 80009050 <CONSOLE_STATUS+0x40>
    80004f94:	00001097          	auipc	ra,0x1
    80004f98:	bd8080e7          	jalr	-1064(ra) # 80005b6c <_Z11printStringPKc>
    80004f9c:	00000613          	li	a2,0
    80004fa0:	00a00593          	li	a1,10
    80004fa4:	0009051b          	sext.w	a0,s2
    80004fa8:	00001097          	auipc	ra,0x1
    80004fac:	d74080e7          	jalr	-652(ra) # 80005d1c <_Z8printIntiii>
    80004fb0:	00004517          	auipc	a0,0x4
    80004fb4:	49850513          	addi	a0,a0,1176 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004fb8:	00001097          	auipc	ra,0x1
    80004fbc:	bb4080e7          	jalr	-1100(ra) # 80005b6c <_Z11printStringPKc>
    80004fc0:	0400006f          	j	80005000 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004fc4:	00004517          	auipc	a0,0x4
    80004fc8:	06c50513          	addi	a0,a0,108 # 80009030 <CONSOLE_STATUS+0x20>
    80004fcc:	00001097          	auipc	ra,0x1
    80004fd0:	ba0080e7          	jalr	-1120(ra) # 80005b6c <_Z11printStringPKc>
    80004fd4:	00000613          	li	a2,0
    80004fd8:	00a00593          	li	a1,10
    80004fdc:	00048513          	mv	a0,s1
    80004fe0:	00001097          	auipc	ra,0x1
    80004fe4:	d3c080e7          	jalr	-708(ra) # 80005d1c <_Z8printIntiii>
    80004fe8:	00004517          	auipc	a0,0x4
    80004fec:	46050513          	addi	a0,a0,1120 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80004ff0:	00001097          	auipc	ra,0x1
    80004ff4:	b7c080e7          	jalr	-1156(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004ff8:	0014849b          	addiw	s1,s1,1
    80004ffc:	0ff4f493          	andi	s1,s1,255
    80005000:	00500793          	li	a5,5
    80005004:	fc97f0e3          	bgeu	a5,s1,80004fc4 <_ZL11workerBodyCPv+0x100>
    printString("C finished!\n");
    80005008:	00004517          	auipc	a0,0x4
    8000500c:	25850513          	addi	a0,a0,600 # 80009260 <_ZZ13printInteger1mE6digits+0x128>
    80005010:	00001097          	auipc	ra,0x1
    80005014:	b5c080e7          	jalr	-1188(ra) # 80005b6c <_Z11printStringPKc>
    finishedC = true;
    80005018:	00100793          	li	a5,1
    8000501c:	00007717          	auipc	a4,0x7
    80005020:	b4f70aa3          	sb	a5,-1195(a4) # 8000bb71 <_ZL9finishedC>
    thread_dispatch();
    80005024:	ffffc097          	auipc	ra,0xffffc
    80005028:	430080e7          	jalr	1072(ra) # 80001454 <thread_dispatch>
}
    8000502c:	01813083          	ld	ra,24(sp)
    80005030:	01013403          	ld	s0,16(sp)
    80005034:	00813483          	ld	s1,8(sp)
    80005038:	00013903          	ld	s2,0(sp)
    8000503c:	02010113          	addi	sp,sp,32
    80005040:	00008067          	ret

0000000080005044 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80005044:	fe010113          	addi	sp,sp,-32
    80005048:	00113c23          	sd	ra,24(sp)
    8000504c:	00813823          	sd	s0,16(sp)
    80005050:	00913423          	sd	s1,8(sp)
    80005054:	01213023          	sd	s2,0(sp)
    80005058:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    8000505c:	00000913          	li	s2,0
    80005060:	0380006f          	j	80005098 <_ZL11workerBodyBPv+0x54>
            thread_dispatch();
    80005064:	ffffc097          	auipc	ra,0xffffc
    80005068:	3f0080e7          	jalr	1008(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    8000506c:	00148493          	addi	s1,s1,1
    80005070:	000027b7          	lui	a5,0x2
    80005074:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80005078:	0097ee63          	bltu	a5,s1,80005094 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000507c:	00000713          	li	a4,0
    80005080:	000077b7          	lui	a5,0x7
    80005084:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80005088:	fce7eee3          	bltu	a5,a4,80005064 <_ZL11workerBodyBPv+0x20>
    8000508c:	00170713          	addi	a4,a4,1
    80005090:	ff1ff06f          	j	80005080 <_ZL11workerBodyBPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80005094:	00190913          	addi	s2,s2,1
    80005098:	00f00793          	li	a5,15
    8000509c:	0527e063          	bltu	a5,s2,800050dc <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    800050a0:	00004517          	auipc	a0,0x4
    800050a4:	f8850513          	addi	a0,a0,-120 # 80009028 <CONSOLE_STATUS+0x18>
    800050a8:	00001097          	auipc	ra,0x1
    800050ac:	ac4080e7          	jalr	-1340(ra) # 80005b6c <_Z11printStringPKc>
    800050b0:	00000613          	li	a2,0
    800050b4:	00a00593          	li	a1,10
    800050b8:	0009051b          	sext.w	a0,s2
    800050bc:	00001097          	auipc	ra,0x1
    800050c0:	c60080e7          	jalr	-928(ra) # 80005d1c <_Z8printIntiii>
    800050c4:	00004517          	auipc	a0,0x4
    800050c8:	38450513          	addi	a0,a0,900 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    800050cc:	00001097          	auipc	ra,0x1
    800050d0:	aa0080e7          	jalr	-1376(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800050d4:	00000493          	li	s1,0
    800050d8:	f99ff06f          	j	80005070 <_ZL11workerBodyBPv+0x2c>
    printString("B finished!\n");
    800050dc:	00004517          	auipc	a0,0x4
    800050e0:	16450513          	addi	a0,a0,356 # 80009240 <_ZZ13printInteger1mE6digits+0x108>
    800050e4:	00001097          	auipc	ra,0x1
    800050e8:	a88080e7          	jalr	-1400(ra) # 80005b6c <_Z11printStringPKc>
    finishedB = true;
    800050ec:	00100793          	li	a5,1
    800050f0:	00007717          	auipc	a4,0x7
    800050f4:	a8f70123          	sb	a5,-1406(a4) # 8000bb72 <_ZL9finishedB>
    thread_dispatch();
    800050f8:	ffffc097          	auipc	ra,0xffffc
    800050fc:	35c080e7          	jalr	860(ra) # 80001454 <thread_dispatch>
}
    80005100:	01813083          	ld	ra,24(sp)
    80005104:	01013403          	ld	s0,16(sp)
    80005108:	00813483          	ld	s1,8(sp)
    8000510c:	00013903          	ld	s2,0(sp)
    80005110:	02010113          	addi	sp,sp,32
    80005114:	00008067          	ret

0000000080005118 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80005118:	fe010113          	addi	sp,sp,-32
    8000511c:	00113c23          	sd	ra,24(sp)
    80005120:	00813823          	sd	s0,16(sp)
    80005124:	00913423          	sd	s1,8(sp)
    80005128:	01213023          	sd	s2,0(sp)
    8000512c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80005130:	00000913          	li	s2,0
    80005134:	0380006f          	j	8000516c <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80005138:	ffffc097          	auipc	ra,0xffffc
    8000513c:	31c080e7          	jalr	796(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80005140:	00148493          	addi	s1,s1,1
    80005144:	000027b7          	lui	a5,0x2
    80005148:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000514c:	0097ee63          	bltu	a5,s1,80005168 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80005150:	00000713          	li	a4,0
    80005154:	000077b7          	lui	a5,0x7
    80005158:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000515c:	fce7eee3          	bltu	a5,a4,80005138 <_ZL11workerBodyAPv+0x20>
    80005160:	00170713          	addi	a4,a4,1
    80005164:	ff1ff06f          	j	80005154 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80005168:	00190913          	addi	s2,s2,1
    8000516c:	00900793          	li	a5,9
    80005170:	0527e063          	bltu	a5,s2,800051b0 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80005174:	00004517          	auipc	a0,0x4
    80005178:	eac50513          	addi	a0,a0,-340 # 80009020 <CONSOLE_STATUS+0x10>
    8000517c:	00001097          	auipc	ra,0x1
    80005180:	9f0080e7          	jalr	-1552(ra) # 80005b6c <_Z11printStringPKc>
    80005184:	00000613          	li	a2,0
    80005188:	00a00593          	li	a1,10
    8000518c:	0009051b          	sext.w	a0,s2
    80005190:	00001097          	auipc	ra,0x1
    80005194:	b8c080e7          	jalr	-1140(ra) # 80005d1c <_Z8printIntiii>
    80005198:	00004517          	auipc	a0,0x4
    8000519c:	2b050513          	addi	a0,a0,688 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    800051a0:	00001097          	auipc	ra,0x1
    800051a4:	9cc080e7          	jalr	-1588(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800051a8:	00000493          	li	s1,0
    800051ac:	f99ff06f          	j	80005144 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    800051b0:	00004517          	auipc	a0,0x4
    800051b4:	08050513          	addi	a0,a0,128 # 80009230 <_ZZ13printInteger1mE6digits+0xf8>
    800051b8:	00001097          	auipc	ra,0x1
    800051bc:	9b4080e7          	jalr	-1612(ra) # 80005b6c <_Z11printStringPKc>
    finishedA = true;
    800051c0:	00100793          	li	a5,1
    800051c4:	00007717          	auipc	a4,0x7
    800051c8:	9af707a3          	sb	a5,-1617(a4) # 8000bb73 <_ZL9finishedA>
}
    800051cc:	01813083          	ld	ra,24(sp)
    800051d0:	01013403          	ld	s0,16(sp)
    800051d4:	00813483          	ld	s1,8(sp)
    800051d8:	00013903          	ld	s2,0(sp)
    800051dc:	02010113          	addi	sp,sp,32
    800051e0:	00008067          	ret

00000000800051e4 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    800051e4:	fd010113          	addi	sp,sp,-48
    800051e8:	02113423          	sd	ra,40(sp)
    800051ec:	02813023          	sd	s0,32(sp)
    800051f0:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800051f4:	00000613          	li	a2,0
    800051f8:	00000597          	auipc	a1,0x0
    800051fc:	f2058593          	addi	a1,a1,-224 # 80005118 <_ZL11workerBodyAPv>
    80005200:	fd040513          	addi	a0,s0,-48
    80005204:	ffffc097          	auipc	ra,0xffffc
    80005208:	188080e7          	jalr	392(ra) # 8000138c <thread_create>
    printString("ThreadA created\n");
    8000520c:	00004517          	auipc	a0,0x4
    80005210:	08450513          	addi	a0,a0,132 # 80009290 <_ZZ13printInteger1mE6digits+0x158>
    80005214:	00001097          	auipc	ra,0x1
    80005218:	958080e7          	jalr	-1704(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    8000521c:	00000613          	li	a2,0
    80005220:	00000597          	auipc	a1,0x0
    80005224:	e2458593          	addi	a1,a1,-476 # 80005044 <_ZL11workerBodyBPv>
    80005228:	fd840513          	addi	a0,s0,-40
    8000522c:	ffffc097          	auipc	ra,0xffffc
    80005230:	160080e7          	jalr	352(ra) # 8000138c <thread_create>
    printString("ThreadB created\n");
    80005234:	00004517          	auipc	a0,0x4
    80005238:	07450513          	addi	a0,a0,116 # 800092a8 <_ZZ13printInteger1mE6digits+0x170>
    8000523c:	00001097          	auipc	ra,0x1
    80005240:	930080e7          	jalr	-1744(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80005244:	00000613          	li	a2,0
    80005248:	00000597          	auipc	a1,0x0
    8000524c:	c7c58593          	addi	a1,a1,-900 # 80004ec4 <_ZL11workerBodyCPv>
    80005250:	fe040513          	addi	a0,s0,-32
    80005254:	ffffc097          	auipc	ra,0xffffc
    80005258:	138080e7          	jalr	312(ra) # 8000138c <thread_create>
    printString("ThreadC created\n");
    8000525c:	00004517          	auipc	a0,0x4
    80005260:	06450513          	addi	a0,a0,100 # 800092c0 <_ZZ13printInteger1mE6digits+0x188>
    80005264:	00001097          	auipc	ra,0x1
    80005268:	908080e7          	jalr	-1784(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    8000526c:	00000613          	li	a2,0
    80005270:	00000597          	auipc	a1,0x0
    80005274:	b0c58593          	addi	a1,a1,-1268 # 80004d7c <_ZL11workerBodyDPv>
    80005278:	fe840513          	addi	a0,s0,-24
    8000527c:	ffffc097          	auipc	ra,0xffffc
    80005280:	110080e7          	jalr	272(ra) # 8000138c <thread_create>
    printString("ThreadD created\n");
    80005284:	00004517          	auipc	a0,0x4
    80005288:	05450513          	addi	a0,a0,84 # 800092d8 <_ZZ13printInteger1mE6digits+0x1a0>
    8000528c:	00001097          	auipc	ra,0x1
    80005290:	8e0080e7          	jalr	-1824(ra) # 80005b6c <_Z11printStringPKc>
    80005294:	00c0006f          	j	800052a0 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80005298:	ffffc097          	auipc	ra,0xffffc
    8000529c:	1bc080e7          	jalr	444(ra) # 80001454 <thread_dispatch>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800052a0:	00007797          	auipc	a5,0x7
    800052a4:	8d37c783          	lbu	a5,-1837(a5) # 8000bb73 <_ZL9finishedA>
    800052a8:	fe0788e3          	beqz	a5,80005298 <_Z18Threads_C_API_testv+0xb4>
    800052ac:	00007797          	auipc	a5,0x7
    800052b0:	8c67c783          	lbu	a5,-1850(a5) # 8000bb72 <_ZL9finishedB>
    800052b4:	fe0782e3          	beqz	a5,80005298 <_Z18Threads_C_API_testv+0xb4>
    800052b8:	00007797          	auipc	a5,0x7
    800052bc:	8b97c783          	lbu	a5,-1863(a5) # 8000bb71 <_ZL9finishedC>
    800052c0:	fc078ce3          	beqz	a5,80005298 <_Z18Threads_C_API_testv+0xb4>
    800052c4:	00007797          	auipc	a5,0x7
    800052c8:	8ac7c783          	lbu	a5,-1876(a5) # 8000bb70 <_ZL9finishedD>
    800052cc:	fc0786e3          	beqz	a5,80005298 <_Z18Threads_C_API_testv+0xb4>
    }

}
    800052d0:	02813083          	ld	ra,40(sp)
    800052d4:	02013403          	ld	s0,32(sp)
    800052d8:	03010113          	addi	sp,sp,48
    800052dc:	00008067          	ret

00000000800052e0 <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    800052e0:	fd010113          	addi	sp,sp,-48
    800052e4:	02113423          	sd	ra,40(sp)
    800052e8:	02813023          	sd	s0,32(sp)
    800052ec:	00913c23          	sd	s1,24(sp)
    800052f0:	01213823          	sd	s2,16(sp)
    800052f4:	01313423          	sd	s3,8(sp)
    800052f8:	03010413          	addi	s0,sp,48
    800052fc:	00050993          	mv	s3,a0
    80005300:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80005304:	00000913          	li	s2,0
    80005308:	00c0006f          	j	80005314 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    while ((key = getc()) != 49) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    8000530c:	ffffd097          	auipc	ra,0xffffd
    80005310:	e84080e7          	jalr	-380(ra) # 80002190 <_ZN6Thread8dispatchEv>
    while ((key = getc()) != 49) {
    80005314:	ffffc097          	auipc	ra,0xffffc
    80005318:	340080e7          	jalr	832(ra) # 80001654 <getc>
    8000531c:	0005059b          	sext.w	a1,a0
    80005320:	03100793          	li	a5,49
    80005324:	02f58a63          	beq	a1,a5,80005358 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x78>
        data->buffer->put(key);
    80005328:	0084b503          	ld	a0,8(s1)
    8000532c:	00001097          	auipc	ra,0x1
    80005330:	c64080e7          	jalr	-924(ra) # 80005f90 <_ZN9BufferCPP3putEi>
        i++;
    80005334:	0019071b          	addiw	a4,s2,1
    80005338:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    8000533c:	0004a683          	lw	a3,0(s1)
    80005340:	0026979b          	slliw	a5,a3,0x2
    80005344:	00d787bb          	addw	a5,a5,a3
    80005348:	0017979b          	slliw	a5,a5,0x1
    8000534c:	02f767bb          	remw	a5,a4,a5
    80005350:	fc0792e3          	bnez	a5,80005314 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    80005354:	fb9ff06f          	j	8000530c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x2c>
        }
    }

    threadEnd = 1;
    80005358:	00100793          	li	a5,1
    8000535c:	00007717          	auipc	a4,0x7
    80005360:	80f72e23          	sw	a5,-2020(a4) # 8000bb78 <_ZL9threadEnd>
    td->buffer->put('!');
    80005364:	0209b783          	ld	a5,32(s3)
    80005368:	02100593          	li	a1,33
    8000536c:	0087b503          	ld	a0,8(a5)
    80005370:	00001097          	auipc	ra,0x1
    80005374:	c20080e7          	jalr	-992(ra) # 80005f90 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80005378:	0104b503          	ld	a0,16(s1)
    8000537c:	ffffd097          	auipc	ra,0xffffd
    80005380:	ef8080e7          	jalr	-264(ra) # 80002274 <_ZN9Semaphore6signalEv>
}
    80005384:	02813083          	ld	ra,40(sp)
    80005388:	02013403          	ld	s0,32(sp)
    8000538c:	01813483          	ld	s1,24(sp)
    80005390:	01013903          	ld	s2,16(sp)
    80005394:	00813983          	ld	s3,8(sp)
    80005398:	03010113          	addi	sp,sp,48
    8000539c:	00008067          	ret

00000000800053a0 <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    800053a0:	fe010113          	addi	sp,sp,-32
    800053a4:	00113c23          	sd	ra,24(sp)
    800053a8:	00813823          	sd	s0,16(sp)
    800053ac:	00913423          	sd	s1,8(sp)
    800053b0:	01213023          	sd	s2,0(sp)
    800053b4:	02010413          	addi	s0,sp,32
    800053b8:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800053bc:	00000913          	li	s2,0
    800053c0:	00c0006f          	j	800053cc <_ZN12ProducerSync8producerEPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    800053c4:	ffffd097          	auipc	ra,0xffffd
    800053c8:	dcc080e7          	jalr	-564(ra) # 80002190 <_ZN6Thread8dispatchEv>
    while (!threadEnd) {
    800053cc:	00006797          	auipc	a5,0x6
    800053d0:	7ac7a783          	lw	a5,1964(a5) # 8000bb78 <_ZL9threadEnd>
    800053d4:	02079e63          	bnez	a5,80005410 <_ZN12ProducerSync8producerEPv+0x70>
        data->buffer->put(data->id + '0');
    800053d8:	0004a583          	lw	a1,0(s1)
    800053dc:	0305859b          	addiw	a1,a1,48
    800053e0:	0084b503          	ld	a0,8(s1)
    800053e4:	00001097          	auipc	ra,0x1
    800053e8:	bac080e7          	jalr	-1108(ra) # 80005f90 <_ZN9BufferCPP3putEi>
        i++;
    800053ec:	0019071b          	addiw	a4,s2,1
    800053f0:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    800053f4:	0004a683          	lw	a3,0(s1)
    800053f8:	0026979b          	slliw	a5,a3,0x2
    800053fc:	00d787bb          	addw	a5,a5,a3
    80005400:	0017979b          	slliw	a5,a5,0x1
    80005404:	02f767bb          	remw	a5,a4,a5
    80005408:	fc0792e3          	bnez	a5,800053cc <_ZN12ProducerSync8producerEPv+0x2c>
    8000540c:	fb9ff06f          	j	800053c4 <_ZN12ProducerSync8producerEPv+0x24>
        }
    }

    data->wait->signal();
    80005410:	0104b503          	ld	a0,16(s1)
    80005414:	ffffd097          	auipc	ra,0xffffd
    80005418:	e60080e7          	jalr	-416(ra) # 80002274 <_ZN9Semaphore6signalEv>
}
    8000541c:	01813083          	ld	ra,24(sp)
    80005420:	01013403          	ld	s0,16(sp)
    80005424:	00813483          	ld	s1,8(sp)
    80005428:	00013903          	ld	s2,0(sp)
    8000542c:	02010113          	addi	sp,sp,32
    80005430:	00008067          	ret

0000000080005434 <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80005434:	fd010113          	addi	sp,sp,-48
    80005438:	02113423          	sd	ra,40(sp)
    8000543c:	02813023          	sd	s0,32(sp)
    80005440:	00913c23          	sd	s1,24(sp)
    80005444:	01213823          	sd	s2,16(sp)
    80005448:	01313423          	sd	s3,8(sp)
    8000544c:	01413023          	sd	s4,0(sp)
    80005450:	03010413          	addi	s0,sp,48
    80005454:	00050993          	mv	s3,a0
    80005458:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    8000545c:	00000a13          	li	s4,0
    80005460:	01c0006f          	j	8000547c <_ZN12ConsumerSync8consumerEPv+0x48>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            Thread::dispatch();
    80005464:	ffffd097          	auipc	ra,0xffffd
    80005468:	d2c080e7          	jalr	-724(ra) # 80002190 <_ZN6Thread8dispatchEv>
    8000546c:	0500006f          	j	800054bc <_ZN12ConsumerSync8consumerEPv+0x88>
        }

        if (i % 80 == 0) {
            putc('\n');
    80005470:	00a00513          	li	a0,10
    80005474:	ffffc097          	auipc	ra,0xffffc
    80005478:	220080e7          	jalr	544(ra) # 80001694 <putc>
    while (!threadEnd) {
    8000547c:	00006797          	auipc	a5,0x6
    80005480:	6fc7a783          	lw	a5,1788(a5) # 8000bb78 <_ZL9threadEnd>
    80005484:	06079263          	bnez	a5,800054e8 <_ZN12ConsumerSync8consumerEPv+0xb4>
        int key = data->buffer->get();
    80005488:	00893503          	ld	a0,8(s2)
    8000548c:	00001097          	auipc	ra,0x1
    80005490:	b94080e7          	jalr	-1132(ra) # 80006020 <_ZN9BufferCPP3getEv>
        i++;
    80005494:	001a049b          	addiw	s1,s4,1
    80005498:	00048a1b          	sext.w	s4,s1
        putc(key);
    8000549c:	0ff57513          	andi	a0,a0,255
    800054a0:	ffffc097          	auipc	ra,0xffffc
    800054a4:	1f4080e7          	jalr	500(ra) # 80001694 <putc>
        if (i % (5 * data->id) == 0) {
    800054a8:	00092703          	lw	a4,0(s2)
    800054ac:	0027179b          	slliw	a5,a4,0x2
    800054b0:	00e787bb          	addw	a5,a5,a4
    800054b4:	02f4e7bb          	remw	a5,s1,a5
    800054b8:	fa0786e3          	beqz	a5,80005464 <_ZN12ConsumerSync8consumerEPv+0x30>
        if (i % 80 == 0) {
    800054bc:	05000793          	li	a5,80
    800054c0:	02f4e4bb          	remw	s1,s1,a5
    800054c4:	fa049ce3          	bnez	s1,8000547c <_ZN12ConsumerSync8consumerEPv+0x48>
    800054c8:	fa9ff06f          	j	80005470 <_ZN12ConsumerSync8consumerEPv+0x3c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    800054cc:	0209b783          	ld	a5,32(s3)
    800054d0:	0087b503          	ld	a0,8(a5)
    800054d4:	00001097          	auipc	ra,0x1
    800054d8:	b4c080e7          	jalr	-1204(ra) # 80006020 <_ZN9BufferCPP3getEv>
        Console::putc(key);
    800054dc:	0ff57513          	andi	a0,a0,255
    800054e0:	ffffd097          	auipc	ra,0xffffd
    800054e4:	de8080e7          	jalr	-536(ra) # 800022c8 <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    800054e8:	0209b783          	ld	a5,32(s3)
    800054ec:	0087b503          	ld	a0,8(a5)
    800054f0:	00001097          	auipc	ra,0x1
    800054f4:	bbc080e7          	jalr	-1092(ra) # 800060ac <_ZN9BufferCPP6getCntEv>
    800054f8:	fca04ae3          	bgtz	a0,800054cc <_ZN12ConsumerSync8consumerEPv+0x98>
    }

    data->wait->signal();
    800054fc:	01093503          	ld	a0,16(s2)
    80005500:	ffffd097          	auipc	ra,0xffffd
    80005504:	d74080e7          	jalr	-652(ra) # 80002274 <_ZN9Semaphore6signalEv>
}
    80005508:	02813083          	ld	ra,40(sp)
    8000550c:	02013403          	ld	s0,32(sp)
    80005510:	01813483          	ld	s1,24(sp)
    80005514:	01013903          	ld	s2,16(sp)
    80005518:	00813983          	ld	s3,8(sp)
    8000551c:	00013a03          	ld	s4,0(sp)
    80005520:	03010113          	addi	sp,sp,48
    80005524:	00008067          	ret

0000000080005528 <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    80005528:	f8010113          	addi	sp,sp,-128
    8000552c:	06113c23          	sd	ra,120(sp)
    80005530:	06813823          	sd	s0,112(sp)
    80005534:	06913423          	sd	s1,104(sp)
    80005538:	07213023          	sd	s2,96(sp)
    8000553c:	05313c23          	sd	s3,88(sp)
    80005540:	05413823          	sd	s4,80(sp)
    80005544:	05513423          	sd	s5,72(sp)
    80005548:	05613023          	sd	s6,64(sp)
    8000554c:	03713c23          	sd	s7,56(sp)
    80005550:	03813823          	sd	s8,48(sp)
    80005554:	03913423          	sd	s9,40(sp)
    80005558:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    8000555c:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    80005560:	00004517          	auipc	a0,0x4
    80005564:	be850513          	addi	a0,a0,-1048 # 80009148 <_ZZ13printInteger1mE6digits+0x10>
    80005568:	00000097          	auipc	ra,0x0
    8000556c:	604080e7          	jalr	1540(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    80005570:	01e00593          	li	a1,30
    80005574:	f8040493          	addi	s1,s0,-128
    80005578:	00048513          	mv	a0,s1
    8000557c:	00000097          	auipc	ra,0x0
    80005580:	678080e7          	jalr	1656(ra) # 80005bf4 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80005584:	00048513          	mv	a0,s1
    80005588:	00000097          	auipc	ra,0x0
    8000558c:	744080e7          	jalr	1860(ra) # 80005ccc <_Z11stringToIntPKc>
    80005590:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80005594:	00004517          	auipc	a0,0x4
    80005598:	bd450513          	addi	a0,a0,-1068 # 80009168 <_ZZ13printInteger1mE6digits+0x30>
    8000559c:	00000097          	auipc	ra,0x0
    800055a0:	5d0080e7          	jalr	1488(ra) # 80005b6c <_Z11printStringPKc>
    getString(input, 30);
    800055a4:	01e00593          	li	a1,30
    800055a8:	00048513          	mv	a0,s1
    800055ac:	00000097          	auipc	ra,0x0
    800055b0:	648080e7          	jalr	1608(ra) # 80005bf4 <_Z9getStringPci>
    n = stringToInt(input);
    800055b4:	00048513          	mv	a0,s1
    800055b8:	00000097          	auipc	ra,0x0
    800055bc:	714080e7          	jalr	1812(ra) # 80005ccc <_Z11stringToIntPKc>
    800055c0:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800055c4:	00004517          	auipc	a0,0x4
    800055c8:	bc450513          	addi	a0,a0,-1084 # 80009188 <_ZZ13printInteger1mE6digits+0x50>
    800055cc:	00000097          	auipc	ra,0x0
    800055d0:	5a0080e7          	jalr	1440(ra) # 80005b6c <_Z11printStringPKc>
    800055d4:	00000613          	li	a2,0
    800055d8:	00a00593          	li	a1,10
    800055dc:	00090513          	mv	a0,s2
    800055e0:	00000097          	auipc	ra,0x0
    800055e4:	73c080e7          	jalr	1852(ra) # 80005d1c <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800055e8:	00004517          	auipc	a0,0x4
    800055ec:	bb850513          	addi	a0,a0,-1096 # 800091a0 <_ZZ13printInteger1mE6digits+0x68>
    800055f0:	00000097          	auipc	ra,0x0
    800055f4:	57c080e7          	jalr	1404(ra) # 80005b6c <_Z11printStringPKc>
    800055f8:	00000613          	li	a2,0
    800055fc:	00a00593          	li	a1,10
    80005600:	00048513          	mv	a0,s1
    80005604:	00000097          	auipc	ra,0x0
    80005608:	718080e7          	jalr	1816(ra) # 80005d1c <_Z8printIntiii>
    printString(".\n");
    8000560c:	00004517          	auipc	a0,0x4
    80005610:	bac50513          	addi	a0,a0,-1108 # 800091b8 <_ZZ13printInteger1mE6digits+0x80>
    80005614:	00000097          	auipc	ra,0x0
    80005618:	558080e7          	jalr	1368(ra) # 80005b6c <_Z11printStringPKc>
    if(threadNum > n) {
    8000561c:	0324c463          	blt	s1,s2,80005644 <_Z29producerConsumer_CPP_Sync_APIv+0x11c>
    } else if (threadNum < 1) {
    80005620:	03205c63          	blez	s2,80005658 <_Z29producerConsumer_CPP_Sync_APIv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80005624:	03800513          	li	a0,56
    80005628:	ffffd097          	auipc	ra,0xffffd
    8000562c:	92c080e7          	jalr	-1748(ra) # 80001f54 <_Znwm>
    80005630:	00050a93          	mv	s5,a0
    80005634:	00048593          	mv	a1,s1
    80005638:	00001097          	auipc	ra,0x1
    8000563c:	804080e7          	jalr	-2044(ra) # 80005e3c <_ZN9BufferCPPC1Ei>
    80005640:	0300006f          	j	80005670 <_Z29producerConsumer_CPP_Sync_APIv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80005644:	00004517          	auipc	a0,0x4
    80005648:	b7c50513          	addi	a0,a0,-1156 # 800091c0 <_ZZ13printInteger1mE6digits+0x88>
    8000564c:	00000097          	auipc	ra,0x0
    80005650:	520080e7          	jalr	1312(ra) # 80005b6c <_Z11printStringPKc>
        return;
    80005654:	0140006f          	j	80005668 <_Z29producerConsumer_CPP_Sync_APIv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80005658:	00004517          	auipc	a0,0x4
    8000565c:	ba850513          	addi	a0,a0,-1112 # 80009200 <_ZZ13printInteger1mE6digits+0xc8>
    80005660:	00000097          	auipc	ra,0x0
    80005664:	50c080e7          	jalr	1292(ra) # 80005b6c <_Z11printStringPKc>
        return;
    80005668:	000b8113          	mv	sp,s7
    8000566c:	2380006f          	j	800058a4 <_Z29producerConsumer_CPP_Sync_APIv+0x37c>
    waitForAll = new Semaphore(0);
    80005670:	01000513          	li	a0,16
    80005674:	ffffd097          	auipc	ra,0xffffd
    80005678:	8e0080e7          	jalr	-1824(ra) # 80001f54 <_Znwm>
    8000567c:	00050493          	mv	s1,a0
    80005680:	00000593          	li	a1,0
    80005684:	ffffd097          	auipc	ra,0xffffd
    80005688:	b8c080e7          	jalr	-1140(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    8000568c:	00006797          	auipc	a5,0x6
    80005690:	4e97ba23          	sd	s1,1268(a5) # 8000bb80 <_ZL10waitForAll>
    Thread* threads[threadNum];
    80005694:	00391793          	slli	a5,s2,0x3
    80005698:	00f78793          	addi	a5,a5,15
    8000569c:	ff07f793          	andi	a5,a5,-16
    800056a0:	40f10133          	sub	sp,sp,a5
    800056a4:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    800056a8:	0019071b          	addiw	a4,s2,1
    800056ac:	00171793          	slli	a5,a4,0x1
    800056b0:	00e787b3          	add	a5,a5,a4
    800056b4:	00379793          	slli	a5,a5,0x3
    800056b8:	00f78793          	addi	a5,a5,15
    800056bc:	ff07f793          	andi	a5,a5,-16
    800056c0:	40f10133          	sub	sp,sp,a5
    800056c4:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    800056c8:	00191c13          	slli	s8,s2,0x1
    800056cc:	012c07b3          	add	a5,s8,s2
    800056d0:	00379793          	slli	a5,a5,0x3
    800056d4:	00fa07b3          	add	a5,s4,a5
    800056d8:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    800056dc:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    800056e0:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    800056e4:	02800513          	li	a0,40
    800056e8:	ffffd097          	auipc	ra,0xffffd
    800056ec:	86c080e7          	jalr	-1940(ra) # 80001f54 <_Znwm>
    800056f0:	00050b13          	mv	s6,a0
    800056f4:	012c0c33          	add	s8,s8,s2
    800056f8:	003c1c13          	slli	s8,s8,0x3
    800056fc:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    80005700:	ffffd097          	auipc	ra,0xffffd
    80005704:	ab8080e7          	jalr	-1352(ra) # 800021b8 <_ZN6ThreadC1Ev>
    80005708:	00006797          	auipc	a5,0x6
    8000570c:	2a078793          	addi	a5,a5,672 # 8000b9a8 <_ZTV12ConsumerSync+0x10>
    80005710:	00fb3023          	sd	a5,0(s6)
    80005714:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    80005718:	000b0513          	mv	a0,s6
    8000571c:	ffffd097          	auipc	ra,0xffffd
    80005720:	a20080e7          	jalr	-1504(ra) # 8000213c <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80005724:	00000493          	li	s1,0
    80005728:	0380006f          	j	80005760 <_Z29producerConsumer_CPP_Sync_APIv+0x238>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    8000572c:	00006797          	auipc	a5,0x6
    80005730:	25478793          	addi	a5,a5,596 # 8000b980 <_ZTV12ProducerSync+0x10>
    80005734:	00fcb023          	sd	a5,0(s9)
    80005738:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    8000573c:	00349793          	slli	a5,s1,0x3
    80005740:	00f987b3          	add	a5,s3,a5
    80005744:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    80005748:	00349793          	slli	a5,s1,0x3
    8000574c:	00f987b3          	add	a5,s3,a5
    80005750:	0007b503          	ld	a0,0(a5)
    80005754:	ffffd097          	auipc	ra,0xffffd
    80005758:	9e8080e7          	jalr	-1560(ra) # 8000213c <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    8000575c:	0014849b          	addiw	s1,s1,1
    80005760:	0b24d063          	bge	s1,s2,80005800 <_Z29producerConsumer_CPP_Sync_APIv+0x2d8>
        data[i].id = i;
    80005764:	00149793          	slli	a5,s1,0x1
    80005768:	009787b3          	add	a5,a5,s1
    8000576c:	00379793          	slli	a5,a5,0x3
    80005770:	00fa07b3          	add	a5,s4,a5
    80005774:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80005778:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    8000577c:	00006717          	auipc	a4,0x6
    80005780:	40473703          	ld	a4,1028(a4) # 8000bb80 <_ZL10waitForAll>
    80005784:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    80005788:	02905863          	blez	s1,800057b8 <_Z29producerConsumer_CPP_Sync_APIv+0x290>
            threads[i] = new ProducerSync(data+i);
    8000578c:	02800513          	li	a0,40
    80005790:	ffffc097          	auipc	ra,0xffffc
    80005794:	7c4080e7          	jalr	1988(ra) # 80001f54 <_Znwm>
    80005798:	00050c93          	mv	s9,a0
    8000579c:	00149c13          	slli	s8,s1,0x1
    800057a0:	009c0c33          	add	s8,s8,s1
    800057a4:	003c1c13          	slli	s8,s8,0x3
    800057a8:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800057ac:	ffffd097          	auipc	ra,0xffffd
    800057b0:	a0c080e7          	jalr	-1524(ra) # 800021b8 <_ZN6ThreadC1Ev>
    800057b4:	f79ff06f          	j	8000572c <_Z29producerConsumer_CPP_Sync_APIv+0x204>
            threads[i] = new ProducerKeyboard(data+i);
    800057b8:	02800513          	li	a0,40
    800057bc:	ffffc097          	auipc	ra,0xffffc
    800057c0:	798080e7          	jalr	1944(ra) # 80001f54 <_Znwm>
    800057c4:	00050c93          	mv	s9,a0
    800057c8:	00149c13          	slli	s8,s1,0x1
    800057cc:	009c0c33          	add	s8,s8,s1
    800057d0:	003c1c13          	slli	s8,s8,0x3
    800057d4:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800057d8:	ffffd097          	auipc	ra,0xffffd
    800057dc:	9e0080e7          	jalr	-1568(ra) # 800021b8 <_ZN6ThreadC1Ev>
    800057e0:	00006797          	auipc	a5,0x6
    800057e4:	17878793          	addi	a5,a5,376 # 8000b958 <_ZTV16ProducerKeyboard+0x10>
    800057e8:	00fcb023          	sd	a5,0(s9)
    800057ec:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    800057f0:	00349793          	slli	a5,s1,0x3
    800057f4:	00f987b3          	add	a5,s3,a5
    800057f8:	0197b023          	sd	s9,0(a5)
    800057fc:	f4dff06f          	j	80005748 <_Z29producerConsumer_CPP_Sync_APIv+0x220>
    Thread::dispatch();
    80005800:	ffffd097          	auipc	ra,0xffffd
    80005804:	990080e7          	jalr	-1648(ra) # 80002190 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80005808:	00000493          	li	s1,0
    8000580c:	00994e63          	blt	s2,s1,80005828 <_Z29producerConsumer_CPP_Sync_APIv+0x300>
        waitForAll->wait();
    80005810:	00006517          	auipc	a0,0x6
    80005814:	37053503          	ld	a0,880(a0) # 8000bb80 <_ZL10waitForAll>
    80005818:	ffffd097          	auipc	ra,0xffffd
    8000581c:	a30080e7          	jalr	-1488(ra) # 80002248 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80005820:	0014849b          	addiw	s1,s1,1
    80005824:	fe9ff06f          	j	8000580c <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    80005828:	00000493          	li	s1,0
    8000582c:	0080006f          	j	80005834 <_Z29producerConsumer_CPP_Sync_APIv+0x30c>
    80005830:	0014849b          	addiw	s1,s1,1
    80005834:	0324d263          	bge	s1,s2,80005858 <_Z29producerConsumer_CPP_Sync_APIv+0x330>
        delete threads[i];
    80005838:	00349793          	slli	a5,s1,0x3
    8000583c:	00f987b3          	add	a5,s3,a5
    80005840:	0007b503          	ld	a0,0(a5)
    80005844:	fe0506e3          	beqz	a0,80005830 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    80005848:	00053783          	ld	a5,0(a0)
    8000584c:	0087b783          	ld	a5,8(a5)
    80005850:	000780e7          	jalr	a5
    80005854:	fddff06f          	j	80005830 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    delete consumerThread;
    80005858:	000b0a63          	beqz	s6,8000586c <_Z29producerConsumer_CPP_Sync_APIv+0x344>
    8000585c:	000b3783          	ld	a5,0(s6)
    80005860:	0087b783          	ld	a5,8(a5)
    80005864:	000b0513          	mv	a0,s6
    80005868:	000780e7          	jalr	a5
    delete waitForAll;
    8000586c:	00006517          	auipc	a0,0x6
    80005870:	31453503          	ld	a0,788(a0) # 8000bb80 <_ZL10waitForAll>
    80005874:	00050863          	beqz	a0,80005884 <_Z29producerConsumer_CPP_Sync_APIv+0x35c>
    80005878:	00053783          	ld	a5,0(a0)
    8000587c:	0087b783          	ld	a5,8(a5)
    80005880:	000780e7          	jalr	a5
    delete buffer;
    80005884:	000a8e63          	beqz	s5,800058a0 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    80005888:	000a8513          	mv	a0,s5
    8000588c:	00001097          	auipc	ra,0x1
    80005890:	8a8080e7          	jalr	-1880(ra) # 80006134 <_ZN9BufferCPPD1Ev>
    80005894:	000a8513          	mv	a0,s5
    80005898:	ffffc097          	auipc	ra,0xffffc
    8000589c:	70c080e7          	jalr	1804(ra) # 80001fa4 <_ZdlPv>
    800058a0:	000b8113          	mv	sp,s7

}
    800058a4:	f8040113          	addi	sp,s0,-128
    800058a8:	07813083          	ld	ra,120(sp)
    800058ac:	07013403          	ld	s0,112(sp)
    800058b0:	06813483          	ld	s1,104(sp)
    800058b4:	06013903          	ld	s2,96(sp)
    800058b8:	05813983          	ld	s3,88(sp)
    800058bc:	05013a03          	ld	s4,80(sp)
    800058c0:	04813a83          	ld	s5,72(sp)
    800058c4:	04013b03          	ld	s6,64(sp)
    800058c8:	03813b83          	ld	s7,56(sp)
    800058cc:	03013c03          	ld	s8,48(sp)
    800058d0:	02813c83          	ld	s9,40(sp)
    800058d4:	08010113          	addi	sp,sp,128
    800058d8:	00008067          	ret
    800058dc:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    800058e0:	000a8513          	mv	a0,s5
    800058e4:	ffffc097          	auipc	ra,0xffffc
    800058e8:	6c0080e7          	jalr	1728(ra) # 80001fa4 <_ZdlPv>
    800058ec:	00048513          	mv	a0,s1
    800058f0:	00007097          	auipc	ra,0x7
    800058f4:	378080e7          	jalr	888(ra) # 8000cc68 <_Unwind_Resume>
    800058f8:	00050913          	mv	s2,a0
    waitForAll = new Semaphore(0);
    800058fc:	00048513          	mv	a0,s1
    80005900:	ffffc097          	auipc	ra,0xffffc
    80005904:	6a4080e7          	jalr	1700(ra) # 80001fa4 <_ZdlPv>
    80005908:	00090513          	mv	a0,s2
    8000590c:	00007097          	auipc	ra,0x7
    80005910:	35c080e7          	jalr	860(ra) # 8000cc68 <_Unwind_Resume>
    80005914:	00050493          	mv	s1,a0
    consumerThread = new ConsumerSync(data+threadNum);
    80005918:	000b0513          	mv	a0,s6
    8000591c:	ffffc097          	auipc	ra,0xffffc
    80005920:	688080e7          	jalr	1672(ra) # 80001fa4 <_ZdlPv>
    80005924:	00048513          	mv	a0,s1
    80005928:	00007097          	auipc	ra,0x7
    8000592c:	340080e7          	jalr	832(ra) # 8000cc68 <_Unwind_Resume>
    80005930:	00050493          	mv	s1,a0
            threads[i] = new ProducerSync(data+i);
    80005934:	000c8513          	mv	a0,s9
    80005938:	ffffc097          	auipc	ra,0xffffc
    8000593c:	66c080e7          	jalr	1644(ra) # 80001fa4 <_ZdlPv>
    80005940:	00048513          	mv	a0,s1
    80005944:	00007097          	auipc	ra,0x7
    80005948:	324080e7          	jalr	804(ra) # 8000cc68 <_Unwind_Resume>
    8000594c:	00050493          	mv	s1,a0
            threads[i] = new ProducerKeyboard(data+i);
    80005950:	000c8513          	mv	a0,s9
    80005954:	ffffc097          	auipc	ra,0xffffc
    80005958:	650080e7          	jalr	1616(ra) # 80001fa4 <_ZdlPv>
    8000595c:	00048513          	mv	a0,s1
    80005960:	00007097          	auipc	ra,0x7
    80005964:	308080e7          	jalr	776(ra) # 8000cc68 <_Unwind_Resume>

0000000080005968 <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    80005968:	ff010113          	addi	sp,sp,-16
    8000596c:	00113423          	sd	ra,8(sp)
    80005970:	00813023          	sd	s0,0(sp)
    80005974:	01010413          	addi	s0,sp,16
    80005978:	00006797          	auipc	a5,0x6
    8000597c:	03078793          	addi	a5,a5,48 # 8000b9a8 <_ZTV12ConsumerSync+0x10>
    80005980:	00f53023          	sd	a5,0(a0)
    80005984:	ffffc097          	auipc	ra,0xffffc
    80005988:	670080e7          	jalr	1648(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    8000598c:	00813083          	ld	ra,8(sp)
    80005990:	00013403          	ld	s0,0(sp)
    80005994:	01010113          	addi	sp,sp,16
    80005998:	00008067          	ret

000000008000599c <_ZN12ConsumerSyncD0Ev>:
    8000599c:	fe010113          	addi	sp,sp,-32
    800059a0:	00113c23          	sd	ra,24(sp)
    800059a4:	00813823          	sd	s0,16(sp)
    800059a8:	00913423          	sd	s1,8(sp)
    800059ac:	02010413          	addi	s0,sp,32
    800059b0:	00050493          	mv	s1,a0
    800059b4:	00006797          	auipc	a5,0x6
    800059b8:	ff478793          	addi	a5,a5,-12 # 8000b9a8 <_ZTV12ConsumerSync+0x10>
    800059bc:	00f53023          	sd	a5,0(a0)
    800059c0:	ffffc097          	auipc	ra,0xffffc
    800059c4:	634080e7          	jalr	1588(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    800059c8:	00048513          	mv	a0,s1
    800059cc:	ffffc097          	auipc	ra,0xffffc
    800059d0:	5d8080e7          	jalr	1496(ra) # 80001fa4 <_ZdlPv>
    800059d4:	01813083          	ld	ra,24(sp)
    800059d8:	01013403          	ld	s0,16(sp)
    800059dc:	00813483          	ld	s1,8(sp)
    800059e0:	02010113          	addi	sp,sp,32
    800059e4:	00008067          	ret

00000000800059e8 <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    800059e8:	ff010113          	addi	sp,sp,-16
    800059ec:	00113423          	sd	ra,8(sp)
    800059f0:	00813023          	sd	s0,0(sp)
    800059f4:	01010413          	addi	s0,sp,16
    800059f8:	00006797          	auipc	a5,0x6
    800059fc:	f8878793          	addi	a5,a5,-120 # 8000b980 <_ZTV12ProducerSync+0x10>
    80005a00:	00f53023          	sd	a5,0(a0)
    80005a04:	ffffc097          	auipc	ra,0xffffc
    80005a08:	5f0080e7          	jalr	1520(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80005a0c:	00813083          	ld	ra,8(sp)
    80005a10:	00013403          	ld	s0,0(sp)
    80005a14:	01010113          	addi	sp,sp,16
    80005a18:	00008067          	ret

0000000080005a1c <_ZN12ProducerSyncD0Ev>:
    80005a1c:	fe010113          	addi	sp,sp,-32
    80005a20:	00113c23          	sd	ra,24(sp)
    80005a24:	00813823          	sd	s0,16(sp)
    80005a28:	00913423          	sd	s1,8(sp)
    80005a2c:	02010413          	addi	s0,sp,32
    80005a30:	00050493          	mv	s1,a0
    80005a34:	00006797          	auipc	a5,0x6
    80005a38:	f4c78793          	addi	a5,a5,-180 # 8000b980 <_ZTV12ProducerSync+0x10>
    80005a3c:	00f53023          	sd	a5,0(a0)
    80005a40:	ffffc097          	auipc	ra,0xffffc
    80005a44:	5b4080e7          	jalr	1460(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80005a48:	00048513          	mv	a0,s1
    80005a4c:	ffffc097          	auipc	ra,0xffffc
    80005a50:	558080e7          	jalr	1368(ra) # 80001fa4 <_ZdlPv>
    80005a54:	01813083          	ld	ra,24(sp)
    80005a58:	01013403          	ld	s0,16(sp)
    80005a5c:	00813483          	ld	s1,8(sp)
    80005a60:	02010113          	addi	sp,sp,32
    80005a64:	00008067          	ret

0000000080005a68 <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    80005a68:	ff010113          	addi	sp,sp,-16
    80005a6c:	00113423          	sd	ra,8(sp)
    80005a70:	00813023          	sd	s0,0(sp)
    80005a74:	01010413          	addi	s0,sp,16
    80005a78:	00006797          	auipc	a5,0x6
    80005a7c:	ee078793          	addi	a5,a5,-288 # 8000b958 <_ZTV16ProducerKeyboard+0x10>
    80005a80:	00f53023          	sd	a5,0(a0)
    80005a84:	ffffc097          	auipc	ra,0xffffc
    80005a88:	570080e7          	jalr	1392(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80005a8c:	00813083          	ld	ra,8(sp)
    80005a90:	00013403          	ld	s0,0(sp)
    80005a94:	01010113          	addi	sp,sp,16
    80005a98:	00008067          	ret

0000000080005a9c <_ZN16ProducerKeyboardD0Ev>:
    80005a9c:	fe010113          	addi	sp,sp,-32
    80005aa0:	00113c23          	sd	ra,24(sp)
    80005aa4:	00813823          	sd	s0,16(sp)
    80005aa8:	00913423          	sd	s1,8(sp)
    80005aac:	02010413          	addi	s0,sp,32
    80005ab0:	00050493          	mv	s1,a0
    80005ab4:	00006797          	auipc	a5,0x6
    80005ab8:	ea478793          	addi	a5,a5,-348 # 8000b958 <_ZTV16ProducerKeyboard+0x10>
    80005abc:	00f53023          	sd	a5,0(a0)
    80005ac0:	ffffc097          	auipc	ra,0xffffc
    80005ac4:	534080e7          	jalr	1332(ra) # 80001ff4 <_ZN6ThreadD1Ev>
    80005ac8:	00048513          	mv	a0,s1
    80005acc:	ffffc097          	auipc	ra,0xffffc
    80005ad0:	4d8080e7          	jalr	1240(ra) # 80001fa4 <_ZdlPv>
    80005ad4:	01813083          	ld	ra,24(sp)
    80005ad8:	01013403          	ld	s0,16(sp)
    80005adc:	00813483          	ld	s1,8(sp)
    80005ae0:	02010113          	addi	sp,sp,32
    80005ae4:	00008067          	ret

0000000080005ae8 <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    80005ae8:	ff010113          	addi	sp,sp,-16
    80005aec:	00113423          	sd	ra,8(sp)
    80005af0:	00813023          	sd	s0,0(sp)
    80005af4:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    80005af8:	02053583          	ld	a1,32(a0)
    80005afc:	fffff097          	auipc	ra,0xfffff
    80005b00:	7e4080e7          	jalr	2020(ra) # 800052e0 <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    80005b04:	00813083          	ld	ra,8(sp)
    80005b08:	00013403          	ld	s0,0(sp)
    80005b0c:	01010113          	addi	sp,sp,16
    80005b10:	00008067          	ret

0000000080005b14 <_ZN12ProducerSync3runEv>:
    void run() override {
    80005b14:	ff010113          	addi	sp,sp,-16
    80005b18:	00113423          	sd	ra,8(sp)
    80005b1c:	00813023          	sd	s0,0(sp)
    80005b20:	01010413          	addi	s0,sp,16
        producer(td);
    80005b24:	02053583          	ld	a1,32(a0)
    80005b28:	00000097          	auipc	ra,0x0
    80005b2c:	878080e7          	jalr	-1928(ra) # 800053a0 <_ZN12ProducerSync8producerEPv>
    }
    80005b30:	00813083          	ld	ra,8(sp)
    80005b34:	00013403          	ld	s0,0(sp)
    80005b38:	01010113          	addi	sp,sp,16
    80005b3c:	00008067          	ret

0000000080005b40 <_ZN12ConsumerSync3runEv>:
    void run() override {
    80005b40:	ff010113          	addi	sp,sp,-16
    80005b44:	00113423          	sd	ra,8(sp)
    80005b48:	00813023          	sd	s0,0(sp)
    80005b4c:	01010413          	addi	s0,sp,16
        consumer(td);
    80005b50:	02053583          	ld	a1,32(a0)
    80005b54:	00000097          	auipc	ra,0x0
    80005b58:	8e0080e7          	jalr	-1824(ra) # 80005434 <_ZN12ConsumerSync8consumerEPv>
    }
    80005b5c:	00813083          	ld	ra,8(sp)
    80005b60:	00013403          	ld	s0,0(sp)
    80005b64:	01010113          	addi	sp,sp,16
    80005b68:	00008067          	ret

0000000080005b6c <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    80005b6c:	fe010113          	addi	sp,sp,-32
    80005b70:	00113c23          	sd	ra,24(sp)
    80005b74:	00813823          	sd	s0,16(sp)
    80005b78:	00913423          	sd	s1,8(sp)
    80005b7c:	02010413          	addi	s0,sp,32
    80005b80:	00050493          	mv	s1,a0
    LOCK();
    80005b84:	00100613          	li	a2,1
    80005b88:	00000593          	li	a1,0
    80005b8c:	00006517          	auipc	a0,0x6
    80005b90:	ffc50513          	addi	a0,a0,-4 # 8000bb88 <lockPrint>
    80005b94:	ffffb097          	auipc	ra,0xffffb
    80005b98:	734080e7          	jalr	1844(ra) # 800012c8 <copy_and_swap>
    80005b9c:	00050863          	beqz	a0,80005bac <_Z11printStringPKc+0x40>
    80005ba0:	ffffc097          	auipc	ra,0xffffc
    80005ba4:	8b4080e7          	jalr	-1868(ra) # 80001454 <thread_dispatch>
    80005ba8:	fddff06f          	j	80005b84 <_Z11printStringPKc+0x18>
    while (*string != '\0')
    80005bac:	0004c503          	lbu	a0,0(s1)
    80005bb0:	00050a63          	beqz	a0,80005bc4 <_Z11printStringPKc+0x58>
    {
        putc(*string);
    80005bb4:	ffffc097          	auipc	ra,0xffffc
    80005bb8:	ae0080e7          	jalr	-1312(ra) # 80001694 <putc>
        string++;
    80005bbc:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005bc0:	fedff06f          	j	80005bac <_Z11printStringPKc+0x40>
    }
    UNLOCK();
    80005bc4:	00000613          	li	a2,0
    80005bc8:	00100593          	li	a1,1
    80005bcc:	00006517          	auipc	a0,0x6
    80005bd0:	fbc50513          	addi	a0,a0,-68 # 8000bb88 <lockPrint>
    80005bd4:	ffffb097          	auipc	ra,0xffffb
    80005bd8:	6f4080e7          	jalr	1780(ra) # 800012c8 <copy_and_swap>
    80005bdc:	fe0514e3          	bnez	a0,80005bc4 <_Z11printStringPKc+0x58>
}
    80005be0:	01813083          	ld	ra,24(sp)
    80005be4:	01013403          	ld	s0,16(sp)
    80005be8:	00813483          	ld	s1,8(sp)
    80005bec:	02010113          	addi	sp,sp,32
    80005bf0:	00008067          	ret

0000000080005bf4 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80005bf4:	fd010113          	addi	sp,sp,-48
    80005bf8:	02113423          	sd	ra,40(sp)
    80005bfc:	02813023          	sd	s0,32(sp)
    80005c00:	00913c23          	sd	s1,24(sp)
    80005c04:	01213823          	sd	s2,16(sp)
    80005c08:	01313423          	sd	s3,8(sp)
    80005c0c:	01413023          	sd	s4,0(sp)
    80005c10:	03010413          	addi	s0,sp,48
    80005c14:	00050993          	mv	s3,a0
    80005c18:	00058a13          	mv	s4,a1
    LOCK();
    80005c1c:	00100613          	li	a2,1
    80005c20:	00000593          	li	a1,0
    80005c24:	00006517          	auipc	a0,0x6
    80005c28:	f6450513          	addi	a0,a0,-156 # 8000bb88 <lockPrint>
    80005c2c:	ffffb097          	auipc	ra,0xffffb
    80005c30:	69c080e7          	jalr	1692(ra) # 800012c8 <copy_and_swap>
    80005c34:	00050863          	beqz	a0,80005c44 <_Z9getStringPci+0x50>
    80005c38:	ffffc097          	auipc	ra,0xffffc
    80005c3c:	81c080e7          	jalr	-2020(ra) # 80001454 <thread_dispatch>
    80005c40:	fddff06f          	j	80005c1c <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    80005c44:	00000913          	li	s2,0
    80005c48:	00090493          	mv	s1,s2
    80005c4c:	0019091b          	addiw	s2,s2,1
    80005c50:	03495a63          	bge	s2,s4,80005c84 <_Z9getStringPci+0x90>
        cc = getc();
    80005c54:	ffffc097          	auipc	ra,0xffffc
    80005c58:	a00080e7          	jalr	-1536(ra) # 80001654 <getc>
        if(cc < 1)
    80005c5c:	02050463          	beqz	a0,80005c84 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    80005c60:	009984b3          	add	s1,s3,s1
    80005c64:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    80005c68:	00a00793          	li	a5,10
    80005c6c:	00f50a63          	beq	a0,a5,80005c80 <_Z9getStringPci+0x8c>
    80005c70:	00d00793          	li	a5,13
    80005c74:	fcf51ae3          	bne	a0,a5,80005c48 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80005c78:	00090493          	mv	s1,s2
    80005c7c:	0080006f          	j	80005c84 <_Z9getStringPci+0x90>
    80005c80:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    80005c84:	009984b3          	add	s1,s3,s1
    80005c88:	00048023          	sb	zero,0(s1)

    UNLOCK();
    80005c8c:	00000613          	li	a2,0
    80005c90:	00100593          	li	a1,1
    80005c94:	00006517          	auipc	a0,0x6
    80005c98:	ef450513          	addi	a0,a0,-268 # 8000bb88 <lockPrint>
    80005c9c:	ffffb097          	auipc	ra,0xffffb
    80005ca0:	62c080e7          	jalr	1580(ra) # 800012c8 <copy_and_swap>
    80005ca4:	fe0514e3          	bnez	a0,80005c8c <_Z9getStringPci+0x98>
    return buf;
}
    80005ca8:	00098513          	mv	a0,s3
    80005cac:	02813083          	ld	ra,40(sp)
    80005cb0:	02013403          	ld	s0,32(sp)
    80005cb4:	01813483          	ld	s1,24(sp)
    80005cb8:	01013903          	ld	s2,16(sp)
    80005cbc:	00813983          	ld	s3,8(sp)
    80005cc0:	00013a03          	ld	s4,0(sp)
    80005cc4:	03010113          	addi	sp,sp,48
    80005cc8:	00008067          	ret

0000000080005ccc <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80005ccc:	ff010113          	addi	sp,sp,-16
    80005cd0:	00813423          	sd	s0,8(sp)
    80005cd4:	01010413          	addi	s0,sp,16
    80005cd8:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80005cdc:	00000513          	li	a0,0
    while ('0' <= *s && *s <= '9')
    80005ce0:	0006c603          	lbu	a2,0(a3)
    80005ce4:	fd06071b          	addiw	a4,a2,-48
    80005ce8:	0ff77713          	andi	a4,a4,255
    80005cec:	00900793          	li	a5,9
    80005cf0:	02e7e063          	bltu	a5,a4,80005d10 <_Z11stringToIntPKc+0x44>
        n = n * 10 + *s++ - '0';
    80005cf4:	0025179b          	slliw	a5,a0,0x2
    80005cf8:	00a787bb          	addw	a5,a5,a0
    80005cfc:	0017979b          	slliw	a5,a5,0x1
    80005d00:	00168693          	addi	a3,a3,1
    80005d04:	00c787bb          	addw	a5,a5,a2
    80005d08:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80005d0c:	fd5ff06f          	j	80005ce0 <_Z11stringToIntPKc+0x14>
    return n;
}
    80005d10:	00813403          	ld	s0,8(sp)
    80005d14:	01010113          	addi	sp,sp,16
    80005d18:	00008067          	ret

0000000080005d1c <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    80005d1c:	fc010113          	addi	sp,sp,-64
    80005d20:	02113c23          	sd	ra,56(sp)
    80005d24:	02813823          	sd	s0,48(sp)
    80005d28:	02913423          	sd	s1,40(sp)
    80005d2c:	03213023          	sd	s2,32(sp)
    80005d30:	01313c23          	sd	s3,24(sp)
    80005d34:	04010413          	addi	s0,sp,64
    80005d38:	00050493          	mv	s1,a0
    80005d3c:	00058913          	mv	s2,a1
    80005d40:	00060993          	mv	s3,a2
    LOCK();
    80005d44:	00100613          	li	a2,1
    80005d48:	00000593          	li	a1,0
    80005d4c:	00006517          	auipc	a0,0x6
    80005d50:	e3c50513          	addi	a0,a0,-452 # 8000bb88 <lockPrint>
    80005d54:	ffffb097          	auipc	ra,0xffffb
    80005d58:	574080e7          	jalr	1396(ra) # 800012c8 <copy_and_swap>
    80005d5c:	00050863          	beqz	a0,80005d6c <_Z8printIntiii+0x50>
    80005d60:	ffffb097          	auipc	ra,0xffffb
    80005d64:	6f4080e7          	jalr	1780(ra) # 80001454 <thread_dispatch>
    80005d68:	fddff06f          	j	80005d44 <_Z8printIntiii+0x28>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    80005d6c:	00098463          	beqz	s3,80005d74 <_Z8printIntiii+0x58>
    80005d70:	0804c463          	bltz	s1,80005df8 <_Z8printIntiii+0xdc>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    80005d74:	0004851b          	sext.w	a0,s1
    neg = 0;
    80005d78:	00000593          	li	a1,0
    }

    i = 0;
    80005d7c:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80005d80:	0009079b          	sext.w	a5,s2
    80005d84:	0325773b          	remuw	a4,a0,s2
    80005d88:	00048613          	mv	a2,s1
    80005d8c:	0014849b          	addiw	s1,s1,1
    80005d90:	02071693          	slli	a3,a4,0x20
    80005d94:	0206d693          	srli	a3,a3,0x20
    80005d98:	00006717          	auipc	a4,0x6
    80005d9c:	c2870713          	addi	a4,a4,-984 # 8000b9c0 <digits>
    80005da0:	00d70733          	add	a4,a4,a3
    80005da4:	00074683          	lbu	a3,0(a4)
    80005da8:	fd040713          	addi	a4,s0,-48
    80005dac:	00c70733          	add	a4,a4,a2
    80005db0:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80005db4:	0005071b          	sext.w	a4,a0
    80005db8:	0325553b          	divuw	a0,a0,s2
    80005dbc:	fcf772e3          	bgeu	a4,a5,80005d80 <_Z8printIntiii+0x64>
    if(neg)
    80005dc0:	00058c63          	beqz	a1,80005dd8 <_Z8printIntiii+0xbc>
        buf[i++] = '-';
    80005dc4:	fd040793          	addi	a5,s0,-48
    80005dc8:	009784b3          	add	s1,a5,s1
    80005dcc:	02d00793          	li	a5,45
    80005dd0:	fef48823          	sb	a5,-16(s1)
    80005dd4:	0026049b          	addiw	s1,a2,2

    while(--i >= 0)
    80005dd8:	fff4849b          	addiw	s1,s1,-1
    80005ddc:	0204c463          	bltz	s1,80005e04 <_Z8printIntiii+0xe8>
        putc(buf[i]);
    80005de0:	fd040793          	addi	a5,s0,-48
    80005de4:	009787b3          	add	a5,a5,s1
    80005de8:	ff07c503          	lbu	a0,-16(a5)
    80005dec:	ffffc097          	auipc	ra,0xffffc
    80005df0:	8a8080e7          	jalr	-1880(ra) # 80001694 <putc>
    80005df4:	fe5ff06f          	j	80005dd8 <_Z8printIntiii+0xbc>
        x = -xx;
    80005df8:	4090053b          	negw	a0,s1
        neg = 1;
    80005dfc:	00100593          	li	a1,1
        x = -xx;
    80005e00:	f7dff06f          	j	80005d7c <_Z8printIntiii+0x60>

    UNLOCK();
    80005e04:	00000613          	li	a2,0
    80005e08:	00100593          	li	a1,1
    80005e0c:	00006517          	auipc	a0,0x6
    80005e10:	d7c50513          	addi	a0,a0,-644 # 8000bb88 <lockPrint>
    80005e14:	ffffb097          	auipc	ra,0xffffb
    80005e18:	4b4080e7          	jalr	1204(ra) # 800012c8 <copy_and_swap>
    80005e1c:	fe0514e3          	bnez	a0,80005e04 <_Z8printIntiii+0xe8>
    80005e20:	03813083          	ld	ra,56(sp)
    80005e24:	03013403          	ld	s0,48(sp)
    80005e28:	02813483          	ld	s1,40(sp)
    80005e2c:	02013903          	ld	s2,32(sp)
    80005e30:	01813983          	ld	s3,24(sp)
    80005e34:	04010113          	addi	sp,sp,64
    80005e38:	00008067          	ret

0000000080005e3c <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80005e3c:	fd010113          	addi	sp,sp,-48
    80005e40:	02113423          	sd	ra,40(sp)
    80005e44:	02813023          	sd	s0,32(sp)
    80005e48:	00913c23          	sd	s1,24(sp)
    80005e4c:	01213823          	sd	s2,16(sp)
    80005e50:	01313423          	sd	s3,8(sp)
    80005e54:	03010413          	addi	s0,sp,48
    80005e58:	00050493          	mv	s1,a0
    80005e5c:	00058913          	mv	s2,a1
    80005e60:	0015879b          	addiw	a5,a1,1
    80005e64:	0007851b          	sext.w	a0,a5
    80005e68:	00f4a023          	sw	a5,0(s1)
    80005e6c:	0004a823          	sw	zero,16(s1)
    80005e70:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80005e74:	00251513          	slli	a0,a0,0x2
    80005e78:	ffffb097          	auipc	ra,0xffffb
    80005e7c:	498080e7          	jalr	1176(ra) # 80001310 <mem_alloc>
    80005e80:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    80005e84:	01000513          	li	a0,16
    80005e88:	ffffc097          	auipc	ra,0xffffc
    80005e8c:	0cc080e7          	jalr	204(ra) # 80001f54 <_Znwm>
    80005e90:	00050993          	mv	s3,a0
    80005e94:	00000593          	li	a1,0
    80005e98:	ffffc097          	auipc	ra,0xffffc
    80005e9c:	378080e7          	jalr	888(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    80005ea0:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    80005ea4:	01000513          	li	a0,16
    80005ea8:	ffffc097          	auipc	ra,0xffffc
    80005eac:	0ac080e7          	jalr	172(ra) # 80001f54 <_Znwm>
    80005eb0:	00050993          	mv	s3,a0
    80005eb4:	00090593          	mv	a1,s2
    80005eb8:	ffffc097          	auipc	ra,0xffffc
    80005ebc:	358080e7          	jalr	856(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    80005ec0:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    80005ec4:	01000513          	li	a0,16
    80005ec8:	ffffc097          	auipc	ra,0xffffc
    80005ecc:	08c080e7          	jalr	140(ra) # 80001f54 <_Znwm>
    80005ed0:	00050913          	mv	s2,a0
    80005ed4:	00100593          	li	a1,1
    80005ed8:	ffffc097          	auipc	ra,0xffffc
    80005edc:	338080e7          	jalr	824(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    80005ee0:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80005ee4:	01000513          	li	a0,16
    80005ee8:	ffffc097          	auipc	ra,0xffffc
    80005eec:	06c080e7          	jalr	108(ra) # 80001f54 <_Znwm>
    80005ef0:	00050913          	mv	s2,a0
    80005ef4:	00100593          	li	a1,1
    80005ef8:	ffffc097          	auipc	ra,0xffffc
    80005efc:	318080e7          	jalr	792(ra) # 80002210 <_ZN9SemaphoreC1Ej>
    80005f00:	0324b823          	sd	s2,48(s1)
}
    80005f04:	02813083          	ld	ra,40(sp)
    80005f08:	02013403          	ld	s0,32(sp)
    80005f0c:	01813483          	ld	s1,24(sp)
    80005f10:	01013903          	ld	s2,16(sp)
    80005f14:	00813983          	ld	s3,8(sp)
    80005f18:	03010113          	addi	sp,sp,48
    80005f1c:	00008067          	ret
    80005f20:	00050493          	mv	s1,a0
    itemAvailable = new Semaphore(0);
    80005f24:	00098513          	mv	a0,s3
    80005f28:	ffffc097          	auipc	ra,0xffffc
    80005f2c:	07c080e7          	jalr	124(ra) # 80001fa4 <_ZdlPv>
    80005f30:	00048513          	mv	a0,s1
    80005f34:	00007097          	auipc	ra,0x7
    80005f38:	d34080e7          	jalr	-716(ra) # 8000cc68 <_Unwind_Resume>
    80005f3c:	00050493          	mv	s1,a0
    spaceAvailable = new Semaphore(_cap);
    80005f40:	00098513          	mv	a0,s3
    80005f44:	ffffc097          	auipc	ra,0xffffc
    80005f48:	060080e7          	jalr	96(ra) # 80001fa4 <_ZdlPv>
    80005f4c:	00048513          	mv	a0,s1
    80005f50:	00007097          	auipc	ra,0x7
    80005f54:	d18080e7          	jalr	-744(ra) # 8000cc68 <_Unwind_Resume>
    80005f58:	00050493          	mv	s1,a0
    mutexHead = new Semaphore(1);
    80005f5c:	00090513          	mv	a0,s2
    80005f60:	ffffc097          	auipc	ra,0xffffc
    80005f64:	044080e7          	jalr	68(ra) # 80001fa4 <_ZdlPv>
    80005f68:	00048513          	mv	a0,s1
    80005f6c:	00007097          	auipc	ra,0x7
    80005f70:	cfc080e7          	jalr	-772(ra) # 8000cc68 <_Unwind_Resume>
    80005f74:	00050493          	mv	s1,a0
    mutexTail = new Semaphore(1);
    80005f78:	00090513          	mv	a0,s2
    80005f7c:	ffffc097          	auipc	ra,0xffffc
    80005f80:	028080e7          	jalr	40(ra) # 80001fa4 <_ZdlPv>
    80005f84:	00048513          	mv	a0,s1
    80005f88:	00007097          	auipc	ra,0x7
    80005f8c:	ce0080e7          	jalr	-800(ra) # 8000cc68 <_Unwind_Resume>

0000000080005f90 <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    80005f90:	fe010113          	addi	sp,sp,-32
    80005f94:	00113c23          	sd	ra,24(sp)
    80005f98:	00813823          	sd	s0,16(sp)
    80005f9c:	00913423          	sd	s1,8(sp)
    80005fa0:	01213023          	sd	s2,0(sp)
    80005fa4:	02010413          	addi	s0,sp,32
    80005fa8:	00050493          	mv	s1,a0
    80005fac:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    80005fb0:	01853503          	ld	a0,24(a0)
    80005fb4:	ffffc097          	auipc	ra,0xffffc
    80005fb8:	294080e7          	jalr	660(ra) # 80002248 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    80005fbc:	0304b503          	ld	a0,48(s1)
    80005fc0:	ffffc097          	auipc	ra,0xffffc
    80005fc4:	288080e7          	jalr	648(ra) # 80002248 <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    80005fc8:	0084b783          	ld	a5,8(s1)
    80005fcc:	0144a703          	lw	a4,20(s1)
    80005fd0:	00271713          	slli	a4,a4,0x2
    80005fd4:	00e787b3          	add	a5,a5,a4
    80005fd8:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80005fdc:	0144a783          	lw	a5,20(s1)
    80005fe0:	0017879b          	addiw	a5,a5,1
    80005fe4:	0004a703          	lw	a4,0(s1)
    80005fe8:	02e7e7bb          	remw	a5,a5,a4
    80005fec:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    80005ff0:	0304b503          	ld	a0,48(s1)
    80005ff4:	ffffc097          	auipc	ra,0xffffc
    80005ff8:	280080e7          	jalr	640(ra) # 80002274 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80005ffc:	0204b503          	ld	a0,32(s1)
    80006000:	ffffc097          	auipc	ra,0xffffc
    80006004:	274080e7          	jalr	628(ra) # 80002274 <_ZN9Semaphore6signalEv>

}
    80006008:	01813083          	ld	ra,24(sp)
    8000600c:	01013403          	ld	s0,16(sp)
    80006010:	00813483          	ld	s1,8(sp)
    80006014:	00013903          	ld	s2,0(sp)
    80006018:	02010113          	addi	sp,sp,32
    8000601c:	00008067          	ret

0000000080006020 <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    80006020:	fe010113          	addi	sp,sp,-32
    80006024:	00113c23          	sd	ra,24(sp)
    80006028:	00813823          	sd	s0,16(sp)
    8000602c:	00913423          	sd	s1,8(sp)
    80006030:	01213023          	sd	s2,0(sp)
    80006034:	02010413          	addi	s0,sp,32
    80006038:	00050493          	mv	s1,a0
    itemAvailable->wait();
    8000603c:	02053503          	ld	a0,32(a0)
    80006040:	ffffc097          	auipc	ra,0xffffc
    80006044:	208080e7          	jalr	520(ra) # 80002248 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    80006048:	0284b503          	ld	a0,40(s1)
    8000604c:	ffffc097          	auipc	ra,0xffffc
    80006050:	1fc080e7          	jalr	508(ra) # 80002248 <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    80006054:	0084b703          	ld	a4,8(s1)
    80006058:	0104a783          	lw	a5,16(s1)
    8000605c:	00279693          	slli	a3,a5,0x2
    80006060:	00d70733          	add	a4,a4,a3
    80006064:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80006068:	0017879b          	addiw	a5,a5,1
    8000606c:	0004a703          	lw	a4,0(s1)
    80006070:	02e7e7bb          	remw	a5,a5,a4
    80006074:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    80006078:	0284b503          	ld	a0,40(s1)
    8000607c:	ffffc097          	auipc	ra,0xffffc
    80006080:	1f8080e7          	jalr	504(ra) # 80002274 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    80006084:	0184b503          	ld	a0,24(s1)
    80006088:	ffffc097          	auipc	ra,0xffffc
    8000608c:	1ec080e7          	jalr	492(ra) # 80002274 <_ZN9Semaphore6signalEv>

    return ret;
}
    80006090:	00090513          	mv	a0,s2
    80006094:	01813083          	ld	ra,24(sp)
    80006098:	01013403          	ld	s0,16(sp)
    8000609c:	00813483          	ld	s1,8(sp)
    800060a0:	00013903          	ld	s2,0(sp)
    800060a4:	02010113          	addi	sp,sp,32
    800060a8:	00008067          	ret

00000000800060ac <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    800060ac:	fe010113          	addi	sp,sp,-32
    800060b0:	00113c23          	sd	ra,24(sp)
    800060b4:	00813823          	sd	s0,16(sp)
    800060b8:	00913423          	sd	s1,8(sp)
    800060bc:	01213023          	sd	s2,0(sp)
    800060c0:	02010413          	addi	s0,sp,32
    800060c4:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    800060c8:	02853503          	ld	a0,40(a0)
    800060cc:	ffffc097          	auipc	ra,0xffffc
    800060d0:	17c080e7          	jalr	380(ra) # 80002248 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    800060d4:	0304b503          	ld	a0,48(s1)
    800060d8:	ffffc097          	auipc	ra,0xffffc
    800060dc:	170080e7          	jalr	368(ra) # 80002248 <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    800060e0:	0144a783          	lw	a5,20(s1)
    800060e4:	0104a903          	lw	s2,16(s1)
    800060e8:	0327ce63          	blt	a5,s2,80006124 <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    800060ec:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    800060f0:	0304b503          	ld	a0,48(s1)
    800060f4:	ffffc097          	auipc	ra,0xffffc
    800060f8:	180080e7          	jalr	384(ra) # 80002274 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    800060fc:	0284b503          	ld	a0,40(s1)
    80006100:	ffffc097          	auipc	ra,0xffffc
    80006104:	174080e7          	jalr	372(ra) # 80002274 <_ZN9Semaphore6signalEv>

    return ret;
}
    80006108:	00090513          	mv	a0,s2
    8000610c:	01813083          	ld	ra,24(sp)
    80006110:	01013403          	ld	s0,16(sp)
    80006114:	00813483          	ld	s1,8(sp)
    80006118:	00013903          	ld	s2,0(sp)
    8000611c:	02010113          	addi	sp,sp,32
    80006120:	00008067          	ret
        ret = cap - head + tail;
    80006124:	0004a703          	lw	a4,0(s1)
    80006128:	4127093b          	subw	s2,a4,s2
    8000612c:	00f9093b          	addw	s2,s2,a5
    80006130:	fc1ff06f          	j	800060f0 <_ZN9BufferCPP6getCntEv+0x44>

0000000080006134 <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    80006134:	fe010113          	addi	sp,sp,-32
    80006138:	00113c23          	sd	ra,24(sp)
    8000613c:	00813823          	sd	s0,16(sp)
    80006140:	00913423          	sd	s1,8(sp)
    80006144:	02010413          	addi	s0,sp,32
    80006148:	00050493          	mv	s1,a0
    Console::putc('\n');
    8000614c:	00a00513          	li	a0,10
    80006150:	ffffc097          	auipc	ra,0xffffc
    80006154:	178080e7          	jalr	376(ra) # 800022c8 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    80006158:	00003517          	auipc	a0,0x3
    8000615c:	19850513          	addi	a0,a0,408 # 800092f0 <_ZZ13printInteger1mE6digits+0x1b8>
    80006160:	00000097          	auipc	ra,0x0
    80006164:	a0c080e7          	jalr	-1524(ra) # 80005b6c <_Z11printStringPKc>
    while (getCnt()) {
    80006168:	00048513          	mv	a0,s1
    8000616c:	00000097          	auipc	ra,0x0
    80006170:	f40080e7          	jalr	-192(ra) # 800060ac <_ZN9BufferCPP6getCntEv>
    80006174:	02050c63          	beqz	a0,800061ac <_ZN9BufferCPPD1Ev+0x78>
        char ch = buffer[head];
    80006178:	0084b783          	ld	a5,8(s1)
    8000617c:	0104a703          	lw	a4,16(s1)
    80006180:	00271713          	slli	a4,a4,0x2
    80006184:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    80006188:	0007c503          	lbu	a0,0(a5)
    8000618c:	ffffc097          	auipc	ra,0xffffc
    80006190:	13c080e7          	jalr	316(ra) # 800022c8 <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    80006194:	0104a783          	lw	a5,16(s1)
    80006198:	0017879b          	addiw	a5,a5,1
    8000619c:	0004a703          	lw	a4,0(s1)
    800061a0:	02e7e7bb          	remw	a5,a5,a4
    800061a4:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    800061a8:	fc1ff06f          	j	80006168 <_ZN9BufferCPPD1Ev+0x34>
    Console::putc('!');
    800061ac:	02100513          	li	a0,33
    800061b0:	ffffc097          	auipc	ra,0xffffc
    800061b4:	118080e7          	jalr	280(ra) # 800022c8 <_ZN7Console4putcEc>
    Console::putc('\n');
    800061b8:	00a00513          	li	a0,10
    800061bc:	ffffc097          	auipc	ra,0xffffc
    800061c0:	10c080e7          	jalr	268(ra) # 800022c8 <_ZN7Console4putcEc>
    mem_free(buffer);
    800061c4:	0084b503          	ld	a0,8(s1)
    800061c8:	ffffb097          	auipc	ra,0xffffb
    800061cc:	184080e7          	jalr	388(ra) # 8000134c <mem_free>
    delete itemAvailable;
    800061d0:	0204b503          	ld	a0,32(s1)
    800061d4:	00050863          	beqz	a0,800061e4 <_ZN9BufferCPPD1Ev+0xb0>
    800061d8:	00053783          	ld	a5,0(a0)
    800061dc:	0087b783          	ld	a5,8(a5)
    800061e0:	000780e7          	jalr	a5
    delete spaceAvailable;
    800061e4:	0184b503          	ld	a0,24(s1)
    800061e8:	00050863          	beqz	a0,800061f8 <_ZN9BufferCPPD1Ev+0xc4>
    800061ec:	00053783          	ld	a5,0(a0)
    800061f0:	0087b783          	ld	a5,8(a5)
    800061f4:	000780e7          	jalr	a5
    delete mutexTail;
    800061f8:	0304b503          	ld	a0,48(s1)
    800061fc:	00050863          	beqz	a0,8000620c <_ZN9BufferCPPD1Ev+0xd8>
    80006200:	00053783          	ld	a5,0(a0)
    80006204:	0087b783          	ld	a5,8(a5)
    80006208:	000780e7          	jalr	a5
    delete mutexHead;
    8000620c:	0284b503          	ld	a0,40(s1)
    80006210:	00050863          	beqz	a0,80006220 <_ZN9BufferCPPD1Ev+0xec>
    80006214:	00053783          	ld	a5,0(a0)
    80006218:	0087b783          	ld	a5,8(a5)
    8000621c:	000780e7          	jalr	a5
}
    80006220:	01813083          	ld	ra,24(sp)
    80006224:	01013403          	ld	s0,16(sp)
    80006228:	00813483          	ld	s1,8(sp)
    8000622c:	02010113          	addi	sp,sp,32
    80006230:	00008067          	ret

0000000080006234 <_Z8userMainv>:
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    80006234:	fe010113          	addi	sp,sp,-32
    80006238:	00113c23          	sd	ra,24(sp)
    8000623c:	00813823          	sd	s0,16(sp)
    80006240:	00913423          	sd	s1,8(sp)
    80006244:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    80006248:	00003517          	auipc	a0,0x3
    8000624c:	0c050513          	addi	a0,a0,192 # 80009308 <_ZZ13printInteger1mE6digits+0x1d0>
    80006250:	00000097          	auipc	ra,0x0
    80006254:	91c080e7          	jalr	-1764(ra) # 80005b6c <_Z11printStringPKc>
    int test = getc() - '0';
    80006258:	ffffb097          	auipc	ra,0xffffb
    8000625c:	3fc080e7          	jalr	1020(ra) # 80001654 <getc>
    80006260:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80006264:	ffffb097          	auipc	ra,0xffffb
    80006268:	3f0080e7          	jalr	1008(ra) # 80001654 <getc>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    8000626c:	00700793          	li	a5,7
    80006270:	1097e263          	bltu	a5,s1,80006374 <_Z8userMainv+0x140>
    80006274:	00249493          	slli	s1,s1,0x2
    80006278:	00003717          	auipc	a4,0x3
    8000627c:	2e870713          	addi	a4,a4,744 # 80009560 <_ZZ13printInteger1mE6digits+0x428>
    80006280:	00e484b3          	add	s1,s1,a4
    80006284:	0004a783          	lw	a5,0(s1)
    80006288:	00e787b3          	add	a5,a5,a4
    8000628c:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80006290:	fffff097          	auipc	ra,0xfffff
    80006294:	f54080e7          	jalr	-172(ra) # 800051e4 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80006298:	00003517          	auipc	a0,0x3
    8000629c:	09050513          	addi	a0,a0,144 # 80009328 <_ZZ13printInteger1mE6digits+0x1f0>
    800062a0:	00000097          	auipc	ra,0x0
    800062a4:	8cc080e7          	jalr	-1844(ra) # 80005b6c <_Z11printStringPKc>
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }
    800062a8:	01813083          	ld	ra,24(sp)
    800062ac:	01013403          	ld	s0,16(sp)
    800062b0:	00813483          	ld	s1,8(sp)
    800062b4:	02010113          	addi	sp,sp,32
    800062b8:	00008067          	ret
            Threads_CPP_API_test();
    800062bc:	ffffe097          	auipc	ra,0xffffe
    800062c0:	e08080e7          	jalr	-504(ra) # 800040c4 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    800062c4:	00003517          	auipc	a0,0x3
    800062c8:	0a450513          	addi	a0,a0,164 # 80009368 <_ZZ13printInteger1mE6digits+0x230>
    800062cc:	00000097          	auipc	ra,0x0
    800062d0:	8a0080e7          	jalr	-1888(ra) # 80005b6c <_Z11printStringPKc>
            break;
    800062d4:	fd5ff06f          	j	800062a8 <_Z8userMainv+0x74>
            producerConsumer_C_API();
    800062d8:	ffffd097          	auipc	ra,0xffffd
    800062dc:	640080e7          	jalr	1600(ra) # 80003918 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    800062e0:	00003517          	auipc	a0,0x3
    800062e4:	0c850513          	addi	a0,a0,200 # 800093a8 <_ZZ13printInteger1mE6digits+0x270>
    800062e8:	00000097          	auipc	ra,0x0
    800062ec:	884080e7          	jalr	-1916(ra) # 80005b6c <_Z11printStringPKc>
            break;
    800062f0:	fb9ff06f          	j	800062a8 <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    800062f4:	fffff097          	auipc	ra,0xfffff
    800062f8:	234080e7          	jalr	564(ra) # 80005528 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    800062fc:	00003517          	auipc	a0,0x3
    80006300:	0fc50513          	addi	a0,a0,252 # 800093f8 <_ZZ13printInteger1mE6digits+0x2c0>
    80006304:	00000097          	auipc	ra,0x0
    80006308:	868080e7          	jalr	-1944(ra) # 80005b6c <_Z11printStringPKc>
            break;
    8000630c:	f9dff06f          	j	800062a8 <_Z8userMainv+0x74>
            testSleeping();
    80006310:	00000097          	auipc	ra,0x0
    80006314:	11c080e7          	jalr	284(ra) # 8000642c <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80006318:	00003517          	auipc	a0,0x3
    8000631c:	13850513          	addi	a0,a0,312 # 80009450 <_ZZ13printInteger1mE6digits+0x318>
    80006320:	00000097          	auipc	ra,0x0
    80006324:	84c080e7          	jalr	-1972(ra) # 80005b6c <_Z11printStringPKc>
            break;
    80006328:	f81ff06f          	j	800062a8 <_Z8userMainv+0x74>
            testConsumerProducer();
    8000632c:	ffffe097          	auipc	ra,0xffffe
    80006330:	258080e7          	jalr	600(ra) # 80004584 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80006334:	00003517          	auipc	a0,0x3
    80006338:	14c50513          	addi	a0,a0,332 # 80009480 <_ZZ13printInteger1mE6digits+0x348>
    8000633c:	00000097          	auipc	ra,0x0
    80006340:	830080e7          	jalr	-2000(ra) # 80005b6c <_Z11printStringPKc>
            break;
    80006344:	f65ff06f          	j	800062a8 <_Z8userMainv+0x74>
            System_Mode_test();
    80006348:	00000097          	auipc	ra,0x0
    8000634c:	658080e7          	jalr	1624(ra) # 800069a0 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80006350:	00003517          	auipc	a0,0x3
    80006354:	17050513          	addi	a0,a0,368 # 800094c0 <_ZZ13printInteger1mE6digits+0x388>
    80006358:	00000097          	auipc	ra,0x0
    8000635c:	814080e7          	jalr	-2028(ra) # 80005b6c <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80006360:	00003517          	auipc	a0,0x3
    80006364:	18050513          	addi	a0,a0,384 # 800094e0 <_ZZ13printInteger1mE6digits+0x3a8>
    80006368:	00000097          	auipc	ra,0x0
    8000636c:	804080e7          	jalr	-2044(ra) # 80005b6c <_Z11printStringPKc>
            break;
    80006370:	f39ff06f          	j	800062a8 <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    80006374:	00003517          	auipc	a0,0x3
    80006378:	1c450513          	addi	a0,a0,452 # 80009538 <_ZZ13printInteger1mE6digits+0x400>
    8000637c:	fffff097          	auipc	ra,0xfffff
    80006380:	7f0080e7          	jalr	2032(ra) # 80005b6c <_Z11printStringPKc>
    80006384:	f25ff06f          	j	800062a8 <_Z8userMainv+0x74>

0000000080006388 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80006388:	fe010113          	addi	sp,sp,-32
    8000638c:	00113c23          	sd	ra,24(sp)
    80006390:	00813823          	sd	s0,16(sp)
    80006394:	00913423          	sd	s1,8(sp)
    80006398:	01213023          	sd	s2,0(sp)
    8000639c:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    800063a0:	00053903          	ld	s2,0(a0)
    int i = 6;
    800063a4:	00600493          	li	s1,6
    while (--i > 0) {
    800063a8:	fff4849b          	addiw	s1,s1,-1
    800063ac:	04905463          	blez	s1,800063f4 <_ZL9sleepyRunPv+0x6c>
        printString("Hello ");
    800063b0:	00003517          	auipc	a0,0x3
    800063b4:	1d050513          	addi	a0,a0,464 # 80009580 <_ZZ13printInteger1mE6digits+0x448>
    800063b8:	fffff097          	auipc	ra,0xfffff
    800063bc:	7b4080e7          	jalr	1972(ra) # 80005b6c <_Z11printStringPKc>
        printInt(sleep_time);
    800063c0:	00000613          	li	a2,0
    800063c4:	00a00593          	li	a1,10
    800063c8:	0009051b          	sext.w	a0,s2
    800063cc:	00000097          	auipc	ra,0x0
    800063d0:	950080e7          	jalr	-1712(ra) # 80005d1c <_Z8printIntiii>
        printString(" !\n");
    800063d4:	00003517          	auipc	a0,0x3
    800063d8:	1b450513          	addi	a0,a0,436 # 80009588 <_ZZ13printInteger1mE6digits+0x450>
    800063dc:	fffff097          	auipc	ra,0xfffff
    800063e0:	790080e7          	jalr	1936(ra) # 80005b6c <_Z11printStringPKc>
        time_sleep(sleep_time);
    800063e4:	00090513          	mv	a0,s2
    800063e8:	ffffb097          	auipc	ra,0xffffb
    800063ec:	22c080e7          	jalr	556(ra) # 80001614 <time_sleep>
    while (--i > 0) {
    800063f0:	fb9ff06f          	j	800063a8 <_ZL9sleepyRunPv+0x20>
    }
    finished[sleep_time/10-1] = true;
    800063f4:	00a00793          	li	a5,10
    800063f8:	02f95933          	divu	s2,s2,a5
    800063fc:	fff90913          	addi	s2,s2,-1
    80006400:	00005797          	auipc	a5,0x5
    80006404:	79078793          	addi	a5,a5,1936 # 8000bb90 <_ZL8finished>
    80006408:	01278933          	add	s2,a5,s2
    8000640c:	00100793          	li	a5,1
    80006410:	00f90023          	sb	a5,0(s2)
}
    80006414:	01813083          	ld	ra,24(sp)
    80006418:	01013403          	ld	s0,16(sp)
    8000641c:	00813483          	ld	s1,8(sp)
    80006420:	00013903          	ld	s2,0(sp)
    80006424:	02010113          	addi	sp,sp,32
    80006428:	00008067          	ret

000000008000642c <_Z12testSleepingv>:

void testSleeping() {
    8000642c:	fc010113          	addi	sp,sp,-64
    80006430:	02113c23          	sd	ra,56(sp)
    80006434:	02813823          	sd	s0,48(sp)
    80006438:	02913423          	sd	s1,40(sp)
    8000643c:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80006440:	00a00793          	li	a5,10
    80006444:	fcf43823          	sd	a5,-48(s0)
    80006448:	01400793          	li	a5,20
    8000644c:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80006450:	00000493          	li	s1,0
    80006454:	02c0006f          	j	80006480 <_Z12testSleepingv+0x54>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80006458:	00349793          	slli	a5,s1,0x3
    8000645c:	fd040613          	addi	a2,s0,-48
    80006460:	00f60633          	add	a2,a2,a5
    80006464:	00000597          	auipc	a1,0x0
    80006468:	f2458593          	addi	a1,a1,-220 # 80006388 <_ZL9sleepyRunPv>
    8000646c:	fc040513          	addi	a0,s0,-64
    80006470:	00f50533          	add	a0,a0,a5
    80006474:	ffffb097          	auipc	ra,0xffffb
    80006478:	f18080e7          	jalr	-232(ra) # 8000138c <thread_create>
    for (int i = 0; i < sleepy_thread_count; i++) {
    8000647c:	0014849b          	addiw	s1,s1,1
    80006480:	00100793          	li	a5,1
    80006484:	fc97dae3          	bge	a5,s1,80006458 <_Z12testSleepingv+0x2c>
    }

    while (!(finished[0] && finished[1])) {}
    80006488:	00005797          	auipc	a5,0x5
    8000648c:	7087c783          	lbu	a5,1800(a5) # 8000bb90 <_ZL8finished>
    80006490:	fe078ce3          	beqz	a5,80006488 <_Z12testSleepingv+0x5c>
    80006494:	00005797          	auipc	a5,0x5
    80006498:	6fd7c783          	lbu	a5,1789(a5) # 8000bb91 <_ZL8finished+0x1>
    8000649c:	fe0786e3          	beqz	a5,80006488 <_Z12testSleepingv+0x5c>
}
    800064a0:	03813083          	ld	ra,56(sp)
    800064a4:	03013403          	ld	s0,48(sp)
    800064a8:	02813483          	ld	s1,40(sp)
    800064ac:	04010113          	addi	sp,sp,64
    800064b0:	00008067          	ret

00000000800064b4 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800064b4:	fe010113          	addi	sp,sp,-32
    800064b8:	00113c23          	sd	ra,24(sp)
    800064bc:	00813823          	sd	s0,16(sp)
    800064c0:	00913423          	sd	s1,8(sp)
    800064c4:	01213023          	sd	s2,0(sp)
    800064c8:	02010413          	addi	s0,sp,32
    800064cc:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800064d0:	00100793          	li	a5,1
    800064d4:	02a7f863          	bgeu	a5,a0,80006504 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800064d8:	00a00793          	li	a5,10
    800064dc:	02f577b3          	remu	a5,a0,a5
    800064e0:	02078e63          	beqz	a5,8000651c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800064e4:	fff48513          	addi	a0,s1,-1
    800064e8:	00000097          	auipc	ra,0x0
    800064ec:	fcc080e7          	jalr	-52(ra) # 800064b4 <_ZL9fibonaccim>
    800064f0:	00050913          	mv	s2,a0
    800064f4:	ffe48513          	addi	a0,s1,-2
    800064f8:	00000097          	auipc	ra,0x0
    800064fc:	fbc080e7          	jalr	-68(ra) # 800064b4 <_ZL9fibonaccim>
    80006500:	00a90533          	add	a0,s2,a0
}
    80006504:	01813083          	ld	ra,24(sp)
    80006508:	01013403          	ld	s0,16(sp)
    8000650c:	00813483          	ld	s1,8(sp)
    80006510:	00013903          	ld	s2,0(sp)
    80006514:	02010113          	addi	sp,sp,32
    80006518:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    8000651c:	ffffb097          	auipc	ra,0xffffb
    80006520:	f38080e7          	jalr	-200(ra) # 80001454 <thread_dispatch>
    80006524:	fc1ff06f          	j	800064e4 <_ZL9fibonaccim+0x30>

0000000080006528 <_ZL11workerBodyDPv>:
    printString("C finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80006528:	fe010113          	addi	sp,sp,-32
    8000652c:	00113c23          	sd	ra,24(sp)
    80006530:	00813823          	sd	s0,16(sp)
    80006534:	00913423          	sd	s1,8(sp)
    80006538:	01213023          	sd	s2,0(sp)
    8000653c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80006540:	00a00493          	li	s1,10
    80006544:	0400006f          	j	80006584 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80006548:	00003517          	auipc	a0,0x3
    8000654c:	b1850513          	addi	a0,a0,-1256 # 80009060 <CONSOLE_STATUS+0x50>
    80006550:	fffff097          	auipc	ra,0xfffff
    80006554:	61c080e7          	jalr	1564(ra) # 80005b6c <_Z11printStringPKc>
    80006558:	00000613          	li	a2,0
    8000655c:	00a00593          	li	a1,10
    80006560:	00048513          	mv	a0,s1
    80006564:	fffff097          	auipc	ra,0xfffff
    80006568:	7b8080e7          	jalr	1976(ra) # 80005d1c <_Z8printIntiii>
    8000656c:	00003517          	auipc	a0,0x3
    80006570:	edc50513          	addi	a0,a0,-292 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006574:	fffff097          	auipc	ra,0xfffff
    80006578:	5f8080e7          	jalr	1528(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 13; i++) {
    8000657c:	0014849b          	addiw	s1,s1,1
    80006580:	0ff4f493          	andi	s1,s1,255
    80006584:	00c00793          	li	a5,12
    80006588:	fc97f0e3          	bgeu	a5,s1,80006548 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    8000658c:	00003517          	auipc	a0,0x3
    80006590:	ce450513          	addi	a0,a0,-796 # 80009270 <_ZZ13printInteger1mE6digits+0x138>
    80006594:	fffff097          	auipc	ra,0xfffff
    80006598:	5d8080e7          	jalr	1496(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    8000659c:	00500313          	li	t1,5
    thread_dispatch();
    800065a0:	ffffb097          	auipc	ra,0xffffb
    800065a4:	eb4080e7          	jalr	-332(ra) # 80001454 <thread_dispatch>

    uint64 result = fibonacci(16);
    800065a8:	01000513          	li	a0,16
    800065ac:	00000097          	auipc	ra,0x0
    800065b0:	f08080e7          	jalr	-248(ra) # 800064b4 <_ZL9fibonaccim>
    800065b4:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800065b8:	00003517          	auipc	a0,0x3
    800065bc:	ac050513          	addi	a0,a0,-1344 # 80009078 <CONSOLE_STATUS+0x68>
    800065c0:	fffff097          	auipc	ra,0xfffff
    800065c4:	5ac080e7          	jalr	1452(ra) # 80005b6c <_Z11printStringPKc>
    800065c8:	00000613          	li	a2,0
    800065cc:	00a00593          	li	a1,10
    800065d0:	0009051b          	sext.w	a0,s2
    800065d4:	fffff097          	auipc	ra,0xfffff
    800065d8:	748080e7          	jalr	1864(ra) # 80005d1c <_Z8printIntiii>
    800065dc:	00003517          	auipc	a0,0x3
    800065e0:	e6c50513          	addi	a0,a0,-404 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    800065e4:	fffff097          	auipc	ra,0xfffff
    800065e8:	588080e7          	jalr	1416(ra) # 80005b6c <_Z11printStringPKc>
    800065ec:	0400006f          	j	8000662c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800065f0:	00003517          	auipc	a0,0x3
    800065f4:	a7050513          	addi	a0,a0,-1424 # 80009060 <CONSOLE_STATUS+0x50>
    800065f8:	fffff097          	auipc	ra,0xfffff
    800065fc:	574080e7          	jalr	1396(ra) # 80005b6c <_Z11printStringPKc>
    80006600:	00000613          	li	a2,0
    80006604:	00a00593          	li	a1,10
    80006608:	00048513          	mv	a0,s1
    8000660c:	fffff097          	auipc	ra,0xfffff
    80006610:	710080e7          	jalr	1808(ra) # 80005d1c <_Z8printIntiii>
    80006614:	00003517          	auipc	a0,0x3
    80006618:	e3450513          	addi	a0,a0,-460 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    8000661c:	fffff097          	auipc	ra,0xfffff
    80006620:	550080e7          	jalr	1360(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 16; i++) {
    80006624:	0014849b          	addiw	s1,s1,1
    80006628:	0ff4f493          	andi	s1,s1,255
    8000662c:	00f00793          	li	a5,15
    80006630:	fc97f0e3          	bgeu	a5,s1,800065f0 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80006634:	00003517          	auipc	a0,0x3
    80006638:	c4c50513          	addi	a0,a0,-948 # 80009280 <_ZZ13printInteger1mE6digits+0x148>
    8000663c:	fffff097          	auipc	ra,0xfffff
    80006640:	530080e7          	jalr	1328(ra) # 80005b6c <_Z11printStringPKc>
    finishedD = true;
    80006644:	00100793          	li	a5,1
    80006648:	00005717          	auipc	a4,0x5
    8000664c:	54f70523          	sb	a5,1354(a4) # 8000bb92 <_ZL9finishedD>
    thread_dispatch();
    80006650:	ffffb097          	auipc	ra,0xffffb
    80006654:	e04080e7          	jalr	-508(ra) # 80001454 <thread_dispatch>
}
    80006658:	01813083          	ld	ra,24(sp)
    8000665c:	01013403          	ld	s0,16(sp)
    80006660:	00813483          	ld	s1,8(sp)
    80006664:	00013903          	ld	s2,0(sp)
    80006668:	02010113          	addi	sp,sp,32
    8000666c:	00008067          	ret

0000000080006670 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80006670:	fe010113          	addi	sp,sp,-32
    80006674:	00113c23          	sd	ra,24(sp)
    80006678:	00813823          	sd	s0,16(sp)
    8000667c:	00913423          	sd	s1,8(sp)
    80006680:	01213023          	sd	s2,0(sp)
    80006684:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80006688:	00000493          	li	s1,0
    8000668c:	0400006f          	j	800066cc <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80006690:	00003517          	auipc	a0,0x3
    80006694:	9a050513          	addi	a0,a0,-1632 # 80009030 <CONSOLE_STATUS+0x20>
    80006698:	fffff097          	auipc	ra,0xfffff
    8000669c:	4d4080e7          	jalr	1236(ra) # 80005b6c <_Z11printStringPKc>
    800066a0:	00000613          	li	a2,0
    800066a4:	00a00593          	li	a1,10
    800066a8:	00048513          	mv	a0,s1
    800066ac:	fffff097          	auipc	ra,0xfffff
    800066b0:	670080e7          	jalr	1648(ra) # 80005d1c <_Z8printIntiii>
    800066b4:	00003517          	auipc	a0,0x3
    800066b8:	d9450513          	addi	a0,a0,-620 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    800066bc:	fffff097          	auipc	ra,0xfffff
    800066c0:	4b0080e7          	jalr	1200(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 3; i++) {
    800066c4:	0014849b          	addiw	s1,s1,1
    800066c8:	0ff4f493          	andi	s1,s1,255
    800066cc:	00200793          	li	a5,2
    800066d0:	fc97f0e3          	bgeu	a5,s1,80006690 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800066d4:	00003517          	auipc	a0,0x3
    800066d8:	b7c50513          	addi	a0,a0,-1156 # 80009250 <_ZZ13printInteger1mE6digits+0x118>
    800066dc:	fffff097          	auipc	ra,0xfffff
    800066e0:	490080e7          	jalr	1168(ra) # 80005b6c <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800066e4:	00700313          	li	t1,7
    thread_dispatch();
    800066e8:	ffffb097          	auipc	ra,0xffffb
    800066ec:	d6c080e7          	jalr	-660(ra) # 80001454 <thread_dispatch>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800066f0:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    800066f4:	00003517          	auipc	a0,0x3
    800066f8:	95450513          	addi	a0,a0,-1708 # 80009048 <CONSOLE_STATUS+0x38>
    800066fc:	fffff097          	auipc	ra,0xfffff
    80006700:	470080e7          	jalr	1136(ra) # 80005b6c <_Z11printStringPKc>
    80006704:	00000613          	li	a2,0
    80006708:	00a00593          	li	a1,10
    8000670c:	0009051b          	sext.w	a0,s2
    80006710:	fffff097          	auipc	ra,0xfffff
    80006714:	60c080e7          	jalr	1548(ra) # 80005d1c <_Z8printIntiii>
    80006718:	00003517          	auipc	a0,0x3
    8000671c:	d3050513          	addi	a0,a0,-720 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006720:	fffff097          	auipc	ra,0xfffff
    80006724:	44c080e7          	jalr	1100(ra) # 80005b6c <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80006728:	00c00513          	li	a0,12
    8000672c:	00000097          	auipc	ra,0x0
    80006730:	d88080e7          	jalr	-632(ra) # 800064b4 <_ZL9fibonaccim>
    80006734:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80006738:	00003517          	auipc	a0,0x3
    8000673c:	91850513          	addi	a0,a0,-1768 # 80009050 <CONSOLE_STATUS+0x40>
    80006740:	fffff097          	auipc	ra,0xfffff
    80006744:	42c080e7          	jalr	1068(ra) # 80005b6c <_Z11printStringPKc>
    80006748:	00000613          	li	a2,0
    8000674c:	00a00593          	li	a1,10
    80006750:	0009051b          	sext.w	a0,s2
    80006754:	fffff097          	auipc	ra,0xfffff
    80006758:	5c8080e7          	jalr	1480(ra) # 80005d1c <_Z8printIntiii>
    8000675c:	00003517          	auipc	a0,0x3
    80006760:	cec50513          	addi	a0,a0,-788 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006764:	fffff097          	auipc	ra,0xfffff
    80006768:	408080e7          	jalr	1032(ra) # 80005b6c <_Z11printStringPKc>
    8000676c:	0400006f          	j	800067ac <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80006770:	00003517          	auipc	a0,0x3
    80006774:	8c050513          	addi	a0,a0,-1856 # 80009030 <CONSOLE_STATUS+0x20>
    80006778:	fffff097          	auipc	ra,0xfffff
    8000677c:	3f4080e7          	jalr	1012(ra) # 80005b6c <_Z11printStringPKc>
    80006780:	00000613          	li	a2,0
    80006784:	00a00593          	li	a1,10
    80006788:	00048513          	mv	a0,s1
    8000678c:	fffff097          	auipc	ra,0xfffff
    80006790:	590080e7          	jalr	1424(ra) # 80005d1c <_Z8printIntiii>
    80006794:	00003517          	auipc	a0,0x3
    80006798:	cb450513          	addi	a0,a0,-844 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    8000679c:	fffff097          	auipc	ra,0xfffff
    800067a0:	3d0080e7          	jalr	976(ra) # 80005b6c <_Z11printStringPKc>
    for (; i < 6; i++) {
    800067a4:	0014849b          	addiw	s1,s1,1
    800067a8:	0ff4f493          	andi	s1,s1,255
    800067ac:	00500793          	li	a5,5
    800067b0:	fc97f0e3          	bgeu	a5,s1,80006770 <_ZL11workerBodyCPv+0x100>
    printString("C finished!\n");
    800067b4:	00003517          	auipc	a0,0x3
    800067b8:	aac50513          	addi	a0,a0,-1364 # 80009260 <_ZZ13printInteger1mE6digits+0x128>
    800067bc:	fffff097          	auipc	ra,0xfffff
    800067c0:	3b0080e7          	jalr	944(ra) # 80005b6c <_Z11printStringPKc>
    finishedC = true;
    800067c4:	00100793          	li	a5,1
    800067c8:	00005717          	auipc	a4,0x5
    800067cc:	3cf705a3          	sb	a5,971(a4) # 8000bb93 <_ZL9finishedC>
    thread_dispatch();
    800067d0:	ffffb097          	auipc	ra,0xffffb
    800067d4:	c84080e7          	jalr	-892(ra) # 80001454 <thread_dispatch>
}
    800067d8:	01813083          	ld	ra,24(sp)
    800067dc:	01013403          	ld	s0,16(sp)
    800067e0:	00813483          	ld	s1,8(sp)
    800067e4:	00013903          	ld	s2,0(sp)
    800067e8:	02010113          	addi	sp,sp,32
    800067ec:	00008067          	ret

00000000800067f0 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    800067f0:	fe010113          	addi	sp,sp,-32
    800067f4:	00113c23          	sd	ra,24(sp)
    800067f8:	00813823          	sd	s0,16(sp)
    800067fc:	00913423          	sd	s1,8(sp)
    80006800:	01213023          	sd	s2,0(sp)
    80006804:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80006808:	00000913          	li	s2,0
    8000680c:	0400006f          	j	8000684c <_ZL11workerBodyBPv+0x5c>
            thread_dispatch();
    80006810:	ffffb097          	auipc	ra,0xffffb
    80006814:	c44080e7          	jalr	-956(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    80006818:	00148493          	addi	s1,s1,1
    8000681c:	000027b7          	lui	a5,0x2
    80006820:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80006824:	0097ee63          	bltu	a5,s1,80006840 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80006828:	00000713          	li	a4,0
    8000682c:	000077b7          	lui	a5,0x7
    80006830:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80006834:	fce7eee3          	bltu	a5,a4,80006810 <_ZL11workerBodyBPv+0x20>
    80006838:	00170713          	addi	a4,a4,1
    8000683c:	ff1ff06f          	j	8000682c <_ZL11workerBodyBPv+0x3c>
        if (i == 10) {
    80006840:	00a00793          	li	a5,10
    80006844:	04f90663          	beq	s2,a5,80006890 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80006848:	00190913          	addi	s2,s2,1
    8000684c:	00f00793          	li	a5,15
    80006850:	0527e463          	bltu	a5,s2,80006898 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    80006854:	00002517          	auipc	a0,0x2
    80006858:	7d450513          	addi	a0,a0,2004 # 80009028 <CONSOLE_STATUS+0x18>
    8000685c:	fffff097          	auipc	ra,0xfffff
    80006860:	310080e7          	jalr	784(ra) # 80005b6c <_Z11printStringPKc>
    80006864:	00000613          	li	a2,0
    80006868:	00a00593          	li	a1,10
    8000686c:	0009051b          	sext.w	a0,s2
    80006870:	fffff097          	auipc	ra,0xfffff
    80006874:	4ac080e7          	jalr	1196(ra) # 80005d1c <_Z8printIntiii>
    80006878:	00003517          	auipc	a0,0x3
    8000687c:	bd050513          	addi	a0,a0,-1072 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006880:	fffff097          	auipc	ra,0xfffff
    80006884:	2ec080e7          	jalr	748(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80006888:	00000493          	li	s1,0
    8000688c:	f91ff06f          	j	8000681c <_ZL11workerBodyBPv+0x2c>
            asm volatile("csrr t6, sepc");
    80006890:	14102ff3          	csrr	t6,sepc
    80006894:	fb5ff06f          	j	80006848 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    80006898:	00003517          	auipc	a0,0x3
    8000689c:	9a850513          	addi	a0,a0,-1624 # 80009240 <_ZZ13printInteger1mE6digits+0x108>
    800068a0:	fffff097          	auipc	ra,0xfffff
    800068a4:	2cc080e7          	jalr	716(ra) # 80005b6c <_Z11printStringPKc>
    finishedB = true;
    800068a8:	00100793          	li	a5,1
    800068ac:	00005717          	auipc	a4,0x5
    800068b0:	2ef70423          	sb	a5,744(a4) # 8000bb94 <_ZL9finishedB>
    thread_dispatch();
    800068b4:	ffffb097          	auipc	ra,0xffffb
    800068b8:	ba0080e7          	jalr	-1120(ra) # 80001454 <thread_dispatch>
}
    800068bc:	01813083          	ld	ra,24(sp)
    800068c0:	01013403          	ld	s0,16(sp)
    800068c4:	00813483          	ld	s1,8(sp)
    800068c8:	00013903          	ld	s2,0(sp)
    800068cc:	02010113          	addi	sp,sp,32
    800068d0:	00008067          	ret

00000000800068d4 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800068d4:	fe010113          	addi	sp,sp,-32
    800068d8:	00113c23          	sd	ra,24(sp)
    800068dc:	00813823          	sd	s0,16(sp)
    800068e0:	00913423          	sd	s1,8(sp)
    800068e4:	01213023          	sd	s2,0(sp)
    800068e8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800068ec:	00000913          	li	s2,0
    800068f0:	0380006f          	j	80006928 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    800068f4:	ffffb097          	auipc	ra,0xffffb
    800068f8:	b60080e7          	jalr	-1184(ra) # 80001454 <thread_dispatch>
        for (uint64 j = 0; j < 10000; j++) {
    800068fc:	00148493          	addi	s1,s1,1
    80006900:	000027b7          	lui	a5,0x2
    80006904:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80006908:	0097ee63          	bltu	a5,s1,80006924 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000690c:	00000713          	li	a4,0
    80006910:	000077b7          	lui	a5,0x7
    80006914:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80006918:	fce7eee3          	bltu	a5,a4,800068f4 <_ZL11workerBodyAPv+0x20>
    8000691c:	00170713          	addi	a4,a4,1
    80006920:	ff1ff06f          	j	80006910 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80006924:	00190913          	addi	s2,s2,1
    80006928:	00900793          	li	a5,9
    8000692c:	0527e063          	bltu	a5,s2,8000696c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80006930:	00002517          	auipc	a0,0x2
    80006934:	6f050513          	addi	a0,a0,1776 # 80009020 <CONSOLE_STATUS+0x10>
    80006938:	fffff097          	auipc	ra,0xfffff
    8000693c:	234080e7          	jalr	564(ra) # 80005b6c <_Z11printStringPKc>
    80006940:	00000613          	li	a2,0
    80006944:	00a00593          	li	a1,10
    80006948:	0009051b          	sext.w	a0,s2
    8000694c:	fffff097          	auipc	ra,0xfffff
    80006950:	3d0080e7          	jalr	976(ra) # 80005d1c <_Z8printIntiii>
    80006954:	00003517          	auipc	a0,0x3
    80006958:	af450513          	addi	a0,a0,-1292 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    8000695c:	fffff097          	auipc	ra,0xfffff
    80006960:	210080e7          	jalr	528(ra) # 80005b6c <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80006964:	00000493          	li	s1,0
    80006968:	f99ff06f          	j	80006900 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    8000696c:	00003517          	auipc	a0,0x3
    80006970:	8c450513          	addi	a0,a0,-1852 # 80009230 <_ZZ13printInteger1mE6digits+0xf8>
    80006974:	fffff097          	auipc	ra,0xfffff
    80006978:	1f8080e7          	jalr	504(ra) # 80005b6c <_Z11printStringPKc>
    finishedA = true;
    8000697c:	00100793          	li	a5,1
    80006980:	00005717          	auipc	a4,0x5
    80006984:	20f70aa3          	sb	a5,533(a4) # 8000bb95 <_ZL9finishedA>
}
    80006988:	01813083          	ld	ra,24(sp)
    8000698c:	01013403          	ld	s0,16(sp)
    80006990:	00813483          	ld	s1,8(sp)
    80006994:	00013903          	ld	s2,0(sp)
    80006998:	02010113          	addi	sp,sp,32
    8000699c:	00008067          	ret

00000000800069a0 <_Z16System_Mode_testv>:


void System_Mode_test() {
    800069a0:	fd010113          	addi	sp,sp,-48
    800069a4:	02113423          	sd	ra,40(sp)
    800069a8:	02813023          	sd	s0,32(sp)
    800069ac:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800069b0:	00000613          	li	a2,0
    800069b4:	00000597          	auipc	a1,0x0
    800069b8:	f2058593          	addi	a1,a1,-224 # 800068d4 <_ZL11workerBodyAPv>
    800069bc:	fd040513          	addi	a0,s0,-48
    800069c0:	ffffb097          	auipc	ra,0xffffb
    800069c4:	9cc080e7          	jalr	-1588(ra) # 8000138c <thread_create>
    printString("ThreadA created\n");
    800069c8:	00003517          	auipc	a0,0x3
    800069cc:	8c850513          	addi	a0,a0,-1848 # 80009290 <_ZZ13printInteger1mE6digits+0x158>
    800069d0:	fffff097          	auipc	ra,0xfffff
    800069d4:	19c080e7          	jalr	412(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800069d8:	00000613          	li	a2,0
    800069dc:	00000597          	auipc	a1,0x0
    800069e0:	e1458593          	addi	a1,a1,-492 # 800067f0 <_ZL11workerBodyBPv>
    800069e4:	fd840513          	addi	a0,s0,-40
    800069e8:	ffffb097          	auipc	ra,0xffffb
    800069ec:	9a4080e7          	jalr	-1628(ra) # 8000138c <thread_create>
    printString("ThreadB created\n");
    800069f0:	00003517          	auipc	a0,0x3
    800069f4:	8b850513          	addi	a0,a0,-1864 # 800092a8 <_ZZ13printInteger1mE6digits+0x170>
    800069f8:	fffff097          	auipc	ra,0xfffff
    800069fc:	174080e7          	jalr	372(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80006a00:	00000613          	li	a2,0
    80006a04:	00000597          	auipc	a1,0x0
    80006a08:	c6c58593          	addi	a1,a1,-916 # 80006670 <_ZL11workerBodyCPv>
    80006a0c:	fe040513          	addi	a0,s0,-32
    80006a10:	ffffb097          	auipc	ra,0xffffb
    80006a14:	97c080e7          	jalr	-1668(ra) # 8000138c <thread_create>
    printString("ThreadC created\n");
    80006a18:	00003517          	auipc	a0,0x3
    80006a1c:	8a850513          	addi	a0,a0,-1880 # 800092c0 <_ZZ13printInteger1mE6digits+0x188>
    80006a20:	fffff097          	auipc	ra,0xfffff
    80006a24:	14c080e7          	jalr	332(ra) # 80005b6c <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80006a28:	00000613          	li	a2,0
    80006a2c:	00000597          	auipc	a1,0x0
    80006a30:	afc58593          	addi	a1,a1,-1284 # 80006528 <_ZL11workerBodyDPv>
    80006a34:	fe840513          	addi	a0,s0,-24
    80006a38:	ffffb097          	auipc	ra,0xffffb
    80006a3c:	954080e7          	jalr	-1708(ra) # 8000138c <thread_create>
    printString("ThreadD created\n");
    80006a40:	00003517          	auipc	a0,0x3
    80006a44:	89850513          	addi	a0,a0,-1896 # 800092d8 <_ZZ13printInteger1mE6digits+0x1a0>
    80006a48:	fffff097          	auipc	ra,0xfffff
    80006a4c:	124080e7          	jalr	292(ra) # 80005b6c <_Z11printStringPKc>
    80006a50:	00c0006f          	j	80006a5c <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80006a54:	ffffb097          	auipc	ra,0xffffb
    80006a58:	a00080e7          	jalr	-1536(ra) # 80001454 <thread_dispatch>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80006a5c:	00005797          	auipc	a5,0x5
    80006a60:	1397c783          	lbu	a5,313(a5) # 8000bb95 <_ZL9finishedA>
    80006a64:	fe0788e3          	beqz	a5,80006a54 <_Z16System_Mode_testv+0xb4>
    80006a68:	00005797          	auipc	a5,0x5
    80006a6c:	12c7c783          	lbu	a5,300(a5) # 8000bb94 <_ZL9finishedB>
    80006a70:	fe0782e3          	beqz	a5,80006a54 <_Z16System_Mode_testv+0xb4>
    80006a74:	00005797          	auipc	a5,0x5
    80006a78:	11f7c783          	lbu	a5,287(a5) # 8000bb93 <_ZL9finishedC>
    80006a7c:	fc078ce3          	beqz	a5,80006a54 <_Z16System_Mode_testv+0xb4>
    80006a80:	00005797          	auipc	a5,0x5
    80006a84:	1127c783          	lbu	a5,274(a5) # 8000bb92 <_ZL9finishedD>
    80006a88:	fc0786e3          	beqz	a5,80006a54 <_Z16System_Mode_testv+0xb4>
    }

}
    80006a8c:	02813083          	ld	ra,40(sp)
    80006a90:	02013403          	ld	s0,32(sp)
    80006a94:	03010113          	addi	sp,sp,48
    80006a98:	00008067          	ret

0000000080006a9c <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80006a9c:	fe010113          	addi	sp,sp,-32
    80006aa0:	00113c23          	sd	ra,24(sp)
    80006aa4:	00813823          	sd	s0,16(sp)
    80006aa8:	00913423          	sd	s1,8(sp)
    80006aac:	01213023          	sd	s2,0(sp)
    80006ab0:	02010413          	addi	s0,sp,32
    80006ab4:	00050493          	mv	s1,a0
    80006ab8:	00058913          	mv	s2,a1
    80006abc:	0015879b          	addiw	a5,a1,1
    80006ac0:	0007851b          	sext.w	a0,a5
    80006ac4:	00f4a023          	sw	a5,0(s1)
    80006ac8:	0004a823          	sw	zero,16(s1)
    80006acc:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80006ad0:	00251513          	slli	a0,a0,0x2
    80006ad4:	ffffb097          	auipc	ra,0xffffb
    80006ad8:	83c080e7          	jalr	-1988(ra) # 80001310 <mem_alloc>
    80006adc:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80006ae0:	00000593          	li	a1,0
    80006ae4:	02048513          	addi	a0,s1,32
    80006ae8:	ffffb097          	auipc	ra,0xffffb
    80006aec:	9a8080e7          	jalr	-1624(ra) # 80001490 <sem_open>
    sem_open(&spaceAvailable, _cap);
    80006af0:	00090593          	mv	a1,s2
    80006af4:	01848513          	addi	a0,s1,24
    80006af8:	ffffb097          	auipc	ra,0xffffb
    80006afc:	998080e7          	jalr	-1640(ra) # 80001490 <sem_open>
    sem_open(&mutexHead, 1);
    80006b00:	00100593          	li	a1,1
    80006b04:	02848513          	addi	a0,s1,40
    80006b08:	ffffb097          	auipc	ra,0xffffb
    80006b0c:	988080e7          	jalr	-1656(ra) # 80001490 <sem_open>
    sem_open(&mutexTail, 1);
    80006b10:	00100593          	li	a1,1
    80006b14:	03048513          	addi	a0,s1,48
    80006b18:	ffffb097          	auipc	ra,0xffffb
    80006b1c:	978080e7          	jalr	-1672(ra) # 80001490 <sem_open>
}
    80006b20:	01813083          	ld	ra,24(sp)
    80006b24:	01013403          	ld	s0,16(sp)
    80006b28:	00813483          	ld	s1,8(sp)
    80006b2c:	00013903          	ld	s2,0(sp)
    80006b30:	02010113          	addi	sp,sp,32
    80006b34:	00008067          	ret

0000000080006b38 <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    80006b38:	fe010113          	addi	sp,sp,-32
    80006b3c:	00113c23          	sd	ra,24(sp)
    80006b40:	00813823          	sd	s0,16(sp)
    80006b44:	00913423          	sd	s1,8(sp)
    80006b48:	01213023          	sd	s2,0(sp)
    80006b4c:	02010413          	addi	s0,sp,32
    80006b50:	00050493          	mv	s1,a0
    80006b54:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    80006b58:	01853503          	ld	a0,24(a0)
    80006b5c:	ffffb097          	auipc	ra,0xffffb
    80006b60:	9b8080e7          	jalr	-1608(ra) # 80001514 <sem_wait>

    sem_wait(mutexTail);
    80006b64:	0304b503          	ld	a0,48(s1)
    80006b68:	ffffb097          	auipc	ra,0xffffb
    80006b6c:	9ac080e7          	jalr	-1620(ra) # 80001514 <sem_wait>
    buffer[tail] = val;
    80006b70:	0084b783          	ld	a5,8(s1)
    80006b74:	0144a703          	lw	a4,20(s1)
    80006b78:	00271713          	slli	a4,a4,0x2
    80006b7c:	00e787b3          	add	a5,a5,a4
    80006b80:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80006b84:	0144a783          	lw	a5,20(s1)
    80006b88:	0017879b          	addiw	a5,a5,1
    80006b8c:	0004a703          	lw	a4,0(s1)
    80006b90:	02e7e7bb          	remw	a5,a5,a4
    80006b94:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    80006b98:	0304b503          	ld	a0,48(s1)
    80006b9c:	ffffb097          	auipc	ra,0xffffb
    80006ba0:	9b8080e7          	jalr	-1608(ra) # 80001554 <sem_signal>

    sem_signal(itemAvailable);
    80006ba4:	0204b503          	ld	a0,32(s1)
    80006ba8:	ffffb097          	auipc	ra,0xffffb
    80006bac:	9ac080e7          	jalr	-1620(ra) # 80001554 <sem_signal>

}
    80006bb0:	01813083          	ld	ra,24(sp)
    80006bb4:	01013403          	ld	s0,16(sp)
    80006bb8:	00813483          	ld	s1,8(sp)
    80006bbc:	00013903          	ld	s2,0(sp)
    80006bc0:	02010113          	addi	sp,sp,32
    80006bc4:	00008067          	ret

0000000080006bc8 <_ZN6Buffer3getEv>:

int Buffer::get() {
    80006bc8:	fe010113          	addi	sp,sp,-32
    80006bcc:	00113c23          	sd	ra,24(sp)
    80006bd0:	00813823          	sd	s0,16(sp)
    80006bd4:	00913423          	sd	s1,8(sp)
    80006bd8:	01213023          	sd	s2,0(sp)
    80006bdc:	02010413          	addi	s0,sp,32
    80006be0:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80006be4:	02053503          	ld	a0,32(a0)
    80006be8:	ffffb097          	auipc	ra,0xffffb
    80006bec:	92c080e7          	jalr	-1748(ra) # 80001514 <sem_wait>

    sem_wait(mutexHead);
    80006bf0:	0284b503          	ld	a0,40(s1)
    80006bf4:	ffffb097          	auipc	ra,0xffffb
    80006bf8:	920080e7          	jalr	-1760(ra) # 80001514 <sem_wait>

    int ret = buffer[head];
    80006bfc:	0084b703          	ld	a4,8(s1)
    80006c00:	0104a783          	lw	a5,16(s1)
    80006c04:	00279693          	slli	a3,a5,0x2
    80006c08:	00d70733          	add	a4,a4,a3
    80006c0c:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80006c10:	0017879b          	addiw	a5,a5,1
    80006c14:	0004a703          	lw	a4,0(s1)
    80006c18:	02e7e7bb          	remw	a5,a5,a4
    80006c1c:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    80006c20:	0284b503          	ld	a0,40(s1)
    80006c24:	ffffb097          	auipc	ra,0xffffb
    80006c28:	930080e7          	jalr	-1744(ra) # 80001554 <sem_signal>

    sem_signal(spaceAvailable);
    80006c2c:	0184b503          	ld	a0,24(s1)
    80006c30:	ffffb097          	auipc	ra,0xffffb
    80006c34:	924080e7          	jalr	-1756(ra) # 80001554 <sem_signal>

    return ret;
}
    80006c38:	00090513          	mv	a0,s2
    80006c3c:	01813083          	ld	ra,24(sp)
    80006c40:	01013403          	ld	s0,16(sp)
    80006c44:	00813483          	ld	s1,8(sp)
    80006c48:	00013903          	ld	s2,0(sp)
    80006c4c:	02010113          	addi	sp,sp,32
    80006c50:	00008067          	ret

0000000080006c54 <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    80006c54:	fe010113          	addi	sp,sp,-32
    80006c58:	00113c23          	sd	ra,24(sp)
    80006c5c:	00813823          	sd	s0,16(sp)
    80006c60:	00913423          	sd	s1,8(sp)
    80006c64:	01213023          	sd	s2,0(sp)
    80006c68:	02010413          	addi	s0,sp,32
    80006c6c:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    80006c70:	02853503          	ld	a0,40(a0)
    80006c74:	ffffb097          	auipc	ra,0xffffb
    80006c78:	8a0080e7          	jalr	-1888(ra) # 80001514 <sem_wait>
    sem_wait(mutexTail);
    80006c7c:	0304b503          	ld	a0,48(s1)
    80006c80:	ffffb097          	auipc	ra,0xffffb
    80006c84:	894080e7          	jalr	-1900(ra) # 80001514 <sem_wait>

    if (tail >= head) {
    80006c88:	0144a783          	lw	a5,20(s1)
    80006c8c:	0104a903          	lw	s2,16(s1)
    80006c90:	0327ce63          	blt	a5,s2,80006ccc <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    80006c94:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    80006c98:	0304b503          	ld	a0,48(s1)
    80006c9c:	ffffb097          	auipc	ra,0xffffb
    80006ca0:	8b8080e7          	jalr	-1864(ra) # 80001554 <sem_signal>
    sem_signal(mutexHead);
    80006ca4:	0284b503          	ld	a0,40(s1)
    80006ca8:	ffffb097          	auipc	ra,0xffffb
    80006cac:	8ac080e7          	jalr	-1876(ra) # 80001554 <sem_signal>

    return ret;
}
    80006cb0:	00090513          	mv	a0,s2
    80006cb4:	01813083          	ld	ra,24(sp)
    80006cb8:	01013403          	ld	s0,16(sp)
    80006cbc:	00813483          	ld	s1,8(sp)
    80006cc0:	00013903          	ld	s2,0(sp)
    80006cc4:	02010113          	addi	sp,sp,32
    80006cc8:	00008067          	ret
        ret = cap - head + tail;
    80006ccc:	0004a703          	lw	a4,0(s1)
    80006cd0:	4127093b          	subw	s2,a4,s2
    80006cd4:	00f9093b          	addw	s2,s2,a5
    80006cd8:	fc1ff06f          	j	80006c98 <_ZN6Buffer6getCntEv+0x44>

0000000080006cdc <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    80006cdc:	fe010113          	addi	sp,sp,-32
    80006ce0:	00113c23          	sd	ra,24(sp)
    80006ce4:	00813823          	sd	s0,16(sp)
    80006ce8:	00913423          	sd	s1,8(sp)
    80006cec:	02010413          	addi	s0,sp,32
    80006cf0:	00050493          	mv	s1,a0
    putc('\n');
    80006cf4:	00a00513          	li	a0,10
    80006cf8:	ffffb097          	auipc	ra,0xffffb
    80006cfc:	99c080e7          	jalr	-1636(ra) # 80001694 <putc>
    printString("Buffer deleted!\n");
    80006d00:	00002517          	auipc	a0,0x2
    80006d04:	5f050513          	addi	a0,a0,1520 # 800092f0 <_ZZ13printInteger1mE6digits+0x1b8>
    80006d08:	fffff097          	auipc	ra,0xfffff
    80006d0c:	e64080e7          	jalr	-412(ra) # 80005b6c <_Z11printStringPKc>
    while (getCnt() > 0) {
    80006d10:	00048513          	mv	a0,s1
    80006d14:	00000097          	auipc	ra,0x0
    80006d18:	f40080e7          	jalr	-192(ra) # 80006c54 <_ZN6Buffer6getCntEv>
    80006d1c:	02a05c63          	blez	a0,80006d54 <_ZN6BufferD1Ev+0x78>
        char ch = buffer[head];
    80006d20:	0084b783          	ld	a5,8(s1)
    80006d24:	0104a703          	lw	a4,16(s1)
    80006d28:	00271713          	slli	a4,a4,0x2
    80006d2c:	00e787b3          	add	a5,a5,a4
        putc(ch);
    80006d30:	0007c503          	lbu	a0,0(a5)
    80006d34:	ffffb097          	auipc	ra,0xffffb
    80006d38:	960080e7          	jalr	-1696(ra) # 80001694 <putc>
        head = (head + 1) % cap;
    80006d3c:	0104a783          	lw	a5,16(s1)
    80006d40:	0017879b          	addiw	a5,a5,1
    80006d44:	0004a703          	lw	a4,0(s1)
    80006d48:	02e7e7bb          	remw	a5,a5,a4
    80006d4c:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    80006d50:	fc1ff06f          	j	80006d10 <_ZN6BufferD1Ev+0x34>
    putc('!');
    80006d54:	02100513          	li	a0,33
    80006d58:	ffffb097          	auipc	ra,0xffffb
    80006d5c:	93c080e7          	jalr	-1732(ra) # 80001694 <putc>
    putc('\n');
    80006d60:	00a00513          	li	a0,10
    80006d64:	ffffb097          	auipc	ra,0xffffb
    80006d68:	930080e7          	jalr	-1744(ra) # 80001694 <putc>
    mem_free(buffer);
    80006d6c:	0084b503          	ld	a0,8(s1)
    80006d70:	ffffa097          	auipc	ra,0xffffa
    80006d74:	5dc080e7          	jalr	1500(ra) # 8000134c <mem_free>
    sem_close(itemAvailable);
    80006d78:	0204b503          	ld	a0,32(s1)
    80006d7c:	ffffa097          	auipc	ra,0xffffa
    80006d80:	758080e7          	jalr	1880(ra) # 800014d4 <sem_close>
    sem_close(spaceAvailable);
    80006d84:	0184b503          	ld	a0,24(s1)
    80006d88:	ffffa097          	auipc	ra,0xffffa
    80006d8c:	74c080e7          	jalr	1868(ra) # 800014d4 <sem_close>
    sem_close(mutexTail);
    80006d90:	0304b503          	ld	a0,48(s1)
    80006d94:	ffffa097          	auipc	ra,0xffffa
    80006d98:	740080e7          	jalr	1856(ra) # 800014d4 <sem_close>
    sem_close(mutexHead);
    80006d9c:	0284b503          	ld	a0,40(s1)
    80006da0:	ffffa097          	auipc	ra,0xffffa
    80006da4:	734080e7          	jalr	1844(ra) # 800014d4 <sem_close>
}
    80006da8:	01813083          	ld	ra,24(sp)
    80006dac:	01013403          	ld	s0,16(sp)
    80006db0:	00813483          	ld	s1,8(sp)
    80006db4:	02010113          	addi	sp,sp,32
    80006db8:	00008067          	ret

0000000080006dbc <start>:
    80006dbc:	ff010113          	addi	sp,sp,-16
    80006dc0:	00813423          	sd	s0,8(sp)
    80006dc4:	01010413          	addi	s0,sp,16
    80006dc8:	300027f3          	csrr	a5,mstatus
    80006dcc:	ffffe737          	lui	a4,0xffffe
    80006dd0:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff19ff>
    80006dd4:	00e7f7b3          	and	a5,a5,a4
    80006dd8:	00001737          	lui	a4,0x1
    80006ddc:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80006de0:	00e7e7b3          	or	a5,a5,a4
    80006de4:	30079073          	csrw	mstatus,a5
    80006de8:	00000797          	auipc	a5,0x0
    80006dec:	16078793          	addi	a5,a5,352 # 80006f48 <system_main>
    80006df0:	34179073          	csrw	mepc,a5
    80006df4:	00000793          	li	a5,0
    80006df8:	18079073          	csrw	satp,a5
    80006dfc:	000107b7          	lui	a5,0x10
    80006e00:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80006e04:	30279073          	csrw	medeleg,a5
    80006e08:	30379073          	csrw	mideleg,a5
    80006e0c:	104027f3          	csrr	a5,sie
    80006e10:	2227e793          	ori	a5,a5,546
    80006e14:	10479073          	csrw	sie,a5
    80006e18:	fff00793          	li	a5,-1
    80006e1c:	00a7d793          	srli	a5,a5,0xa
    80006e20:	3b079073          	csrw	pmpaddr0,a5
    80006e24:	00f00793          	li	a5,15
    80006e28:	3a079073          	csrw	pmpcfg0,a5
    80006e2c:	f14027f3          	csrr	a5,mhartid
    80006e30:	0200c737          	lui	a4,0x200c
    80006e34:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006e38:	0007869b          	sext.w	a3,a5
    80006e3c:	00269713          	slli	a4,a3,0x2
    80006e40:	000f4637          	lui	a2,0xf4
    80006e44:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006e48:	00d70733          	add	a4,a4,a3
    80006e4c:	0037979b          	slliw	a5,a5,0x3
    80006e50:	020046b7          	lui	a3,0x2004
    80006e54:	00d787b3          	add	a5,a5,a3
    80006e58:	00c585b3          	add	a1,a1,a2
    80006e5c:	00371693          	slli	a3,a4,0x3
    80006e60:	00005717          	auipc	a4,0x5
    80006e64:	d4070713          	addi	a4,a4,-704 # 8000bba0 <timer_scratch>
    80006e68:	00b7b023          	sd	a1,0(a5)
    80006e6c:	00d70733          	add	a4,a4,a3
    80006e70:	00f73c23          	sd	a5,24(a4)
    80006e74:	02c73023          	sd	a2,32(a4)
    80006e78:	34071073          	csrw	mscratch,a4
    80006e7c:	00000797          	auipc	a5,0x0
    80006e80:	6e478793          	addi	a5,a5,1764 # 80007560 <timervec>
    80006e84:	30579073          	csrw	mtvec,a5
    80006e88:	300027f3          	csrr	a5,mstatus
    80006e8c:	0087e793          	ori	a5,a5,8
    80006e90:	30079073          	csrw	mstatus,a5
    80006e94:	304027f3          	csrr	a5,mie
    80006e98:	0807e793          	ori	a5,a5,128
    80006e9c:	30479073          	csrw	mie,a5
    80006ea0:	f14027f3          	csrr	a5,mhartid
    80006ea4:	0007879b          	sext.w	a5,a5
    80006ea8:	00078213          	mv	tp,a5
    80006eac:	30200073          	mret
    80006eb0:	00813403          	ld	s0,8(sp)
    80006eb4:	01010113          	addi	sp,sp,16
    80006eb8:	00008067          	ret

0000000080006ebc <timerinit>:
    80006ebc:	ff010113          	addi	sp,sp,-16
    80006ec0:	00813423          	sd	s0,8(sp)
    80006ec4:	01010413          	addi	s0,sp,16
    80006ec8:	f14027f3          	csrr	a5,mhartid
    80006ecc:	0200c737          	lui	a4,0x200c
    80006ed0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006ed4:	0007869b          	sext.w	a3,a5
    80006ed8:	00269713          	slli	a4,a3,0x2
    80006edc:	000f4637          	lui	a2,0xf4
    80006ee0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006ee4:	00d70733          	add	a4,a4,a3
    80006ee8:	0037979b          	slliw	a5,a5,0x3
    80006eec:	020046b7          	lui	a3,0x2004
    80006ef0:	00d787b3          	add	a5,a5,a3
    80006ef4:	00c585b3          	add	a1,a1,a2
    80006ef8:	00371693          	slli	a3,a4,0x3
    80006efc:	00005717          	auipc	a4,0x5
    80006f00:	ca470713          	addi	a4,a4,-860 # 8000bba0 <timer_scratch>
    80006f04:	00b7b023          	sd	a1,0(a5)
    80006f08:	00d70733          	add	a4,a4,a3
    80006f0c:	00f73c23          	sd	a5,24(a4)
    80006f10:	02c73023          	sd	a2,32(a4)
    80006f14:	34071073          	csrw	mscratch,a4
    80006f18:	00000797          	auipc	a5,0x0
    80006f1c:	64878793          	addi	a5,a5,1608 # 80007560 <timervec>
    80006f20:	30579073          	csrw	mtvec,a5
    80006f24:	300027f3          	csrr	a5,mstatus
    80006f28:	0087e793          	ori	a5,a5,8
    80006f2c:	30079073          	csrw	mstatus,a5
    80006f30:	304027f3          	csrr	a5,mie
    80006f34:	0807e793          	ori	a5,a5,128
    80006f38:	30479073          	csrw	mie,a5
    80006f3c:	00813403          	ld	s0,8(sp)
    80006f40:	01010113          	addi	sp,sp,16
    80006f44:	00008067          	ret

0000000080006f48 <system_main>:
    80006f48:	fe010113          	addi	sp,sp,-32
    80006f4c:	00813823          	sd	s0,16(sp)
    80006f50:	00913423          	sd	s1,8(sp)
    80006f54:	00113c23          	sd	ra,24(sp)
    80006f58:	02010413          	addi	s0,sp,32
    80006f5c:	00000097          	auipc	ra,0x0
    80006f60:	0c4080e7          	jalr	196(ra) # 80007020 <cpuid>
    80006f64:	00005497          	auipc	s1,0x5
    80006f68:	aec48493          	addi	s1,s1,-1300 # 8000ba50 <started>
    80006f6c:	02050263          	beqz	a0,80006f90 <system_main+0x48>
    80006f70:	0004a783          	lw	a5,0(s1)
    80006f74:	0007879b          	sext.w	a5,a5
    80006f78:	fe078ce3          	beqz	a5,80006f70 <system_main+0x28>
    80006f7c:	0ff0000f          	fence
    80006f80:	00002517          	auipc	a0,0x2
    80006f84:	64050513          	addi	a0,a0,1600 # 800095c0 <_ZZ13printInteger1mE6digits+0x488>
    80006f88:	00001097          	auipc	ra,0x1
    80006f8c:	a74080e7          	jalr	-1420(ra) # 800079fc <panic>
    80006f90:	00001097          	auipc	ra,0x1
    80006f94:	9c8080e7          	jalr	-1592(ra) # 80007958 <consoleinit>
    80006f98:	00001097          	auipc	ra,0x1
    80006f9c:	154080e7          	jalr	340(ra) # 800080ec <printfinit>
    80006fa0:	00002517          	auipc	a0,0x2
    80006fa4:	4a850513          	addi	a0,a0,1192 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006fa8:	00001097          	auipc	ra,0x1
    80006fac:	ab0080e7          	jalr	-1360(ra) # 80007a58 <__printf>
    80006fb0:	00002517          	auipc	a0,0x2
    80006fb4:	5e050513          	addi	a0,a0,1504 # 80009590 <_ZZ13printInteger1mE6digits+0x458>
    80006fb8:	00001097          	auipc	ra,0x1
    80006fbc:	aa0080e7          	jalr	-1376(ra) # 80007a58 <__printf>
    80006fc0:	00002517          	auipc	a0,0x2
    80006fc4:	48850513          	addi	a0,a0,1160 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80006fc8:	00001097          	auipc	ra,0x1
    80006fcc:	a90080e7          	jalr	-1392(ra) # 80007a58 <__printf>
    80006fd0:	00001097          	auipc	ra,0x1
    80006fd4:	4a8080e7          	jalr	1192(ra) # 80008478 <kinit>
    80006fd8:	00000097          	auipc	ra,0x0
    80006fdc:	148080e7          	jalr	328(ra) # 80007120 <trapinit>
    80006fe0:	00000097          	auipc	ra,0x0
    80006fe4:	16c080e7          	jalr	364(ra) # 8000714c <trapinithart>
    80006fe8:	00000097          	auipc	ra,0x0
    80006fec:	5b8080e7          	jalr	1464(ra) # 800075a0 <plicinit>
    80006ff0:	00000097          	auipc	ra,0x0
    80006ff4:	5d8080e7          	jalr	1496(ra) # 800075c8 <plicinithart>
    80006ff8:	00000097          	auipc	ra,0x0
    80006ffc:	078080e7          	jalr	120(ra) # 80007070 <userinit>
    80007000:	0ff0000f          	fence
    80007004:	00100793          	li	a5,1
    80007008:	00002517          	auipc	a0,0x2
    8000700c:	5a050513          	addi	a0,a0,1440 # 800095a8 <_ZZ13printInteger1mE6digits+0x470>
    80007010:	00f4a023          	sw	a5,0(s1)
    80007014:	00001097          	auipc	ra,0x1
    80007018:	a44080e7          	jalr	-1468(ra) # 80007a58 <__printf>
    8000701c:	0000006f          	j	8000701c <system_main+0xd4>

0000000080007020 <cpuid>:
    80007020:	ff010113          	addi	sp,sp,-16
    80007024:	00813423          	sd	s0,8(sp)
    80007028:	01010413          	addi	s0,sp,16
    8000702c:	00020513          	mv	a0,tp
    80007030:	00813403          	ld	s0,8(sp)
    80007034:	0005051b          	sext.w	a0,a0
    80007038:	01010113          	addi	sp,sp,16
    8000703c:	00008067          	ret

0000000080007040 <mycpu>:
    80007040:	ff010113          	addi	sp,sp,-16
    80007044:	00813423          	sd	s0,8(sp)
    80007048:	01010413          	addi	s0,sp,16
    8000704c:	00020793          	mv	a5,tp
    80007050:	00813403          	ld	s0,8(sp)
    80007054:	0007879b          	sext.w	a5,a5
    80007058:	00779793          	slli	a5,a5,0x7
    8000705c:	00006517          	auipc	a0,0x6
    80007060:	b7450513          	addi	a0,a0,-1164 # 8000cbd0 <cpus>
    80007064:	00f50533          	add	a0,a0,a5
    80007068:	01010113          	addi	sp,sp,16
    8000706c:	00008067          	ret

0000000080007070 <userinit>:
    80007070:	ff010113          	addi	sp,sp,-16
    80007074:	00813423          	sd	s0,8(sp)
    80007078:	01010413          	addi	s0,sp,16
    8000707c:	00813403          	ld	s0,8(sp)
    80007080:	01010113          	addi	sp,sp,16
    80007084:	ffffb317          	auipc	t1,0xffffb
    80007088:	d6830067          	jr	-664(t1) # 80001dec <main>

000000008000708c <either_copyout>:
    8000708c:	ff010113          	addi	sp,sp,-16
    80007090:	00813023          	sd	s0,0(sp)
    80007094:	00113423          	sd	ra,8(sp)
    80007098:	01010413          	addi	s0,sp,16
    8000709c:	02051663          	bnez	a0,800070c8 <either_copyout+0x3c>
    800070a0:	00058513          	mv	a0,a1
    800070a4:	00060593          	mv	a1,a2
    800070a8:	0006861b          	sext.w	a2,a3
    800070ac:	00002097          	auipc	ra,0x2
    800070b0:	c58080e7          	jalr	-936(ra) # 80008d04 <__memmove>
    800070b4:	00813083          	ld	ra,8(sp)
    800070b8:	00013403          	ld	s0,0(sp)
    800070bc:	00000513          	li	a0,0
    800070c0:	01010113          	addi	sp,sp,16
    800070c4:	00008067          	ret
    800070c8:	00002517          	auipc	a0,0x2
    800070cc:	52050513          	addi	a0,a0,1312 # 800095e8 <_ZZ13printInteger1mE6digits+0x4b0>
    800070d0:	00001097          	auipc	ra,0x1
    800070d4:	92c080e7          	jalr	-1748(ra) # 800079fc <panic>

00000000800070d8 <either_copyin>:
    800070d8:	ff010113          	addi	sp,sp,-16
    800070dc:	00813023          	sd	s0,0(sp)
    800070e0:	00113423          	sd	ra,8(sp)
    800070e4:	01010413          	addi	s0,sp,16
    800070e8:	02059463          	bnez	a1,80007110 <either_copyin+0x38>
    800070ec:	00060593          	mv	a1,a2
    800070f0:	0006861b          	sext.w	a2,a3
    800070f4:	00002097          	auipc	ra,0x2
    800070f8:	c10080e7          	jalr	-1008(ra) # 80008d04 <__memmove>
    800070fc:	00813083          	ld	ra,8(sp)
    80007100:	00013403          	ld	s0,0(sp)
    80007104:	00000513          	li	a0,0
    80007108:	01010113          	addi	sp,sp,16
    8000710c:	00008067          	ret
    80007110:	00002517          	auipc	a0,0x2
    80007114:	50050513          	addi	a0,a0,1280 # 80009610 <_ZZ13printInteger1mE6digits+0x4d8>
    80007118:	00001097          	auipc	ra,0x1
    8000711c:	8e4080e7          	jalr	-1820(ra) # 800079fc <panic>

0000000080007120 <trapinit>:
    80007120:	ff010113          	addi	sp,sp,-16
    80007124:	00813423          	sd	s0,8(sp)
    80007128:	01010413          	addi	s0,sp,16
    8000712c:	00813403          	ld	s0,8(sp)
    80007130:	00002597          	auipc	a1,0x2
    80007134:	50858593          	addi	a1,a1,1288 # 80009638 <_ZZ13printInteger1mE6digits+0x500>
    80007138:	00006517          	auipc	a0,0x6
    8000713c:	b1850513          	addi	a0,a0,-1256 # 8000cc50 <tickslock>
    80007140:	01010113          	addi	sp,sp,16
    80007144:	00001317          	auipc	t1,0x1
    80007148:	5c430067          	jr	1476(t1) # 80008708 <initlock>

000000008000714c <trapinithart>:
    8000714c:	ff010113          	addi	sp,sp,-16
    80007150:	00813423          	sd	s0,8(sp)
    80007154:	01010413          	addi	s0,sp,16
    80007158:	00000797          	auipc	a5,0x0
    8000715c:	2f878793          	addi	a5,a5,760 # 80007450 <kernelvec>
    80007160:	10579073          	csrw	stvec,a5
    80007164:	00813403          	ld	s0,8(sp)
    80007168:	01010113          	addi	sp,sp,16
    8000716c:	00008067          	ret

0000000080007170 <usertrap>:
    80007170:	ff010113          	addi	sp,sp,-16
    80007174:	00813423          	sd	s0,8(sp)
    80007178:	01010413          	addi	s0,sp,16
    8000717c:	00813403          	ld	s0,8(sp)
    80007180:	01010113          	addi	sp,sp,16
    80007184:	00008067          	ret

0000000080007188 <usertrapret>:
    80007188:	ff010113          	addi	sp,sp,-16
    8000718c:	00813423          	sd	s0,8(sp)
    80007190:	01010413          	addi	s0,sp,16
    80007194:	00813403          	ld	s0,8(sp)
    80007198:	01010113          	addi	sp,sp,16
    8000719c:	00008067          	ret

00000000800071a0 <kerneltrap>:
    800071a0:	fe010113          	addi	sp,sp,-32
    800071a4:	00813823          	sd	s0,16(sp)
    800071a8:	00113c23          	sd	ra,24(sp)
    800071ac:	00913423          	sd	s1,8(sp)
    800071b0:	02010413          	addi	s0,sp,32
    800071b4:	142025f3          	csrr	a1,scause
    800071b8:	100027f3          	csrr	a5,sstatus
    800071bc:	0027f793          	andi	a5,a5,2
    800071c0:	10079c63          	bnez	a5,800072d8 <kerneltrap+0x138>
    800071c4:	142027f3          	csrr	a5,scause
    800071c8:	0207ce63          	bltz	a5,80007204 <kerneltrap+0x64>
    800071cc:	00002517          	auipc	a0,0x2
    800071d0:	4b450513          	addi	a0,a0,1204 # 80009680 <_ZZ13printInteger1mE6digits+0x548>
    800071d4:	00001097          	auipc	ra,0x1
    800071d8:	884080e7          	jalr	-1916(ra) # 80007a58 <__printf>
    800071dc:	141025f3          	csrr	a1,sepc
    800071e0:	14302673          	csrr	a2,stval
    800071e4:	00002517          	auipc	a0,0x2
    800071e8:	4ac50513          	addi	a0,a0,1196 # 80009690 <_ZZ13printInteger1mE6digits+0x558>
    800071ec:	00001097          	auipc	ra,0x1
    800071f0:	86c080e7          	jalr	-1940(ra) # 80007a58 <__printf>
    800071f4:	00002517          	auipc	a0,0x2
    800071f8:	4b450513          	addi	a0,a0,1204 # 800096a8 <_ZZ13printInteger1mE6digits+0x570>
    800071fc:	00001097          	auipc	ra,0x1
    80007200:	800080e7          	jalr	-2048(ra) # 800079fc <panic>
    80007204:	0ff7f713          	andi	a4,a5,255
    80007208:	00900693          	li	a3,9
    8000720c:	04d70063          	beq	a4,a3,8000724c <kerneltrap+0xac>
    80007210:	fff00713          	li	a4,-1
    80007214:	03f71713          	slli	a4,a4,0x3f
    80007218:	00170713          	addi	a4,a4,1
    8000721c:	fae798e3          	bne	a5,a4,800071cc <kerneltrap+0x2c>
    80007220:	00000097          	auipc	ra,0x0
    80007224:	e00080e7          	jalr	-512(ra) # 80007020 <cpuid>
    80007228:	06050663          	beqz	a0,80007294 <kerneltrap+0xf4>
    8000722c:	144027f3          	csrr	a5,sip
    80007230:	ffd7f793          	andi	a5,a5,-3
    80007234:	14479073          	csrw	sip,a5
    80007238:	01813083          	ld	ra,24(sp)
    8000723c:	01013403          	ld	s0,16(sp)
    80007240:	00813483          	ld	s1,8(sp)
    80007244:	02010113          	addi	sp,sp,32
    80007248:	00008067          	ret
    8000724c:	00000097          	auipc	ra,0x0
    80007250:	3c8080e7          	jalr	968(ra) # 80007614 <plic_claim>
    80007254:	00a00793          	li	a5,10
    80007258:	00050493          	mv	s1,a0
    8000725c:	06f50863          	beq	a0,a5,800072cc <kerneltrap+0x12c>
    80007260:	fc050ce3          	beqz	a0,80007238 <kerneltrap+0x98>
    80007264:	00050593          	mv	a1,a0
    80007268:	00002517          	auipc	a0,0x2
    8000726c:	3f850513          	addi	a0,a0,1016 # 80009660 <_ZZ13printInteger1mE6digits+0x528>
    80007270:	00000097          	auipc	ra,0x0
    80007274:	7e8080e7          	jalr	2024(ra) # 80007a58 <__printf>
    80007278:	01013403          	ld	s0,16(sp)
    8000727c:	01813083          	ld	ra,24(sp)
    80007280:	00048513          	mv	a0,s1
    80007284:	00813483          	ld	s1,8(sp)
    80007288:	02010113          	addi	sp,sp,32
    8000728c:	00000317          	auipc	t1,0x0
    80007290:	3c030067          	jr	960(t1) # 8000764c <plic_complete>
    80007294:	00006517          	auipc	a0,0x6
    80007298:	9bc50513          	addi	a0,a0,-1604 # 8000cc50 <tickslock>
    8000729c:	00001097          	auipc	ra,0x1
    800072a0:	490080e7          	jalr	1168(ra) # 8000872c <acquire>
    800072a4:	00004717          	auipc	a4,0x4
    800072a8:	7b070713          	addi	a4,a4,1968 # 8000ba54 <ticks>
    800072ac:	00072783          	lw	a5,0(a4)
    800072b0:	00006517          	auipc	a0,0x6
    800072b4:	9a050513          	addi	a0,a0,-1632 # 8000cc50 <tickslock>
    800072b8:	0017879b          	addiw	a5,a5,1
    800072bc:	00f72023          	sw	a5,0(a4)
    800072c0:	00001097          	auipc	ra,0x1
    800072c4:	538080e7          	jalr	1336(ra) # 800087f8 <release>
    800072c8:	f65ff06f          	j	8000722c <kerneltrap+0x8c>
    800072cc:	00001097          	auipc	ra,0x1
    800072d0:	094080e7          	jalr	148(ra) # 80008360 <uartintr>
    800072d4:	fa5ff06f          	j	80007278 <kerneltrap+0xd8>
    800072d8:	00002517          	auipc	a0,0x2
    800072dc:	36850513          	addi	a0,a0,872 # 80009640 <_ZZ13printInteger1mE6digits+0x508>
    800072e0:	00000097          	auipc	ra,0x0
    800072e4:	71c080e7          	jalr	1820(ra) # 800079fc <panic>

00000000800072e8 <clockintr>:
    800072e8:	fe010113          	addi	sp,sp,-32
    800072ec:	00813823          	sd	s0,16(sp)
    800072f0:	00913423          	sd	s1,8(sp)
    800072f4:	00113c23          	sd	ra,24(sp)
    800072f8:	02010413          	addi	s0,sp,32
    800072fc:	00006497          	auipc	s1,0x6
    80007300:	95448493          	addi	s1,s1,-1708 # 8000cc50 <tickslock>
    80007304:	00048513          	mv	a0,s1
    80007308:	00001097          	auipc	ra,0x1
    8000730c:	424080e7          	jalr	1060(ra) # 8000872c <acquire>
    80007310:	00004717          	auipc	a4,0x4
    80007314:	74470713          	addi	a4,a4,1860 # 8000ba54 <ticks>
    80007318:	00072783          	lw	a5,0(a4)
    8000731c:	01013403          	ld	s0,16(sp)
    80007320:	01813083          	ld	ra,24(sp)
    80007324:	00048513          	mv	a0,s1
    80007328:	0017879b          	addiw	a5,a5,1
    8000732c:	00813483          	ld	s1,8(sp)
    80007330:	00f72023          	sw	a5,0(a4)
    80007334:	02010113          	addi	sp,sp,32
    80007338:	00001317          	auipc	t1,0x1
    8000733c:	4c030067          	jr	1216(t1) # 800087f8 <release>

0000000080007340 <devintr>:
    80007340:	142027f3          	csrr	a5,scause
    80007344:	00000513          	li	a0,0
    80007348:	0007c463          	bltz	a5,80007350 <devintr+0x10>
    8000734c:	00008067          	ret
    80007350:	fe010113          	addi	sp,sp,-32
    80007354:	00813823          	sd	s0,16(sp)
    80007358:	00113c23          	sd	ra,24(sp)
    8000735c:	00913423          	sd	s1,8(sp)
    80007360:	02010413          	addi	s0,sp,32
    80007364:	0ff7f713          	andi	a4,a5,255
    80007368:	00900693          	li	a3,9
    8000736c:	04d70c63          	beq	a4,a3,800073c4 <devintr+0x84>
    80007370:	fff00713          	li	a4,-1
    80007374:	03f71713          	slli	a4,a4,0x3f
    80007378:	00170713          	addi	a4,a4,1
    8000737c:	00e78c63          	beq	a5,a4,80007394 <devintr+0x54>
    80007380:	01813083          	ld	ra,24(sp)
    80007384:	01013403          	ld	s0,16(sp)
    80007388:	00813483          	ld	s1,8(sp)
    8000738c:	02010113          	addi	sp,sp,32
    80007390:	00008067          	ret
    80007394:	00000097          	auipc	ra,0x0
    80007398:	c8c080e7          	jalr	-884(ra) # 80007020 <cpuid>
    8000739c:	06050663          	beqz	a0,80007408 <devintr+0xc8>
    800073a0:	144027f3          	csrr	a5,sip
    800073a4:	ffd7f793          	andi	a5,a5,-3
    800073a8:	14479073          	csrw	sip,a5
    800073ac:	01813083          	ld	ra,24(sp)
    800073b0:	01013403          	ld	s0,16(sp)
    800073b4:	00813483          	ld	s1,8(sp)
    800073b8:	00200513          	li	a0,2
    800073bc:	02010113          	addi	sp,sp,32
    800073c0:	00008067          	ret
    800073c4:	00000097          	auipc	ra,0x0
    800073c8:	250080e7          	jalr	592(ra) # 80007614 <plic_claim>
    800073cc:	00a00793          	li	a5,10
    800073d0:	00050493          	mv	s1,a0
    800073d4:	06f50663          	beq	a0,a5,80007440 <devintr+0x100>
    800073d8:	00100513          	li	a0,1
    800073dc:	fa0482e3          	beqz	s1,80007380 <devintr+0x40>
    800073e0:	00048593          	mv	a1,s1
    800073e4:	00002517          	auipc	a0,0x2
    800073e8:	27c50513          	addi	a0,a0,636 # 80009660 <_ZZ13printInteger1mE6digits+0x528>
    800073ec:	00000097          	auipc	ra,0x0
    800073f0:	66c080e7          	jalr	1644(ra) # 80007a58 <__printf>
    800073f4:	00048513          	mv	a0,s1
    800073f8:	00000097          	auipc	ra,0x0
    800073fc:	254080e7          	jalr	596(ra) # 8000764c <plic_complete>
    80007400:	00100513          	li	a0,1
    80007404:	f7dff06f          	j	80007380 <devintr+0x40>
    80007408:	00006517          	auipc	a0,0x6
    8000740c:	84850513          	addi	a0,a0,-1976 # 8000cc50 <tickslock>
    80007410:	00001097          	auipc	ra,0x1
    80007414:	31c080e7          	jalr	796(ra) # 8000872c <acquire>
    80007418:	00004717          	auipc	a4,0x4
    8000741c:	63c70713          	addi	a4,a4,1596 # 8000ba54 <ticks>
    80007420:	00072783          	lw	a5,0(a4)
    80007424:	00006517          	auipc	a0,0x6
    80007428:	82c50513          	addi	a0,a0,-2004 # 8000cc50 <tickslock>
    8000742c:	0017879b          	addiw	a5,a5,1
    80007430:	00f72023          	sw	a5,0(a4)
    80007434:	00001097          	auipc	ra,0x1
    80007438:	3c4080e7          	jalr	964(ra) # 800087f8 <release>
    8000743c:	f65ff06f          	j	800073a0 <devintr+0x60>
    80007440:	00001097          	auipc	ra,0x1
    80007444:	f20080e7          	jalr	-224(ra) # 80008360 <uartintr>
    80007448:	fadff06f          	j	800073f4 <devintr+0xb4>
    8000744c:	0000                	unimp
	...

0000000080007450 <kernelvec>:
    80007450:	f0010113          	addi	sp,sp,-256
    80007454:	00113023          	sd	ra,0(sp)
    80007458:	00213423          	sd	sp,8(sp)
    8000745c:	00313823          	sd	gp,16(sp)
    80007460:	00413c23          	sd	tp,24(sp)
    80007464:	02513023          	sd	t0,32(sp)
    80007468:	02613423          	sd	t1,40(sp)
    8000746c:	02713823          	sd	t2,48(sp)
    80007470:	02813c23          	sd	s0,56(sp)
    80007474:	04913023          	sd	s1,64(sp)
    80007478:	04a13423          	sd	a0,72(sp)
    8000747c:	04b13823          	sd	a1,80(sp)
    80007480:	04c13c23          	sd	a2,88(sp)
    80007484:	06d13023          	sd	a3,96(sp)
    80007488:	06e13423          	sd	a4,104(sp)
    8000748c:	06f13823          	sd	a5,112(sp)
    80007490:	07013c23          	sd	a6,120(sp)
    80007494:	09113023          	sd	a7,128(sp)
    80007498:	09213423          	sd	s2,136(sp)
    8000749c:	09313823          	sd	s3,144(sp)
    800074a0:	09413c23          	sd	s4,152(sp)
    800074a4:	0b513023          	sd	s5,160(sp)
    800074a8:	0b613423          	sd	s6,168(sp)
    800074ac:	0b713823          	sd	s7,176(sp)
    800074b0:	0b813c23          	sd	s8,184(sp)
    800074b4:	0d913023          	sd	s9,192(sp)
    800074b8:	0da13423          	sd	s10,200(sp)
    800074bc:	0db13823          	sd	s11,208(sp)
    800074c0:	0dc13c23          	sd	t3,216(sp)
    800074c4:	0fd13023          	sd	t4,224(sp)
    800074c8:	0fe13423          	sd	t5,232(sp)
    800074cc:	0ff13823          	sd	t6,240(sp)
    800074d0:	cd1ff0ef          	jal	ra,800071a0 <kerneltrap>
    800074d4:	00013083          	ld	ra,0(sp)
    800074d8:	00813103          	ld	sp,8(sp)
    800074dc:	01013183          	ld	gp,16(sp)
    800074e0:	02013283          	ld	t0,32(sp)
    800074e4:	02813303          	ld	t1,40(sp)
    800074e8:	03013383          	ld	t2,48(sp)
    800074ec:	03813403          	ld	s0,56(sp)
    800074f0:	04013483          	ld	s1,64(sp)
    800074f4:	04813503          	ld	a0,72(sp)
    800074f8:	05013583          	ld	a1,80(sp)
    800074fc:	05813603          	ld	a2,88(sp)
    80007500:	06013683          	ld	a3,96(sp)
    80007504:	06813703          	ld	a4,104(sp)
    80007508:	07013783          	ld	a5,112(sp)
    8000750c:	07813803          	ld	a6,120(sp)
    80007510:	08013883          	ld	a7,128(sp)
    80007514:	08813903          	ld	s2,136(sp)
    80007518:	09013983          	ld	s3,144(sp)
    8000751c:	09813a03          	ld	s4,152(sp)
    80007520:	0a013a83          	ld	s5,160(sp)
    80007524:	0a813b03          	ld	s6,168(sp)
    80007528:	0b013b83          	ld	s7,176(sp)
    8000752c:	0b813c03          	ld	s8,184(sp)
    80007530:	0c013c83          	ld	s9,192(sp)
    80007534:	0c813d03          	ld	s10,200(sp)
    80007538:	0d013d83          	ld	s11,208(sp)
    8000753c:	0d813e03          	ld	t3,216(sp)
    80007540:	0e013e83          	ld	t4,224(sp)
    80007544:	0e813f03          	ld	t5,232(sp)
    80007548:	0f013f83          	ld	t6,240(sp)
    8000754c:	10010113          	addi	sp,sp,256
    80007550:	10200073          	sret
    80007554:	00000013          	nop
    80007558:	00000013          	nop
    8000755c:	00000013          	nop

0000000080007560 <timervec>:
    80007560:	34051573          	csrrw	a0,mscratch,a0
    80007564:	00b53023          	sd	a1,0(a0)
    80007568:	00c53423          	sd	a2,8(a0)
    8000756c:	00d53823          	sd	a3,16(a0)
    80007570:	01853583          	ld	a1,24(a0)
    80007574:	02053603          	ld	a2,32(a0)
    80007578:	0005b683          	ld	a3,0(a1)
    8000757c:	00c686b3          	add	a3,a3,a2
    80007580:	00d5b023          	sd	a3,0(a1)
    80007584:	00200593          	li	a1,2
    80007588:	14459073          	csrw	sip,a1
    8000758c:	01053683          	ld	a3,16(a0)
    80007590:	00853603          	ld	a2,8(a0)
    80007594:	00053583          	ld	a1,0(a0)
    80007598:	34051573          	csrrw	a0,mscratch,a0
    8000759c:	30200073          	mret

00000000800075a0 <plicinit>:
    800075a0:	ff010113          	addi	sp,sp,-16
    800075a4:	00813423          	sd	s0,8(sp)
    800075a8:	01010413          	addi	s0,sp,16
    800075ac:	00813403          	ld	s0,8(sp)
    800075b0:	0c0007b7          	lui	a5,0xc000
    800075b4:	00100713          	li	a4,1
    800075b8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800075bc:	00e7a223          	sw	a4,4(a5)
    800075c0:	01010113          	addi	sp,sp,16
    800075c4:	00008067          	ret

00000000800075c8 <plicinithart>:
    800075c8:	ff010113          	addi	sp,sp,-16
    800075cc:	00813023          	sd	s0,0(sp)
    800075d0:	00113423          	sd	ra,8(sp)
    800075d4:	01010413          	addi	s0,sp,16
    800075d8:	00000097          	auipc	ra,0x0
    800075dc:	a48080e7          	jalr	-1464(ra) # 80007020 <cpuid>
    800075e0:	0085171b          	slliw	a4,a0,0x8
    800075e4:	0c0027b7          	lui	a5,0xc002
    800075e8:	00e787b3          	add	a5,a5,a4
    800075ec:	40200713          	li	a4,1026
    800075f0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800075f4:	00813083          	ld	ra,8(sp)
    800075f8:	00013403          	ld	s0,0(sp)
    800075fc:	00d5151b          	slliw	a0,a0,0xd
    80007600:	0c2017b7          	lui	a5,0xc201
    80007604:	00a78533          	add	a0,a5,a0
    80007608:	00052023          	sw	zero,0(a0)
    8000760c:	01010113          	addi	sp,sp,16
    80007610:	00008067          	ret

0000000080007614 <plic_claim>:
    80007614:	ff010113          	addi	sp,sp,-16
    80007618:	00813023          	sd	s0,0(sp)
    8000761c:	00113423          	sd	ra,8(sp)
    80007620:	01010413          	addi	s0,sp,16
    80007624:	00000097          	auipc	ra,0x0
    80007628:	9fc080e7          	jalr	-1540(ra) # 80007020 <cpuid>
    8000762c:	00813083          	ld	ra,8(sp)
    80007630:	00013403          	ld	s0,0(sp)
    80007634:	00d5151b          	slliw	a0,a0,0xd
    80007638:	0c2017b7          	lui	a5,0xc201
    8000763c:	00a78533          	add	a0,a5,a0
    80007640:	00452503          	lw	a0,4(a0)
    80007644:	01010113          	addi	sp,sp,16
    80007648:	00008067          	ret

000000008000764c <plic_complete>:
    8000764c:	fe010113          	addi	sp,sp,-32
    80007650:	00813823          	sd	s0,16(sp)
    80007654:	00913423          	sd	s1,8(sp)
    80007658:	00113c23          	sd	ra,24(sp)
    8000765c:	02010413          	addi	s0,sp,32
    80007660:	00050493          	mv	s1,a0
    80007664:	00000097          	auipc	ra,0x0
    80007668:	9bc080e7          	jalr	-1604(ra) # 80007020 <cpuid>
    8000766c:	01813083          	ld	ra,24(sp)
    80007670:	01013403          	ld	s0,16(sp)
    80007674:	00d5179b          	slliw	a5,a0,0xd
    80007678:	0c201737          	lui	a4,0xc201
    8000767c:	00f707b3          	add	a5,a4,a5
    80007680:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80007684:	00813483          	ld	s1,8(sp)
    80007688:	02010113          	addi	sp,sp,32
    8000768c:	00008067          	ret

0000000080007690 <consolewrite>:
    80007690:	fb010113          	addi	sp,sp,-80
    80007694:	04813023          	sd	s0,64(sp)
    80007698:	04113423          	sd	ra,72(sp)
    8000769c:	02913c23          	sd	s1,56(sp)
    800076a0:	03213823          	sd	s2,48(sp)
    800076a4:	03313423          	sd	s3,40(sp)
    800076a8:	03413023          	sd	s4,32(sp)
    800076ac:	01513c23          	sd	s5,24(sp)
    800076b0:	05010413          	addi	s0,sp,80
    800076b4:	06c05c63          	blez	a2,8000772c <consolewrite+0x9c>
    800076b8:	00060993          	mv	s3,a2
    800076bc:	00050a13          	mv	s4,a0
    800076c0:	00058493          	mv	s1,a1
    800076c4:	00000913          	li	s2,0
    800076c8:	fff00a93          	li	s5,-1
    800076cc:	01c0006f          	j	800076e8 <consolewrite+0x58>
    800076d0:	fbf44503          	lbu	a0,-65(s0)
    800076d4:	0019091b          	addiw	s2,s2,1
    800076d8:	00148493          	addi	s1,s1,1
    800076dc:	00001097          	auipc	ra,0x1
    800076e0:	a9c080e7          	jalr	-1380(ra) # 80008178 <uartputc>
    800076e4:	03298063          	beq	s3,s2,80007704 <consolewrite+0x74>
    800076e8:	00048613          	mv	a2,s1
    800076ec:	00100693          	li	a3,1
    800076f0:	000a0593          	mv	a1,s4
    800076f4:	fbf40513          	addi	a0,s0,-65
    800076f8:	00000097          	auipc	ra,0x0
    800076fc:	9e0080e7          	jalr	-1568(ra) # 800070d8 <either_copyin>
    80007700:	fd5518e3          	bne	a0,s5,800076d0 <consolewrite+0x40>
    80007704:	04813083          	ld	ra,72(sp)
    80007708:	04013403          	ld	s0,64(sp)
    8000770c:	03813483          	ld	s1,56(sp)
    80007710:	02813983          	ld	s3,40(sp)
    80007714:	02013a03          	ld	s4,32(sp)
    80007718:	01813a83          	ld	s5,24(sp)
    8000771c:	00090513          	mv	a0,s2
    80007720:	03013903          	ld	s2,48(sp)
    80007724:	05010113          	addi	sp,sp,80
    80007728:	00008067          	ret
    8000772c:	00000913          	li	s2,0
    80007730:	fd5ff06f          	j	80007704 <consolewrite+0x74>

0000000080007734 <consoleread>:
    80007734:	f9010113          	addi	sp,sp,-112
    80007738:	06813023          	sd	s0,96(sp)
    8000773c:	04913c23          	sd	s1,88(sp)
    80007740:	05213823          	sd	s2,80(sp)
    80007744:	05313423          	sd	s3,72(sp)
    80007748:	05413023          	sd	s4,64(sp)
    8000774c:	03513c23          	sd	s5,56(sp)
    80007750:	03613823          	sd	s6,48(sp)
    80007754:	03713423          	sd	s7,40(sp)
    80007758:	03813023          	sd	s8,32(sp)
    8000775c:	06113423          	sd	ra,104(sp)
    80007760:	01913c23          	sd	s9,24(sp)
    80007764:	07010413          	addi	s0,sp,112
    80007768:	00060b93          	mv	s7,a2
    8000776c:	00050913          	mv	s2,a0
    80007770:	00058c13          	mv	s8,a1
    80007774:	00060b1b          	sext.w	s6,a2
    80007778:	00005497          	auipc	s1,0x5
    8000777c:	50048493          	addi	s1,s1,1280 # 8000cc78 <cons>
    80007780:	00400993          	li	s3,4
    80007784:	fff00a13          	li	s4,-1
    80007788:	00a00a93          	li	s5,10
    8000778c:	05705e63          	blez	s7,800077e8 <consoleread+0xb4>
    80007790:	09c4a703          	lw	a4,156(s1)
    80007794:	0984a783          	lw	a5,152(s1)
    80007798:	0007071b          	sext.w	a4,a4
    8000779c:	08e78463          	beq	a5,a4,80007824 <consoleread+0xf0>
    800077a0:	07f7f713          	andi	a4,a5,127
    800077a4:	00e48733          	add	a4,s1,a4
    800077a8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800077ac:	0017869b          	addiw	a3,a5,1
    800077b0:	08d4ac23          	sw	a3,152(s1)
    800077b4:	00070c9b          	sext.w	s9,a4
    800077b8:	0b370663          	beq	a4,s3,80007864 <consoleread+0x130>
    800077bc:	00100693          	li	a3,1
    800077c0:	f9f40613          	addi	a2,s0,-97
    800077c4:	000c0593          	mv	a1,s8
    800077c8:	00090513          	mv	a0,s2
    800077cc:	f8e40fa3          	sb	a4,-97(s0)
    800077d0:	00000097          	auipc	ra,0x0
    800077d4:	8bc080e7          	jalr	-1860(ra) # 8000708c <either_copyout>
    800077d8:	01450863          	beq	a0,s4,800077e8 <consoleread+0xb4>
    800077dc:	001c0c13          	addi	s8,s8,1
    800077e0:	fffb8b9b          	addiw	s7,s7,-1
    800077e4:	fb5c94e3          	bne	s9,s5,8000778c <consoleread+0x58>
    800077e8:	000b851b          	sext.w	a0,s7
    800077ec:	06813083          	ld	ra,104(sp)
    800077f0:	06013403          	ld	s0,96(sp)
    800077f4:	05813483          	ld	s1,88(sp)
    800077f8:	05013903          	ld	s2,80(sp)
    800077fc:	04813983          	ld	s3,72(sp)
    80007800:	04013a03          	ld	s4,64(sp)
    80007804:	03813a83          	ld	s5,56(sp)
    80007808:	02813b83          	ld	s7,40(sp)
    8000780c:	02013c03          	ld	s8,32(sp)
    80007810:	01813c83          	ld	s9,24(sp)
    80007814:	40ab053b          	subw	a0,s6,a0
    80007818:	03013b03          	ld	s6,48(sp)
    8000781c:	07010113          	addi	sp,sp,112
    80007820:	00008067          	ret
    80007824:	00001097          	auipc	ra,0x1
    80007828:	1d8080e7          	jalr	472(ra) # 800089fc <push_on>
    8000782c:	0984a703          	lw	a4,152(s1)
    80007830:	09c4a783          	lw	a5,156(s1)
    80007834:	0007879b          	sext.w	a5,a5
    80007838:	fef70ce3          	beq	a4,a5,80007830 <consoleread+0xfc>
    8000783c:	00001097          	auipc	ra,0x1
    80007840:	234080e7          	jalr	564(ra) # 80008a70 <pop_on>
    80007844:	0984a783          	lw	a5,152(s1)
    80007848:	07f7f713          	andi	a4,a5,127
    8000784c:	00e48733          	add	a4,s1,a4
    80007850:	01874703          	lbu	a4,24(a4)
    80007854:	0017869b          	addiw	a3,a5,1
    80007858:	08d4ac23          	sw	a3,152(s1)
    8000785c:	00070c9b          	sext.w	s9,a4
    80007860:	f5371ee3          	bne	a4,s3,800077bc <consoleread+0x88>
    80007864:	000b851b          	sext.w	a0,s7
    80007868:	f96bf2e3          	bgeu	s7,s6,800077ec <consoleread+0xb8>
    8000786c:	08f4ac23          	sw	a5,152(s1)
    80007870:	f7dff06f          	j	800077ec <consoleread+0xb8>

0000000080007874 <consputc>:
    80007874:	10000793          	li	a5,256
    80007878:	00f50663          	beq	a0,a5,80007884 <consputc+0x10>
    8000787c:	00001317          	auipc	t1,0x1
    80007880:	9f430067          	jr	-1548(t1) # 80008270 <uartputc_sync>
    80007884:	ff010113          	addi	sp,sp,-16
    80007888:	00113423          	sd	ra,8(sp)
    8000788c:	00813023          	sd	s0,0(sp)
    80007890:	01010413          	addi	s0,sp,16
    80007894:	00800513          	li	a0,8
    80007898:	00001097          	auipc	ra,0x1
    8000789c:	9d8080e7          	jalr	-1576(ra) # 80008270 <uartputc_sync>
    800078a0:	02000513          	li	a0,32
    800078a4:	00001097          	auipc	ra,0x1
    800078a8:	9cc080e7          	jalr	-1588(ra) # 80008270 <uartputc_sync>
    800078ac:	00013403          	ld	s0,0(sp)
    800078b0:	00813083          	ld	ra,8(sp)
    800078b4:	00800513          	li	a0,8
    800078b8:	01010113          	addi	sp,sp,16
    800078bc:	00001317          	auipc	t1,0x1
    800078c0:	9b430067          	jr	-1612(t1) # 80008270 <uartputc_sync>

00000000800078c4 <consoleintr>:
    800078c4:	fe010113          	addi	sp,sp,-32
    800078c8:	00813823          	sd	s0,16(sp)
    800078cc:	00913423          	sd	s1,8(sp)
    800078d0:	01213023          	sd	s2,0(sp)
    800078d4:	00113c23          	sd	ra,24(sp)
    800078d8:	02010413          	addi	s0,sp,32
    800078dc:	00005917          	auipc	s2,0x5
    800078e0:	39c90913          	addi	s2,s2,924 # 8000cc78 <cons>
    800078e4:	00050493          	mv	s1,a0
    800078e8:	00090513          	mv	a0,s2
    800078ec:	00001097          	auipc	ra,0x1
    800078f0:	e40080e7          	jalr	-448(ra) # 8000872c <acquire>
    800078f4:	02048c63          	beqz	s1,8000792c <consoleintr+0x68>
    800078f8:	0a092783          	lw	a5,160(s2)
    800078fc:	09892703          	lw	a4,152(s2)
    80007900:	07f00693          	li	a3,127
    80007904:	40e7873b          	subw	a4,a5,a4
    80007908:	02e6e263          	bltu	a3,a4,8000792c <consoleintr+0x68>
    8000790c:	00d00713          	li	a4,13
    80007910:	04e48063          	beq	s1,a4,80007950 <consoleintr+0x8c>
    80007914:	07f7f713          	andi	a4,a5,127
    80007918:	00e90733          	add	a4,s2,a4
    8000791c:	0017879b          	addiw	a5,a5,1
    80007920:	0af92023          	sw	a5,160(s2)
    80007924:	00970c23          	sb	s1,24(a4)
    80007928:	08f92e23          	sw	a5,156(s2)
    8000792c:	01013403          	ld	s0,16(sp)
    80007930:	01813083          	ld	ra,24(sp)
    80007934:	00813483          	ld	s1,8(sp)
    80007938:	00013903          	ld	s2,0(sp)
    8000793c:	00005517          	auipc	a0,0x5
    80007940:	33c50513          	addi	a0,a0,828 # 8000cc78 <cons>
    80007944:	02010113          	addi	sp,sp,32
    80007948:	00001317          	auipc	t1,0x1
    8000794c:	eb030067          	jr	-336(t1) # 800087f8 <release>
    80007950:	00a00493          	li	s1,10
    80007954:	fc1ff06f          	j	80007914 <consoleintr+0x50>

0000000080007958 <consoleinit>:
    80007958:	fe010113          	addi	sp,sp,-32
    8000795c:	00113c23          	sd	ra,24(sp)
    80007960:	00813823          	sd	s0,16(sp)
    80007964:	00913423          	sd	s1,8(sp)
    80007968:	02010413          	addi	s0,sp,32
    8000796c:	00005497          	auipc	s1,0x5
    80007970:	30c48493          	addi	s1,s1,780 # 8000cc78 <cons>
    80007974:	00048513          	mv	a0,s1
    80007978:	00002597          	auipc	a1,0x2
    8000797c:	d4058593          	addi	a1,a1,-704 # 800096b8 <_ZZ13printInteger1mE6digits+0x580>
    80007980:	00001097          	auipc	ra,0x1
    80007984:	d88080e7          	jalr	-632(ra) # 80008708 <initlock>
    80007988:	00000097          	auipc	ra,0x0
    8000798c:	7ac080e7          	jalr	1964(ra) # 80008134 <uartinit>
    80007990:	01813083          	ld	ra,24(sp)
    80007994:	01013403          	ld	s0,16(sp)
    80007998:	00000797          	auipc	a5,0x0
    8000799c:	d9c78793          	addi	a5,a5,-612 # 80007734 <consoleread>
    800079a0:	0af4bc23          	sd	a5,184(s1)
    800079a4:	00000797          	auipc	a5,0x0
    800079a8:	cec78793          	addi	a5,a5,-788 # 80007690 <consolewrite>
    800079ac:	0cf4b023          	sd	a5,192(s1)
    800079b0:	00813483          	ld	s1,8(sp)
    800079b4:	02010113          	addi	sp,sp,32
    800079b8:	00008067          	ret

00000000800079bc <console_read>:
    800079bc:	ff010113          	addi	sp,sp,-16
    800079c0:	00813423          	sd	s0,8(sp)
    800079c4:	01010413          	addi	s0,sp,16
    800079c8:	00813403          	ld	s0,8(sp)
    800079cc:	00005317          	auipc	t1,0x5
    800079d0:	36433303          	ld	t1,868(t1) # 8000cd30 <devsw+0x10>
    800079d4:	01010113          	addi	sp,sp,16
    800079d8:	00030067          	jr	t1

00000000800079dc <console_write>:
    800079dc:	ff010113          	addi	sp,sp,-16
    800079e0:	00813423          	sd	s0,8(sp)
    800079e4:	01010413          	addi	s0,sp,16
    800079e8:	00813403          	ld	s0,8(sp)
    800079ec:	00005317          	auipc	t1,0x5
    800079f0:	34c33303          	ld	t1,844(t1) # 8000cd38 <devsw+0x18>
    800079f4:	01010113          	addi	sp,sp,16
    800079f8:	00030067          	jr	t1

00000000800079fc <panic>:
    800079fc:	fe010113          	addi	sp,sp,-32
    80007a00:	00113c23          	sd	ra,24(sp)
    80007a04:	00813823          	sd	s0,16(sp)
    80007a08:	00913423          	sd	s1,8(sp)
    80007a0c:	02010413          	addi	s0,sp,32
    80007a10:	00050493          	mv	s1,a0
    80007a14:	00002517          	auipc	a0,0x2
    80007a18:	cac50513          	addi	a0,a0,-852 # 800096c0 <_ZZ13printInteger1mE6digits+0x588>
    80007a1c:	00005797          	auipc	a5,0x5
    80007a20:	3a07ae23          	sw	zero,956(a5) # 8000cdd8 <pr+0x18>
    80007a24:	00000097          	auipc	ra,0x0
    80007a28:	034080e7          	jalr	52(ra) # 80007a58 <__printf>
    80007a2c:	00048513          	mv	a0,s1
    80007a30:	00000097          	auipc	ra,0x0
    80007a34:	028080e7          	jalr	40(ra) # 80007a58 <__printf>
    80007a38:	00002517          	auipc	a0,0x2
    80007a3c:	a1050513          	addi	a0,a0,-1520 # 80009448 <_ZZ13printInteger1mE6digits+0x310>
    80007a40:	00000097          	auipc	ra,0x0
    80007a44:	018080e7          	jalr	24(ra) # 80007a58 <__printf>
    80007a48:	00100793          	li	a5,1
    80007a4c:	00004717          	auipc	a4,0x4
    80007a50:	00f72623          	sw	a5,12(a4) # 8000ba58 <panicked>
    80007a54:	0000006f          	j	80007a54 <panic+0x58>

0000000080007a58 <__printf>:
    80007a58:	f3010113          	addi	sp,sp,-208
    80007a5c:	08813023          	sd	s0,128(sp)
    80007a60:	07313423          	sd	s3,104(sp)
    80007a64:	09010413          	addi	s0,sp,144
    80007a68:	05813023          	sd	s8,64(sp)
    80007a6c:	08113423          	sd	ra,136(sp)
    80007a70:	06913c23          	sd	s1,120(sp)
    80007a74:	07213823          	sd	s2,112(sp)
    80007a78:	07413023          	sd	s4,96(sp)
    80007a7c:	05513c23          	sd	s5,88(sp)
    80007a80:	05613823          	sd	s6,80(sp)
    80007a84:	05713423          	sd	s7,72(sp)
    80007a88:	03913c23          	sd	s9,56(sp)
    80007a8c:	03a13823          	sd	s10,48(sp)
    80007a90:	03b13423          	sd	s11,40(sp)
    80007a94:	00005317          	auipc	t1,0x5
    80007a98:	32c30313          	addi	t1,t1,812 # 8000cdc0 <pr>
    80007a9c:	01832c03          	lw	s8,24(t1)
    80007aa0:	00b43423          	sd	a1,8(s0)
    80007aa4:	00c43823          	sd	a2,16(s0)
    80007aa8:	00d43c23          	sd	a3,24(s0)
    80007aac:	02e43023          	sd	a4,32(s0)
    80007ab0:	02f43423          	sd	a5,40(s0)
    80007ab4:	03043823          	sd	a6,48(s0)
    80007ab8:	03143c23          	sd	a7,56(s0)
    80007abc:	00050993          	mv	s3,a0
    80007ac0:	4a0c1663          	bnez	s8,80007f6c <__printf+0x514>
    80007ac4:	60098c63          	beqz	s3,800080dc <__printf+0x684>
    80007ac8:	0009c503          	lbu	a0,0(s3)
    80007acc:	00840793          	addi	a5,s0,8
    80007ad0:	f6f43c23          	sd	a5,-136(s0)
    80007ad4:	00000493          	li	s1,0
    80007ad8:	22050063          	beqz	a0,80007cf8 <__printf+0x2a0>
    80007adc:	00002a37          	lui	s4,0x2
    80007ae0:	00018ab7          	lui	s5,0x18
    80007ae4:	000f4b37          	lui	s6,0xf4
    80007ae8:	00989bb7          	lui	s7,0x989
    80007aec:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80007af0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80007af4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80007af8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80007afc:	00148c9b          	addiw	s9,s1,1
    80007b00:	02500793          	li	a5,37
    80007b04:	01998933          	add	s2,s3,s9
    80007b08:	38f51263          	bne	a0,a5,80007e8c <__printf+0x434>
    80007b0c:	00094783          	lbu	a5,0(s2)
    80007b10:	00078c9b          	sext.w	s9,a5
    80007b14:	1e078263          	beqz	a5,80007cf8 <__printf+0x2a0>
    80007b18:	0024849b          	addiw	s1,s1,2
    80007b1c:	07000713          	li	a4,112
    80007b20:	00998933          	add	s2,s3,s1
    80007b24:	38e78a63          	beq	a5,a4,80007eb8 <__printf+0x460>
    80007b28:	20f76863          	bltu	a4,a5,80007d38 <__printf+0x2e0>
    80007b2c:	42a78863          	beq	a5,a0,80007f5c <__printf+0x504>
    80007b30:	06400713          	li	a4,100
    80007b34:	40e79663          	bne	a5,a4,80007f40 <__printf+0x4e8>
    80007b38:	f7843783          	ld	a5,-136(s0)
    80007b3c:	0007a603          	lw	a2,0(a5)
    80007b40:	00878793          	addi	a5,a5,8
    80007b44:	f6f43c23          	sd	a5,-136(s0)
    80007b48:	42064a63          	bltz	a2,80007f7c <__printf+0x524>
    80007b4c:	00a00713          	li	a4,10
    80007b50:	02e677bb          	remuw	a5,a2,a4
    80007b54:	00002d97          	auipc	s11,0x2
    80007b58:	b94d8d93          	addi	s11,s11,-1132 # 800096e8 <digits>
    80007b5c:	00900593          	li	a1,9
    80007b60:	0006051b          	sext.w	a0,a2
    80007b64:	00000c93          	li	s9,0
    80007b68:	02079793          	slli	a5,a5,0x20
    80007b6c:	0207d793          	srli	a5,a5,0x20
    80007b70:	00fd87b3          	add	a5,s11,a5
    80007b74:	0007c783          	lbu	a5,0(a5)
    80007b78:	02e656bb          	divuw	a3,a2,a4
    80007b7c:	f8f40023          	sb	a5,-128(s0)
    80007b80:	14c5d863          	bge	a1,a2,80007cd0 <__printf+0x278>
    80007b84:	06300593          	li	a1,99
    80007b88:	00100c93          	li	s9,1
    80007b8c:	02e6f7bb          	remuw	a5,a3,a4
    80007b90:	02079793          	slli	a5,a5,0x20
    80007b94:	0207d793          	srli	a5,a5,0x20
    80007b98:	00fd87b3          	add	a5,s11,a5
    80007b9c:	0007c783          	lbu	a5,0(a5)
    80007ba0:	02e6d73b          	divuw	a4,a3,a4
    80007ba4:	f8f400a3          	sb	a5,-127(s0)
    80007ba8:	12a5f463          	bgeu	a1,a0,80007cd0 <__printf+0x278>
    80007bac:	00a00693          	li	a3,10
    80007bb0:	00900593          	li	a1,9
    80007bb4:	02d777bb          	remuw	a5,a4,a3
    80007bb8:	02079793          	slli	a5,a5,0x20
    80007bbc:	0207d793          	srli	a5,a5,0x20
    80007bc0:	00fd87b3          	add	a5,s11,a5
    80007bc4:	0007c503          	lbu	a0,0(a5)
    80007bc8:	02d757bb          	divuw	a5,a4,a3
    80007bcc:	f8a40123          	sb	a0,-126(s0)
    80007bd0:	48e5f263          	bgeu	a1,a4,80008054 <__printf+0x5fc>
    80007bd4:	06300513          	li	a0,99
    80007bd8:	02d7f5bb          	remuw	a1,a5,a3
    80007bdc:	02059593          	slli	a1,a1,0x20
    80007be0:	0205d593          	srli	a1,a1,0x20
    80007be4:	00bd85b3          	add	a1,s11,a1
    80007be8:	0005c583          	lbu	a1,0(a1)
    80007bec:	02d7d7bb          	divuw	a5,a5,a3
    80007bf0:	f8b401a3          	sb	a1,-125(s0)
    80007bf4:	48e57263          	bgeu	a0,a4,80008078 <__printf+0x620>
    80007bf8:	3e700513          	li	a0,999
    80007bfc:	02d7f5bb          	remuw	a1,a5,a3
    80007c00:	02059593          	slli	a1,a1,0x20
    80007c04:	0205d593          	srli	a1,a1,0x20
    80007c08:	00bd85b3          	add	a1,s11,a1
    80007c0c:	0005c583          	lbu	a1,0(a1)
    80007c10:	02d7d7bb          	divuw	a5,a5,a3
    80007c14:	f8b40223          	sb	a1,-124(s0)
    80007c18:	46e57663          	bgeu	a0,a4,80008084 <__printf+0x62c>
    80007c1c:	02d7f5bb          	remuw	a1,a5,a3
    80007c20:	02059593          	slli	a1,a1,0x20
    80007c24:	0205d593          	srli	a1,a1,0x20
    80007c28:	00bd85b3          	add	a1,s11,a1
    80007c2c:	0005c583          	lbu	a1,0(a1)
    80007c30:	02d7d7bb          	divuw	a5,a5,a3
    80007c34:	f8b402a3          	sb	a1,-123(s0)
    80007c38:	46ea7863          	bgeu	s4,a4,800080a8 <__printf+0x650>
    80007c3c:	02d7f5bb          	remuw	a1,a5,a3
    80007c40:	02059593          	slli	a1,a1,0x20
    80007c44:	0205d593          	srli	a1,a1,0x20
    80007c48:	00bd85b3          	add	a1,s11,a1
    80007c4c:	0005c583          	lbu	a1,0(a1)
    80007c50:	02d7d7bb          	divuw	a5,a5,a3
    80007c54:	f8b40323          	sb	a1,-122(s0)
    80007c58:	3eeaf863          	bgeu	s5,a4,80008048 <__printf+0x5f0>
    80007c5c:	02d7f5bb          	remuw	a1,a5,a3
    80007c60:	02059593          	slli	a1,a1,0x20
    80007c64:	0205d593          	srli	a1,a1,0x20
    80007c68:	00bd85b3          	add	a1,s11,a1
    80007c6c:	0005c583          	lbu	a1,0(a1)
    80007c70:	02d7d7bb          	divuw	a5,a5,a3
    80007c74:	f8b403a3          	sb	a1,-121(s0)
    80007c78:	42eb7e63          	bgeu	s6,a4,800080b4 <__printf+0x65c>
    80007c7c:	02d7f5bb          	remuw	a1,a5,a3
    80007c80:	02059593          	slli	a1,a1,0x20
    80007c84:	0205d593          	srli	a1,a1,0x20
    80007c88:	00bd85b3          	add	a1,s11,a1
    80007c8c:	0005c583          	lbu	a1,0(a1)
    80007c90:	02d7d7bb          	divuw	a5,a5,a3
    80007c94:	f8b40423          	sb	a1,-120(s0)
    80007c98:	42ebfc63          	bgeu	s7,a4,800080d0 <__printf+0x678>
    80007c9c:	02079793          	slli	a5,a5,0x20
    80007ca0:	0207d793          	srli	a5,a5,0x20
    80007ca4:	00fd8db3          	add	s11,s11,a5
    80007ca8:	000dc703          	lbu	a4,0(s11)
    80007cac:	00a00793          	li	a5,10
    80007cb0:	00900c93          	li	s9,9
    80007cb4:	f8e404a3          	sb	a4,-119(s0)
    80007cb8:	00065c63          	bgez	a2,80007cd0 <__printf+0x278>
    80007cbc:	f9040713          	addi	a4,s0,-112
    80007cc0:	00f70733          	add	a4,a4,a5
    80007cc4:	02d00693          	li	a3,45
    80007cc8:	fed70823          	sb	a3,-16(a4)
    80007ccc:	00078c93          	mv	s9,a5
    80007cd0:	f8040793          	addi	a5,s0,-128
    80007cd4:	01978cb3          	add	s9,a5,s9
    80007cd8:	f7f40d13          	addi	s10,s0,-129
    80007cdc:	000cc503          	lbu	a0,0(s9)
    80007ce0:	fffc8c93          	addi	s9,s9,-1
    80007ce4:	00000097          	auipc	ra,0x0
    80007ce8:	b90080e7          	jalr	-1136(ra) # 80007874 <consputc>
    80007cec:	ffac98e3          	bne	s9,s10,80007cdc <__printf+0x284>
    80007cf0:	00094503          	lbu	a0,0(s2)
    80007cf4:	e00514e3          	bnez	a0,80007afc <__printf+0xa4>
    80007cf8:	1a0c1663          	bnez	s8,80007ea4 <__printf+0x44c>
    80007cfc:	08813083          	ld	ra,136(sp)
    80007d00:	08013403          	ld	s0,128(sp)
    80007d04:	07813483          	ld	s1,120(sp)
    80007d08:	07013903          	ld	s2,112(sp)
    80007d0c:	06813983          	ld	s3,104(sp)
    80007d10:	06013a03          	ld	s4,96(sp)
    80007d14:	05813a83          	ld	s5,88(sp)
    80007d18:	05013b03          	ld	s6,80(sp)
    80007d1c:	04813b83          	ld	s7,72(sp)
    80007d20:	04013c03          	ld	s8,64(sp)
    80007d24:	03813c83          	ld	s9,56(sp)
    80007d28:	03013d03          	ld	s10,48(sp)
    80007d2c:	02813d83          	ld	s11,40(sp)
    80007d30:	0d010113          	addi	sp,sp,208
    80007d34:	00008067          	ret
    80007d38:	07300713          	li	a4,115
    80007d3c:	1ce78a63          	beq	a5,a4,80007f10 <__printf+0x4b8>
    80007d40:	07800713          	li	a4,120
    80007d44:	1ee79e63          	bne	a5,a4,80007f40 <__printf+0x4e8>
    80007d48:	f7843783          	ld	a5,-136(s0)
    80007d4c:	0007a703          	lw	a4,0(a5)
    80007d50:	00878793          	addi	a5,a5,8
    80007d54:	f6f43c23          	sd	a5,-136(s0)
    80007d58:	28074263          	bltz	a4,80007fdc <__printf+0x584>
    80007d5c:	00002d97          	auipc	s11,0x2
    80007d60:	98cd8d93          	addi	s11,s11,-1652 # 800096e8 <digits>
    80007d64:	00f77793          	andi	a5,a4,15
    80007d68:	00fd87b3          	add	a5,s11,a5
    80007d6c:	0007c683          	lbu	a3,0(a5)
    80007d70:	00f00613          	li	a2,15
    80007d74:	0007079b          	sext.w	a5,a4
    80007d78:	f8d40023          	sb	a3,-128(s0)
    80007d7c:	0047559b          	srliw	a1,a4,0x4
    80007d80:	0047569b          	srliw	a3,a4,0x4
    80007d84:	00000c93          	li	s9,0
    80007d88:	0ee65063          	bge	a2,a4,80007e68 <__printf+0x410>
    80007d8c:	00f6f693          	andi	a3,a3,15
    80007d90:	00dd86b3          	add	a3,s11,a3
    80007d94:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007d98:	0087d79b          	srliw	a5,a5,0x8
    80007d9c:	00100c93          	li	s9,1
    80007da0:	f8d400a3          	sb	a3,-127(s0)
    80007da4:	0cb67263          	bgeu	a2,a1,80007e68 <__printf+0x410>
    80007da8:	00f7f693          	andi	a3,a5,15
    80007dac:	00dd86b3          	add	a3,s11,a3
    80007db0:	0006c583          	lbu	a1,0(a3)
    80007db4:	00f00613          	li	a2,15
    80007db8:	0047d69b          	srliw	a3,a5,0x4
    80007dbc:	f8b40123          	sb	a1,-126(s0)
    80007dc0:	0047d593          	srli	a1,a5,0x4
    80007dc4:	28f67e63          	bgeu	a2,a5,80008060 <__printf+0x608>
    80007dc8:	00f6f693          	andi	a3,a3,15
    80007dcc:	00dd86b3          	add	a3,s11,a3
    80007dd0:	0006c503          	lbu	a0,0(a3)
    80007dd4:	0087d813          	srli	a6,a5,0x8
    80007dd8:	0087d69b          	srliw	a3,a5,0x8
    80007ddc:	f8a401a3          	sb	a0,-125(s0)
    80007de0:	28b67663          	bgeu	a2,a1,8000806c <__printf+0x614>
    80007de4:	00f6f693          	andi	a3,a3,15
    80007de8:	00dd86b3          	add	a3,s11,a3
    80007dec:	0006c583          	lbu	a1,0(a3)
    80007df0:	00c7d513          	srli	a0,a5,0xc
    80007df4:	00c7d69b          	srliw	a3,a5,0xc
    80007df8:	f8b40223          	sb	a1,-124(s0)
    80007dfc:	29067a63          	bgeu	a2,a6,80008090 <__printf+0x638>
    80007e00:	00f6f693          	andi	a3,a3,15
    80007e04:	00dd86b3          	add	a3,s11,a3
    80007e08:	0006c583          	lbu	a1,0(a3)
    80007e0c:	0107d813          	srli	a6,a5,0x10
    80007e10:	0107d69b          	srliw	a3,a5,0x10
    80007e14:	f8b402a3          	sb	a1,-123(s0)
    80007e18:	28a67263          	bgeu	a2,a0,8000809c <__printf+0x644>
    80007e1c:	00f6f693          	andi	a3,a3,15
    80007e20:	00dd86b3          	add	a3,s11,a3
    80007e24:	0006c683          	lbu	a3,0(a3)
    80007e28:	0147d79b          	srliw	a5,a5,0x14
    80007e2c:	f8d40323          	sb	a3,-122(s0)
    80007e30:	21067663          	bgeu	a2,a6,8000803c <__printf+0x5e4>
    80007e34:	02079793          	slli	a5,a5,0x20
    80007e38:	0207d793          	srli	a5,a5,0x20
    80007e3c:	00fd8db3          	add	s11,s11,a5
    80007e40:	000dc683          	lbu	a3,0(s11)
    80007e44:	00800793          	li	a5,8
    80007e48:	00700c93          	li	s9,7
    80007e4c:	f8d403a3          	sb	a3,-121(s0)
    80007e50:	00075c63          	bgez	a4,80007e68 <__printf+0x410>
    80007e54:	f9040713          	addi	a4,s0,-112
    80007e58:	00f70733          	add	a4,a4,a5
    80007e5c:	02d00693          	li	a3,45
    80007e60:	fed70823          	sb	a3,-16(a4)
    80007e64:	00078c93          	mv	s9,a5
    80007e68:	f8040793          	addi	a5,s0,-128
    80007e6c:	01978cb3          	add	s9,a5,s9
    80007e70:	f7f40d13          	addi	s10,s0,-129
    80007e74:	000cc503          	lbu	a0,0(s9)
    80007e78:	fffc8c93          	addi	s9,s9,-1
    80007e7c:	00000097          	auipc	ra,0x0
    80007e80:	9f8080e7          	jalr	-1544(ra) # 80007874 <consputc>
    80007e84:	ff9d18e3          	bne	s10,s9,80007e74 <__printf+0x41c>
    80007e88:	0100006f          	j	80007e98 <__printf+0x440>
    80007e8c:	00000097          	auipc	ra,0x0
    80007e90:	9e8080e7          	jalr	-1560(ra) # 80007874 <consputc>
    80007e94:	000c8493          	mv	s1,s9
    80007e98:	00094503          	lbu	a0,0(s2)
    80007e9c:	c60510e3          	bnez	a0,80007afc <__printf+0xa4>
    80007ea0:	e40c0ee3          	beqz	s8,80007cfc <__printf+0x2a4>
    80007ea4:	00005517          	auipc	a0,0x5
    80007ea8:	f1c50513          	addi	a0,a0,-228 # 8000cdc0 <pr>
    80007eac:	00001097          	auipc	ra,0x1
    80007eb0:	94c080e7          	jalr	-1716(ra) # 800087f8 <release>
    80007eb4:	e49ff06f          	j	80007cfc <__printf+0x2a4>
    80007eb8:	f7843783          	ld	a5,-136(s0)
    80007ebc:	03000513          	li	a0,48
    80007ec0:	01000d13          	li	s10,16
    80007ec4:	00878713          	addi	a4,a5,8
    80007ec8:	0007bc83          	ld	s9,0(a5)
    80007ecc:	f6e43c23          	sd	a4,-136(s0)
    80007ed0:	00000097          	auipc	ra,0x0
    80007ed4:	9a4080e7          	jalr	-1628(ra) # 80007874 <consputc>
    80007ed8:	07800513          	li	a0,120
    80007edc:	00000097          	auipc	ra,0x0
    80007ee0:	998080e7          	jalr	-1640(ra) # 80007874 <consputc>
    80007ee4:	00002d97          	auipc	s11,0x2
    80007ee8:	804d8d93          	addi	s11,s11,-2044 # 800096e8 <digits>
    80007eec:	03ccd793          	srli	a5,s9,0x3c
    80007ef0:	00fd87b3          	add	a5,s11,a5
    80007ef4:	0007c503          	lbu	a0,0(a5)
    80007ef8:	fffd0d1b          	addiw	s10,s10,-1
    80007efc:	004c9c93          	slli	s9,s9,0x4
    80007f00:	00000097          	auipc	ra,0x0
    80007f04:	974080e7          	jalr	-1676(ra) # 80007874 <consputc>
    80007f08:	fe0d12e3          	bnez	s10,80007eec <__printf+0x494>
    80007f0c:	f8dff06f          	j	80007e98 <__printf+0x440>
    80007f10:	f7843783          	ld	a5,-136(s0)
    80007f14:	0007bc83          	ld	s9,0(a5)
    80007f18:	00878793          	addi	a5,a5,8
    80007f1c:	f6f43c23          	sd	a5,-136(s0)
    80007f20:	000c9a63          	bnez	s9,80007f34 <__printf+0x4dc>
    80007f24:	1080006f          	j	8000802c <__printf+0x5d4>
    80007f28:	001c8c93          	addi	s9,s9,1
    80007f2c:	00000097          	auipc	ra,0x0
    80007f30:	948080e7          	jalr	-1720(ra) # 80007874 <consputc>
    80007f34:	000cc503          	lbu	a0,0(s9)
    80007f38:	fe0518e3          	bnez	a0,80007f28 <__printf+0x4d0>
    80007f3c:	f5dff06f          	j	80007e98 <__printf+0x440>
    80007f40:	02500513          	li	a0,37
    80007f44:	00000097          	auipc	ra,0x0
    80007f48:	930080e7          	jalr	-1744(ra) # 80007874 <consputc>
    80007f4c:	000c8513          	mv	a0,s9
    80007f50:	00000097          	auipc	ra,0x0
    80007f54:	924080e7          	jalr	-1756(ra) # 80007874 <consputc>
    80007f58:	f41ff06f          	j	80007e98 <__printf+0x440>
    80007f5c:	02500513          	li	a0,37
    80007f60:	00000097          	auipc	ra,0x0
    80007f64:	914080e7          	jalr	-1772(ra) # 80007874 <consputc>
    80007f68:	f31ff06f          	j	80007e98 <__printf+0x440>
    80007f6c:	00030513          	mv	a0,t1
    80007f70:	00000097          	auipc	ra,0x0
    80007f74:	7bc080e7          	jalr	1980(ra) # 8000872c <acquire>
    80007f78:	b4dff06f          	j	80007ac4 <__printf+0x6c>
    80007f7c:	40c0053b          	negw	a0,a2
    80007f80:	00a00713          	li	a4,10
    80007f84:	02e576bb          	remuw	a3,a0,a4
    80007f88:	00001d97          	auipc	s11,0x1
    80007f8c:	760d8d93          	addi	s11,s11,1888 # 800096e8 <digits>
    80007f90:	ff700593          	li	a1,-9
    80007f94:	02069693          	slli	a3,a3,0x20
    80007f98:	0206d693          	srli	a3,a3,0x20
    80007f9c:	00dd86b3          	add	a3,s11,a3
    80007fa0:	0006c683          	lbu	a3,0(a3)
    80007fa4:	02e557bb          	divuw	a5,a0,a4
    80007fa8:	f8d40023          	sb	a3,-128(s0)
    80007fac:	10b65e63          	bge	a2,a1,800080c8 <__printf+0x670>
    80007fb0:	06300593          	li	a1,99
    80007fb4:	02e7f6bb          	remuw	a3,a5,a4
    80007fb8:	02069693          	slli	a3,a3,0x20
    80007fbc:	0206d693          	srli	a3,a3,0x20
    80007fc0:	00dd86b3          	add	a3,s11,a3
    80007fc4:	0006c683          	lbu	a3,0(a3)
    80007fc8:	02e7d73b          	divuw	a4,a5,a4
    80007fcc:	00200793          	li	a5,2
    80007fd0:	f8d400a3          	sb	a3,-127(s0)
    80007fd4:	bca5ece3          	bltu	a1,a0,80007bac <__printf+0x154>
    80007fd8:	ce5ff06f          	j	80007cbc <__printf+0x264>
    80007fdc:	40e007bb          	negw	a5,a4
    80007fe0:	00001d97          	auipc	s11,0x1
    80007fe4:	708d8d93          	addi	s11,s11,1800 # 800096e8 <digits>
    80007fe8:	00f7f693          	andi	a3,a5,15
    80007fec:	00dd86b3          	add	a3,s11,a3
    80007ff0:	0006c583          	lbu	a1,0(a3)
    80007ff4:	ff100613          	li	a2,-15
    80007ff8:	0047d69b          	srliw	a3,a5,0x4
    80007ffc:	f8b40023          	sb	a1,-128(s0)
    80008000:	0047d59b          	srliw	a1,a5,0x4
    80008004:	0ac75e63          	bge	a4,a2,800080c0 <__printf+0x668>
    80008008:	00f6f693          	andi	a3,a3,15
    8000800c:	00dd86b3          	add	a3,s11,a3
    80008010:	0006c603          	lbu	a2,0(a3)
    80008014:	00f00693          	li	a3,15
    80008018:	0087d79b          	srliw	a5,a5,0x8
    8000801c:	f8c400a3          	sb	a2,-127(s0)
    80008020:	d8b6e4e3          	bltu	a3,a1,80007da8 <__printf+0x350>
    80008024:	00200793          	li	a5,2
    80008028:	e2dff06f          	j	80007e54 <__printf+0x3fc>
    8000802c:	00001c97          	auipc	s9,0x1
    80008030:	69cc8c93          	addi	s9,s9,1692 # 800096c8 <_ZZ13printInteger1mE6digits+0x590>
    80008034:	02800513          	li	a0,40
    80008038:	ef1ff06f          	j	80007f28 <__printf+0x4d0>
    8000803c:	00700793          	li	a5,7
    80008040:	00600c93          	li	s9,6
    80008044:	e0dff06f          	j	80007e50 <__printf+0x3f8>
    80008048:	00700793          	li	a5,7
    8000804c:	00600c93          	li	s9,6
    80008050:	c69ff06f          	j	80007cb8 <__printf+0x260>
    80008054:	00300793          	li	a5,3
    80008058:	00200c93          	li	s9,2
    8000805c:	c5dff06f          	j	80007cb8 <__printf+0x260>
    80008060:	00300793          	li	a5,3
    80008064:	00200c93          	li	s9,2
    80008068:	de9ff06f          	j	80007e50 <__printf+0x3f8>
    8000806c:	00400793          	li	a5,4
    80008070:	00300c93          	li	s9,3
    80008074:	dddff06f          	j	80007e50 <__printf+0x3f8>
    80008078:	00400793          	li	a5,4
    8000807c:	00300c93          	li	s9,3
    80008080:	c39ff06f          	j	80007cb8 <__printf+0x260>
    80008084:	00500793          	li	a5,5
    80008088:	00400c93          	li	s9,4
    8000808c:	c2dff06f          	j	80007cb8 <__printf+0x260>
    80008090:	00500793          	li	a5,5
    80008094:	00400c93          	li	s9,4
    80008098:	db9ff06f          	j	80007e50 <__printf+0x3f8>
    8000809c:	00600793          	li	a5,6
    800080a0:	00500c93          	li	s9,5
    800080a4:	dadff06f          	j	80007e50 <__printf+0x3f8>
    800080a8:	00600793          	li	a5,6
    800080ac:	00500c93          	li	s9,5
    800080b0:	c09ff06f          	j	80007cb8 <__printf+0x260>
    800080b4:	00800793          	li	a5,8
    800080b8:	00700c93          	li	s9,7
    800080bc:	bfdff06f          	j	80007cb8 <__printf+0x260>
    800080c0:	00100793          	li	a5,1
    800080c4:	d91ff06f          	j	80007e54 <__printf+0x3fc>
    800080c8:	00100793          	li	a5,1
    800080cc:	bf1ff06f          	j	80007cbc <__printf+0x264>
    800080d0:	00900793          	li	a5,9
    800080d4:	00800c93          	li	s9,8
    800080d8:	be1ff06f          	j	80007cb8 <__printf+0x260>
    800080dc:	00001517          	auipc	a0,0x1
    800080e0:	5f450513          	addi	a0,a0,1524 # 800096d0 <_ZZ13printInteger1mE6digits+0x598>
    800080e4:	00000097          	auipc	ra,0x0
    800080e8:	918080e7          	jalr	-1768(ra) # 800079fc <panic>

00000000800080ec <printfinit>:
    800080ec:	fe010113          	addi	sp,sp,-32
    800080f0:	00813823          	sd	s0,16(sp)
    800080f4:	00913423          	sd	s1,8(sp)
    800080f8:	00113c23          	sd	ra,24(sp)
    800080fc:	02010413          	addi	s0,sp,32
    80008100:	00005497          	auipc	s1,0x5
    80008104:	cc048493          	addi	s1,s1,-832 # 8000cdc0 <pr>
    80008108:	00048513          	mv	a0,s1
    8000810c:	00001597          	auipc	a1,0x1
    80008110:	5d458593          	addi	a1,a1,1492 # 800096e0 <_ZZ13printInteger1mE6digits+0x5a8>
    80008114:	00000097          	auipc	ra,0x0
    80008118:	5f4080e7          	jalr	1524(ra) # 80008708 <initlock>
    8000811c:	01813083          	ld	ra,24(sp)
    80008120:	01013403          	ld	s0,16(sp)
    80008124:	0004ac23          	sw	zero,24(s1)
    80008128:	00813483          	ld	s1,8(sp)
    8000812c:	02010113          	addi	sp,sp,32
    80008130:	00008067          	ret

0000000080008134 <uartinit>:
    80008134:	ff010113          	addi	sp,sp,-16
    80008138:	00813423          	sd	s0,8(sp)
    8000813c:	01010413          	addi	s0,sp,16
    80008140:	100007b7          	lui	a5,0x10000
    80008144:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80008148:	f8000713          	li	a4,-128
    8000814c:	00e781a3          	sb	a4,3(a5)
    80008150:	00300713          	li	a4,3
    80008154:	00e78023          	sb	a4,0(a5)
    80008158:	000780a3          	sb	zero,1(a5)
    8000815c:	00e781a3          	sb	a4,3(a5)
    80008160:	00700693          	li	a3,7
    80008164:	00d78123          	sb	a3,2(a5)
    80008168:	00e780a3          	sb	a4,1(a5)
    8000816c:	00813403          	ld	s0,8(sp)
    80008170:	01010113          	addi	sp,sp,16
    80008174:	00008067          	ret

0000000080008178 <uartputc>:
    80008178:	00004797          	auipc	a5,0x4
    8000817c:	8e07a783          	lw	a5,-1824(a5) # 8000ba58 <panicked>
    80008180:	00078463          	beqz	a5,80008188 <uartputc+0x10>
    80008184:	0000006f          	j	80008184 <uartputc+0xc>
    80008188:	fd010113          	addi	sp,sp,-48
    8000818c:	02813023          	sd	s0,32(sp)
    80008190:	00913c23          	sd	s1,24(sp)
    80008194:	01213823          	sd	s2,16(sp)
    80008198:	01313423          	sd	s3,8(sp)
    8000819c:	02113423          	sd	ra,40(sp)
    800081a0:	03010413          	addi	s0,sp,48
    800081a4:	00004917          	auipc	s2,0x4
    800081a8:	8bc90913          	addi	s2,s2,-1860 # 8000ba60 <uart_tx_r>
    800081ac:	00093783          	ld	a5,0(s2)
    800081b0:	00004497          	auipc	s1,0x4
    800081b4:	8b848493          	addi	s1,s1,-1864 # 8000ba68 <uart_tx_w>
    800081b8:	0004b703          	ld	a4,0(s1)
    800081bc:	02078693          	addi	a3,a5,32
    800081c0:	00050993          	mv	s3,a0
    800081c4:	02e69c63          	bne	a3,a4,800081fc <uartputc+0x84>
    800081c8:	00001097          	auipc	ra,0x1
    800081cc:	834080e7          	jalr	-1996(ra) # 800089fc <push_on>
    800081d0:	00093783          	ld	a5,0(s2)
    800081d4:	0004b703          	ld	a4,0(s1)
    800081d8:	02078793          	addi	a5,a5,32
    800081dc:	00e79463          	bne	a5,a4,800081e4 <uartputc+0x6c>
    800081e0:	0000006f          	j	800081e0 <uartputc+0x68>
    800081e4:	00001097          	auipc	ra,0x1
    800081e8:	88c080e7          	jalr	-1908(ra) # 80008a70 <pop_on>
    800081ec:	00093783          	ld	a5,0(s2)
    800081f0:	0004b703          	ld	a4,0(s1)
    800081f4:	02078693          	addi	a3,a5,32
    800081f8:	fce688e3          	beq	a3,a4,800081c8 <uartputc+0x50>
    800081fc:	01f77693          	andi	a3,a4,31
    80008200:	00005597          	auipc	a1,0x5
    80008204:	be058593          	addi	a1,a1,-1056 # 8000cde0 <uart_tx_buf>
    80008208:	00d586b3          	add	a3,a1,a3
    8000820c:	00170713          	addi	a4,a4,1
    80008210:	01368023          	sb	s3,0(a3)
    80008214:	00e4b023          	sd	a4,0(s1)
    80008218:	10000637          	lui	a2,0x10000
    8000821c:	02f71063          	bne	a4,a5,8000823c <uartputc+0xc4>
    80008220:	0340006f          	j	80008254 <uartputc+0xdc>
    80008224:	00074703          	lbu	a4,0(a4)
    80008228:	00f93023          	sd	a5,0(s2)
    8000822c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80008230:	00093783          	ld	a5,0(s2)
    80008234:	0004b703          	ld	a4,0(s1)
    80008238:	00f70e63          	beq	a4,a5,80008254 <uartputc+0xdc>
    8000823c:	00564683          	lbu	a3,5(a2)
    80008240:	01f7f713          	andi	a4,a5,31
    80008244:	00e58733          	add	a4,a1,a4
    80008248:	0206f693          	andi	a3,a3,32
    8000824c:	00178793          	addi	a5,a5,1
    80008250:	fc069ae3          	bnez	a3,80008224 <uartputc+0xac>
    80008254:	02813083          	ld	ra,40(sp)
    80008258:	02013403          	ld	s0,32(sp)
    8000825c:	01813483          	ld	s1,24(sp)
    80008260:	01013903          	ld	s2,16(sp)
    80008264:	00813983          	ld	s3,8(sp)
    80008268:	03010113          	addi	sp,sp,48
    8000826c:	00008067          	ret

0000000080008270 <uartputc_sync>:
    80008270:	ff010113          	addi	sp,sp,-16
    80008274:	00813423          	sd	s0,8(sp)
    80008278:	01010413          	addi	s0,sp,16
    8000827c:	00003717          	auipc	a4,0x3
    80008280:	7dc72703          	lw	a4,2012(a4) # 8000ba58 <panicked>
    80008284:	02071663          	bnez	a4,800082b0 <uartputc_sync+0x40>
    80008288:	00050793          	mv	a5,a0
    8000828c:	100006b7          	lui	a3,0x10000
    80008290:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80008294:	02077713          	andi	a4,a4,32
    80008298:	fe070ce3          	beqz	a4,80008290 <uartputc_sync+0x20>
    8000829c:	0ff7f793          	andi	a5,a5,255
    800082a0:	00f68023          	sb	a5,0(a3)
    800082a4:	00813403          	ld	s0,8(sp)
    800082a8:	01010113          	addi	sp,sp,16
    800082ac:	00008067          	ret
    800082b0:	0000006f          	j	800082b0 <uartputc_sync+0x40>

00000000800082b4 <uartstart>:
    800082b4:	ff010113          	addi	sp,sp,-16
    800082b8:	00813423          	sd	s0,8(sp)
    800082bc:	01010413          	addi	s0,sp,16
    800082c0:	00003617          	auipc	a2,0x3
    800082c4:	7a060613          	addi	a2,a2,1952 # 8000ba60 <uart_tx_r>
    800082c8:	00003517          	auipc	a0,0x3
    800082cc:	7a050513          	addi	a0,a0,1952 # 8000ba68 <uart_tx_w>
    800082d0:	00063783          	ld	a5,0(a2)
    800082d4:	00053703          	ld	a4,0(a0)
    800082d8:	04f70263          	beq	a4,a5,8000831c <uartstart+0x68>
    800082dc:	100005b7          	lui	a1,0x10000
    800082e0:	00005817          	auipc	a6,0x5
    800082e4:	b0080813          	addi	a6,a6,-1280 # 8000cde0 <uart_tx_buf>
    800082e8:	01c0006f          	j	80008304 <uartstart+0x50>
    800082ec:	0006c703          	lbu	a4,0(a3)
    800082f0:	00f63023          	sd	a5,0(a2)
    800082f4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800082f8:	00063783          	ld	a5,0(a2)
    800082fc:	00053703          	ld	a4,0(a0)
    80008300:	00f70e63          	beq	a4,a5,8000831c <uartstart+0x68>
    80008304:	01f7f713          	andi	a4,a5,31
    80008308:	00e806b3          	add	a3,a6,a4
    8000830c:	0055c703          	lbu	a4,5(a1)
    80008310:	00178793          	addi	a5,a5,1
    80008314:	02077713          	andi	a4,a4,32
    80008318:	fc071ae3          	bnez	a4,800082ec <uartstart+0x38>
    8000831c:	00813403          	ld	s0,8(sp)
    80008320:	01010113          	addi	sp,sp,16
    80008324:	00008067          	ret

0000000080008328 <uartgetc>:
    80008328:	ff010113          	addi	sp,sp,-16
    8000832c:	00813423          	sd	s0,8(sp)
    80008330:	01010413          	addi	s0,sp,16
    80008334:	10000737          	lui	a4,0x10000
    80008338:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000833c:	0017f793          	andi	a5,a5,1
    80008340:	00078c63          	beqz	a5,80008358 <uartgetc+0x30>
    80008344:	00074503          	lbu	a0,0(a4)
    80008348:	0ff57513          	andi	a0,a0,255
    8000834c:	00813403          	ld	s0,8(sp)
    80008350:	01010113          	addi	sp,sp,16
    80008354:	00008067          	ret
    80008358:	fff00513          	li	a0,-1
    8000835c:	ff1ff06f          	j	8000834c <uartgetc+0x24>

0000000080008360 <uartintr>:
    80008360:	100007b7          	lui	a5,0x10000
    80008364:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80008368:	0017f793          	andi	a5,a5,1
    8000836c:	0a078463          	beqz	a5,80008414 <uartintr+0xb4>
    80008370:	fe010113          	addi	sp,sp,-32
    80008374:	00813823          	sd	s0,16(sp)
    80008378:	00913423          	sd	s1,8(sp)
    8000837c:	00113c23          	sd	ra,24(sp)
    80008380:	02010413          	addi	s0,sp,32
    80008384:	100004b7          	lui	s1,0x10000
    80008388:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000838c:	0ff57513          	andi	a0,a0,255
    80008390:	fffff097          	auipc	ra,0xfffff
    80008394:	534080e7          	jalr	1332(ra) # 800078c4 <consoleintr>
    80008398:	0054c783          	lbu	a5,5(s1)
    8000839c:	0017f793          	andi	a5,a5,1
    800083a0:	fe0794e3          	bnez	a5,80008388 <uartintr+0x28>
    800083a4:	00003617          	auipc	a2,0x3
    800083a8:	6bc60613          	addi	a2,a2,1724 # 8000ba60 <uart_tx_r>
    800083ac:	00003517          	auipc	a0,0x3
    800083b0:	6bc50513          	addi	a0,a0,1724 # 8000ba68 <uart_tx_w>
    800083b4:	00063783          	ld	a5,0(a2)
    800083b8:	00053703          	ld	a4,0(a0)
    800083bc:	04f70263          	beq	a4,a5,80008400 <uartintr+0xa0>
    800083c0:	100005b7          	lui	a1,0x10000
    800083c4:	00005817          	auipc	a6,0x5
    800083c8:	a1c80813          	addi	a6,a6,-1508 # 8000cde0 <uart_tx_buf>
    800083cc:	01c0006f          	j	800083e8 <uartintr+0x88>
    800083d0:	0006c703          	lbu	a4,0(a3)
    800083d4:	00f63023          	sd	a5,0(a2)
    800083d8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800083dc:	00063783          	ld	a5,0(a2)
    800083e0:	00053703          	ld	a4,0(a0)
    800083e4:	00f70e63          	beq	a4,a5,80008400 <uartintr+0xa0>
    800083e8:	01f7f713          	andi	a4,a5,31
    800083ec:	00e806b3          	add	a3,a6,a4
    800083f0:	0055c703          	lbu	a4,5(a1)
    800083f4:	00178793          	addi	a5,a5,1
    800083f8:	02077713          	andi	a4,a4,32
    800083fc:	fc071ae3          	bnez	a4,800083d0 <uartintr+0x70>
    80008400:	01813083          	ld	ra,24(sp)
    80008404:	01013403          	ld	s0,16(sp)
    80008408:	00813483          	ld	s1,8(sp)
    8000840c:	02010113          	addi	sp,sp,32
    80008410:	00008067          	ret
    80008414:	00003617          	auipc	a2,0x3
    80008418:	64c60613          	addi	a2,a2,1612 # 8000ba60 <uart_tx_r>
    8000841c:	00003517          	auipc	a0,0x3
    80008420:	64c50513          	addi	a0,a0,1612 # 8000ba68 <uart_tx_w>
    80008424:	00063783          	ld	a5,0(a2)
    80008428:	00053703          	ld	a4,0(a0)
    8000842c:	04f70263          	beq	a4,a5,80008470 <uartintr+0x110>
    80008430:	100005b7          	lui	a1,0x10000
    80008434:	00005817          	auipc	a6,0x5
    80008438:	9ac80813          	addi	a6,a6,-1620 # 8000cde0 <uart_tx_buf>
    8000843c:	01c0006f          	j	80008458 <uartintr+0xf8>
    80008440:	0006c703          	lbu	a4,0(a3)
    80008444:	00f63023          	sd	a5,0(a2)
    80008448:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000844c:	00063783          	ld	a5,0(a2)
    80008450:	00053703          	ld	a4,0(a0)
    80008454:	02f70063          	beq	a4,a5,80008474 <uartintr+0x114>
    80008458:	01f7f713          	andi	a4,a5,31
    8000845c:	00e806b3          	add	a3,a6,a4
    80008460:	0055c703          	lbu	a4,5(a1)
    80008464:	00178793          	addi	a5,a5,1
    80008468:	02077713          	andi	a4,a4,32
    8000846c:	fc071ae3          	bnez	a4,80008440 <uartintr+0xe0>
    80008470:	00008067          	ret
    80008474:	00008067          	ret

0000000080008478 <kinit>:
    80008478:	fc010113          	addi	sp,sp,-64
    8000847c:	02913423          	sd	s1,40(sp)
    80008480:	fffff7b7          	lui	a5,0xfffff
    80008484:	00006497          	auipc	s1,0x6
    80008488:	97b48493          	addi	s1,s1,-1669 # 8000ddff <end+0xfff>
    8000848c:	02813823          	sd	s0,48(sp)
    80008490:	01313c23          	sd	s3,24(sp)
    80008494:	00f4f4b3          	and	s1,s1,a5
    80008498:	02113c23          	sd	ra,56(sp)
    8000849c:	03213023          	sd	s2,32(sp)
    800084a0:	01413823          	sd	s4,16(sp)
    800084a4:	01513423          	sd	s5,8(sp)
    800084a8:	04010413          	addi	s0,sp,64
    800084ac:	000017b7          	lui	a5,0x1
    800084b0:	01100993          	li	s3,17
    800084b4:	00f487b3          	add	a5,s1,a5
    800084b8:	01b99993          	slli	s3,s3,0x1b
    800084bc:	06f9e063          	bltu	s3,a5,8000851c <kinit+0xa4>
    800084c0:	00005a97          	auipc	s5,0x5
    800084c4:	940a8a93          	addi	s5,s5,-1728 # 8000ce00 <end>
    800084c8:	0754ec63          	bltu	s1,s5,80008540 <kinit+0xc8>
    800084cc:	0734fa63          	bgeu	s1,s3,80008540 <kinit+0xc8>
    800084d0:	00088a37          	lui	s4,0x88
    800084d4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    800084d8:	00003917          	auipc	s2,0x3
    800084dc:	59890913          	addi	s2,s2,1432 # 8000ba70 <kmem>
    800084e0:	00ca1a13          	slli	s4,s4,0xc
    800084e4:	0140006f          	j	800084f8 <kinit+0x80>
    800084e8:	000017b7          	lui	a5,0x1
    800084ec:	00f484b3          	add	s1,s1,a5
    800084f0:	0554e863          	bltu	s1,s5,80008540 <kinit+0xc8>
    800084f4:	0534f663          	bgeu	s1,s3,80008540 <kinit+0xc8>
    800084f8:	00001637          	lui	a2,0x1
    800084fc:	00100593          	li	a1,1
    80008500:	00048513          	mv	a0,s1
    80008504:	00000097          	auipc	ra,0x0
    80008508:	5e4080e7          	jalr	1508(ra) # 80008ae8 <__memset>
    8000850c:	00093783          	ld	a5,0(s2)
    80008510:	00f4b023          	sd	a5,0(s1)
    80008514:	00993023          	sd	s1,0(s2)
    80008518:	fd4498e3          	bne	s1,s4,800084e8 <kinit+0x70>
    8000851c:	03813083          	ld	ra,56(sp)
    80008520:	03013403          	ld	s0,48(sp)
    80008524:	02813483          	ld	s1,40(sp)
    80008528:	02013903          	ld	s2,32(sp)
    8000852c:	01813983          	ld	s3,24(sp)
    80008530:	01013a03          	ld	s4,16(sp)
    80008534:	00813a83          	ld	s5,8(sp)
    80008538:	04010113          	addi	sp,sp,64
    8000853c:	00008067          	ret
    80008540:	00001517          	auipc	a0,0x1
    80008544:	1c050513          	addi	a0,a0,448 # 80009700 <digits+0x18>
    80008548:	fffff097          	auipc	ra,0xfffff
    8000854c:	4b4080e7          	jalr	1204(ra) # 800079fc <panic>

0000000080008550 <freerange>:
    80008550:	fc010113          	addi	sp,sp,-64
    80008554:	000017b7          	lui	a5,0x1
    80008558:	02913423          	sd	s1,40(sp)
    8000855c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80008560:	009504b3          	add	s1,a0,s1
    80008564:	fffff537          	lui	a0,0xfffff
    80008568:	02813823          	sd	s0,48(sp)
    8000856c:	02113c23          	sd	ra,56(sp)
    80008570:	03213023          	sd	s2,32(sp)
    80008574:	01313c23          	sd	s3,24(sp)
    80008578:	01413823          	sd	s4,16(sp)
    8000857c:	01513423          	sd	s5,8(sp)
    80008580:	01613023          	sd	s6,0(sp)
    80008584:	04010413          	addi	s0,sp,64
    80008588:	00a4f4b3          	and	s1,s1,a0
    8000858c:	00f487b3          	add	a5,s1,a5
    80008590:	06f5e463          	bltu	a1,a5,800085f8 <freerange+0xa8>
    80008594:	00005a97          	auipc	s5,0x5
    80008598:	86ca8a93          	addi	s5,s5,-1940 # 8000ce00 <end>
    8000859c:	0954e263          	bltu	s1,s5,80008620 <freerange+0xd0>
    800085a0:	01100993          	li	s3,17
    800085a4:	01b99993          	slli	s3,s3,0x1b
    800085a8:	0734fc63          	bgeu	s1,s3,80008620 <freerange+0xd0>
    800085ac:	00058a13          	mv	s4,a1
    800085b0:	00003917          	auipc	s2,0x3
    800085b4:	4c090913          	addi	s2,s2,1216 # 8000ba70 <kmem>
    800085b8:	00002b37          	lui	s6,0x2
    800085bc:	0140006f          	j	800085d0 <freerange+0x80>
    800085c0:	000017b7          	lui	a5,0x1
    800085c4:	00f484b3          	add	s1,s1,a5
    800085c8:	0554ec63          	bltu	s1,s5,80008620 <freerange+0xd0>
    800085cc:	0534fa63          	bgeu	s1,s3,80008620 <freerange+0xd0>
    800085d0:	00001637          	lui	a2,0x1
    800085d4:	00100593          	li	a1,1
    800085d8:	00048513          	mv	a0,s1
    800085dc:	00000097          	auipc	ra,0x0
    800085e0:	50c080e7          	jalr	1292(ra) # 80008ae8 <__memset>
    800085e4:	00093703          	ld	a4,0(s2)
    800085e8:	016487b3          	add	a5,s1,s6
    800085ec:	00e4b023          	sd	a4,0(s1)
    800085f0:	00993023          	sd	s1,0(s2)
    800085f4:	fcfa76e3          	bgeu	s4,a5,800085c0 <freerange+0x70>
    800085f8:	03813083          	ld	ra,56(sp)
    800085fc:	03013403          	ld	s0,48(sp)
    80008600:	02813483          	ld	s1,40(sp)
    80008604:	02013903          	ld	s2,32(sp)
    80008608:	01813983          	ld	s3,24(sp)
    8000860c:	01013a03          	ld	s4,16(sp)
    80008610:	00813a83          	ld	s5,8(sp)
    80008614:	00013b03          	ld	s6,0(sp)
    80008618:	04010113          	addi	sp,sp,64
    8000861c:	00008067          	ret
    80008620:	00001517          	auipc	a0,0x1
    80008624:	0e050513          	addi	a0,a0,224 # 80009700 <digits+0x18>
    80008628:	fffff097          	auipc	ra,0xfffff
    8000862c:	3d4080e7          	jalr	980(ra) # 800079fc <panic>

0000000080008630 <kfree>:
    80008630:	fe010113          	addi	sp,sp,-32
    80008634:	00813823          	sd	s0,16(sp)
    80008638:	00113c23          	sd	ra,24(sp)
    8000863c:	00913423          	sd	s1,8(sp)
    80008640:	02010413          	addi	s0,sp,32
    80008644:	03451793          	slli	a5,a0,0x34
    80008648:	04079c63          	bnez	a5,800086a0 <kfree+0x70>
    8000864c:	00004797          	auipc	a5,0x4
    80008650:	7b478793          	addi	a5,a5,1972 # 8000ce00 <end>
    80008654:	00050493          	mv	s1,a0
    80008658:	04f56463          	bltu	a0,a5,800086a0 <kfree+0x70>
    8000865c:	01100793          	li	a5,17
    80008660:	01b79793          	slli	a5,a5,0x1b
    80008664:	02f57e63          	bgeu	a0,a5,800086a0 <kfree+0x70>
    80008668:	00001637          	lui	a2,0x1
    8000866c:	00100593          	li	a1,1
    80008670:	00000097          	auipc	ra,0x0
    80008674:	478080e7          	jalr	1144(ra) # 80008ae8 <__memset>
    80008678:	00003797          	auipc	a5,0x3
    8000867c:	3f878793          	addi	a5,a5,1016 # 8000ba70 <kmem>
    80008680:	0007b703          	ld	a4,0(a5)
    80008684:	01813083          	ld	ra,24(sp)
    80008688:	01013403          	ld	s0,16(sp)
    8000868c:	00e4b023          	sd	a4,0(s1)
    80008690:	0097b023          	sd	s1,0(a5)
    80008694:	00813483          	ld	s1,8(sp)
    80008698:	02010113          	addi	sp,sp,32
    8000869c:	00008067          	ret
    800086a0:	00001517          	auipc	a0,0x1
    800086a4:	06050513          	addi	a0,a0,96 # 80009700 <digits+0x18>
    800086a8:	fffff097          	auipc	ra,0xfffff
    800086ac:	354080e7          	jalr	852(ra) # 800079fc <panic>

00000000800086b0 <kalloc>:
    800086b0:	fe010113          	addi	sp,sp,-32
    800086b4:	00813823          	sd	s0,16(sp)
    800086b8:	00913423          	sd	s1,8(sp)
    800086bc:	00113c23          	sd	ra,24(sp)
    800086c0:	02010413          	addi	s0,sp,32
    800086c4:	00003797          	auipc	a5,0x3
    800086c8:	3ac78793          	addi	a5,a5,940 # 8000ba70 <kmem>
    800086cc:	0007b483          	ld	s1,0(a5)
    800086d0:	02048063          	beqz	s1,800086f0 <kalloc+0x40>
    800086d4:	0004b703          	ld	a4,0(s1)
    800086d8:	00001637          	lui	a2,0x1
    800086dc:	00500593          	li	a1,5
    800086e0:	00048513          	mv	a0,s1
    800086e4:	00e7b023          	sd	a4,0(a5)
    800086e8:	00000097          	auipc	ra,0x0
    800086ec:	400080e7          	jalr	1024(ra) # 80008ae8 <__memset>
    800086f0:	01813083          	ld	ra,24(sp)
    800086f4:	01013403          	ld	s0,16(sp)
    800086f8:	00048513          	mv	a0,s1
    800086fc:	00813483          	ld	s1,8(sp)
    80008700:	02010113          	addi	sp,sp,32
    80008704:	00008067          	ret

0000000080008708 <initlock>:
    80008708:	ff010113          	addi	sp,sp,-16
    8000870c:	00813423          	sd	s0,8(sp)
    80008710:	01010413          	addi	s0,sp,16
    80008714:	00813403          	ld	s0,8(sp)
    80008718:	00b53423          	sd	a1,8(a0)
    8000871c:	00052023          	sw	zero,0(a0)
    80008720:	00053823          	sd	zero,16(a0)
    80008724:	01010113          	addi	sp,sp,16
    80008728:	00008067          	ret

000000008000872c <acquire>:
    8000872c:	fe010113          	addi	sp,sp,-32
    80008730:	00813823          	sd	s0,16(sp)
    80008734:	00913423          	sd	s1,8(sp)
    80008738:	00113c23          	sd	ra,24(sp)
    8000873c:	01213023          	sd	s2,0(sp)
    80008740:	02010413          	addi	s0,sp,32
    80008744:	00050493          	mv	s1,a0
    80008748:	10002973          	csrr	s2,sstatus
    8000874c:	100027f3          	csrr	a5,sstatus
    80008750:	ffd7f793          	andi	a5,a5,-3
    80008754:	10079073          	csrw	sstatus,a5
    80008758:	fffff097          	auipc	ra,0xfffff
    8000875c:	8e8080e7          	jalr	-1816(ra) # 80007040 <mycpu>
    80008760:	07852783          	lw	a5,120(a0)
    80008764:	06078e63          	beqz	a5,800087e0 <acquire+0xb4>
    80008768:	fffff097          	auipc	ra,0xfffff
    8000876c:	8d8080e7          	jalr	-1832(ra) # 80007040 <mycpu>
    80008770:	07852783          	lw	a5,120(a0)
    80008774:	0004a703          	lw	a4,0(s1)
    80008778:	0017879b          	addiw	a5,a5,1
    8000877c:	06f52c23          	sw	a5,120(a0)
    80008780:	04071063          	bnez	a4,800087c0 <acquire+0x94>
    80008784:	00100713          	li	a4,1
    80008788:	00070793          	mv	a5,a4
    8000878c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80008790:	0007879b          	sext.w	a5,a5
    80008794:	fe079ae3          	bnez	a5,80008788 <acquire+0x5c>
    80008798:	0ff0000f          	fence
    8000879c:	fffff097          	auipc	ra,0xfffff
    800087a0:	8a4080e7          	jalr	-1884(ra) # 80007040 <mycpu>
    800087a4:	01813083          	ld	ra,24(sp)
    800087a8:	01013403          	ld	s0,16(sp)
    800087ac:	00a4b823          	sd	a0,16(s1)
    800087b0:	00013903          	ld	s2,0(sp)
    800087b4:	00813483          	ld	s1,8(sp)
    800087b8:	02010113          	addi	sp,sp,32
    800087bc:	00008067          	ret
    800087c0:	0104b903          	ld	s2,16(s1)
    800087c4:	fffff097          	auipc	ra,0xfffff
    800087c8:	87c080e7          	jalr	-1924(ra) # 80007040 <mycpu>
    800087cc:	faa91ce3          	bne	s2,a0,80008784 <acquire+0x58>
    800087d0:	00001517          	auipc	a0,0x1
    800087d4:	f3850513          	addi	a0,a0,-200 # 80009708 <digits+0x20>
    800087d8:	fffff097          	auipc	ra,0xfffff
    800087dc:	224080e7          	jalr	548(ra) # 800079fc <panic>
    800087e0:	00195913          	srli	s2,s2,0x1
    800087e4:	fffff097          	auipc	ra,0xfffff
    800087e8:	85c080e7          	jalr	-1956(ra) # 80007040 <mycpu>
    800087ec:	00197913          	andi	s2,s2,1
    800087f0:	07252e23          	sw	s2,124(a0)
    800087f4:	f75ff06f          	j	80008768 <acquire+0x3c>

00000000800087f8 <release>:
    800087f8:	fe010113          	addi	sp,sp,-32
    800087fc:	00813823          	sd	s0,16(sp)
    80008800:	00113c23          	sd	ra,24(sp)
    80008804:	00913423          	sd	s1,8(sp)
    80008808:	01213023          	sd	s2,0(sp)
    8000880c:	02010413          	addi	s0,sp,32
    80008810:	00052783          	lw	a5,0(a0)
    80008814:	00079a63          	bnez	a5,80008828 <release+0x30>
    80008818:	00001517          	auipc	a0,0x1
    8000881c:	ef850513          	addi	a0,a0,-264 # 80009710 <digits+0x28>
    80008820:	fffff097          	auipc	ra,0xfffff
    80008824:	1dc080e7          	jalr	476(ra) # 800079fc <panic>
    80008828:	01053903          	ld	s2,16(a0)
    8000882c:	00050493          	mv	s1,a0
    80008830:	fffff097          	auipc	ra,0xfffff
    80008834:	810080e7          	jalr	-2032(ra) # 80007040 <mycpu>
    80008838:	fea910e3          	bne	s2,a0,80008818 <release+0x20>
    8000883c:	0004b823          	sd	zero,16(s1)
    80008840:	0ff0000f          	fence
    80008844:	0f50000f          	fence	iorw,ow
    80008848:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000884c:	ffffe097          	auipc	ra,0xffffe
    80008850:	7f4080e7          	jalr	2036(ra) # 80007040 <mycpu>
    80008854:	100027f3          	csrr	a5,sstatus
    80008858:	0027f793          	andi	a5,a5,2
    8000885c:	04079a63          	bnez	a5,800088b0 <release+0xb8>
    80008860:	07852783          	lw	a5,120(a0)
    80008864:	02f05e63          	blez	a5,800088a0 <release+0xa8>
    80008868:	fff7871b          	addiw	a4,a5,-1
    8000886c:	06e52c23          	sw	a4,120(a0)
    80008870:	00071c63          	bnez	a4,80008888 <release+0x90>
    80008874:	07c52783          	lw	a5,124(a0)
    80008878:	00078863          	beqz	a5,80008888 <release+0x90>
    8000887c:	100027f3          	csrr	a5,sstatus
    80008880:	0027e793          	ori	a5,a5,2
    80008884:	10079073          	csrw	sstatus,a5
    80008888:	01813083          	ld	ra,24(sp)
    8000888c:	01013403          	ld	s0,16(sp)
    80008890:	00813483          	ld	s1,8(sp)
    80008894:	00013903          	ld	s2,0(sp)
    80008898:	02010113          	addi	sp,sp,32
    8000889c:	00008067          	ret
    800088a0:	00001517          	auipc	a0,0x1
    800088a4:	e9050513          	addi	a0,a0,-368 # 80009730 <digits+0x48>
    800088a8:	fffff097          	auipc	ra,0xfffff
    800088ac:	154080e7          	jalr	340(ra) # 800079fc <panic>
    800088b0:	00001517          	auipc	a0,0x1
    800088b4:	e6850513          	addi	a0,a0,-408 # 80009718 <digits+0x30>
    800088b8:	fffff097          	auipc	ra,0xfffff
    800088bc:	144080e7          	jalr	324(ra) # 800079fc <panic>

00000000800088c0 <holding>:
    800088c0:	00052783          	lw	a5,0(a0)
    800088c4:	00079663          	bnez	a5,800088d0 <holding+0x10>
    800088c8:	00000513          	li	a0,0
    800088cc:	00008067          	ret
    800088d0:	fe010113          	addi	sp,sp,-32
    800088d4:	00813823          	sd	s0,16(sp)
    800088d8:	00913423          	sd	s1,8(sp)
    800088dc:	00113c23          	sd	ra,24(sp)
    800088e0:	02010413          	addi	s0,sp,32
    800088e4:	01053483          	ld	s1,16(a0)
    800088e8:	ffffe097          	auipc	ra,0xffffe
    800088ec:	758080e7          	jalr	1880(ra) # 80007040 <mycpu>
    800088f0:	01813083          	ld	ra,24(sp)
    800088f4:	01013403          	ld	s0,16(sp)
    800088f8:	40a48533          	sub	a0,s1,a0
    800088fc:	00153513          	seqz	a0,a0
    80008900:	00813483          	ld	s1,8(sp)
    80008904:	02010113          	addi	sp,sp,32
    80008908:	00008067          	ret

000000008000890c <push_off>:
    8000890c:	fe010113          	addi	sp,sp,-32
    80008910:	00813823          	sd	s0,16(sp)
    80008914:	00113c23          	sd	ra,24(sp)
    80008918:	00913423          	sd	s1,8(sp)
    8000891c:	02010413          	addi	s0,sp,32
    80008920:	100024f3          	csrr	s1,sstatus
    80008924:	100027f3          	csrr	a5,sstatus
    80008928:	ffd7f793          	andi	a5,a5,-3
    8000892c:	10079073          	csrw	sstatus,a5
    80008930:	ffffe097          	auipc	ra,0xffffe
    80008934:	710080e7          	jalr	1808(ra) # 80007040 <mycpu>
    80008938:	07852783          	lw	a5,120(a0)
    8000893c:	02078663          	beqz	a5,80008968 <push_off+0x5c>
    80008940:	ffffe097          	auipc	ra,0xffffe
    80008944:	700080e7          	jalr	1792(ra) # 80007040 <mycpu>
    80008948:	07852783          	lw	a5,120(a0)
    8000894c:	01813083          	ld	ra,24(sp)
    80008950:	01013403          	ld	s0,16(sp)
    80008954:	0017879b          	addiw	a5,a5,1
    80008958:	06f52c23          	sw	a5,120(a0)
    8000895c:	00813483          	ld	s1,8(sp)
    80008960:	02010113          	addi	sp,sp,32
    80008964:	00008067          	ret
    80008968:	0014d493          	srli	s1,s1,0x1
    8000896c:	ffffe097          	auipc	ra,0xffffe
    80008970:	6d4080e7          	jalr	1748(ra) # 80007040 <mycpu>
    80008974:	0014f493          	andi	s1,s1,1
    80008978:	06952e23          	sw	s1,124(a0)
    8000897c:	fc5ff06f          	j	80008940 <push_off+0x34>

0000000080008980 <pop_off>:
    80008980:	ff010113          	addi	sp,sp,-16
    80008984:	00813023          	sd	s0,0(sp)
    80008988:	00113423          	sd	ra,8(sp)
    8000898c:	01010413          	addi	s0,sp,16
    80008990:	ffffe097          	auipc	ra,0xffffe
    80008994:	6b0080e7          	jalr	1712(ra) # 80007040 <mycpu>
    80008998:	100027f3          	csrr	a5,sstatus
    8000899c:	0027f793          	andi	a5,a5,2
    800089a0:	04079663          	bnez	a5,800089ec <pop_off+0x6c>
    800089a4:	07852783          	lw	a5,120(a0)
    800089a8:	02f05a63          	blez	a5,800089dc <pop_off+0x5c>
    800089ac:	fff7871b          	addiw	a4,a5,-1
    800089b0:	06e52c23          	sw	a4,120(a0)
    800089b4:	00071c63          	bnez	a4,800089cc <pop_off+0x4c>
    800089b8:	07c52783          	lw	a5,124(a0)
    800089bc:	00078863          	beqz	a5,800089cc <pop_off+0x4c>
    800089c0:	100027f3          	csrr	a5,sstatus
    800089c4:	0027e793          	ori	a5,a5,2
    800089c8:	10079073          	csrw	sstatus,a5
    800089cc:	00813083          	ld	ra,8(sp)
    800089d0:	00013403          	ld	s0,0(sp)
    800089d4:	01010113          	addi	sp,sp,16
    800089d8:	00008067          	ret
    800089dc:	00001517          	auipc	a0,0x1
    800089e0:	d5450513          	addi	a0,a0,-684 # 80009730 <digits+0x48>
    800089e4:	fffff097          	auipc	ra,0xfffff
    800089e8:	018080e7          	jalr	24(ra) # 800079fc <panic>
    800089ec:	00001517          	auipc	a0,0x1
    800089f0:	d2c50513          	addi	a0,a0,-724 # 80009718 <digits+0x30>
    800089f4:	fffff097          	auipc	ra,0xfffff
    800089f8:	008080e7          	jalr	8(ra) # 800079fc <panic>

00000000800089fc <push_on>:
    800089fc:	fe010113          	addi	sp,sp,-32
    80008a00:	00813823          	sd	s0,16(sp)
    80008a04:	00113c23          	sd	ra,24(sp)
    80008a08:	00913423          	sd	s1,8(sp)
    80008a0c:	02010413          	addi	s0,sp,32
    80008a10:	100024f3          	csrr	s1,sstatus
    80008a14:	100027f3          	csrr	a5,sstatus
    80008a18:	0027e793          	ori	a5,a5,2
    80008a1c:	10079073          	csrw	sstatus,a5
    80008a20:	ffffe097          	auipc	ra,0xffffe
    80008a24:	620080e7          	jalr	1568(ra) # 80007040 <mycpu>
    80008a28:	07852783          	lw	a5,120(a0)
    80008a2c:	02078663          	beqz	a5,80008a58 <push_on+0x5c>
    80008a30:	ffffe097          	auipc	ra,0xffffe
    80008a34:	610080e7          	jalr	1552(ra) # 80007040 <mycpu>
    80008a38:	07852783          	lw	a5,120(a0)
    80008a3c:	01813083          	ld	ra,24(sp)
    80008a40:	01013403          	ld	s0,16(sp)
    80008a44:	0017879b          	addiw	a5,a5,1
    80008a48:	06f52c23          	sw	a5,120(a0)
    80008a4c:	00813483          	ld	s1,8(sp)
    80008a50:	02010113          	addi	sp,sp,32
    80008a54:	00008067          	ret
    80008a58:	0014d493          	srli	s1,s1,0x1
    80008a5c:	ffffe097          	auipc	ra,0xffffe
    80008a60:	5e4080e7          	jalr	1508(ra) # 80007040 <mycpu>
    80008a64:	0014f493          	andi	s1,s1,1
    80008a68:	06952e23          	sw	s1,124(a0)
    80008a6c:	fc5ff06f          	j	80008a30 <push_on+0x34>

0000000080008a70 <pop_on>:
    80008a70:	ff010113          	addi	sp,sp,-16
    80008a74:	00813023          	sd	s0,0(sp)
    80008a78:	00113423          	sd	ra,8(sp)
    80008a7c:	01010413          	addi	s0,sp,16
    80008a80:	ffffe097          	auipc	ra,0xffffe
    80008a84:	5c0080e7          	jalr	1472(ra) # 80007040 <mycpu>
    80008a88:	100027f3          	csrr	a5,sstatus
    80008a8c:	0027f793          	andi	a5,a5,2
    80008a90:	04078463          	beqz	a5,80008ad8 <pop_on+0x68>
    80008a94:	07852783          	lw	a5,120(a0)
    80008a98:	02f05863          	blez	a5,80008ac8 <pop_on+0x58>
    80008a9c:	fff7879b          	addiw	a5,a5,-1
    80008aa0:	06f52c23          	sw	a5,120(a0)
    80008aa4:	07853783          	ld	a5,120(a0)
    80008aa8:	00079863          	bnez	a5,80008ab8 <pop_on+0x48>
    80008aac:	100027f3          	csrr	a5,sstatus
    80008ab0:	ffd7f793          	andi	a5,a5,-3
    80008ab4:	10079073          	csrw	sstatus,a5
    80008ab8:	00813083          	ld	ra,8(sp)
    80008abc:	00013403          	ld	s0,0(sp)
    80008ac0:	01010113          	addi	sp,sp,16
    80008ac4:	00008067          	ret
    80008ac8:	00001517          	auipc	a0,0x1
    80008acc:	c9050513          	addi	a0,a0,-880 # 80009758 <digits+0x70>
    80008ad0:	fffff097          	auipc	ra,0xfffff
    80008ad4:	f2c080e7          	jalr	-212(ra) # 800079fc <panic>
    80008ad8:	00001517          	auipc	a0,0x1
    80008adc:	c6050513          	addi	a0,a0,-928 # 80009738 <digits+0x50>
    80008ae0:	fffff097          	auipc	ra,0xfffff
    80008ae4:	f1c080e7          	jalr	-228(ra) # 800079fc <panic>

0000000080008ae8 <__memset>:
    80008ae8:	ff010113          	addi	sp,sp,-16
    80008aec:	00813423          	sd	s0,8(sp)
    80008af0:	01010413          	addi	s0,sp,16
    80008af4:	1a060e63          	beqz	a2,80008cb0 <__memset+0x1c8>
    80008af8:	40a007b3          	neg	a5,a0
    80008afc:	0077f793          	andi	a5,a5,7
    80008b00:	00778693          	addi	a3,a5,7
    80008b04:	00b00813          	li	a6,11
    80008b08:	0ff5f593          	andi	a1,a1,255
    80008b0c:	fff6071b          	addiw	a4,a2,-1
    80008b10:	1b06e663          	bltu	a3,a6,80008cbc <__memset+0x1d4>
    80008b14:	1cd76463          	bltu	a4,a3,80008cdc <__memset+0x1f4>
    80008b18:	1a078e63          	beqz	a5,80008cd4 <__memset+0x1ec>
    80008b1c:	00b50023          	sb	a1,0(a0)
    80008b20:	00100713          	li	a4,1
    80008b24:	1ae78463          	beq	a5,a4,80008ccc <__memset+0x1e4>
    80008b28:	00b500a3          	sb	a1,1(a0)
    80008b2c:	00200713          	li	a4,2
    80008b30:	1ae78a63          	beq	a5,a4,80008ce4 <__memset+0x1fc>
    80008b34:	00b50123          	sb	a1,2(a0)
    80008b38:	00300713          	li	a4,3
    80008b3c:	18e78463          	beq	a5,a4,80008cc4 <__memset+0x1dc>
    80008b40:	00b501a3          	sb	a1,3(a0)
    80008b44:	00400713          	li	a4,4
    80008b48:	1ae78263          	beq	a5,a4,80008cec <__memset+0x204>
    80008b4c:	00b50223          	sb	a1,4(a0)
    80008b50:	00500713          	li	a4,5
    80008b54:	1ae78063          	beq	a5,a4,80008cf4 <__memset+0x20c>
    80008b58:	00b502a3          	sb	a1,5(a0)
    80008b5c:	00700713          	li	a4,7
    80008b60:	18e79e63          	bne	a5,a4,80008cfc <__memset+0x214>
    80008b64:	00b50323          	sb	a1,6(a0)
    80008b68:	00700e93          	li	t4,7
    80008b6c:	00859713          	slli	a4,a1,0x8
    80008b70:	00e5e733          	or	a4,a1,a4
    80008b74:	01059e13          	slli	t3,a1,0x10
    80008b78:	01c76e33          	or	t3,a4,t3
    80008b7c:	01859313          	slli	t1,a1,0x18
    80008b80:	006e6333          	or	t1,t3,t1
    80008b84:	02059893          	slli	a7,a1,0x20
    80008b88:	40f60e3b          	subw	t3,a2,a5
    80008b8c:	011368b3          	or	a7,t1,a7
    80008b90:	02859813          	slli	a6,a1,0x28
    80008b94:	0108e833          	or	a6,a7,a6
    80008b98:	03059693          	slli	a3,a1,0x30
    80008b9c:	003e589b          	srliw	a7,t3,0x3
    80008ba0:	00d866b3          	or	a3,a6,a3
    80008ba4:	03859713          	slli	a4,a1,0x38
    80008ba8:	00389813          	slli	a6,a7,0x3
    80008bac:	00f507b3          	add	a5,a0,a5
    80008bb0:	00e6e733          	or	a4,a3,a4
    80008bb4:	000e089b          	sext.w	a7,t3
    80008bb8:	00f806b3          	add	a3,a6,a5
    80008bbc:	00e7b023          	sd	a4,0(a5)
    80008bc0:	00878793          	addi	a5,a5,8
    80008bc4:	fed79ce3          	bne	a5,a3,80008bbc <__memset+0xd4>
    80008bc8:	ff8e7793          	andi	a5,t3,-8
    80008bcc:	0007871b          	sext.w	a4,a5
    80008bd0:	01d787bb          	addw	a5,a5,t4
    80008bd4:	0ce88e63          	beq	a7,a4,80008cb0 <__memset+0x1c8>
    80008bd8:	00f50733          	add	a4,a0,a5
    80008bdc:	00b70023          	sb	a1,0(a4)
    80008be0:	0017871b          	addiw	a4,a5,1
    80008be4:	0cc77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008be8:	00e50733          	add	a4,a0,a4
    80008bec:	00b70023          	sb	a1,0(a4)
    80008bf0:	0027871b          	addiw	a4,a5,2
    80008bf4:	0ac77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008bf8:	00e50733          	add	a4,a0,a4
    80008bfc:	00b70023          	sb	a1,0(a4)
    80008c00:	0037871b          	addiw	a4,a5,3
    80008c04:	0ac77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c08:	00e50733          	add	a4,a0,a4
    80008c0c:	00b70023          	sb	a1,0(a4)
    80008c10:	0047871b          	addiw	a4,a5,4
    80008c14:	08c77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c18:	00e50733          	add	a4,a0,a4
    80008c1c:	00b70023          	sb	a1,0(a4)
    80008c20:	0057871b          	addiw	a4,a5,5
    80008c24:	08c77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c28:	00e50733          	add	a4,a0,a4
    80008c2c:	00b70023          	sb	a1,0(a4)
    80008c30:	0067871b          	addiw	a4,a5,6
    80008c34:	06c77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c38:	00e50733          	add	a4,a0,a4
    80008c3c:	00b70023          	sb	a1,0(a4)
    80008c40:	0077871b          	addiw	a4,a5,7
    80008c44:	06c77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c48:	00e50733          	add	a4,a0,a4
    80008c4c:	00b70023          	sb	a1,0(a4)
    80008c50:	0087871b          	addiw	a4,a5,8
    80008c54:	04c77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c58:	00e50733          	add	a4,a0,a4
    80008c5c:	00b70023          	sb	a1,0(a4)
    80008c60:	0097871b          	addiw	a4,a5,9
    80008c64:	04c77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c68:	00e50733          	add	a4,a0,a4
    80008c6c:	00b70023          	sb	a1,0(a4)
    80008c70:	00a7871b          	addiw	a4,a5,10
    80008c74:	02c77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c78:	00e50733          	add	a4,a0,a4
    80008c7c:	00b70023          	sb	a1,0(a4)
    80008c80:	00b7871b          	addiw	a4,a5,11
    80008c84:	02c77663          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c88:	00e50733          	add	a4,a0,a4
    80008c8c:	00b70023          	sb	a1,0(a4)
    80008c90:	00c7871b          	addiw	a4,a5,12
    80008c94:	00c77e63          	bgeu	a4,a2,80008cb0 <__memset+0x1c8>
    80008c98:	00e50733          	add	a4,a0,a4
    80008c9c:	00b70023          	sb	a1,0(a4)
    80008ca0:	00d7879b          	addiw	a5,a5,13
    80008ca4:	00c7f663          	bgeu	a5,a2,80008cb0 <__memset+0x1c8>
    80008ca8:	00f507b3          	add	a5,a0,a5
    80008cac:	00b78023          	sb	a1,0(a5)
    80008cb0:	00813403          	ld	s0,8(sp)
    80008cb4:	01010113          	addi	sp,sp,16
    80008cb8:	00008067          	ret
    80008cbc:	00b00693          	li	a3,11
    80008cc0:	e55ff06f          	j	80008b14 <__memset+0x2c>
    80008cc4:	00300e93          	li	t4,3
    80008cc8:	ea5ff06f          	j	80008b6c <__memset+0x84>
    80008ccc:	00100e93          	li	t4,1
    80008cd0:	e9dff06f          	j	80008b6c <__memset+0x84>
    80008cd4:	00000e93          	li	t4,0
    80008cd8:	e95ff06f          	j	80008b6c <__memset+0x84>
    80008cdc:	00000793          	li	a5,0
    80008ce0:	ef9ff06f          	j	80008bd8 <__memset+0xf0>
    80008ce4:	00200e93          	li	t4,2
    80008ce8:	e85ff06f          	j	80008b6c <__memset+0x84>
    80008cec:	00400e93          	li	t4,4
    80008cf0:	e7dff06f          	j	80008b6c <__memset+0x84>
    80008cf4:	00500e93          	li	t4,5
    80008cf8:	e75ff06f          	j	80008b6c <__memset+0x84>
    80008cfc:	00600e93          	li	t4,6
    80008d00:	e6dff06f          	j	80008b6c <__memset+0x84>

0000000080008d04 <__memmove>:
    80008d04:	ff010113          	addi	sp,sp,-16
    80008d08:	00813423          	sd	s0,8(sp)
    80008d0c:	01010413          	addi	s0,sp,16
    80008d10:	0e060863          	beqz	a2,80008e00 <__memmove+0xfc>
    80008d14:	fff6069b          	addiw	a3,a2,-1
    80008d18:	0006881b          	sext.w	a6,a3
    80008d1c:	0ea5e863          	bltu	a1,a0,80008e0c <__memmove+0x108>
    80008d20:	00758713          	addi	a4,a1,7
    80008d24:	00a5e7b3          	or	a5,a1,a0
    80008d28:	40a70733          	sub	a4,a4,a0
    80008d2c:	0077f793          	andi	a5,a5,7
    80008d30:	00f73713          	sltiu	a4,a4,15
    80008d34:	00174713          	xori	a4,a4,1
    80008d38:	0017b793          	seqz	a5,a5
    80008d3c:	00e7f7b3          	and	a5,a5,a4
    80008d40:	10078863          	beqz	a5,80008e50 <__memmove+0x14c>
    80008d44:	00900793          	li	a5,9
    80008d48:	1107f463          	bgeu	a5,a6,80008e50 <__memmove+0x14c>
    80008d4c:	0036581b          	srliw	a6,a2,0x3
    80008d50:	fff8081b          	addiw	a6,a6,-1
    80008d54:	02081813          	slli	a6,a6,0x20
    80008d58:	01d85893          	srli	a7,a6,0x1d
    80008d5c:	00858813          	addi	a6,a1,8
    80008d60:	00058793          	mv	a5,a1
    80008d64:	00050713          	mv	a4,a0
    80008d68:	01088833          	add	a6,a7,a6
    80008d6c:	0007b883          	ld	a7,0(a5)
    80008d70:	00878793          	addi	a5,a5,8
    80008d74:	00870713          	addi	a4,a4,8
    80008d78:	ff173c23          	sd	a7,-8(a4)
    80008d7c:	ff0798e3          	bne	a5,a6,80008d6c <__memmove+0x68>
    80008d80:	ff867713          	andi	a4,a2,-8
    80008d84:	02071793          	slli	a5,a4,0x20
    80008d88:	0207d793          	srli	a5,a5,0x20
    80008d8c:	00f585b3          	add	a1,a1,a5
    80008d90:	40e686bb          	subw	a3,a3,a4
    80008d94:	00f507b3          	add	a5,a0,a5
    80008d98:	06e60463          	beq	a2,a4,80008e00 <__memmove+0xfc>
    80008d9c:	0005c703          	lbu	a4,0(a1)
    80008da0:	00e78023          	sb	a4,0(a5)
    80008da4:	04068e63          	beqz	a3,80008e00 <__memmove+0xfc>
    80008da8:	0015c603          	lbu	a2,1(a1)
    80008dac:	00100713          	li	a4,1
    80008db0:	00c780a3          	sb	a2,1(a5)
    80008db4:	04e68663          	beq	a3,a4,80008e00 <__memmove+0xfc>
    80008db8:	0025c603          	lbu	a2,2(a1)
    80008dbc:	00200713          	li	a4,2
    80008dc0:	00c78123          	sb	a2,2(a5)
    80008dc4:	02e68e63          	beq	a3,a4,80008e00 <__memmove+0xfc>
    80008dc8:	0035c603          	lbu	a2,3(a1)
    80008dcc:	00300713          	li	a4,3
    80008dd0:	00c781a3          	sb	a2,3(a5)
    80008dd4:	02e68663          	beq	a3,a4,80008e00 <__memmove+0xfc>
    80008dd8:	0045c603          	lbu	a2,4(a1)
    80008ddc:	00400713          	li	a4,4
    80008de0:	00c78223          	sb	a2,4(a5)
    80008de4:	00e68e63          	beq	a3,a4,80008e00 <__memmove+0xfc>
    80008de8:	0055c603          	lbu	a2,5(a1)
    80008dec:	00500713          	li	a4,5
    80008df0:	00c782a3          	sb	a2,5(a5)
    80008df4:	00e68663          	beq	a3,a4,80008e00 <__memmove+0xfc>
    80008df8:	0065c703          	lbu	a4,6(a1)
    80008dfc:	00e78323          	sb	a4,6(a5)
    80008e00:	00813403          	ld	s0,8(sp)
    80008e04:	01010113          	addi	sp,sp,16
    80008e08:	00008067          	ret
    80008e0c:	02061713          	slli	a4,a2,0x20
    80008e10:	02075713          	srli	a4,a4,0x20
    80008e14:	00e587b3          	add	a5,a1,a4
    80008e18:	f0f574e3          	bgeu	a0,a5,80008d20 <__memmove+0x1c>
    80008e1c:	02069613          	slli	a2,a3,0x20
    80008e20:	02065613          	srli	a2,a2,0x20
    80008e24:	fff64613          	not	a2,a2
    80008e28:	00e50733          	add	a4,a0,a4
    80008e2c:	00c78633          	add	a2,a5,a2
    80008e30:	fff7c683          	lbu	a3,-1(a5)
    80008e34:	fff78793          	addi	a5,a5,-1
    80008e38:	fff70713          	addi	a4,a4,-1
    80008e3c:	00d70023          	sb	a3,0(a4)
    80008e40:	fec798e3          	bne	a5,a2,80008e30 <__memmove+0x12c>
    80008e44:	00813403          	ld	s0,8(sp)
    80008e48:	01010113          	addi	sp,sp,16
    80008e4c:	00008067          	ret
    80008e50:	02069713          	slli	a4,a3,0x20
    80008e54:	02075713          	srli	a4,a4,0x20
    80008e58:	00170713          	addi	a4,a4,1
    80008e5c:	00e50733          	add	a4,a0,a4
    80008e60:	00050793          	mv	a5,a0
    80008e64:	0005c683          	lbu	a3,0(a1)
    80008e68:	00178793          	addi	a5,a5,1
    80008e6c:	00158593          	addi	a1,a1,1
    80008e70:	fed78fa3          	sb	a3,-1(a5)
    80008e74:	fee798e3          	bne	a5,a4,80008e64 <__memmove+0x160>
    80008e78:	f89ff06f          	j	80008e00 <__memmove+0xfc>
	...
