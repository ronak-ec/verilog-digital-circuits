`timescale 1ns / 1ps

module decoder_all(
    input  [1:0] in2,
    input        en2,
    output reg [3:0] y2,

    input  [2:0] in3,
    input        en3,
    output reg [7:0] y3,

    input  [3:0] in4,
    input        en4,
    output reg [15:0] y4
);

    // 2-to-4 Decoder
    always @(*) begin
        y2 = 4'b0000;
        if (en2)
            y2[in2] = 1'b1;
    end

    // 3-to-8 Decoder
    always @(*) begin
        y3 = 8'b00000000;
        if (en3)
            y3[in3] = 1'b1;
    end

    // 4-to-16 Decoder
    always @(*) begin
        y4 = 16'b0000000000000000;
        if (en4)
            y4[in4] = 1'b1;
    end

endmodule
