//
// FRAME = LCL
//

@LCL
D=M

@frame
M=D // FRAME = LCL

//
// RET = *(FRAME - 5)
//

@5
D=D-A // D = FRAME - 5
A=D // A = FRAME - 5

D=M // D = *(FRAME - 5)

@ret
M=D // RET = *(FRAME - 5)


//
// *ARG = pop()
//

// pop()
// get value from stack and remove it from there
@SP
A=M
A=A-1
D=M // D = stack[SP - 1]
M=0 // stack[SP - 1] = 0
// move pointer back
@SP
M=M-1

@ARG
A=M // A = ARG
M=D // *ARG = D = pop()


//
// SP = ARG+1
//

@ARG
D=M // D = ARG

@SP
M=D+1 // SP = ARG+1


//
// THAT = *(FRAME-1)
//

@frame
A=M // A = FRAME
A=A-1 // A = FRAME-1
D=M // D = *(FRAME-1)

@THAT
M=D // THAT = *(FRAME-1)


//
// THIS = *(FRAME-2)
//

@frame
D=M // D = FRAME
@2
D=D-A // D = FRAME-2
A=D // A = FRAME-2
D=M // D = *(FRAME-2)

@THIS
M=D // THIS = *(FRAME-2)


//
// ARG = *(FRAME-3)
//

@frame
D=M // D = FRAME
@3
D=D-A // D = FRAME-3
A=D // A = FRAME-3
D=M // D = *(FRAME-3)

@ARG
M=D // ARG = *(FRAME-3)


//
// LCL = *(FRAME-4)
//

@frame
D=M // D = FRAME
@4
D=D-A // D = FRAME-4
A=D // A = FRAME-4
D=M // D = *(FRAME-4)

@LCL
M=D // LCL = *(FRAME-4)


//
// goto RET
//

@ret
A=M // A = RET
0;JMP // goto RET