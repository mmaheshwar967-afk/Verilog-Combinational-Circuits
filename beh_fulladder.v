`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 08:24:30
// Design Name: 
// Module Name: beh_fulladder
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


module beh_fulladder(input a,b,cin,output reg sum,carry);
    
    always @(*)
        begin
            sum = a^b^cin;
            carry = (a & b) | (b & cin) |(a & cin);
        end
endmodule

