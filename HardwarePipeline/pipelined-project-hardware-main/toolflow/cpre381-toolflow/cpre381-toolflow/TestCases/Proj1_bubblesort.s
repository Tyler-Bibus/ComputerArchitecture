.data
array: .word 5, 2, 9, 1, 5, 6  # Sample array
n: .word 6  # Number of elements
newline: .asciiz "\n"

.text
.globl main

main:
    lasw $a0, array   # Load array address
    li $sp, 0x7ffffffc # Initialize stack pointer to 0x7ffffffc
    lw $a1, n       # Load array size
    jal bubble_sort # Call bubble sort
    j print_array   # Print sorted array

bubble_sort:

    addiu $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)      # Save return address
    sw $s0, 0($sp)      # Save s0

    move $s0, $a1       # Copy n to s0 (array length)
    addi $s0, $s0, -1   # Outer loop (n-1 iterations)

outer_loop:
    li $t0, 0           # i = 0
    add $t1, $zero, $s0 # t1 = n-1
    beq $t0, $t1, done_sort # If i == n-1, done

    lasw $t2, array       # Load array base address
    addi $t3, $t1, -1   # Inner loop limit

inner_loop:
    lw $t4, 0($t2)      # Load array[i]
    lw $t5, 4($t2)      # Load array[i+1]
    slt $t6, $t5, $t4   # If array[i] > array[i+1]
    beq $t6, $zero, no_swap

    sw $t4, 4($t2)      # Swap array[i] and array[i+1]
    sw $t5, 0($t2)

no_swap:
    addi $t2, $t2, 4    # Move to next element
    addi $t0, $t0, 1    # i++
    blt $t0, $t3, inner_loop # Continue inner loop

    addi $s0, $s0, -1   # Decrease outer loop counter
    j outer_loop        # Repeat outer loop

done_sort:
    lw $s0, 0($sp)      # Restore s0
    lw $ra, 4($sp)      # Restore return address
    addiu $sp, $sp, 8   # Deallocate stack space
    jr $ra              # Return

print_array:
    lasw $a0, array
    lw $a1, n
    li $t0, 0

print_loop:
    lw $a0, 0($a0)
    li $v0, 1
    syscall
    li $v0, 4
    lasw $a0, newline
    syscall
    addi $a0, $a0, 4
    addi $t0, $t0, 1
    blt $t0, $a1, print_loop

    li $v0, 10
    syscall

halt
