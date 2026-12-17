`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.12.2026 21:00:06
// Design Name: 
// Module Name: flaglogic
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


module flag_logic (
    input  wire [2:0] op,
    input  wire       valid,
    input  wire       cout,
    input  wire       ovf_in,
    input  wire       err_bcd2xs3,
    input  wire       err_xs32bcd,
    input  wire [7:0] y,

    output wire       carry,
    output wire       borrow,
    output wire       ovf,
    output wire       zero,
    output wire       err
);

localparam [2:0] OP_ADD      = 3'd0,
                 OP_SUB      = 3'd1,
                 OP_BIN2GRAY = 3'd2,
                 OP_GRAY2BIN = 3'd3,
                 OP_BCD2XS3  = 3'd4,
                 OP_XS32BCD  = 3'd5,
                 OP_BIN2BCD  = 3'd6,
                 OP_BINBCD   = 3'd7;

wire is_add     = valid & (op == OP_ADD);
wire is_sub     = valid & (op == OP_SUB);
wire is_bcd2xs3 = valid & (op == OP_BCD2XS3);
wire is_xs32bcd = valid & (op == OP_XS32BCD);

assign carry  = is_add & cout;
assign borrow = is_sub & ~cout;
assign ovf    = (is_add | is_sub) & ovf_in;
assign zero   = valid & ~(|y);

assign err = (is_bcd2xs3 & err_bcd2xs3) |
             (is_xs32bcd & err_xs32bcd);

endmodule
