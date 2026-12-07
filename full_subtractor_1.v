`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 21:04:57
// Design Name: 
// Module Name: full_subtractor_1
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


module full_subtractor_1(input a,b,bin, output diff,brr

    );
    
    wire w1,w2,w3,w4;
    
    xor(diff,a,b,bin);
    not n1(w1,a);
    and a1(w2,w1,b);
    and a2(w3,b,bin);
    and n2(w4,w1,bin);
    or b1(brr,w2,w3,w4);
endmodule
