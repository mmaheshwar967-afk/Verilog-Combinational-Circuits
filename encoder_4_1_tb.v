`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 00:58:13
// Design Name: 
// Module Name: encoder_4_1_tb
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


module encoder_4_1_tb(  );
    reg [3:0]din_tb;
    wire [1:0]y_tb;
    
   encoder_4_2  dut(din_tb,y_tb);
    
    initial begin
        {din_tb}=0;
    end
    
    initial begin
        din_tb=4'b0001;
        #5;
        din_tb=4'b0010;
        #5;
        din_tb=4'b0100;
        #5;
        din_tb=4'b1000;
        #30;
        $finish();     
    end
endmodule
