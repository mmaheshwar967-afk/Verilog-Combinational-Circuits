`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 00:50:15
// Design Name: 
// Module Name: encoder_4_2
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


module encoder_4_2(input [3:0]din,output reg[1:0]y);
        always @(*)begin
        
//         if(din==4'b0001)
//            y=2'b00;
//          else if (din==4'b0010)
//             y=2'b01;
//          else if(din==4'b0100)
//            y=2'b10;
//          else if(din==4'b1000)
//            y=2'b11;

            case(din)
                4'b0001 :y=2'b00;
                4'b0010 :y=2'b01;
                4'b0100 :y=2'b10;
                4'b1000 :y=2'b11;
                default :y=0;
            endcase
          
         end
endmodule
