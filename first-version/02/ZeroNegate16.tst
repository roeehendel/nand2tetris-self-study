// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/02/ZeroNegate16.tst

load ZeroNegate16.hdl,
output-file ZeroNegate16.out,
compare-to ZeroNegate16.cmp,
output-list in%B1.16.1 zin%B1.1.1 nin%B1.1.1 out%B1.16.1;

set in %B0000000000000000,

// Compute 0
set zin 1,
set nin 0,
eval,
output;

set in %B1111111111111111,

// Compute 0
set zin 1,
set nin 0,
eval,
output;

set in %B1111111111111111,

// Compute 0
set zin 1,
set nin 1,
eval,
output;

set in %B1011001010101001,

// Compute 0
set zin 0,
set nin 1,
eval,
output;