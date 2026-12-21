`timescale 1ns / 1ps
// Design file: 1x2, 1x4, 1x8 and 1x16 demultiplexers in one single module
// Behavioral method: always @(*)
// File name and module name are both demux_all

module demux_all(
    input in2,
    input sel2,
    output reg [1:0] y2,

    input in4,
    input [1:0] sel4,
    output reg [3:0] y4,

    input in8,
    input [2:0] sel8,
    output reg [7:0] y8,

    input in16,
    input [3:0] sel16,
    output reg [15:0] y16
);
    // 1x2 demultiplexer
    always @(*) begin
        y2 = 2'b00;
        y2[sel2] = in2;
    end

    // 1x4 demultiplexer
    always @(*) begin
        y4 = 4'b0000;
        y4[sel4] = in4;
    end

    // 1x8 demultiplexer
    always @(*) begin
        y8 = 8'b00000000;
        y8[sel8] = in8;
    end

    // 1x16 demultiplexer
    always @(*) begin
        y16 = 16'b0000000000000000;
        y16[sel16] = in16;
    end
endmodule
