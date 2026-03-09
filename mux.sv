module mux4to1_32bits (
    output logic [31:0] f,  // Saída de 32 bits
    input  logic [31:0] a,  // Entrada A de 32 bits
    input  logic [31:0] b,  // Entrada B de 32 bits
    input  logic [31:0] c,  // Entrada C de 32 bits
    input  logic [31:0] d,  // Entrada D de 32 bits
    input  logic [1:0] sel  // Seletor de 2 bits
);

    always @(*) begin
        case (sel)
            2'b00: f = a;  // Seletor 00: A é selecionado
            2'b01: f = b;  // Seletor 01: B é selecionado
            2'b10: f = c;  // Seletor 10: C é selecionado
            2'b11: f = d;  // Seletor 11: D é selecionado
            default: f = 32'b0;  // Valor default (não esperado)
        endcase
    end

endmodule