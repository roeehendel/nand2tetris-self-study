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