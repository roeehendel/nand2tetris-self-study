// Calculate R13/R14 and stores the result in R15

// while(remainder > 0)

// R15 = 0
@R15
M=0

// remainder = R13
@R13
D=M
@remainder
M=D

// divisor = R14
@R14
D=M
@divisor
M=D

// power = 1
@1
D=A
@power
M=D

// find maximal divisor = R14*2^m such that divisor < R13

// while 0 < R13-divisor
(WHILE1)
	// divisor = divisor * 2
	@divisor
	M=M<<
	@power
	M=M<<

	// if R13-divisor > 0 goto WHILE1
	@R13
	D=M // D = R13
	@divisor
	D=D-M // D = R13 - divisor
	@WHILE1
	D;JGT

// divisor = divisor / 2
@divisor
M=M>>
// power = power / 2
@power
M=M>>

// remainder = R13
@R13
D=M
@remainder
M=D

// while remainder > 0
(WHILE2)
	// while remainder - divisor >= 0
	(WHILE3)

		// if remainder-divisor < 0 goto ENDWHILE3
		@remainder
		D=M
		@divisor
		D=D-M
		@ENDWHILE3
		D;JLT

		@power
		D=M // D = power
		@R15
		M=M+D // M = M + power

		@divisor
		D=M
		@remainder
		M=M-D // remainder = remainder - divisor

		@WHILE3
		0;JMP
	(ENDWHILE3)

	// divisor = divisor / 2
	@divisor
	M=M>>
	// power = power / 2
	@power
	M=M>>

	// if remainder > 0 goto WHILE2
	@remainder
	D=M
	@WHILE2
	D;JGT