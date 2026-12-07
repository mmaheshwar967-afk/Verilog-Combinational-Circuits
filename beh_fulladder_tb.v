`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 08:35:24
// Design Name: 
// Module Name: beh_fulladder_tb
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


module beh_fulladder_tb;
//declare of variables
    reg a_tb,b_tb,cin_tb;
    wire sum_tb,carry_tb;
//instantantion of circuits conn y name and position
    beh_fulladder dut (a_tb,b_tb,cin_tb,sum_tb,carry_tb);
  // step 3  
    initial 
        begin
            {a_tb,b_tb,cin_tb} = 0;
        end
    //step 4 
    initial begin
            $monitor ("the value od a_tb %b b_tb %b c_tb %b",a_tb,b_tb,cin_tb,sum_tb,carry_tb);
        a_tb =1'b1;
        b_tb =1'b1;
        cin_tb =1'b1;
        
        #1 ;
        a_tb =1'b0;
        b_tb =1'b0;
        cin_tb =1'b1;
        #1;
        a_tb =1'b0;
        b_tb =1'b1;
        cin_tb =1'b0;
        #1;
        a_tb =1'b0;
        b_tb =1'b1;
        cin_tb =1'b1;
        #1;
        a_tb =1'b1;
        b_tb =1'b0;
        cin_tb =1'b0;
        #1;
        a_tb =1'b1;
        b_tb =1'b1;
        cin_tb =1'b0;
        
        
    end
endmodule