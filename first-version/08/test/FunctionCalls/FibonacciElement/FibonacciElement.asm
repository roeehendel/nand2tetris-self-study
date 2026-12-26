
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
// function Main.fibonacci 0
(Main.fibonacci)
// END function Main.fibonacci 0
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
// push constant 2

@2
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 2
// lt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_LT.5
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.5
D;JGT
@SAME_SIGN.5
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_LT.5)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.5
D;JGT
@NOT_SAME_SIGN.5
D;JLE

// ----------- DETERMINE IF LT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.5)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.5
D;JGE
@NOT_LT.5
D;JLT

// -------------------------------

// SAME_SIGN
(SAME_SIGN.5)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@LT.5
D;JGT // goto LT if M[SP-2] LT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not LT
(NOT_LT.5)
@SP
A=M
A=A-1
A=A-1
M=0
@END.5
0;JMP

// LT
(LT.5)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.5)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END lt
// if-goto IF_TRUE

// get value from stack and remove if from there
@SP
A=M
A=A-1
D=M // D = stack[SP - 1]
M=0 // stack[SP - 1] = 0
// move pointer back
@SP
M=M-1

// perform conditional branching
@Main.fibonacci$IF_TRUE
D;JNE

// END if-goto IF_TRUE
// goto IF_FALSE

@Main.fibonacci$IF_FALSE
0;JMP

// END goto IF_FALSE
// label IF_TRUE

(Main.fibonacci$IF_TRUE)

// END label IF_TRUE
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
// label IF_FALSE

(Main.fibonacci$IF_FALSE)

// END label IF_FALSE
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
// push constant 2

@2
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 2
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
// call Main.fibonacci 1

//
// push return address
//

@RETURN-ADDRESS-1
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

@1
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

@Main.fibonacci
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-1)

// END call Main.fibonacci 1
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
// push constant 1

@1
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 1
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
// call Main.fibonacci 1

//
// push return address
//

@RETURN-ADDRESS-2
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

@1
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

@Main.fibonacci
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-2)

// END call Main.fibonacci 1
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

@256
D=A // D = 256
@SP
M=D // SP = 256



//
// push return address
//

@RETURN-ADDRESS-3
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
(RETURN-ADDRESS-3)
// function Sys.init 0
(Sys.init)
// END function Sys.init 0
// push constant 4

@4
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 4
// call Main.fibonacci 1

//
// push return address
//

@RETURN-ADDRESS-4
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

@1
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

@Main.fibonacci
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-4)

// END call Main.fibonacci 1
// label WHILE

(Sys.init$WHILE)

// END label WHILE
// goto WHILE

@Sys.init$WHILE
0;JMP

// END goto WHILE
