`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 01:13:18
// Design Name: 
// Module Name: bin2ex3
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


module bin2ex3(input wire [3:0] bcd, output wire [3:0] ex3, output wire invald

    );
    
    assign invalid = (bcd > 4'd9);
    assign ex3     = invalid ? 4'b0000 : bcd + 4'd3;
endmodule
