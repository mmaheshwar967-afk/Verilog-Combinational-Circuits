`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 09:42:20
// Design Name: 
// Module Name: rip_car_tb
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


module rip_car_tb;
    reg [3:0] a_tb,b_tb;
    reg c_tb;
    wire [3:0]sum_tb;
    wire carry_tb;
   
   ripple_carry_adder_4bit dut(a_tb,b_tb,c_tb,sum_tb,carry_tb) ;
   
   initial begin
    {a_tb,b_tb,c_tb} = 0;
   end
    
    initial begin
        a_tb=4'b0110;
        b_tb=4'b1110; 
        c_tb =1;
        $monitor("sum %b cary %b",sum_tb,carry_tb);
        
    end
    
endmodule
