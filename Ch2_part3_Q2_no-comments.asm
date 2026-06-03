.data
	A: 	.word 5, 3, 2, 7, 1

.text

#---'MAIN' begin
	# Loading A[0] and length for 'SORT':
	la 	$a0, A
	ori 	$a1, $zero, 5		
	jal	sort
	
	# Loading A[0] and length for  'PRINT':
	la 	$a0, A
	ori 	$a1, $zero, 5
	jal print

	# Finish program syscall:
	addi 	$v0, $0, 10
	syscall
#---'MAIN' end


#---'sort' begin
sort:
	# PUSH VALUES
	addi $sp, $sp, -20
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1, 8($sp)
	sw $s2, 4($sp)
	sw $s3, 0($sp)

	# Copy $a0 & $a1
	add 	$s2, $a0, $zero
	add 	$s3, $a1, $zero
	
	#---OUTER LOOP begin
	ori 	$s0, $zero, 0
for_i: 				
	bge	$s0, $s3, exit_for_i
		
		#----INNER LOOP begin
	addi 	$s1, $s0, -1
for_j:				
	blt 	$s1, $zero, exit_for_j 	
	sll 	$t1, $s1, 2 	
	add 	$t2, $s2, $t1
	lw 	$t3, 0($t2)
	lw 	$t4, 4($t2)
	ble 	$t3, $t4, exit_for_j

	ori 	$a0, $s2, 0
	ori 	$a1, $s1, 0
	jal 	swap

	addi 	$s1, $s1, -1
	j	for_j
		#----INNER LOOP end
			
exit_for_j:
	addi	$s0, $s0, 1 	
	j	for_i
	#---OUTER LOOP end
	
exit_for_i:
	# POP VALUES
	lw $ra, 16($sp)
	lw $s0, 12($sp)
	lw $s1, 8($sp)
	lw $s2, 4($sp)
	lw $s3, 0($sp)
	addi $sp, $sp, 20
	
	jr $ra
#---'sort' end


#---'print' begin
print:
# PUSH VALUES
	addi 	$sp, $sp, -16
	sw 	$ra, 12($sp)
	sw 	$s0, 8($sp)
	sw 	$a0, 4($sp)
	sw 	$a1, 0($sp)

	ori 	$s0, $a0, 0
	ori 	$t0, $a1, 0 
	sll 	$t0, $t0, 2
	add 	$t0, $t0, $s0
	
print_loop: 
	bge 	$s0, $t0, print_exit
	lw 	$t1, 0($s0)
	ori 	$a0, $t1, 0
	jal 	print_int		
	
	ori 	$a0, $zero, 32
	jal 	print_char
	
	addi 	$s0, $s0, 4
	j 	print_loop
	
print_exit: 
	jal print_newLine	
		
# POP VALUES
	lw 	$ra, 12($sp)
	lw 	$s0, 8($sp)
	lw 	$a0, 4($sp)
	lw 	$a1, 0($sp)
	addi 	$sp, $sp, 16
	jr 	$ra
#---'print' end
	
	
#---auxiliar print functions begin
print_int: 
	# Print integer (stored in $a0) syscall:
	ori $v0, $zero, 1
	syscall			
	jr $ra		
	
print_char: 
	# Print character (stored in $a0) syscall:
	ori $v0, $zero, 11
	syscall
	jr $ra	
	
print_newLine:
	ori $v0, $zero, 11 
	ori $a0, $zero, 10 	
	syscall

	ori $a0, $zero, 13
	ori $v0, $zero, 11                	
	syscall
	
	jr $ra
#---auxiliar print functions end



#---'swap' begin
swap:		
	sll 	$t1, $a1, 2 
	add 	$t1, $a0, $t1

	lw 	$t0, 0($t1)
	lw 	$t2, 4($t1)
	
	sw 	$t2, 0($t1)
	sw 	$t0, 4($t1)
	
	jr 	$ra
#---'swap' end

