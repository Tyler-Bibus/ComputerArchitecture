.data
array:  .word 10, 20, 30, 40

.text
.globl main

main:
    sll $zero, $zero, 0  # NOP
    sll $zero, $zero, 0  # NOP
    sll $zero, $zero, 0  # NOP
    addi $sp, $zero, 0x7fff   # Initialize stack pointer
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    sll $sp, $sp, 16       # Initialize stack pointer
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    ori $sp, $sp, 0xfffc   # Initialize stack pointer
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    addiu $sp, $sp, -8   # Allocate stack space (move down to avoid overlap)
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    addi $t0, $zero, 5          # Load immediate value into t0
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    addi $t1, $t0, 10  # Add immediate
    addiu $t2, $t0, -5 # Add unsigned immediate
    andi $t3, $t0, 3   # AND immediate
    ori $t4, $t0, 8    # OR immediate
    slti $t5, $t0, 7   # Set less than immediate
    lui $t6, 0x1234    # Load upper immediate

    lw $s0, array      # Load word
    lh $s1, array      # Load halfword
    lhu $s2, array     # Load halfword unsigned
    lb $s3, array      # Load byte
    lbu $s4, array     # Load byte unsigned
    sw $s0, 4($sp)     # Store word (now at a safe offset)

    beq $t0, $t1, skip # Branch if equal
    bne $t0, $t1, cont # Branch if not equal
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP

skip:
    j done             # Jump (skipped since beq fails)
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP

cont:
    jal subroutine     # Jump and link
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP

done:
    addiu $sp, $sp, 8  # Deallocate stack space (restore sp)
    halt               # Stop execution

subroutine:
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
sll $zero, $zero, 0  # NOP
    sll $s7, $t0, 2    # Shift left logical
    add $t7, $t0, $t1  # Add
    addu $s5, $t1, $t2 # Add unsigned
    and $s6, $t1, $t2  # AND
    nor $t8, $t1, $t2  # NOR
    or $t9, $t1, $t2   # OR
    slt $v0, $t1, $t2  # Set less than
    srl $v1, $t1, 1    # Shift right logical
    sub $s0, $t1, $t2  # Subtract
    subu $s1, $t1, $t2 # Subtract unsigned
    sra $s2, $t1, 1    # Shift right arithmetic
    xor $s3, $t1, $t2  # XOR
    sllv $s4, $t0, $t1 # Shift left logical variable
    srlv $t0, $t0, $t1 # Shift right logical variable
    srav $t1, $t0, $t1 # Shift right arithmetic variable
    jr $ra             # Return
