`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 20:14:46
// Design Name: 
// Module Name: mux_2_1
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


module mux_2_1(
    input [4:0] in1,in2, input sel, output reg  [4:0]y
);
    always @(*)
    begin
        case(sel)
            1'b0 : y = in1;
            1'b1 : y = in2;
        endcase
    end
endmodule