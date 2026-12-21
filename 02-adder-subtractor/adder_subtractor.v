`timescale 1ns / 1ps
// Half/full adder and half/full subtractor in one module
module adder_subtractor(
    input  a,
    input  b,
    input  cin,     // carry-in for full adder
    input  bin,     // borrow-in for full subtractor
    output ha_sum,  output ha_carry,
    output fa_sum,  output fa_carry,
    output hs_diff, output hs_borrow,
    output fs_diff, output fs_borrow
);
    // Half adder
    assign ha_sum   = a ^ b;
    assign ha_carry = a & b;

    // Full adder
    assign fa_sum   = a ^ b ^ cin;
    assign fa_carry = (a & b) | (b & cin) | (a & cin);

    // Half subtractor (a - b)
    assign hs_diff   = a ^ b;
    assign hs_borrow = (~a) & b;

    // Full subtractor (a - b - bin)
    assign fs_diff   = a ^ b ^ bin;
    assign fs_borrow = ((~a) & b) | ((~(a ^ b)) & bin);
endmodule
