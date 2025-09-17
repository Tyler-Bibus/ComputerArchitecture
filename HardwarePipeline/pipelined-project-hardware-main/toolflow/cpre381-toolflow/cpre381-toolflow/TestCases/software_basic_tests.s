.data
array: .word 10, 20, 30, 40
msg: .asciiz "Test complete\n"

.text
.globl main

main:
    # Initialize stack pointer
    lui $sp, 0x7fff
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    ori $sp, $sp, 0xfffc       # Set $sp to 0x7ffffffc
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    addiu $sp, $sp, -8         # Allocate stack space

    # Test li (expanded to lui + addiu)
    lui $t0, 0x0000
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    addiu $t0, $t0, 5          # $t0 = 5

    # Test addi
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)
    addi $t1, $t0, 10          # $t1 = $t0 + 10 = 15

    # Test addiu
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)
    addiu $t2, $t0, -5         # $t2 = $t0 - 5 = 0

    # Test andi
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)
    andi $t3, $t0, 3           # $t3 = $t0 & 3 = 1

    # Test ori

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    ori $t4, $t0, 8            # $t4 = $t0 | 8 = 13

    # Test slti

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    slti $t5, $t0, 7           # $t5 = ($t0 < 7) ? 1 : 0 = 1

    # Test lui
    lui $t6, 0x1234            # $t6 = 0x12340000

    # Test lw
    #lw $s0, array($zero)       # $s0 = array[0] = 10

    #sll $zero, $zero, 0        # NOP (data hazard)
    #sll $zero, $zero, 0        # NOP (data hazard)

    # Test lh
    #lh $s1, array($zero)       # $s1 = halfword at array[0] = 10

    #sll $zero, $zero, 0        # NOP (data hazard)
    #sll $zero, $zero, 0        # NOP (data hazard)

    # Test lhu
    #lhu $s2, array($zero)      # $s2 = unsigned halfword at array[0] = 10

    #sll $zero, $zero, 0        # NOP (data hazard)
    #sll $zero, $zero, 0        # NOP (data hazard)

    # Test lb
    #lb $s3, array($zero)       # $s3 = byte at array[0] = 10

    #sll $zero, $zero, 0        # NOP (data hazard)
    #sll $zero, $zero, 0        # NOP (data hazard)

    # Test lbu
    #lbu $s4, array($zero)      # $s4 = unsigned byte at array[0] = 10

    #sll $zero, $zero, 0        # NOP (data hazard)
    #sll $zero, $zero, 0        # NOP (data hazard)

    # Test sw
    #sw $s0, 4($sp)             # Store $s0 at $sp+4

    # Test sll
    sll $s7, $t0, 2            # $s7 = $t0 << 2 = 20

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test add
    add $t7, $t0, $t1          # $t7 = $t0 + $t1 = 5 + 15 = 20

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test addu
    addu $s5, $t1, $t2         # $s5 = $t1 + $t2 = 15 + 0 = 15

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test and
    and $s6, $t1, $t2          # $s6 = $t1 & $t2 = 15 & 0 = 0

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test nor
    nor $t8, $t1, $t2          # $t8 = ~($t1 | $t2) = ~(15 | 0) = 0xFFFFFFF0

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test or
    or $t9, $t1, $t2           # $t9 = $t1 | $t2 = 15 | 0 = 15

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test slt
    slt $v0, $t1, $t2          # $v0 = ($t1 < $t2) ? 1 : 0 = (15 < 0) ? 0

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test srl
    srl $v1, $t1, 1            # $v1 = $t1 >> 1 = 15 >> 1 = 7

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test sub
    sub $s0, $t1, $t2          # $s0 = $t1 - $t2 = 15 - 0 = 15

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test subu
    subu $s1, $t1, $t2         # $s1 = $t1 - $t2 = 15 - 0 = 15

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test sra
    sra $s2, $t1, 1            # $s2 = $t1 >> 1 (arithmetic) = 15 >> 1 = 7
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)

    # Test xor
    xor $s3, $t1, $t2          # $s3 = $t1 ^ $t2 = 15 ^ 0 = 15
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)

    # Test sllv
    sllv $s4, $t0, $t1         # $s4 = $t0 << $t1 = 5 << 15

    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

    # Test srlv
    srlv $t0, $t0, $t1         # $t0 = $t0 >> $t1 = 5 >> 15
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)

    # Test srav
    srav $t1, $t0, $t1         # $t1 = $t0 >> $t1 (arithmetic)
    sll $zero, $zero, 0        # NOP (data hazard)

    sll $zero, $zero, 0        # NOP (data hazard)

    # Test beq
    beq $t0, $t0, skip         # Branch if $t0 == $t0 (always taken)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)

skip:
    # Test bne
    bne $t0, $t1, cont         # Branch if $t0 != $t1 (taken)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)

cont:
    # Test jal
    jal subroutine             # Call subroutine
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

    # Test j
    j done                     # Jump to done
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

subroutine:
    # Test jr
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

done:
    addiu $sp, $sp, 8          # Deallocate stack space
    halt                       # Stop execution
