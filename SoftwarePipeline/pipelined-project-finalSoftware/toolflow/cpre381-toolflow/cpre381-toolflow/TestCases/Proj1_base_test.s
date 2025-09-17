.data
array:  .word 10, 20, 30, 40

.text
.globl main

main:
    li $t0, 5          # Load immediate value into t0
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
    sw $s0, 4($sp)     # Store word

    beq $t0, $t1, skip # Branch if equal
    bne $t0, $t1, cont # Branch if not equal

skip:
    j done             # Jump
cont:
    jal subroutine     # Jump and link

done:
    jr $ra             # Jump register

subroutine:
    sll $a0, $t0, 2    # Shift left logical
    add $a1, $t0, $t1  # Add
    addu $a2, $t1, $t2 # Add unsigned
    and $a3, $t1, $t2  # AND
    nor $a4, $t1, $t2  # NOR
    or $a5, $t1, $t2   # OR
    slt $a6, $t1, $t2  # Set less than
    srl $a7, $t1, 1    # Shift right logical
    sub $v0, $t1, $t2  # Subtract
    subu $v1, $t1, $t2 # Subtract unsigned
    sra $t7, $t1, 1    # Shift right arithmetic
    xor $t8, $t1, $t2  # XOR
    sllv $t9, $t0, $t1 # Shift left logical variable
    srlv $s5, $t0, $t1 # Shift right logical variable
    srav $s6, $t0, $t1 # Shift right arithmetic variable
    jr $ra             # Return
