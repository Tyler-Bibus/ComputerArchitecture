#
# Topological sort using an adjacency matrix. Maximum 4 nodes.
# 
# The expected output of this program is that the 1st 4 addresses of the data segment
# are [4,0,3,2]. should take ~2000 cycles in a single cycle procesor.
#

.data
res:
	.word -1-1-1-1
nodes:
        .byte   97 # a
        .byte   98 # b
        .byte   99 # c
        .byte   100 # d
adjacencymatrix:
        .word   6
        .word   0
        .word   0
        .word   3
visited:
	.byte 0 0 0 0
res_idx:
        .word   3
.text
	lui $sp, 0x1001
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	ori $sp, $sp, 0x1000
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	andi $fp, $0, 0
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	lasw $ra pump
	j main # jump to the starting location
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
pump:
	halt


main:
        addiu   $sp,$sp,-40 # MAIN
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $31,36($sp)
        sw      $fp,32($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        add    	$fp,$sp,$zero
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $0,24($fp)
        j       main_loop_control
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

main_loop_body:
        lw      $4,24($fp)
        lasw 	$ra, trucks
        j     is_visited
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        trucks:

        xori    $2,$2,0x1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        andi    $2,$2,0x00ff
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq     $2,$0,kick
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

        lw      $4,24($fp)
        lasw 	$ra, billowy
        j     	topsort
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        billowy:

kick:
        lw      $2,24($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,24($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
main_loop_control:
        lw      $2,24($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slti     $2,$2, 4
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq	$2, $zero, hew # beq, j to simulate bne 
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j       main_loop_body
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        hew:
        sw      $0,28($fp)
        j       welcome
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

wave:
        lw      $2,28($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,28($fp)
welcome:
        lw      $2,28($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slti    $2,$2,4
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        xori	$2,$2,1 # xori 1, beq to simulate bne where val in [0,1]
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq     $2,$0,wave
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

        move    $2,$0
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $31,36($sp)
        lw      $fp,32($sp)
        addiu   $sp,$sp,40
        jr       $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        
interest:
        lw      $4,24($fp)
        lasw	$ra, new
        j	is_visited
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	new:
        xori    $2,$2,0x1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        andi    $2,$2,0x00ff
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq     $2,$0,tasteful
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

        lw      $4,24($fp)
        lasw	$ra, partner
        j     	topsort
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        partner:

tasteful:
        addiu   $2,$fp,28
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
        move    $4,$2
        lasw	$ra, badge
        j     next_edge
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        badge:
        sw      $2,24($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        
turkey:
        lw      $3,24($fp)

	lui $2, 0xFFFF
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	ori $2, $2, 0xFFFF
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq	$3,$2,telling # beq, j to simulate bne
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j	interest
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        telling:
	lasw 	$v0, res_idx
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	lw	$v0, 0($v0)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $4,$2,-1   ################################### addiu $4 $2 -1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lasw 	$3, res_idx
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw 	$4, 0($3)
        lasw	$4, res
        #lui     $3,%hi(res_idx)
        #sw      $4,%lo(res_idx)($3)
        #lui     $4,%hi(res)
        sll     $3,$2,2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        srl	$3,$3,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sra	$3,$3,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sll     $3,$3,2
       
       	xor	$at, $ra, $2 # does nothing 
        nor	$at, $ra, $2 # does nothing 
        
        lasw	$2, res
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        andi	$at, $2, 0xffff # -1 will sign extend (according to assembler), but 0xffff won't
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addu 	$2, $4, $at
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addu    $2,$3,$2
        lw      $3,48($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $3,0($2)
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $31,44($sp)
        lw      $fp,40($sp)
        addiu   $sp,$sp,48
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
   
topsort:
        addiu   $sp,$sp,-48
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $31,44($sp)
        sw      $fp,40($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $fp,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,48($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $4,48($fp)
        lasw	$ra, verse
        j	mark_visited
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        verse:

        addiu   $2,$fp,28
        lw      $5,48($fp)
	sll $0, $0, 0  #NOP
        move    $4,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lasw 	$ra, joyous
        j	iterate_edges
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        joyous:

        addiu   $2,$fp,28
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $4,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lasw	$ra, whispering
        j     	next_edge
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        whispering:

        sw      $2,24($fp)
        j       turkey
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

iterate_edges:
        addiu   $sp,$sp,-24
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $fp,20($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $fp,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        subu	$at, $fp, $sp
        sw      $4,24($fp)
        sw      $5,28($fp)
        lw      $2,28($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
        sw      $0,12($fp)
	sll $0, $0, 0  #NOP
        lw      $2,24($fp)
        lw      $4,8($fp)
        lw      $3,12($fp)
	sll $0, $0, 0  #NOP
        sw      $4,0($2)
        sw      $3,4($2)
        lw      $2,24($fp)
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $fp,20($sp)
        addiu   $sp,$sp,24
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        
next_edge:
        addiu   $sp,$sp,-32
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $31,28($sp)
        sw      $fp,24($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        add	$fp,$zero,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,32($fp)
        j       waggish
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

snail:
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $3,0($2)
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,4($2)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $5,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $4,$3
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lasw	$ra,induce
        j       has_edge
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        induce:
        beq     $2,$0,quarter
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,4($2)
	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $4,$2,1
        lw      $3,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,4($3)
        j       cynical
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP


quarter:
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,4($2)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $3,$2,1
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $3,4($2)

waggish:
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,4($2)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slti    $2,$2,4
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq	$2,$zero,mark # beq, j to simulate bne 
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j	snail
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        mark:
	lui $2, 0xFFFF
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	ori $2, $2, 0xFFFF
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

cynical:
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $31,28($sp)
        lw      $fp,24($sp)
        addiu   $sp,$sp,32
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
has_edge:
        addiu   $sp,$sp,-32
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $fp,28($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $fp,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,32($fp)
        sw      $5,36($fp)
        lasw      $2,adjacencymatrix
        lw      $3,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sll     $3,$3,2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addu    $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,0($2)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,16($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	lui $2, 0x0000
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	ori $2, $2, 0x0001
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       measley
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

look:
        lw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sll     $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,12($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,12($fp)
measley:
        lw      $3,12($fp)
        lw      $2,36($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slt     $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq     $2,$0,experience # beq, j to simulate bne 
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j 	look
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
       	experience:
        lw      $3,8($fp)
        lw      $2,16($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        and     $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slt     $2,$0,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        andi    $2,$2,0x00ff
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $fp,28($sp)
        addiu   $sp,$sp,32
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        
mark_visited:
        addiu   $sp,$sp,-32
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $fp,28($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $fp,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,32($fp)
	lui $2, 0x0000
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	ori $2, $2, 0x0001
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       recast
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

example:
        lw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sll     $2,$2,8
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,12($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,12($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
recast:
        lw      $3,12($fp)
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slt     $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq	$2,$zero,pat # beq, j to simulate bne
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j	example
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        pat:

       	lasw	$2, visited
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,16($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,16($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $3,0($2)
        lw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        or      $3,$3,$2
        lw      $2,16($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $3,0($2)
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $fp,28($sp)
        addiu   $sp,$sp,32
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        
is_visited:
        addiu   $sp,$sp,-32
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $fp,28($sp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        move    $fp,$sp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $4,32($fp)
        ori     $2,$zero,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       evasive
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP

justify:
        lw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sll     $2,$2,8
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,12($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        addiu   $2,$2,1
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,12($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
evasive:
        lw      $3,12($fp)
        lw      $2,32($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slt     $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        beq	$2,$0,representitive # beq, j to simulate bne
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        j     	justify
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        representitive:

        lasw	$2,visited
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $2,0($2)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        sw      $2,16($fp)
        lw      $3,16($fp)
	sll $0, $0, 0  #NOP
        lw      $2,8($fp)
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        and     $2,$3,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        slt     $2,$0,$2
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        andi    $2,$2,0x00ff
        move    $sp,$fp
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
        lw      $fp,28($sp)
        addiu   $sp,$sp,32
        jr      $ra
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
	sll $0, $0, 0  #NOP
    	sll $0, $0, 0  #NOP
