
@256
D=A // D = 256
@SP
M=D // SP = 256



//
// push return address
//

@RETURN-ADDRESS-0
D=A

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1


//
// push LCL
//

@LCL
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1


//
// push ARG
//

@ARG
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1


//
// push THIS
//

@THIS
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1


//
// push THAT
//

@THAT
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1


//
// reposition LCL
//

@SP
D=M // D = SP

@0
D=D-A // D = SP - num_args

@5
D=D-A // D = SP - num_args - 5

@ARG
M=D // ARG = SP - num_args - 5


//
// reposition LCL
//

@SP
D=M // D = SP

@LCL
M=D // LCL = SP


//
// goto function
//

@Sys.init
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-0)
// function SimpleFunction.test 2
(SimpleFunction.test)
@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END function SimpleFunction.test 2
// push local 0

// find base address
@LCL
D=M

// add index
@0
D=D+A

// assumes D has the address of the value to push
A=D
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1

// END push local 0
// push local 1

// find base address
@LCL
D=M

// add index
@1
D=D+A

// assumes D has the address of the value to push
A=D
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1

// END push local 1
// add

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D+M // D = M[SP-2] + M[SP-1]
M=D // M[SP-2] = D

@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END add
// not

@SP
A=M
A=A-1
M=!M

// END not
// push argument 0

// find base address
@ARG
D=M

// add index
@0
D=D+A

// assumes D has the address of the value to push
A=D
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1

// END push argument 0
// add

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D+M // D = M[SP-2] + M[SP-1]
M=D // M[SP-2] = D

@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END add
// push argument 1

// find base address
@ARG
D=M

// add index
@1
D=D+A

// assumes D has the address of the value to push
A=D
D=M

// push to stack
@SP
A=M
M=D

// advance pointer
@SP
M=M+1

// END push argument 1
// sub

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=M-D // D = M[SP-2] + M[SP-1]
M=D // M[SP-2] = D

@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END sub
// return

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

// END return
