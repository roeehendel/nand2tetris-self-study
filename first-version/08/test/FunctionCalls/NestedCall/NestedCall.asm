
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
// function Sys.init 0
(Sys.init)
// END function Sys.init 0
// push constant 4000

@4000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 4000
// pop pointer 0

@3
D=A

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

// END pop pointer 0
// push constant 5000

@5000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 5000
// pop pointer 1

@4
D=A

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

// END pop pointer 1
// call Sys.main 0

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

@Sys.main
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-1)

// END call Sys.main 0
// pop temp 1

@6
D=A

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

// END pop temp 1
// label LOOP

(Sys.init$LOOP)

// END label LOOP
// goto LOOP

@Sys.init$LOOP
0;JMP

// END goto LOOP
// function Sys.main 5
(Sys.main)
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

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END function Sys.main 5
// push constant 4001

@4001
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 4001
// pop pointer 0

@3
D=A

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

// END pop pointer 0
// push constant 5001

@5001
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 5001
// pop pointer 1

@4
D=A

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

// END pop pointer 1
// push constant 200

@200
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 200
// pop local 1

// find base address
@LCL
D=M

// add index
@1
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

// END pop local 1
// push constant 40

@40
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 40
// pop local 2

// find base address
@LCL
D=M

// add index
@2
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

// END pop local 2
// push constant 6

@6
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 6
// pop local 3

// find base address
@LCL
D=M

// add index
@3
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

// END pop local 3
// push constant 123

@123
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 123
// call Sys.add12 1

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

@Sys.add12
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-2)

// END call Sys.add12 1
// pop temp 0

@5
D=A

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

// END pop temp 0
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
// push local 2

// find base address
@LCL
D=M

// add index
@2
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

// END push local 2
// push local 3

// find base address
@LCL
D=M

// add index
@3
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

// END push local 3
// push local 4

// find base address
@LCL
D=M

// add index
@4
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

// END push local 4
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
// function Sys.add12 0
(Sys.add12)
// END function Sys.add12 0
// push constant 4002

@4002
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 4002
// pop pointer 0

@3
D=A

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

// END pop pointer 0
// push constant 5002

@5002
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 5002
// pop pointer 1

@4
D=A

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

// END pop pointer 1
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
// push constant 12

@12
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 12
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
