//
// push return address
//

@{return_address}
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

@{num_args}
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

@{function_name}
0;JMP


//
// declare label for return address
//
({return_address})