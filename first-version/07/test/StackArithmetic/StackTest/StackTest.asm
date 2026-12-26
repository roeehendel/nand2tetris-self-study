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

@FIRST_GT.2
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.2
D;JGT
@SAME_SIGN.2
D;JGE

// FIRST_GT
(FIRST_GT.2)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.2
D;JGT
@NOT_SAME_SIGN.2
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.2)

@NOT_LT.2
D;JLT

// SAME_SIGN
(SAME_SIGN.2)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.2
D;JEQ // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.2)
@SP
A=M
A=A-1
A=A-1
M=0
@END.2
0;JMP

// GT
(GT.2)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.2)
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

@FIRST_GT.5
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.5
D;JGT
@SAME_SIGN.5
D;JGE

// FIRST_GT
(FIRST_GT.5)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.5
D;JGT
@NOT_SAME_SIGN.5
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.5)

@NOT_LT.5
D;JLT

// SAME_SIGN
(SAME_SIGN.5)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.5
D;JEQ // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.5)
@SP
A=M
A=A-1
A=A-1
M=0
@END.5
0;JMP

// GT
(GT.5)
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

@FIRST_GT.8
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.8
D;JGT
@SAME_SIGN.8
D;JGE

// FIRST_GT
(FIRST_GT.8)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.8
D;JGT
@NOT_SAME_SIGN.8
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.8)

@NOT_LT.8
D;JLT

// SAME_SIGN
(SAME_SIGN.8)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.8
D;JEQ // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.8)
@SP
A=M
A=A-1
A=A-1
M=0
@END.8
0;JMP

// GT
(GT.8)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.8)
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

@FIRST_GT.11
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.11
D;JGT
@SAME_SIGN.11
D;JGE

// FIRST_GT
(FIRST_GT.11)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.11
D;JGT
@NOT_SAME_SIGN.11
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.11)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.11
D;JGE
@NOT_LT.11
D;JGT

// SAME_SIGN
(SAME_SIGN.11)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.11
D;JGT // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.11)
@SP
A=M
A=A-1
A=A-1
M=0
@END.11
0;JMP

// GT
(GT.11)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.11)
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

@FIRST_GT.14
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.14
D;JGT
@SAME_SIGN.14
D;JGE

// FIRST_GT
(FIRST_GT.14)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.14
D;JGT
@NOT_SAME_SIGN.14
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.14)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.14
D;JGE
@NOT_LT.14
D;JGT

// SAME_SIGN
(SAME_SIGN.14)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.14
D;JGT // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.14)
@SP
A=M
A=A-1
A=A-1
M=0
@END.14
0;JMP

// GT
(GT.14)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.14)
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

@FIRST_GT.17
D;JGT

// FIRST_GE

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.17
D;JGT
@SAME_SIGN.17
D;JGE

// FIRST_GT
(FIRST_GT.17)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.17
D;JGT
@NOT_SAME_SIGN.17
D;JGE

// NOT_SAME_SIGN
(NOT_SAME_SIGN.17)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@LT.17
D;JGE
@NOT_LT.17
D;JGT

// SAME_SIGN
(SAME_SIGN.17)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M

@GT.17
D;JGT // goto GT if M[SP-2] GT M[SP-1]

// Not GT
(NOT_GT.17)
@SP
A=M
A=A-1
A=A-1
M=0
@END.17
0;JMP

// GT
(GT.17)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.17)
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

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.20
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.20
D;JGT
@SAME_SIGN.20
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.20)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.20
D;JGT
@NOT_SAME_SIGN.20
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.20)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.20
D;JLT
@NOT_GT.20
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.20)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.20
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.20)
@SP
A=M
A=A-1
A=A-1
M=0
@END.20
0;JMP

// GT
(GT.20)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.20)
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

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.23
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.23
D;JGT
@SAME_SIGN.23
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.23)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.23
D;JGT
@NOT_SAME_SIGN.23
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.23)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.23
D;JLT
@NOT_GT.23
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.23)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.23
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.23)
@SP
A=M
A=A-1
A=A-1
M=0
@END.23
0;JMP

// GT
(GT.23)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.23)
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

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.26
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.26
D;JGT
@SAME_SIGN.26
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.26)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.26
D;JGT
@NOT_SAME_SIGN.26
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.26)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.26
D;JLT
@NOT_GT.26
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.26)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.26
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.26)
@SP
A=M
A=A-1
A=A-1
M=0
@END.26
0;JMP

// GT
(GT.26)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.26)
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
