// Sorts values in memory adresses from R14 to R14+R15
// in descending order

// i = R14
@R14
D=M
@i
M=D

// maxAddress = R14+R15
@R14
D=M
@R15
D=M+D
@maxAddress
M=D

// for i from R14 to maxAddress
(LOOPI)
	@i
	A=M // A = i
	D=M // D = M[i]
	@maxNum
	M=D // maxNum = M[i]
	@i
	D=M // D = i
	@maxNumAddress
	M=D // maxNumAddress = i

	// j = i
		@i
		D=M
		@j
		M=D
	// for j from i to maxAddress
	(LOOPJ)
		@j
		A=M // A = j
		D=M // D = M[j]
		@maxNum
		D=D-M // D = M[j] - maxNum

		// if M[j] - maxNum > 0 
		@ENDIF
		D;JLE

			@j
			D=M // D = j
			@maxNumAddress
			M=D // maxNumAddress = j

			@j
			A=M // A = j
			D=M // D = M[j]
			@maxNum
			M=D // maxNum = M[j]

		(ENDIF)

		// j++
		@j
		M=M+1

		// if maxAddress-j > 0 goto LOOPJ
		@j
		D=M // D = j
		@maxAddress
		D=M-D // D = maxAddress - j
		@LOOPJ
		D;JGT


	// replace M[i] and M[maxNumAddress]
	@i
	A=M // A = i
	D=M // D = M[i]
	@maxNumAddress
	A=M// A = maxNumAddress
	M=D // M[maxNumAddress] = M[i]
	@maxNum
	D=M // D = maxNum
	@i
	A=M // A=i
	M=D // M[i] = maxNum (=M[maxNumAddress])


	// i++
	@i
	M=M+1

	// if maxAddress-i > 0 goto LOOPI
	@i
	D=M // D = i
	@maxAddress
	D=M-D // D = maxAddress - i
	@LOOPI
	D;JGT