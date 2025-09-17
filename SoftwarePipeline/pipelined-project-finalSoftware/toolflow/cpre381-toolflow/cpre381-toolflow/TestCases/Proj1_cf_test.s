.data
msg: .asciiz "Recursion depth reached\n"

.text
.globl main

main:
    li $t0, 5          # Set recursion depth
    jal func1          # Call first function
    j done             # Jump to done

done:
    jr $ra             # Return

func1:
    addi $sp, $sp, -8  # Allocate stack space
    sw $ra, 4($sp)     # Save return address
    sw $t0, 0($sp)     # Save counter
    addi $t0, $t0, -1  # Decrement counter
    bne $t0, $zero, call_next # If counter != 0, call next function
    j base_case        # Otherwise, jump to base case

call_next:
    jal func2          # Call next function
    j return_func1     # Jump to return

base_case:
    j return_func1

return_func1:
    lw $t0, 0($sp)     # Restore counter
    lw $ra, 4($sp)     # Restore return address
    addi $sp, $sp, 8   # Deallocate stack space
    jr $ra             # Return

func2:
    addi $sp, $sp, -8  
    sw $ra, 4($sp)    
    sw $t0, 0($sp)    
    addi $t0, $t0, -1  
    bne $t0, $zero, call_func3 
    j return_func2

call_func3:
    jal func3          
    j return_func2

return_func2:
    lw $t0, 0($sp)    
    lw $ra, 4($sp)    
    addi $sp, $sp, 8   
    jr $ra             

func3:
    addi $sp, $sp, -8  
    sw $ra, 4($sp)    
    sw $t0, 0($sp)    
    addi $t0, $t0, -1  
    bne $t0, $zero, call_func4 
    j return_func3

call_func4:
    jal func4          
    j return_func3

return_func3:
    lw $t0, 0($sp)    
    lw $ra, 4($sp)    
    addi $sp, $sp, 8   
    jr $ra             

func4:
    addi $sp, $sp, -8  
    sw $ra, 4($sp)    
    sw $t0, 0($sp)    
    addi $t0, $t0, -1  
    bne $t0, $zero, call_func5 
    j return_func4

call_func5:
    jal func5          
    j return_func4

return_func4:
    lw $t0, 0($sp)    
    lw $ra, 4($sp)    
    addi $sp, $sp, 8   
    jr $ra             

func5:
    addi $sp, $sp, -8  
    sw $ra, 4($sp)    
    sw $t0, 0($sp)    
    addi $t0, $t0, -1  
    j return_func5

return_func5:
    lw $t0, 0($sp)    
    lw $ra, 4($sp)    
    addi $sp, $sp, 8   
    jr $ra             
