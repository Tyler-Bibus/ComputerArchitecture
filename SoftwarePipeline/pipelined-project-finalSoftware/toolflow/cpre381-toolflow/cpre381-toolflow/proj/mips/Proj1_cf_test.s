.data
msg: .asciiz "Recursion depth reached\n"

.text
.globl main

main:
    li $sp, 0x7ffffffc   # Initialize stack pointer to a high memory address
    li $t0, 5          # Set recursion depth
    jal func1          # Call first function
    j done             # Jump to done

done:
    halt               # Halt the program (replaces jr $ra to ensure termination)

func1:
    addi $sp, $sp, -8  # Allocate stack space (8 bytes for ra and t0)
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    bne $t0, $zero, call_next # If counter != 0, call next function
    j base_case        # Otherwise, jump to base case

call_next:
    jal func2          # Call next function
    j return_func1     # Jump to return

base_case:
    j return_func1     # Jump to return (base case does nothing special)

return_func1:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return

func2:
    addi $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    bne $t0, $zero, call_func3 # If counter != 0, call next function
    j return_func2     # Otherwise, return

call_func3:
    jal func3          # Call next function
    j return_func2     # Jump to return

return_func2:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return

func3:
    addi $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    bne $t0, $zero, call_func4 # If counter != 0, call next function
    j return_func3     # Otherwise, return

call_func4:
    jal func4          # Call next function
    j return_func3     # Jump to return

return_func3:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return

func4:
    addi $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    bne $t0, $zero, call_func5 # If counter != 0, call next function
    j return_func4     # Otherwise, return

call_func5:
    jal func5          # Call next function
    j return_func4     # Jump to return

return_func4:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return

func5:
    addi $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    j return_func5     # Always return (base case for deepest function)

return_func5:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return
