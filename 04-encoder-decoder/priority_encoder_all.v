`timescale 1ns / 1ps

module priority_encoder_all(
    input  [3:0]  in4,
    output reg [1:0] y4,
    output valid4,

    input  [7:0]  in8,
    output reg [2:0] y8,
    output valid8,

    input  [15:0] in16,
    output reg [3:0] y16,
    output valid16
);

    assign valid4  = |in4;
    assign valid8  = |in8;
    assign valid16 = |in16;

    // 4-to-2 Priority Encoder (in4[3] = highest priority)
    always @(*) begin
        if      (in4[3]) y4 = 2'b11;
        else if (in4[2]) y4 = 2'b10;
        else if (in4[1]) y4 = 2'b01;
        else             y4 = 2'b00;
    end

    // 8-to-3 Priority Encoder (in8[7] = highest priority)
    always @(*) begin
        if      (in8[7]) y8 = 3'b111;
        else if (in8[6]) y8 = 3'b110;
        else if (in8[5]) y8 = 3'b101;
        else if (in8[4]) y8 = 3'b100;
        else if (in8[3]) y8 = 3'b011;
        else if (in8[2]) y8 = 3'b010;
        else if (in8[1]) y8 = 3'b001;
        else             y8 = 3'b000;
    end

    // 16-to-4 Priority Encoder (in16[15] = highest priority)
    always @(*) begin
        if      (in16[15]) y16 = 4'b1111;
        else if (in16[14]) y16 = 4'b1110;
        else if (in16[13]) y16 = 4'b1101;
        else if (in16[12]) y16 = 4'b1100;
        else if (in16[11]) y16 = 4'b1011;
        else if (in16[10]) y16 = 4'b1010;
        else if (in16[9])  y16 = 4'b1001;
        else if (in16[8])  y16 = 4'b1000;
        else if (in16[7])  y16 = 4'b0111;
        else if (in16[6])  y16 = 4'b0110;
        else if (in16[5])  y16 = 4'b0101;
        else if (in16[4])  y16 = 4'b0100;
        else if (in16[3])  y16 = 4'b0011;
        else if (in16[2])  y16 = 4'b0010;
        else if (in16[1])  y16 = 4'b0001;
        else               y16 = 4'b0000;
    end

endmodule
