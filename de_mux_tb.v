`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 23:09:56
// Design Name: 
// Module Name: de_mux_tb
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


module de_mux_tb( );
    reg s_tb;
    reg in_tb;
    wire [1:0]y_tb;
    
    demux_2_1  dut(s_tb,in_tb,y_tb);
    
    initial begin
        {s_tb,in_tb}=0;
    end
    
    initial begin
            $monitor("s_tb =%b in_tb %b y_tb %b",s_tb,in_tb,y_tb);
        s_tb =0;
        in_tb =1;//10 //y0 y1
        #5
        s_tb =0;
        in_tb =0;//00
        #15;
        s_tb =1;
        in_tb =0;//00
        #20;
        s_tb =1;
        in_tb =1;//01
        #100
        $finish();
        
        
    end
endmodule
