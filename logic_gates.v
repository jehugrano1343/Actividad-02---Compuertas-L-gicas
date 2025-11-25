// logic_gates.v
module logic_gates(
    input  wire a,
    input  wire b,
    output wire and_y,
    output wire nand_y,
    output wire or_y,
    output wire nor_y,
    output wire not_a,   // NOT de 'a'
    output wire xor_y,
    output wire xnor_y
);
    assign and_y  = a & b;
    assign nand_y = ~(a & b);
    assign or_y   = a | b;
    assign nor_y  = ~(a | b);
    assign not_a  = ~a;         // Cambia a ~b si así te lo piden
    assign xor_y  = a ^ b;
    assign xnor_y = ~(a ^ b);
endmodule

