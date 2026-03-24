lw x10, a
lw x11, b
add x12, x0, x0
sub x13, x11, x12
srai x13, x13, 31
beq x13, x0, else
add x12, x10, x11
beq x0, x0, fim
else:
sub x12, x10, x11
fim:
sw x12, m
halt

a: .word 0x6
b: .word 0xF
m: .word 0x0 
