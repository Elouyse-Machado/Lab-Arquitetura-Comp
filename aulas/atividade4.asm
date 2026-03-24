lw x1, str1        # carrega endereço da string

loop:
lb x10, 0(x1)      
beq x10, x0, fim   

sb x10, 1024(x0)  

addi x1, x1, 1     
beq x0, x0, loop   

fim:
halt

str1: .word str1_data
str1_data: .string "Hello World" 
