.data
msg: .asciiz "Recursion depth reached\n"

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
    ori $sp, $sp, 0xfffc       # Add lower 16 bits (-4)
    lui $t0, 0x0000            # Load upper 16 bits of 5 (0)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    addiu $t0, $t0, 5          # Add lower 16 bits (5)
    jal func1                  # Call first function
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j done                     # Jump to done
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

done:
    halt                       # Halt the program

func1:
    addi $sp, $sp, -8          # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sw $ra, 4($sp)             # Save return address
    sw $t0, 0($sp)             # Save counter
    addi $t0, $t0, -1          # Decrement counter
    bne $t0, $zero, call_next  # If counter != 0, call next function
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    j base_case                # Jump to base case
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

call_next:
    jal func2                  # Call next function
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j return_func1             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

base_case:
    j return_func1             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

return_func1:
    lw $t0, 0($sp)             # Restore counter
    lw $ra, 4($sp)             # Restore return address
    addi $sp, $sp, 8           # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

func2:
    addi $sp, $sp, -8          # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sw $ra, 4($sp)             # Save return address
    sw $t0, 0($sp)             # Save counter
    addi $t0, $t0, -1          # Decrement counter
    bne $t0, $zero, call_func3 # If counter != 0, call next function
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    j return_func2             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

call_func3:
    jal func3                  # Call next function
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j return_func2             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

return_func2:
    lw $t0, 0($sp)             # Restore counter
    lw $ra, 4($sp)             # Restore return address
    addi $sp, $sp, 8           # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

func3:
    addi $sp, $sp, -8          # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sw $ra, 4($sp)             # Save return address
    sw $t0, 0($sp)             # Save counter
    addi $t0, $t0, -1          # Decrement counter
    bne $t0, $zero, call_func4 # If counter != 0, call next function
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    j return_func3             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

call_func4:
    jal func4                  # Call next function
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j return_func3             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

return_func3:
    lw $t0, 0($sp)             # Restore counter
    lw $ra, 4($sp)             # Restore return address
    addi $sp, $sp, 8           # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

func4:
    addi $sp, $sp, -8          # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sw $ra, 4($sp)             # Save return address
    sw $t0, 0($sp)             # Save counter
    addi $t0, $t0, -1          # Decrement counter
    bne $t0, $zero, call_func5 # If counter != 0, call next function
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    sll $zero, $zero, 0        # NOP (branch delay)
    j return_func4             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

call_func5:
    jal func5                  # Call next function
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    j return_func4             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

return_func4:
    lw $t0, 0($sp)             # Restore counter
    lw $ra, 4($sp)             # Restore return address
    addi $sp, $sp, 8           # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

func5:
    addi $sp, $sp, -8          # Allocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sw $ra, 4($sp)             # Save return address
    sw $t0, 0($sp)             # Save counter
    addi $t0, $t0, -1          # Decrement counter
    j return_func5             # Jump to return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)

return_func5:
    lw $t0, 0($sp)             # Restore counter
    lw $ra, 4($sp)             # Restore return address
    addi $sp, $sp, 8           # Deallocate stack space
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    sll $zero, $zero, 0        # NOP (data hazard for jr)
    jr $ra                     # Return
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)
    sll $zero, $zero, 0        # NOP (jump delay)        
