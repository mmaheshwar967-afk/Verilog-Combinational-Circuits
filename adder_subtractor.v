`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:19:51
// Design Name: 
// Module Name: adder_subtractor
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

`timescale 1ns/1ps

module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire carry
);
    assign sum   = a ^ b ^ cin;
    assign carry = (a & b) | (b & cin) | (a & cin);
endmodule

module adder_subtractor (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       mode,       // 0 = Addition, 1 = Subtraction
    output wire [3:0] result,
    output wire       carry_out,
    output wire       overflow
);
    wire [3:0] b_x;
    wire [4:0] c;

    assign b_x       = b ^ {4{mode}};
    assign c[0]      = mode;
    assign carry_out = c[4];
    assign overflow  = c[3] ^ c[4];

    full_adder fa0 (
        .a(a[0]),
        .b(b_x[0]),
        .cin(c[0]),
        .sum(result[0]),
        .carry(c[1])
    );

    full_adder fa1 (
        .a(a[1]),
        .b(b_x[1]),
        .cin(c[1]),
        .sum(result[1]),
        .carry(c[2])
    );

    full_adder fa2 (
        .a(a[2]),
        .b(b_x[2]),
        .cin(c[2]),
        .sum(result[2]),
        .carry(c[3])
    );

    full_adder fa3 (
        .a(a[3]),
        .b(b_x[3]),
        .cin(c[3]),
        .sum(result[3]),
        .carry(c[4])
    );
endmodule

module tb_adder_subtractor;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        mode;
    wire [3:0] result;
    wire       carry_out;
    wire       overflow;

    adder_subtractor dut (
        .a(a),
        .b(b),
        .mode(mode),
        .result(result),
        .carry_out(carry_out),
        .overflow(overflow)
    );

    initial begin
        $monitor("t=%0t | mode=%b | a=%b (%0d) | b=%b (%0d) | result=%b (%0d) | carry_out=%b | overflow=%b",
                 $time, mode, a, $signed(a), b, $signed(b), result, $signed(result), carry_out, overflow);

        mode = 1'b0; a = 4'd3;  b = 4'd4; #10; // Add: 3 + 4 = 7
        mode = 1'b0; a = 4'd7;  b = 4'd2; #10; // Add: signed overflow (+7 + +2 = -7 in 4-bit signed)
        mode = 1'b0; a = 4'd15; b = 4'd1; #10; // Add: carry_out = 1
        mode = 1'b1; a = 4'd9;  b = 4'd4; #10; // Sub: 9 - 4 = 5
        mode = 1'b1; a = 4'd4;  b = 4'd9; #10; // Sub: 4 - 9 = -5 (4'b1011)

        $finish;
    end
endmodule