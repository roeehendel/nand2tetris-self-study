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