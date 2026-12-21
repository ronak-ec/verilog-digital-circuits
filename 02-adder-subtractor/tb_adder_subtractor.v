`timescale 1ns / 1ps
module tb_adder_subtractor;
    reg a, b, cin, bin;
    wire ha_sum, ha_carry, fa_sum, fa_carry;
    wire hs_diff, hs_borrow, fs_diff, fs_borrow;
    integer i;

    adder_subtractor dut (.a(a), .b(b), .cin(cin), .bin(bin),
        .ha_sum(ha_sum), .ha_carry(ha_carry),
        .fa_sum(fa_sum), .fa_carry(fa_carry),
        .hs_diff(hs_diff), .hs_borrow(hs_borrow),
        .fs_diff(fs_diff), .fs_borrow(fs_borrow));
// Behavioral method 
    initial begin
        $monitor("a=%b b=%b cin=%b bin=%b | HA s=%b c=%b | FA s=%b c=%b | HS d=%b bor=%b | FS d=%b bor=%b",
                 a, b, cin, bin, ha_sum, ha_carry, fa_sum, fa_carry,
                 hs_diff, hs_borrow, fs_diff, fs_borrow);
        for (i = 0; i < 16; i = i + 1) begin
            {a, b, cin, bin} = i[3:0];
            #10;
        end
        $finish;
    end
endmodule
