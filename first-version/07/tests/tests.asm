// push constant 10

@10
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 10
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

// get value from stack and remove if from there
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
// push constant 21

@21
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 21
// push constant 22

@22
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 22
// pop argument 2

// find base address
@ARG
D=M

// add index
@2
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop argument 2
// pop argument 1

// find base address
@ARG
D=M

// add index
@1
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop argument 1
// push constant 36

@36
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 36
// pop this 6

// find base address
@THIS
D=M

// add index
@6
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop this 6
// push constant 42

@42
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 42
// push constant 45

@45
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 45
// pop that 5

// find base address
@THAT
D=M

// add index
@5
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop that 5
// pop that 2

// find base address
@THAT
D=M

// add index
@2
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop that 2
// push constant 510

@510
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 510
// pop temp 6

@11
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop temp 6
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
// push that 5

// find base address
@THAT
D=M

// add index
@5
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

// END push that 5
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
// push this 6

// find base address
@THIS
D=M

// add index
@6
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

// END push this 6
// push this 6

// find base address
@THIS
D=M

// add index
@6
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

// END push this 6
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
// push temp 6

@11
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

// END push temp 6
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
// push constant 3030

@3030
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 3030
// pop pointer 0

@3
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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
// push constant 3040

@3040
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 3040
// pop pointer 1

@4
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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
// push constant 32

@32
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32
// pop this 2

// find base address
@THIS
D=M

// add index
@2
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop this 2
// push constant 46

@46
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 46
// pop that 6

// find base address
@THAT
D=M

// add index
@6
D=D+A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop that 6
// push pointer 0

@3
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

// END push pointer 0
// push pointer 1

@4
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

// END push pointer 1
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
// push this 2

// find base address
@THIS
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

// END push this 2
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
// push that 6

// find base address
@THAT
D=M

// add index
@6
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

// END push that 6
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
// push constant 7

@7
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 7
// push constant 8

@8
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 8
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
// push constant 17

@17
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 17
// push constant 17

@17
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 17
// eq

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.66
D;JEQ // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.66
0;JMP
(EQUAL.66)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.66)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END eq
// push constant 17

@17
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 17
// push constant 16

@16
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 16
// eq

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.69
D;JEQ // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.69
0;JMP
(EQUAL.69)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.69)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END eq
// push constant 16

@16
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 16
// push constant 17

@17
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 17
// eq

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.72
D;JEQ // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.72
0;JMP
(EQUAL.72)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.72)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END eq
// push constant 892

@892
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 892
// push constant 891

@891
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 891
// lt

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.75
D;JGT // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.75
0;JMP
(EQUAL.75)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.75)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END lt
// push constant 891

@891
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 891
// push constant 892

@892
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 892
// lt

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.78
D;JGT // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.78
0;JMP
(EQUAL.78)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.78)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END lt
// push constant 891

@891
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 891
// push constant 891

@891
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 891
// lt

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@EQUAL.81
D;JGT // goto EQUAL if M[SP-2] - M[SP-1] = 0

// Not EQUAL
@SP
A=M
A=A-1
A=A-1
M=0
@END.81
0;JMP
(EQUAL.81)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.81)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END lt
// push constant 32767

@32767
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32767
// push constant 32766

@32766
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32766
// gt

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.84
D;JGT

// FIRST_LE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.84
D;JGT
@SAME_SIGN.84
D;JLE

// FIRST_GT
(FIRST_GT.84)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.84
D;JGT
@NOT_SAME_SIGN.84
D;JLE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.84)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.84
D;JLE
@NOT_LT.84
D;JGT

// SAME_SIGN
(SAME_SIGN.84)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@LT.84
D;JGT // goto LT if M[SP-2] LT M[SP-1]

// Not LT
(NOT_LT.84)
@SP
A=M
A=A-1
A=A-1
M=0
@END.84
0;JMP

// LT
(LT.84)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.84)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 32766

@32766
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32766
// push constant 32767

@32767
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32767
// gt

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.87
D;JGT

// FIRST_LE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.87
D;JGT
@SAME_SIGN.87
D;JLE

// FIRST_GT
(FIRST_GT.87)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.87
D;JGT
@NOT_SAME_SIGN.87
D;JLE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.87)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.87
D;JLE
@NOT_LT.87
D;JGT

// SAME_SIGN
(SAME_SIGN.87)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@LT.87
D;JGT // goto LT if M[SP-2] LT M[SP-1]

// Not LT
(NOT_LT.87)
@SP
A=M
A=A-1
A=A-1
M=0
@END.87
0;JMP

// LT
(LT.87)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.87)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 32766

@32766
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32766
// push constant 32766

@32766
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 32766
// gt

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.90
D;JGT

// FIRST_LE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.90
D;JGT
@SAME_SIGN.90
D;JLE

// FIRST_GT
(FIRST_GT.90)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.90
D;JGT
@NOT_SAME_SIGN.90
D;JLE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.90)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.90
D;JLE
@NOT_LT.90
D;JGT

// SAME_SIGN
(SAME_SIGN.90)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@LT.90
D;JGT // goto LT if M[SP-2] LT M[SP-1]

// Not LT
(NOT_LT.90)
@SP
A=M
A=A-1
A=A-1
M=0
@END.90
0;JMP

// LT
(LT.90)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.90)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 57

@57
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 57
// push constant 31

@31
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 31
// push constant 53

@53
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 53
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
// push constant 112

@112
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 112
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
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// and

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D&M // D = M[SP-2] + M[SP-1]
M=D // M[SP-2] = D

@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END and
// push constant 82

@82
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 82
// or

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D|M // D = M[SP-2] + M[SP-1]
M=D // M[SP-2] = D

@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END or
// not

@SP
A=M
A=A-1
M=!M

// END not
// push constant 111

@111
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 111
// push constant 333

@333
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 333
// push constant 888

@888
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 888
// pop static 8

@StaticTest.vm.8
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop static 8
// pop static 3

@StaticTest.vm.3
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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

// END pop static 3
// pop static 1

@StaticTest.vm.1
D=A

// assumes D has the address to push to
// save it for later
@R13
M=D

// get value from stack and remove if from there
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
// push static 3

@StaticTest.vm.3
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

// END push static 3
// push static 1

@StaticTest.vm.1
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
// push static 8

@StaticTest.vm.8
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

// END push static 8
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

// get value from stack and remove if from there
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

// get value from stack and remove if from there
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

// get value from stack and remove if from there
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
