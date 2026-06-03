# Chapter 2 Assignment part 3 - Q3

.data

	a1:	.word	11, 21, 13, 32, 22
	a2:	.word	10, 32, 14, 19, 49
	a3:	.space	20
	SIZE: 	.word	5
	msg1:  	.asciiz	"a1 + a2 ="
	eoln:	.asciiz	"\n"
	
.text

#---MAIN FUNCTION:
	la 	$a1, a1
	la 	$a2, a2
	la 	$a3, a3
	ori 	$a0, $zero, 5	
	jal 	sum
	
	la 	$a3, a3
	ori 	$a0, $zero, 5	
	jal 	print
	
	# Finish program syscall:
	addi 	$v0, $0, 10
	syscall
#---MAIN FUNCTION END.

			
#---SUM FUNCTION:
sum:
	# Save values in parameters ($a0-$a3) into temporaries ($s0-$s3)
	add 	$s1, $a1, $zero
	add 	$s2, $a2, $zero
	add 	$s3, $a3, $zero
	add 	$s0, $a0, $zero
	
	ori 	$s4, $zero, 0
	
loop:
	sll 	$t5, $s4, 2
	
	add 	$t1, $s1, $t5
	add 	$t2, $s2, $t5
	add 	$t3, $s3, $t5
	
	bge	$s4, $s0, exit
	lw	$t6, 0($t1)
	lw	$t7, 0($t2)
	add	$t8, $t6, $t7
	sw	$t8, 0($t3)
	
	addi	$s4, $s4, 1
	j	loop
	
exit:
	jr 	$ra
#---SUM FUNCTION END.


#---PRINT FUNCTION:
print:
# PUSH VALUES 
	addi 	$sp, $sp, -4
    	sw   	$ra, 0($sp)

# Storing values constants before altered:
	add 	$s0, $a0, $zero
	add 	$s3, $a3, $zero	
	ori 	$s4, $zero, 0
	
	jal 	print_first
	
loop_print:
	sll 	$t5, $s4, 2	
	add 	$t3, $s3, $t5

	bge	$s4, $s0, exit_print
	lw	$t8, 0($t3)

	ori 	$a0, $zero, 32
	jal 	print_space
	
	ori 	$a0, $t8, 0
	jal 	print_int
	
	addi	$s4, $s4, 1
	j	loop_print
	
exit_print:
	jal 	print_last
	
# POP VALUES 
    	lw   	$ra, 0($sp)
    	addi 	$sp, $sp, 4
	
	jr 	$ra
#---PRINT FUNCTION END.
	
	
#---AUX PRINT FUNCTION:
print_first:
    	la 	$a0, msg1
   	li 	$v0, 4
   	syscall
  	jr 	$ra
  	
print_last:
	la 	$a0, eoln
   	li 	$v0, 4
   	syscall
	jr 	$ra
  	
print_space:
	ori 	$v0, $zero, 11
	syscall
	jr 	$ra

print_int:
	ori 	$v0, $zero, 1
	syscall
	jr 	$ra
#---AUX PRINT FUNCTION END.
