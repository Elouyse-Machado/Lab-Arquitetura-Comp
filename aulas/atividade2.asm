beq x22, x23, soma
sub x19, x20, x21
beq x0, x0, fim
soma:
add x19, x20, x21
fim:
halt 


#if (i == j)
    f = g + h
#else
#   f = g - h 
