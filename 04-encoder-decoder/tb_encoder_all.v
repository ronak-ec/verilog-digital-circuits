`timescale 1ns / 1ps

module tb_encoder_all;

    reg  [3:0]  in4;
    wire [1:0]  y4;
    wire        valid4;

    reg  [7:0]  in8;
    wire [2:0]  y8;
    wire        valid8;

    reg  [15:0] in16;
    wire [3:0]  y16;
    wire        valid16;

    integer i;

    encoder_all dut (
        .in4(in4),   .y4(y4),   .valid4(valid4),
        .in8(in8),   .y8(y8),   .valid8(valid8),
        .in16(in16), .y16(y16), .valid16(valid16)
    );

    initial begin
        // Case 1: koi input active nahi -> valid = 0
        in4 = 4'b0000;
        in8 = 8'b00000000;
        in16 = 16'b0000000000000000;
        #10;
        $display("ZERO  in16=%b  y16=%b  valid16=%b", in16, y16, valid16);

        // Case 2: ek-ek input active karo (one-hot)
        for (i = 0; i < 16; i = i + 1) begin
            in16 = (16'b1 << i);
            in8  = (8'b1  << (i % 8));
            in4  = (4'b1  << (i % 4));
            #10;
            $display("i=%0d  in4=%b y4=%b v4=%b | in8=%b y8=%b v8=%b | in16=%b y16=%b v16=%b",
                     i, in4, y4, valid4, in8, y8, valid8, in16, y16, valid16);
        end

        $finish;
    end

endmodule
