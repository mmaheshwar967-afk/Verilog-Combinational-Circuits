`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.11.2026 03:27:13
// Design Name: 
// Module Name: fa_using_ha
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


module fa_using_ha(input a,b,cin,output sum,carry);


    wire w1,w2,w3;
    half_adder h1(.a(a_fa),.b(b_fa),.sum(w1),.carry(w2));
    half_adder h2(.a(w1),.b(c_fa),.sum(s_f),.carry(w3));
    or (c_fa,w3,w2);
   
endmodule
