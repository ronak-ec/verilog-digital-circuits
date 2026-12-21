`timescale 1ns / 1ps

module tb_priority_encoder_all;

    reg  [3:0]  in4;
    wire [1:0]  y4;
    wire        valid4;

    reg  [7:0]  in8;
    wire [2:0]  y8;
    wire        valid8;

    reg  [15:0] in16;
    wire [3:0]  y16;
    wire        valid16;

    priority_encoder_all dut (
        .in4(in4),   .y4(y4),   .valid4(valid4),
        .in8(in8),   .y8(y8),   .valid8(valid8),
        .in16(in16), .y16(y16), .valid16(valid16)
    );

    task apply_input;
        input [3:0]  a4;
        input [7:0]  a8;
        input [15:0] a16;
        begin
            in4 = a4;
            in8 = a8;
            in16 = a16;
            #10;
            $display("in4=%b y4=%b v4=%b | in8=%b y8=%b v8=%b | in16=%b y16=%b v16=%b",
                     in4, y4, valid4, in8, y8, valid8, in16, y16, valid16);
        end
    endtask

    initial begin
        // Case 1: koi input active nahi
        apply_input(4'b0000, 8'b00000000, 16'b0000000000000000);

        // Case 2: fakt ek input active
        apply_input(4'b0100, 8'b00100000, 16'b0000001000000000);

        // Case 3: be input active - moto number jeetshe
        apply_input(4'b0110, 8'b00101000, 16'b0000000010100000);

        // Case 4: badha input active - sauthi moto jeetshe
        apply_input(4'b1111, 8'b11111111, 16'b1111111111111111);

        // Case 5: vachche na ghana input active
        apply_input(4'b0011, 8'b00010101, 16'b0000010000000100);

        $finish;
    end

endmodule
