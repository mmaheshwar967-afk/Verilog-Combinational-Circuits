`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 01:25:19
// Design Name: 
// Module Name: ex32bcd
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


module ex32bcd(input wire [3:0] ex3,output wire [3:0]bcd , output invalid

    );
    
    assign invalid = (ex3 < 4'd3 || ex3 > 4'd12);
    assign bcd     = invalid ? 4'b0000 : ex3 - 4'd3;
endmodule
