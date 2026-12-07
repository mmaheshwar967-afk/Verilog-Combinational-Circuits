`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.11.2026 03:19:43
// Design Name: 
// Module Name: full_adder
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


module full_adder(input a,b,cin,output sum,carry);
  wire n1,n2,n3;
  
  xor a1(sum,a,b,cin);
  and a2(n1,a,b);
  and a3(n2,b,cin);
  and a4(n3,a,cin);
  or  a5(carry,n1,n2,n3);
 
endmodule