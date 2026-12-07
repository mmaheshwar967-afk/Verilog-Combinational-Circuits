`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 20:43:39
// Design Name: 
// Module Name: mux_4_1_tb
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


module mux_4_1_tb;
    reg [3:0]i;
    reg [1:0]s;
    wire y;
    
    mux_4_1 dut (s,i,y);
    
    initial begin
        {s,i}=0;
    end
    
    initial begin
         $monitor("the vale of i =%b s=%b,y=%b",i,s,y);
        s=2'b00;
        i=3'b0010;
        #10;
        s=01;
        i=3'b1110;
        #10;
        s=10;
        i=3'b1101;
        #10;
        s=11;
        i=3'b1101;
        #40
        $finish();
        
        
    end
endmodule