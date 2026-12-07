`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 21:00:12
// Design Name: 
// Module Name: tb_s_r_latch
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


module tb_s_r_latch;

    reg enb,rst,s,r;
    wire q,q_bar;
    
    s_r_latch dut(enb,rst,s,r,q,q_bar);
    
    initial begin
        {enb,rst,s,r}  =0;
     end
     
     
     always #5 enb = ~enb;
     
     
     initial begin
     
     
     
        rst = 1;
        #10;
        rst = 0;
        //hold condition
        s =0;
        r=0;
        #10;
        //reset condition
        s=0;
        r=1;
        #10;
        //set condition
        s=1;
        r=0;
        #10;
        //invalid cond
        s=1;
        r=1;     
        
     end
        
endmodule
