`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 20:21:24
// Design Name: 
// Module Name: sr_gate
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


module sr_gate(input s,r,en,output qn,qn_bar

    );
    
    wire s_bar,r_bar;
    
    //link of en with s r inputs
    nand n1 (s_bar,s,en);
    nand n2 (r_bar,en,r);
    
    //cross coupled latch with s bar and r bar wires
    
    nand n3 (qn,s_bar,qn_bar);
    nand n4 (qn_bar,qn,r_bar);
    
endmodule
