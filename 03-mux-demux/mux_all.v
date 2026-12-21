`timescale 1ns / 1ps
// Design file: all four multiplexers in one single module
// File name and module name are both mux_all

module mux_all(
    input [1:0] in2,
    input sel2,
    output y2,

    input [3:0] in4,
    input [1:0] sel4,
    output y4,

    input [7:0] in8,
    input [2:0] sel8,
    output y8,

    input [15:0] in16,
    input [3:0] sel16,
    output y16
);
    // 2x1 multiplexer
    assign y2 = sel2 ? in2[1] : in2[0];

    // 4x1 multiplexer
    assign y4 = in4[sel4];

    // 8x1 multiplexer
    assign y8 = in8[sel8];

    // 16x1 multiplexer
    assign y16 = in16[sel16];
endmodule
