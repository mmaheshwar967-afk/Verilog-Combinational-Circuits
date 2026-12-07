`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 19:35:33
// Design Name: 
// Module Name: s_r_ff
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


module s_r_ff(input s,r,output reg qn

    );
    
    always @ posedge_clk (s,r)begin
        2'b00 : qn=qn; //hold or memory state
        2'b01 : qn=0;
        2'b10 : qn=1;
        2'b11 : qn=x;
        
        default :qn=0;
    end
endmodule
