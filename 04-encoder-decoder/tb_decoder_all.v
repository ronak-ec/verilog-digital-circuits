`timescale 1ns / 1ps

module tb_decoder_all;

    reg  [1:0]  in2;
    reg         en2;
    wire [3:0]  y2;

    reg  [2:0]  in3;
    reg         en3;
    wire [7:0]  y3;

    reg  [3:0]  in4;
    reg         en4;
    wire [15:0] y4;

    integer i;

    decoder_all dut (
        .in2(in2), .en2(en2), .y2(y2),
        .in3(in3), .en3(en3), .y3(y3),
        .in4(in4), .en4(en4), .y4(y4)
    );

    initial begin
        // Case 1: enable = 1, badha input ek-ek kari ne
        en2 = 1'b1;
        en3 = 1'b1;
        en4 = 1'b1;

        for (i = 0; i < 16; i = i + 1) begin
            in4 = i;
            in3 = i % 8;
            in2 = i % 4;
            #10;
            $display("i=%0d  in2=%b y2=%b | in3=%b y3=%b | in4=%b y4=%b",
                     i, in2, y2, in3, y3, in4, y4);
        end

        // Case 2: enable = 0, output badha zero thava joiye
        en2 = 1'b0;
        en3 = 1'b0;
        en4 = 1'b0;
        in2 = 2'b10;
        in3 = 3'b101;
        in4 = 4'b1001;
        #10;
        $display("ENABLE OFF  y2=%b  y3=%b  y4=%b", y2, y3, y4);

        $finish;
    end

endmodule
