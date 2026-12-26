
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
// function Class1.set 0
(Class1.set)
// END function Class1.set 0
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
// pop static 0

@Class1.vm.0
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

// END pop static 0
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
// pop static 1

@Class1.vm.1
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

// END pop static 1
// push constant 0

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 0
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
// function Class1.get 0
(Class1.get)
// END function Class1.get 0
// push static 0

@Class1.vm.0
D=A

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

// END push static 0
// push static 1

@Class1.vm.1
D=A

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

// END push static 1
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

@256
D=A // D = 256
@SP
M=D // SP = 256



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

@Sys.init
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-1)
// function Class2.set 0
(Class2.set)
// END function Class2.set 0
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
// pop static 0

@Class2.vm.0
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

// END pop static 0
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
// pop static 1

@Class2.vm.1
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

// END pop static 1
// push constant 0

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 0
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
// function Class2.get 0
(Class2.get)
// END function Class2.get 0
// push static 0

@Class2.vm.0
D=A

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

// END push static 0
// push static 1

@Class2.vm.1
D=A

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

// END push static 1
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

@256
D=A // D = 256
@SP
M=D // SP = 256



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
(RETURN-ADDRESS-2)
// function Sys.init 0
(Sys.init)
// END function Sys.init 0
// push constant 6

@6
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 6
// push constant 8

@8
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 8
// call Class1.set 2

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

@2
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

@Class1.set
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-3)

// END call Class1.set 2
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
// push constant 23

@23
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 23
// push constant 15

@15
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 15
// call Class2.set 2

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

@2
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

@Class2.set
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-4)

// END call Class2.set 2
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
// call Class1.get 0

//
// push return address
//

@RETURN-ADDRESS-5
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

@Class1.get
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-5)

// END call Class1.get 0
// call Class2.get 0

//
// push return address
//

@RETURN-ADDRESS-6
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

@Class2.get
0;JMP


//
// declare label for return address
//
(RETURN-ADDRESS-6)

// END call Class2.get 0
// label WHILE

(Sys.init$WHILE)

// END label WHILE
// goto WHILE

@Sys.init$WHILE
0;JMP

// END goto WHILE
