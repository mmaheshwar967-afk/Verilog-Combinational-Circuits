`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 09:16:53
// Design Name: 
// Module Name: hs_tb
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

module hs_tb;
//declare of variables
    reg a_tb,b_tb;
    wire diff_tb,brr_tb;
//instantantion of circuits conn y name and position
    half_subtractor dut (a_tb,b_tb,diff_tb,brr_tb);
  // step 3  
    initial 
        begin
            {a_tb,b_tb} = 0;
        end
    //step 4 
    initial begin
            $monitor ("the value od a_tb %b b_tb %b ",a_tb,b_tb,diff_tb,brr_tb);
        a_tb =1'b1;
        b_tb =1'b1;       
        #1 ;
        a_tb =1'b0;
        b_tb =1'b0;
        #1;
        a_tb =1'b0;
        b_tb =1'b1;
        #1;
        a_tb =1'b0;
        b_tb =1'b1;
       
        #1;
        a_tb =1'b1;
        b_tb =1'b0;
        
        #1;
        a_tb =1'b1;
        b_tb =1'b1;
        
        
        
    end
endmodule