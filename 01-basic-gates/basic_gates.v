`timescale 1ns / 1ps
// Basic logic gates in one module (dataflow modeling)
module basic_gates(
    input  a,
    input  b,
    output y_not,
    output y_and,
    output y_or,
    output y_nand,
    output y_nor,
    output y_xor,
    output y_xnor
);
    assign y_not  = ~a;
    assign y_and  = a & b;
    assign y_or   = a | b;
    assign y_nand = ~(a & b);
    assign y_nor  = ~(a | b);
    assign y_xor  = a ^ b;
    assign y_xnor = ~(a ^ b);
endmodule
