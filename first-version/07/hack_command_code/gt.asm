// ----------- DETERMINE IF SAME SIGN ----------- //

// Check if first is greater than zero
@SP
A=M
A=A-1
D=M // D = M[SP-1]

@FIRST_GT.{vm_command_count}
D;JGT

// -------------------------------

// First is less than or equal to zero
@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@NOT_SAME_SIGN.{vm_command_count}
D;JGT
@SAME_SIGN.{vm_command_count}
D;JLE

// -------------------------------

// FIRST_GT
(FIRST_GT.{vm_command_count})

@SP
A=M
A=A-1
A=A-1
D=M // D = M[SP-2]

@SAME_SIGN.{vm_command_count}
D;JGT
@NOT_SAME_SIGN.{vm_command_count}
D;JLE

// ----------- DETERMINE IF GT ----------- //

// NOT_SAME_SIGN
(NOT_SAME_SIGN.{vm_command_count})

@SP
A=M
A=A-1
D=M // D = M[SP-1]

@GT.{vm_command_count}
D;JLT
@NOT_GT.{vm_command_count}
D;JGE

// -------------------------------

// SAME_SIGN
(SAME_SIGN.{vm_command_count})

@SP
A=M
A=A-1
D=M // D = M[SP-1]
A=A-1
D=D-M // D = M[SP-1] - M[SP-2]

@GT.{vm_command_count}
D;JLT // goto GT if M[SP-2] GT M[SP-1]

// ----------- WE KNOW IF GT, UPDATE STACK ----------- //

// Not GT
(NOT_GT.{vm_command_count})
@SP
A=M
A=A-1
A=A-1
M=0
@END.{vm_command_count}
0;JMP

// GT
(GT.{vm_command_count})
@SP
A=M
A=A-1
A=A-1
M=-1

(END.{vm_command_count})
// clear memory and move sp
@SP
A=M
A=A-1
M=0
@SP
M=M-1