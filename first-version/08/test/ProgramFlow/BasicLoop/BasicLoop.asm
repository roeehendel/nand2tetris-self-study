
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
// push constant 0

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 0
// pop local 0

// find base address
@LCL
D=M

// add index
@0
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove it from there
@SP
A=M
A=A-1
D=M // D = stack[SP - 1]
M=0 // stack[SP - 1] = 0
// move pointer back
@SP
M=M-1

// put the popped value in the address given
@R13
A=M
M=D

// END pop local 0
// label LOOP_START

(LOOP_START)

// END label LOOP_START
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
// pop local 0

// find base address
@LCL
D=M

// add index
@0
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove it from there
@SP
A=M
A=A-1
D=M // D = stack[SP - 1]
M=0 // stack[SP - 1] = 0
// move pointer back
@SP
M=M-1

// put the popped value in the address given
@R13
A=M
M=D

// END pop local 0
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
// pop argument 0

// find base address
@ARG
D=M

// add index
@0
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove it from there
@SP
A=M
A=A-1
D=M // D = stack[SP - 1]
M=0 // stack[SP - 1] = 0
// move pointer back
@SP
M=M-1

// put the popped value in the address given
@R13
A=M
M=D

// END pop argument 0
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
// if-goto LOOP_START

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
@LOOP_START
D;JNE

// END if-goto LOOP_START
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
