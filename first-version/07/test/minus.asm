// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.2
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.2
D;JGT
@SAME_SIGN.2
D;JLE

// -------------------------------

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
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.2)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.2
D;JLT
@NOT_GT.2
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.2)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.2
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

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

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.5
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
(FIRST_GT.5)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.5
D;JGT
@NOT_SAME_SIGN.5
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.5)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.5
D;JLT
@NOT_GT.5
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.5)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.5
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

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

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.9
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.9
D;JGT
@SAME_SIGN.9
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.9)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.9
D;JGT
@NOT_SAME_SIGN.9
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.9)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.9
D;JLT
@NOT_GT.9
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.9)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.9
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.9)
@SP
A=M
A=A-1
A=A-1
M=0
@END.9
0;JMP

// GT
(GT.9)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.9)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.13
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.13
D;JGT
@SAME_SIGN.13
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.13)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.13
D;JGT
@NOT_SAME_SIGN.13
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.13)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.13
D;JLT
@NOT_GT.13
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.13)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.13
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.13)
@SP
A=M
A=A-1
A=A-1
M=0
@END.13
0;JMP

// GT
(GT.13)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.13)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.17
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.17
D;JGT
@SAME_SIGN.17
D;JLE

// -------------------------------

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
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.17)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.17
D;JLT
@NOT_GT.17
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.17)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.17
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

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

// END gt
// push constant 30000

@30000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 30000
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.21
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.21
D;JGT
@SAME_SIGN.21
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.21)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.21
D;JGT
@NOT_SAME_SIGN.21
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.21)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.21
D;JLT
@NOT_GT.21
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.21)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.21
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.21)
@SP
A=M
A=A-1
A=A-1
M=0
@END.21
0;JMP

// GT
(GT.21)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.21)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.24
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.24
D;JGT
@SAME_SIGN.24
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.24)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.24
D;JGT
@NOT_SAME_SIGN.24
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.24)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.24
D;JLT
@NOT_GT.24
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.24)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.24
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.24)
@SP
A=M
A=A-1
A=A-1
M=0
@END.24
0;JMP

// GT
(GT.24)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.24)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.29
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.29
D;JGT
@SAME_SIGN.29
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.29)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.29
D;JGT
@NOT_SAME_SIGN.29
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.29)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.29
D;JLT
@NOT_GT.29
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.29)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.29
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.29)
@SP
A=M
A=A-1
A=A-1
M=0
@END.29
0;JMP

// GT
(GT.29)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.29)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 10000

@10000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 10000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.34
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.34
D;JGT
@SAME_SIGN.34
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.34)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.34
D;JGT
@NOT_SAME_SIGN.34
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.34)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.34
D;JLT
@NOT_GT.34
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.34)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.34
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.34)
@SP
A=M
A=A-1
A=A-1
M=0
@END.34
0;JMP

// GT
(GT.34)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.34)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 20000

@20000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 20000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// push constant 10000

@10000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 10000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.39
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.39
D;JGT
@SAME_SIGN.39
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.39)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.39
D;JGT
@NOT_SAME_SIGN.39
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.39)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.39
D;JLT
@NOT_GT.39
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.39)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.39
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.39)
@SP
A=M
A=A-1
A=A-1
M=0
@END.39
0;JMP

// GT
(GT.39)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.39)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 0

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 0
// push constant 10000

@10000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 10000
// neg

@SP
A=M
A=A-1
M=-M

// END neg
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.43
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.43
D;JGT
@SAME_SIGN.43
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.43)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.43
D;JGT
@NOT_SAME_SIGN.43
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.43)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.43
D;JLT
@NOT_GT.43
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.43)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.43
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.43)
@SP
A=M
A=A-1
A=A-1
M=0
@END.43
0;JMP

// GT
(GT.43)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.43)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
// push constant 0

@0
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 0
// push constant 10000

@10000
D=A
@SP
A=M
M=D

@SP
M=M+1 // advance sp

// END push constant 10000
// gt

// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.46
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.46
D;JGT
@SAME_SIGN.46
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.46)

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.46
D;JGT
@NOT_SAME_SIGN.46
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.46)

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.46
D;JLT
@NOT_GT.46
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.46)

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.46
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.46)
@SP
A=M
A=A-1
A=A-1
M=0
@END.46
0;JMP

// GT
(GT.46)
@SP
A=M
A=A-1
A=A-1
M=-1

(END.46)
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1

// END gt
