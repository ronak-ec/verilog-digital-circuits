`timescale 1ns / 1ps

module encoder_all(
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

    // valid = 1 when at least one input is active
    assign valid4  = |in4;
    assign valid8  = |in8;
    assign valid16 = |in16;

    // 4-to-2 Encoder
    always @(*) begin
        case (in4)
            4'b0001: y4 = 2'b00;
            4'b0010: y4 = 2'b01;
            4'b0100: y4 = 2'b10;
            4'b1000: y4 = 2'b11;
            default: y4 = 2'b00;
        endcase
    end

    // 8-to-3 Encoder
    always @(*) begin
        case (in8)
            8'b00000001: y8 = 3'b000;
            8'b00000010: y8 = 3'b001;
            8'b00000100: y8 = 3'b010;
            8'b00001000: y8 = 3'b011;
            8'b00010000: y8 = 3'b100;
            8'b00100000: y8 = 3'b101;
            8'b01000000: y8 = 3'b110;
            8'b10000000: y8 = 3'b111;
            default:     y8 = 3'b000;
        endcase
    end

    // 16-to-4 Encoder
    always @(*) begin
        case (in16)
            16'b0000000000000001: y16 = 4'b0000;
            16'b0000000000000010: y16 = 4'b0001;
            16'b0000000000000100: y16 = 4'b0010;
            16'b0000000000001000: y16 = 4'b0011;
            16'b0000000000010000: y16 = 4'b0100;
            16'b0000000000100000: y16 = 4'b0101;
            16'b0000000001000000: y16 = 4'b0110;
            16'b0000000010000000: y16 = 4'b0111;
            16'b0000000100000000: y16 = 4'b1000;
            16'b0000001000000000: y16 = 4'b1001;
            16'b0000010000000000: y16 = 4'b1010;
            16'b0000100000000000: y16 = 4'b1011;
            16'b0001000000000000: y16 = 4'b1100;
            16'b0010000000000000: y16 = 4'b1101;
            16'b0100000000000000: y16 = 4'b1110;
            16'b1000000000000000: y16 = 4'b1111;
            default:              y16 = 4'b0000;
        endcase
    end

endmodule
