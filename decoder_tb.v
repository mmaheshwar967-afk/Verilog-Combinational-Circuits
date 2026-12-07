`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 02:07:10
// Design Name: 
// Module Name: decoder_tb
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


module decoder_tb( );

    reg [1:0] d_tb;
    wire [3:0] y_tb;
    
    decoder_2_4 dut(d_tb,y_tb);
    
    initial begin
        d_tb=2'b00;
    end
    
    initial begin
        $monitor("d_tb %b y_tb %b",d_tb,y_tb );
        d_tb=00;
        #5;
        d_tb=01;
        #7;
        d_tb=10;
        #10;
        d_tb=11;
        #20;
        $finish();
    end
endmodule
