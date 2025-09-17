.data

.text
.globl main

main:
    lui $t1, 0x7FFF
    sll $zero, $zero, 0        # NOP 
    sll $zero, $zero, 0        # NOP 
    addu $t2, $t1, $0         # Test consuming data hazard

halt

