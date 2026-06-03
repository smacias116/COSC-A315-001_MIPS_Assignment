# Chapter 2 Assignment part 3 - Q1

.data

INIT:	.word 0
MAX:	.word 10
A:	.word 5, 9, 22, 34, 98, 56, 74, 83, 31, 22
result: .asciiz  "Sum all array elements: "

.text

lw 	$t0, INIT	# Load value of INIT into $t0		$t0 = INIT --> $t0 = i	($t0 = 0 in the example)
lw 	$t1, MAX	# Load value of MAX into $t1		$t1 = MAX 		($t1 = 10 in the example)
la	$t2, A		# Load ddress of A[0] into $t2 		$t2 = address of A[0]
addi	$t3, $t3, 0	# Initialize $t3 = 0 			$t3 = 0 --> $t3 = Sum

loop:
bge	$t0, $t1, exit	# If ($t0>=$t1) (i>=MAX) go to exit --> go to 'exit' (iteration ends) 
			# Otherwise --> contnue next line:
lw	$t4, 0($t2)	# Load value in address t2 into $t4	$t4 = A[i] (A[0] for 1st iteration, then incremented)
add	$t3, $t3, $t4	# Sum $t3 = $t3 + $t4			Sum = Sum + A[i]
addi	$t0, $t0, 1	# Increment $t0 = $t0 + 1 		i = i + 1 		(Sets the next 'i')
addi	$t2, $t2, 4	# Increment $t2 = $t2 + 4		address of A[i] + 4 	(Sets the next 'A[i]')
j	loop		# Go the 'loop' (repeat evaluation)

# Next lines is raised when evaluation after loop fails:
exit:
# Write the message in 'result':
li 	$v0, 4
la 	$a0, result	# data 'result' hold the message
syscall	

# Write the result:
move	$a0, $t3	# resgiter $t3 holds the value of Sum 
li 	$v0, 1
syscall 
