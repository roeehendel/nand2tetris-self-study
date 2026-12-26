// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/04/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)

	@R2
	M=0 // R2 = 0
	@R0
	D=M
	@a
	M=D // a = R)
	@R1
	D=M
	@b
	M=D // b =  R1
(LOOP)
	@a
	D=M // D = a
	@END
	D;JLE // if(a<=0) goto END
	@b
	D=M // D = b
	@R2
	M=M+D // R2 = R2 + b
	@a
	M=M-1
	@LOOP
	0;JMP
(END)
	@END
	0;JMP