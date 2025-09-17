.data
array: .word 10, 20, 30, 40
msg: .asciiz "Test complete\n"

.text
.globl main

main:
    # Initialize stack pointer
    lui $sp, 0x7fff
    ori $sp, $sp, 0xfffc       # Set $sp to 0x7ffffffc
    addiu $sp, $sp, -8         # Allocate stack space

    # Test li (expanded to lui + addiu)
    lui $t0, 0x0000
    addiu $t0, $t0, 5          # $t0 = 5

    # test addiu with -1
    addiu $t4, $0, -1

    # Test addi
    addi $t1, $t0, 10          # $t1 = $t0 + 10 = 15

    # Test addiu
    addiu $t2, $t0, -5         # $t2 = $t0 - 5 = 0

    # Test andi
    andi $t3, $t0, 3           # $t3 = $t0 & 3 = 1

    # Test ori
    ori $t4, $t0, 8            # $t4 = $t0 | 8 = 13

    # Test slti
    slti $t5, $t0, 7           # $t5 = ($t0 < 7) ? 1 : 0 = 1

    # Test lui
    lui $t6, 0x1234            # $t6 = 0x12340000

    # Test sll
    sll $s7, $t0, 2            # $s7 = $t0 << 2 = 20

    # Test add
    add $t7, $t0, $t1          # $t7 = $t0 + $t1 = 5 + 15 = 20

    # Test addu
    addu $s5, $t1, $t2         # $s5 = $t1 + $t2 = 15 + 0 = 15

    # Test and
    and $s6, $t1, $t2          # $s6 = $t1 & $t2 = 15 & 0 = 0

    # Test nor
    nor $t8, $t1, $t2          # $t8 = ~($t1 | $t2) = ~(15 | 0) = 0xFFFFFFF0

    # Test or
    or $t9, $t1, $t2           # $t9 = $t1 | $t2 = 15 | 0 = 15

    # Test slt
    slt $v0, $t1, $t2          # $v0 = ($t1 < $t2) ? 1 : 0 = (15 < 0) ? 0

    # Test srl
    srl $v1, $t1, 1            # $v1 = $t1 >> 1 = 15 >> 1 = 7

    # Test sub
    sub $s0, $t1, $t2          # $s0 = $t1 - $t2 = 15 - 0 = 15

    # Test subu
    subu $s1, $t1, $t2         # $s1 = $t1 - $t2 = 15 - 0 = 15

    # Test sra
    sra $s2, $t1, 1            # $s2 = $t1 >> 1 (arithmetic) = 15 >> 1 = 7

    # Test xor
    xor $s3, $t1, $t2          # $s3 = $t1 ^ $t2 = 15 ^ 0 = 15

    # Test sllv
    sllv $s4, $t0, $t1         # $s4 = $t0 << $t1 = 5 << 15

    # Test srlv
    srlv $t0, $t0, $t1         # $t0 = $t0 >> $t1 = 5 >> 15

    # Test srav
    srav $t1, $t0, $t1         # $t1 = $t0 >> $t1 (arithmetic)


    # Test lh
    lh $s1, array($zero)       # $s1 = halfword at array[0] = 10


    # Test lhu
    lhu $s2, array($zero)      # $s2 = unsigned halfword at array[0] = 10


    # Test lb
    lb $s3, array($zero)       # $s3 = byte at array[0] = 10


    # Test lbu
    lbu $s4, array($zero)      # $s4 = unsigned byte at array[0] = 10

    # Test lw
    lw $s0, array($zero)       # $s0 = array[0] = 10

    addi $s0, $s0, 24

    addu $t0, $0, $sp

    lasw $t0, array

    # Test sw
    sw $s0, 4($t0)             # Store $s0 at $sp+4

    lw $t1, 4($t0)

    # Test sw
    sw $t1, 4($sp)             # Store $s0 at $sp+4

    lw $s0, 4($sp)

    # Test sw
    sw $t1, 4($sp)             # Store $s0 at $sp+4

    lw $s0, 4($sp)



    # Test beq
    beq $t0, $t0, skip         # Branch if $t0 == $t0 (always taken)


skip:
    # Test bne
    bne $t0, $t1, cont         # Branch if $t0 != $t1 (taken)


cont:
    # Test jal
    jal subroutine             # Call subroutine


    # Test j
    j done                     # Jump to done


subroutine:
    # Test jr
    # Test li (expanded to lui + addiu)
    lui $t0, 0x0000
    addiu $t0, $t0, 5          # $t0 = 5

    # test addiu with -1
    addiu $t4, $0, -1

    # Test addi
    addi $t1, $t0, 10          # $t1 = $t0 + 10 = 15

    # Test addiu
    addiu $t2, $t0, -5         # $t2 = $t0 - 5 = 0

    # Test andi
    andi $t3, $t0, 3           # $t3 = $t0 & 3 = 1

    # Test ori
    ori $t4, $t0, 8            # $t4 = $t0 | 8 = 13

    # Test slti
    slti $t5, $t0, 7           # $t5 = ($t0 < 7) ? 1 : 0 = 1

    # Test lui
    lui $t6, 0x1234            # $t6 = 0x12340000

    # Test sll
    sll $s7, $t0, 2            # $s7 = $t0 << 2 = 20

    # Test add
    add $t7, $t0, $t1          # $t7 = $t0 + $t1 = 5 + 15 = 20

    # Test addu
    addu $s5, $t1, $t2         # $s5 = $t1 + $t2 = 15 + 0 = 15

    # Test and
    and $s6, $t1, $t2          # $s6 = $t1 & $t2 = 15 & 0 = 0

    # Test nor
    nor $t8, $t1, $t2          # $t8 = ~($t1 | $t2) = ~(15 | 0) = 0xFFFFFFF0

    # Test or
    or $t9, $t1, $t2           # $t9 = $t1 | $t2 = 15 | 0 = 15

    # Test slt
    slt $v0, $t1, $t2          # $v0 = ($t1 < $t2) ? 1 : 0 = (15 < 0) ? 0

    # Test srl
    srl $v1, $t1, 1            # $v1 = $t1 >> 1 = 15 >> 1 = 7

    # Test sub
    sub $s0, $t1, $t2          # $s0 = $t1 - $t2 = 15 - 0 = 15

    # Test subu
    subu $s1, $t1, $t2         # $s1 = $t1 - $t2 = 15 - 0 = 15

    # Test sra
    sra $s2, $t1, 1            # $s2 = $t1 >> 1 (arithmetic) = 15 >> 1 = 7

    # Test xor
    xor $s3, $t1, $t2          # $s3 = $t1 ^ $t2 = 15 ^ 0 = 15

    # Test sllv
    sllv $s4, $t0, $t1         # $s4 = $t0 << $t1 = 5 << 15

    # Test srlv
    srlv $t0, $t0, $t1         # $t0 = $t0 >> $t1 = 5 >> 15

    # Test srav
    srav $t1, $t0, $t1         # $t1 = $t0 >> $t1 (arithmetic)


    # Test lh
    lh $s1, array($zero)       # $s1 = halfword at array[0] = 10


    # Test lhu
    lhu $s2, array($zero)      # $s2 = unsigned halfword at array[0] = 10


    # Test lb
    lb $s3, array($zero)       # $s3 = byte at array[0] = 10


    # Test lbu
    lbu $s4, array($zero)      # $s4 = unsigned byte at array[0] = 10
    addu $t0, $0, $sp

    lasw $t0, array

    # Test sw
    sw $s0, 4($t0)             # Store $s0 at $sp+4

    lw $t1, 4($t0)

    # Test sw
    sw $t1, 4($sp)             # Store $s0 at $sp+4

    lw $s0, 4($sp)

    # Test sw
    sw $t1, 4($sp)             # Store $s0 at $sp+4

    lw $s0, 4($sp)

    jr $ra                     # Return


done:
    addiu $sp, $sp, 8          # Deallocate stack space

    halt                       # Stop execution
