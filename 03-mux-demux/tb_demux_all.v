`timescale 1ns / 1ps

// Testbench for the single-module design demux_all

module tb_demux_all;
    reg in2;
    reg sel2;
    wire [1:0] y2;

    reg in4;
    reg [1:0] sel4;
    wire [3:0] y4;

    reg in8;
    reg [2:0] sel8;
    wire [7:0] y8;

    reg in16;
    reg [3:0] sel16;
    wire [15:0] y16;

    integer i;

    demux_all dut(
        .in2(in2),   .sel2(sel2),   .y2(y2),
        .in4(in4),   .sel4(sel4),   .y4(y4),
        .in8(in8),   .sel8(sel8),   .y8(y8),
        .in16(in16), .sel16(sel16), .y16(y16)
    );

    initial begin
        $monitor("Time=%0t | sel16=%b y16=%b | sel8=%b y8=%b | sel4=%b y4=%b | sel2=%b y2=%b",
                 $time, sel16, y16, sel8, y8, sel4, y4, sel2, y2);

        in2 = 1'b1;
        in4 = 1'b1;
        in8 = 1'b1;
        in16 = 1'b1;

        for (i = 0; i < 16; i = i + 1) begin
            sel2 = i;
            sel4 = i;
            sel8 = i;
            sel16 = i;
            #10;
        end

        // When input is 0, every output must be 0
        in2 = 1'b0;
        in4 = 1'b0;
        in8 = 1'b0;
        in16 = 1'b0;
        sel2 = 1'b1;
        sel4 = 2'b10;
        sel8 = 3'b101;
        sel16 = 4'b1001;
        #10;

        $finish;
    end
endmodule
