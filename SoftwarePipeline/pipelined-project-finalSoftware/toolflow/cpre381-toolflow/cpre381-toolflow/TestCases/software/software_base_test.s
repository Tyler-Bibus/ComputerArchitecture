.data
array:  .word 10, 20, 30, 40

.text
.globl main

main:
    lui $sp, 0x7fff            # Load upper 16 bits of 0x7ffffffc
    sll $zero, $zero, 0        # NOP (data hazard for $sp)
    sll $zero, $zero, 0        # NOP (data hazard for $sp)
    ori $sp, $sp, 0xfffc       # Add lower 16 bits (-4)
    sll $zero, $zero, 0        # NOP (data hazard for $sp)
    sll $zero, $zero, 0        # NOP (data hazard for $sp)
    addiu $sp, $sp, -8         # Allocate stack space
    lui $t0, 0x0000            # Load upper 16 bits of 5 (0)
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    addiu $t0, $t0, 5          # Add lower 16 bits (5)
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    addi $t1, $t0, 10          # Add immediate
    addiu $t2, $t0, -5         # Add unsigned immediate (no hazard, $t0 already available)
    andi $t3, $t0, 3           # AND immediate (no hazard)
    ori $t4, $t0, 8            # OR immediate (no hazard)
    slti $t5, $t0, 7           # Set less than immediate (no hazard)
    lui $t6, 0x1234            # Load upper immediate (no hazard)
    lw $s0, array              # Load word
    sll $zero, $zero, 0        # NOP (data hazard for $s0)
    sll $zero, $zero, 0        # NOP (data hazard for $s0)
    lh $s1, array              # Load halfword (no hazard, independent)
    lhu $s2, array             # Load halfword unsigned (no hazard)
    lb $s3, array              # Load byte (no hazard)
    lbu $s4, array             # Load byte unsigned (no hazard)
    sw $s0, 4($sp)             # Store word (no hazard, $s0 read after 2 NOPs)
    beq $t0, $t1, skip         # Branch if equal
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    bne $t0, $t1, cont         # Branch if not equal
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)

skip:
    j done                     # Jump
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

cont:
    jal subroutine             # Jump and link
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

done:
    addiu $sp, $sp, 8          # Deallocate stack space
    halt                       # Stop execution

subroutine:
    sll $s7, $t0, 2            # Shift left logical (no hazard)
    add $t7, $t0, $t1          # Add (no hazard)
    addu $s5, $t1, $t2         # Add unsigned (no hazard)
    and $s6, $t1, $t2          # AND (no hazard)
    nor $t8, $t1, $t2          # NOR (no hazard)
    or $t9, $t1, $t2           # OR (no hazard)
    slt $v0, $t1, $t2          # Set less than (no hazard)
    srl $v1, $t1, 1            # Shift right logical (no hazard)
    sub $s0, $t1, $t2          # Subtract (no hazard)
    subu $s1, $t1, $t2         # Subtract unsigned (no hazard)
    sra $s2, $t1, 1            # Shift right arithmetic (no hazard)
    xor $s3, $t1, $t2          # XOR (no hazard)
    sllv $s4, $t0, $t1         # Shift left logical variable (no hazard)
    srlv $t0, $t0, $t1         # Shift right logical variable
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    sll $zero, $zero, 0        # NOP (data hazard for $t0)
    srav $t1, $t0, $t1         # Shift right arithmetic variable
    sll $zero, $zero, 0        # NOP (data hazard for $t1)
    sll $zero, $zero, 0        # NOP (data hazard for $t1)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
