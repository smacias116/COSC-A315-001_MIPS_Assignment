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
	la 	$a1, a1			# $a1 = address of a1[0] (example: address of value 11)
	la 	$a2, a2			# $a2 = address of a2[0] (example: address of value 10)
	la 	$a3, a3			# $a3 = address of a3[0] (example: address of value 20)
	ori 	$a0, $zero, 5		# $a0 = n (length)	(example: n = 5)
	jal 	sum	
	
	la 	$a3, a3			# $a3 = address of a3[0] (example: address of value 20)
	ori 	$a0, $zero, 5		# $a0 = n (length)	(example: n = 5)
	jal 	print
	
	# Finish program syscall:
	addi 	$v0, $0, 10
	syscall
#---MAIN FUNCTION END.


			
#---SUM FUNCTION:
sum:
	# Save values in parameters ($a0-$a3) into temporaries ($s0-$s3)
	add 	$s1, $a1, $zero 	# $s1 = address of a1[0]
	add 	$s2, $a2, $zero 	# $s2 = address of a2[0]
	add 	$s3, $a3, $zero 	# $s3 = address of a3[0]
	add 	$s0, $a0, $zero 	# $s0 = n (length)
	
	ori 	$s4, $zero, 0		# $s4 = 0 ---> (i: element)
	
loop:
	sll 	$t5, $s4, 2		# $t5 = $s4*4 ---> (Offset of element i in a1)	
	
	add 	$t1, $s1, $t5 		# $t1 = $s1+$t5 = address of a1[i]+0ffset 	---> (Address of element i in a1)
	add 	$t2, $s2, $t5 		# $t2 = $s2+$t5 = address of a2[i]+0ffset 	---> (Address of element i in a2)
	add 	$t3, $s3, $t5 		# $t3 = $s3+$t5 = address of a3[i]+0ffset 	---> (Address of element i in a3)
	
	bge	$s4, $s0, exit		# If ($s4>$s0) (i>n) --> Go to exit (retun to main)
	lw	$t6, 0($t1)		# $t6 = a1[i] --> Load value in $a1 into $t6
	lw	$t7, 0($t2)		# $t7 = a2[i] --> Load value in $a2 into $t7
	add	$t8, $t6, $t7		# $t8 = $t6 + $t7 --> $t8 = a1[i]+a2[i]
	sw	$t8, 0($t3)		# Save $t8 into $t3 --> a3[i] contains now the value a1[i]+a2[i]
	
	addi	$s4, $s4, 1		# i++
	j	loop			# Continue loop

exit:
	jr 	$ra			# Return to main
#---SUM FUNCTION END.


#---PRINT FUNCTION:
print:
# PUSH VALUES 
	addi 	$sp, $sp, -4		# make room for 1 register
    	sw   	$ra, 0($sp)		# save return address from print

# Storing values constants before altered:
	add 	$s0, $a0, $zero 	# $s0 = n (length)
	add 	$s3, $a3, $zero 	# $s3 = address of a3[0]	
	ori 	$s4, $zero, 0		# $s4 = 0 ---> (i: element)
	
	jal 	print_first		# execute function 'print_first' 	--> NO parameter $a0
	
loop_print:
	sll 	$t5, $s4, 2		# $t5=$s4*4 					---> (Offset of element i in a1)	
	add 	$t3, $s3, $t5 		# $t3=$s3+$t5 = address of a3[i]+0ffset 	---> (Address of element i in a3)

	bge	$s4, $s0, exit_print	# If ($s4>$s0) (i>n) 	--> Go to exit_print (retun to main)
	lw	$t8, 0($t3)		# $t8 = a3[i] 		--> Load value in $a2 into $t7

	ori 	$a0, $zero, 32 		# $a0 = ascii code for 32 (space) 
	jal 	print_space		# execute function 'print_space'	--> with parameter $a0 = 32 (space)
	
	ori 	$a0, $t8, 0		# $a0 = $t8 = a3[i]
	jal 	print_int		# execute function 'print_int' 		--> with parameter $a0 = A[i]
	
	addi	$s4, $s4, 1		# i++
	j	loop_print		# Continue loop
	
exit_print:
	jal 	print_last		# execute function 'print_last' 	--> NO parameter $a0
	
# POP VALUES 
    	lw   	$ra, 0($sp)		# restore return address from print
    	addi 	$sp, $sp, 4
	
	jr 	$ra
#---PRINT FUNCTION END.
	
	
#---AUX PRINT FUNCTION:
print_first:	# Print message in 'msg1'
    	la 	$a0, msg1
   	li 	$v0, 4
   	syscall
  	jr 	$ra			# Return to print
  	
print_last:	# Print message in 'eoln'
	la 	$a0, eoln
   	li 	$v0, 4
   	syscall
	jr 	$ra			# Return to print
  	
print_space:	# Print character (stored in $a0) syscall:
	ori 	$v0, $zero, 11
	syscall
	jr 	$ra			# Returns to print

print_int: 	# Print integer (stored in $a0) syscall:
	ori 	$v0, $zero, 1
	syscall
	jr 	$ra			# Returns to print
#---AUX PRINT FUNCTION END.
