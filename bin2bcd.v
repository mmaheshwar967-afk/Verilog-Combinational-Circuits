`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 10:09:35
// Design Name: 
// Module Name: bin2bcd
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


module bin2bcd(input wire [3:0] bin, output wire [3:0] tens , output wire ones

    );
    
    wire gt9;
    wire [4:0] corrected;
   // here internal wires used for logic connection source to destinaton corrected wire is acr as sourceconnect to output f tens and ones
    
    assign gt9        = (bin > 4'd9);//comparison gets true 1 or false 0
    assign corrected  = gt9 ? (bin + 5'd6) : {1'b0,bin};//correction bcd get passed 0 if true pasdded by 1 if false added bin +dec 6
    assign tens       = {3'b000,corrected[4]};//assign internal wires to outout using concatenation 
    assign ones       = corrected[3:0];//every digit reprsented by bcd
endmodule
