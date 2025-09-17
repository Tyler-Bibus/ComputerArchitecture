.data
array: .word 5, 2, 9, 1, 5, 6  # Sample array
n: .word 6  # Number of elements
newline: .asciiz "\n"

.text
.globl main

main:
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    lui $sp, 0x7fff            # Load upper 16 bits of 0x7ffffffc
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    ori $sp, $sp, 0xfffC       # Add lower 16 bits (-4)
    # la $a0, array (expanded)
    lui $a0, 0x1000
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    ori $a0, $a0, 0x0000       # $a0 = address of array
    #lw $a1, n($zero)           # Load array size
    lui $1, 0x1001
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    addu $1, $1, $0
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    lw $5, 0x18($1)
    jal bubble_sort            # Call bubble sort
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j print_array              # Print sorted array


bubble_sort:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    addiu $sp, $sp, -8         # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sw $ra, 4($sp)             # Save return address
    sw $s0, 0($sp)             # Save s0
    addu $s0, $a1, $zero       # Copy n to s0
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    addiu $s0, $s0, -1         # Outer loop (n-1 iterations)

outer_loop:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    # li $t0, 0 (expanded)
    addu $t0, $zero, $zero     # $t0 = 0
    addu $t1, $zero, $s0       # $t1 = n-1
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    beq $t0, $t1, done_sort    # If i == n-1, done
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    # la $t2, array (expanded)
    lui $t2, 0x1000
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    ori $t2, $t2, 0x0000       # $t2 = address of array
    addiu $t3, $t1, -1         # Inner loop limit
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)

inner_loop:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    lw $t4, 0($t2)             # Load array[i]
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    lw $t5, 4($t2)             # Load array[i+1]
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    slt $t6, $t5, $t4          # If array[i] > array[i+1]
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    beq $t6, $zero, no_swap    # Branch if no swap needed
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sw $t4, 4($t2)             # Swap array[i] and array[i+1]
    sw $t5, 0($t2)             # Complete swap

no_swap:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    addiu $t2, $t2, 4          # Move to next element
    addiu $t0, $t0, 1          # i++
    #blt $t0, $t3, inner_loop   # Continue inner loop
    slt $1, $8, $11
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    bne $1, $0, inner_loop
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    addiu $s0, $s0, -1         # Decrease outer loop counter
    j outer_loop               # Repeat outer loop
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

done_sort:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    lw $s0, 0($sp)             # Restore s0
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    lw $ra, 4($sp)             # Restore return address
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    addiu $sp, $sp, 8          # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

print_array:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    # la $a0, array (expanded)
    lui $a0, 0x1000
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    ori $a0, $a0, 0x0000       # $a0 = address of array
    #lw $a1, n($zero)           # Load array size
    lui $1, 0x1001
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    addu $1, $1, $0
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    lw $5, 0x18($1)
    addu $t0, $zero, $zero     # $t0 = 0

print_loop:
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    lw $a0, 0($a0)             # Load array element
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    addiu $v0, $zero, 1        # Syscall code for print_int
    syscall                    # Print integer
    addiu $v0, $zero, 4        # Syscall code for print_string
    # la $a0, newline (expanded)
    lui $a0, 0x1000
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    sll $zero, $zero, 0        # NOP (data hazard)
    ori $a0, $a0, 0x0018       # $a0 = address of newline
    syscall                    # Print newline
    addiu $a0, $a0, 4          # Move to next element
    addiu $t0, $t0, 1          # i++
    #blt $t0, $a1, print_loop   # Continue print loop
    slt $1, $8, $5
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    bne $1, $0, print_loop
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    addiu $v0, $zero, 10       # Syscall code for exit
    syscall                    # Exit
