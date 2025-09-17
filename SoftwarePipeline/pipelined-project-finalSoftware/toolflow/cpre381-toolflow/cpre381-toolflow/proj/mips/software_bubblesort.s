.data
array: .word 5, 2, 9, 1, 5, 6  # Sample array
n: .word 6  # Number of elements
newline: .asciiz "\n"

.text
.globl main

main:
    lasw $a0, array   # Load array address
    lui $sp, 0x7fff # Initialize stack pointer to 0x7ffffffc
    lw $a1, n       # Load array size
    sll $0, $0, 0  #NOP
    ori $sp, $sp, 0xfffc
    jal bubble_sort # Call bubble sort
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    j print_array   # Print sorted array
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP

bubble_sort:

    addiu $sp, $sp, -8  # Allocate stack space
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sw $ra, 4($sp)      # Save return address
    sw $s0, 0($sp)      # Save s0
    move $s0, $a1       # Copy n to s0 (array length)
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    addi $s0, $s0, -1   # Outer loop (n-1 iterations)

outer_loop:
    lui $t0, 0           # i = 0
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    add $t1, $zero, $s0 # t1 = n-1
    lasw $t2, array       # Load array base address
    beq $t0, $t1, done_sort # If i == n-1, done
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    addi $t3, $t1, -1   # Inner loop limit

inner_loop:
    lw $t4, 0($t2)      # Load array[i]
    lw $t5, 4($t2)      # Load array[i+1]
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    slt $t6, $t5, $t4   # If array[i] > array[i+1]
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    beq $t6, $zero, no_swap
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sw $t4, 4($t2)      # Swap array[i] and array[i+1]
    sw $t5, 0($t2)

no_swap:
    addi $t2, $t2, 4    # Move to next element
    addi $t0, $t0, 1    # i++
    #blt $t0, $t3, inner_loop # Continue inner loop
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    slt $1, $t0, $t3
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    bne $1, $0, inner_loop
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    addi $s0, $s0, -1   # Decrease outer loop counter
    j outer_loop        # Repeat outer loop
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP

done_sort:
    lw $s0, 0($sp)      # Restore s0
    lw $ra, 4($sp)      # Restore return address
    addiu $sp, $sp, 8   # Deallocate stack space
    sll $0, $0, 0  #NOP
    jr $ra              # Return
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP

print_array:
    la $a0, array
    lw $a1, n
    lui $t0, 0

print_loop:
    lw $a0, 0($a0)
    addiu $v0, $0, 1
    syscall
    sll $0, $0, 0  #NOP
    addiu $v0, $0, 4
    lasw $a0, newline
    syscall
    addi $t0, $t0, 1
    addi $a0, $a0, 4
    sll $0, $0, 0  #NOP
    #blt $t0, $a1, print_loop
    slt $1, $t0, $a1
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    bne $1, $0, print_loop
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP
    sll $0, $0, 0  #NOP

    addiu $v0, $0, 10
    syscall

halt
