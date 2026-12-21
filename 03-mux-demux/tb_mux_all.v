`timescale 1ns / 1ps

// Testbench for the single-module design mux_all

module tb_mux_all;
    reg [1:0]  in2;
    reg        sel2;
    wire       y2;

    reg [3:0]  in4;
    reg [1:0]  sel4;
    wire       y4;

    reg [7:0]  in8;
    reg [2:0]  sel8;
    wire       y8;

    reg [15:0] in16;
    reg [3:0]  sel16;
    wire       y16;

    integer i;

    mux_all dut(
        .in2(in2),   .sel2(sel2),   .y2(y2),
        .in4(in4),   .sel4(sel4),   .y4(y4),
        .in8(in8),   .sel8(sel8),   .y8(y8),
        .in16(in16), .sel16(sel16), .y16(y16)
    );

    initial begin
        $monitor("Time=%0t | sel16=%b y16=%b | sel8=%b y8=%b | sel4=%b y4=%b | sel2=%b y2=%b",
                 $time, sel16, y16, sel8, y8, sel4, y4, sel2, y2);

        in2  = 2'b10;
        in4  = 4'b1010;
        in8  = 8'b10110100;
        in16 = 16'b1010101010101010;

        for (i = 0; i < 16; i = i + 1) begin
            sel2  = i;
            sel4  = i;
            sel8  = i;
            sel16 = i;
            #10;
        end

        $finish;
    end
endmodule
