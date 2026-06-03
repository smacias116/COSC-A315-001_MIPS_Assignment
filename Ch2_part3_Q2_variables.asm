# Chapter 2 Assignment part 3 - Q2 (with length in .data)

.data
	A: 	.word 5, 3, 2, 7, 1
	n:	.word 5
.text

#--------------------------------------	'MAIN' ---------------------------------------
	# Loading first array element A[0] and length, and calling 'SORT':
	la 	$a0, A			# $a0 = address of A[0] (example: A[0] = 5)
	lw	$a1, n			# $a1 = n (length)	(example: n = 5)	
	jal	sort
	
	# Loading first array element A[0] and length, and calling 'PRINT':
	la 	$a0, A
	lw	$a1, n
	jal print

	# Finish program syscall:
	addi 	$v0, $0, 10
	syscall
#--------------------------------------	'MAIN' ---------------------------------------




#--------------------------------------	'sort' ---------------------------------------
sort:
	# PUSH VALUES into stack (save $ra, $s0-$s3 before being altered in function)
	addi $sp, $sp, -20 		# make room on stack for 5 registers
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1, 8($sp)
	sw $s2, 4($sp)
	sw $s3, 0($sp)

	# Copy $a0 & $a1
	add 	$s2, $a0, $zero 	# $s2 = address of A[0]
	add 	$s3, $a1, $zero 	# $s3 = n (length)
	
	#--------------------------------------	OUTER LOOP

	# Initialize OUTER LOOP
	ori 	$s0, $zero, 0	# $s0 = 0 ---> (i: element)
	
# Start OUTER LOOP
for_i: 	
	# Next line only goes to 'exit_for_i' when all elements in A have been evaluated:			
	bge	$s0, $s3, exit_for_i	# If ($s0>$s3)(i>MAX) ---> exit Outer loop
	
			#------------------------------	INNER LOOP
	
	# Initialize Inner loop	
	addi 	$s1, $s0, -1 		# $s1 = i-1 ---> (i-1: element)		

for_j:				
	blt 	$s1, $zero, exit_for_j 	# If ($s1<0)(j<0) ---> exit Inner loop (ONLY FOR 1st ITERATION)
	sll 	$t1, $s1, 2 		# $t1 = $s1*4 					---> (Offset of element i)	
	add 	$t2, $s2, $t1 		# $t2 = $s2+$t1 = address of A[0]+0ffset 	---> (Address of element i)
	lw 	$t3, 0($t2) 		# $t3 = value of A[0]+0ffset  			---> (Value of element i)
	lw 	$t4, 4($t2) 		# $t4 = value of next element			---> (Value of element i+1)
	ble 	$t3, $t4, exit_for_j 	# If ($t3<=$t4)(A[i+1]<=A[i+2]) ---> exit Inner loop (skip next lines)

# Start INNER LOOP
	ori 	$a0, $s2, 0 	# $a0 = $s2 (base address A[0])
	ori 	$a1, $s1, 0 	# $a1 = $s1 (i element)
	jal 	swap # call swap(v, j)


	addi 	$s1, $s1, -1		# $s1 = $s1-1 (decrement by 1) to compare with the previous elements
	j	for_j			# Repeat Inner loop

			#------------------------------	INNER LOOP
			
exit_for_j:
	addi	$s0, $s0, 1 		# $s0 = $s0+1 (increment by 1) to evaluate the next element
	j	for_i			# Repeat Outer loop (for next i)

	#--------------------------------------	OUTER LOOP---------------------------------------
	
exit_for_i:

	# POP VALUES from stack (restore $ra, $s0-$s3)
	lw $ra, 16($sp)
	lw $s0, 12($sp)
	lw $s1, 8($sp)
	lw $s2, 4($sp)
	lw $s3, 0($sp)
	addi $sp, $sp, 20 		# restore $sp to its location before the function call
	jr $ra
#--------------------------------------	'sort' ---------------------------------------




#--------------------------------------	'print' ---------------------------------------
print:
# PUSH VALUES into stack (save $ra, $s0, $a0, $a1 before being altered in function)
	addi 	$sp, $sp, -16		# make room on stack for 4 registers
	sw 	$ra, 12($sp)
	sw 	$s0, 8($sp)
	sw 	$a0, 4($sp)
	sw 	$a1, 0($sp)


	ori 	$s0, $a0, 0		# $s0 = $a0 --> address of A[0]
	ori 	$t0, $a1, 0		# $t0 = $a1 --> n (length) 
	sll 	$t0, $t0, 2		# $t0 = length * 4 
	add 	$t0, $t0, $s0		# $t0 = last element address
	
print_loop: 
	bge 	$s0, $t0, print_exit	# If ($s0>=$t0)(address of A[0] >= last element address) --> print_exit
	lw 	$t1, 0($s0)		# $t1 = value in A[i]
	
	ori 	$a0, $t1, 0		# $a0 = $t1 = A[i]
	jal 	print_int		# execute function 'print_int' with parameter $a0 = A[i]
					#	--> PRINTS THE INEGER IN $a0 (VALUE OF A[i])
	ori 	$a0, $zero, 32 		# $a0 = ascii code for 32 (space) 
	jal 	print_char		# execute function 'print_char' with parameter $a0 = 32 (space)
					#	--> PRINTS THE CHAR IN $a0 (SPACE)
	addi 	$s0, $s0, 4		# $s0 = $s0 + 4 (increment A[i] by 4) --> gets netx address
	j 	print_loop		# Repeat loop
	
print_exit: 
	jal print_newLine		# execute function 'print_newLine' with parameter $a0 = A[i]
					#	--> PRINTS THE INEGER IN $a0 (VALUE OF A[i]) LAST TIME & NEW LINE

				
# POP VALUES into stack (restore $ra, $s0, $a0, $a1)
	lw 	$ra, 12($sp)
	lw 	$s0, 8($sp)
	lw 	$a0, 4($sp)
	lw 	$a1, 0($sp)
	addi 	$sp, $sp, 16 		# restore $sp to its location before the function call
	jr 	$ra
#--------------------------------------	'print' ---------------------------------------	
	
	
	
	
#----------------------	auxiliar print ---------------------------------------	

print_int: 
	# Print integer (stored in $a0) syscall:
	ori $v0, $zero, 1
	syscall
				
	jr $ra			# returns to where the procedure was called from		
	
print_char: 
	# Print character (stored in $a0) syscall:
	ori $v0, $zero, 11
	syscall
	
	jr $ra			# returns to where the procedure was called from		
	
print_newLine:
	ori $v0, $zero, 11 	# print character stored in $a0
	ori $a0, $zero, 10 	# print character ASCII 10: \n (new line)
	syscall
	
	# The syscall below it's not really needed:
	ori $a0, $zero, 13	# print character ASCII 11: \r (moves cursor to the new line)
	ori $v0, $zero, 11 	# print character stored in $a0                   	
	syscall
	
	jr $ra			# returns to where the procedure was called from
	
#----------------------	auxiliar print ---------------------------------------




#---------------------- 'swap' ---------------------------------------
# When calling 'swap':
	# $a0 contains base address of A[0]
	# $a1 contains the element being evaluated [i]
swap:		
	sll 	$t1, $a1, 2 	# t1 = $a1*4 --> Offset for the element [i] 
	add 	$t1, $a0, $t1 	# t1 = $a0+$t1 --> Address of A[i]
	
	# Following changes the valueos of A[i] and A[i+i]:
	# --> LOAD the values in addresses v[k] & v[k+1]:
	lw 	$t0, 0($t1) 	# $t0 = value in address v[k]
	lw 	$t2, 4($t1) 	# $t2 = value in address v[k+1]
	# --> STORE the values in other's address:
	sw 	$t2, 0($t1) 	# store value in address v[k] into $t2
	sw 	$t0, 4($t1) 	# store value in address v[k+1] into $t0
	jr 	$ra 		# return to calling routine
#---------------------- 'swap' ---------------------------------------
