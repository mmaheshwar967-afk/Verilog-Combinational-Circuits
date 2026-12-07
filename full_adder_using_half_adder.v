`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.11.2026 03:20:57
// Design Name: 
// Module Name: full_adder_using_half_adder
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


module full_adder_using_half_adder(a,b,cin,output sum,carry);
    wire w1,w2,w3;
    
    ha h1(.a(a_fa),.b(b_fa),.sum(w1),.carry(w2));
    ha h2(.a(w1),.b(c_fa),.sum(s_fa),.carry(w3));
    or (c_fa,w3,w2);

endmodule
