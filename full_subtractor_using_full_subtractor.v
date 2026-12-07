`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 21:31:47
// Design Name: 
// Module Name: full_subtractor_using_full_subtractor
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


module full_subtractor_using_full_subtractor(input a_fs,b_fs,bin_fs,output diff_fs,brr_fs



    );
    wire w1,w2,w3;
    
    full_subtractor fs1 (.a(a_fs),.b(b_fs),.diff(w1),.brr(w2));
    full_subtractor fs2 (.a(w1),.b(bin_fs),.diff(diff_fs),.brr(w3));
    or n1(brr_fs,w3,w2);
endmodule
