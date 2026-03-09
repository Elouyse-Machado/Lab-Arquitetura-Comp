`timescale 1ns/1ps

module tb_mux4to1_32bits;

    // Declaração das entradas e saída
    logic [31:0] a, b, c, d;  // Entradas de 32 bits
    logic [1:0] sel;           // Seletor de 2 bits
    logic [31:0] f;            // Saída de 32 bits

    // Instancia o MUX 4:1 de 32 bits
    mux4to1_32bits uut (
        .f(f),
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .sel(sel)
    );

    initial begin
        // Monitoramento das variáveis
        $monitor($time, " | a = %h | b = %h | c = %h | d = %h | sel = %b | f = %h", a, b, c, d, sel, f);

        // Inicialização das entradas
        a = 32'hAAAAAAAA;  // Exemplo: valor em hexadecimal
        b = 32'h55555555;  // Exemplo: valor em hexadecimal
        c = 32'h11111111;  // Exemplo: valor em hexadecimal
        d = 32'h22222222;  // Exemplo: valor em hexadecimal
        sel = 2'b00;       // Inicia com seletor 00 (A selecionado)

        // Testa as diferentes combinações do seletor (sel) com atraso de 10ns
        #10 sel = 2'b01;  // Seletor 01: B selecionado
        #10 sel = 2'b10;  // Seletor 10: C selecionado
        #10 sel = 2'b11;  // Seletor 11: D selecionado
       
        // Finaliza a simulação após algum tempo
        #10;
        $stop;
    end

endmodule