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