// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/04/Fill.asm

// Runs an infinite loop that listens to the keyboard input.
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel;
// the screen should remain fully black as long as the key is pressed. 
// When no key is pressed, the program clears the screen, i.e. writes
// "white" in every pixel;
// the screen should remain fully clear as long as no key is pressed.

// Put your code here.

// dest=comp;jump
// <AMD>=<AMD,-+&|!>;JGT>,<GEQ=,JGE>=,JLT<,JNE!=,JLE<=,JMP>


(MAIN)
	@pixel
	M=0
	@address
	M=0
(LOOP)
	@KBD
	D=M // D = current keyboard key
	@BLACK
	D;JNE
	@WHITE
	0;JMP

(BLACK)
	@32767
	D=A // D = 2^15 - 1
	D=D+A // D = 2^16 - 2
	D=D+1 // D = 2^16-1
	@color
	M=D
	@DRAW
	0;JMP

(WHITE)
	@color
	M=0
	@DRAW
	0;JMP

(DRAW)
	@SCREEN
	D=A // D = first word of screen
	@pixel
	D=D+M // D = address of current pixel
	@address
	M=D // address = address of current pixel
	@color
	D=M
	@address
	A=M // A = address of current pixel
	M=D // M[pixel] = black (2^16-1)
	@pixel
	M=M+1 // pixel++
	D=M
	@8192
	D=D-A
	@MAIN
	D;JEQ
	@DRAW
	0;JMP


