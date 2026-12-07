`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 19:26:42
// Design Name: 
// Module Name: mux_2_1_tb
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


module mux_2_1_tb;
    reg [1:0]i;
    reg s;
    wire y;
    
    mux_2_1 dut (s,i,y);
    
    initial begin
        {s,i}=0;
    end
    
    initial begin
         $monitor("the vale of i =%b s=%b,y=%b",i,s,y);
        s=0;
        i=2'b00;
        #10;
        s=1;
        i=2'b10;
        #10;
        s=0;
        i=2'b11;
        #30;
        $finish();
        
        
    end
endmodule
