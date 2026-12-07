`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 22:58:43
// Design Name: 
// Module Name: demux_2_1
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


module demux_2_1(input s,input in,output reg [1:0]y );
    always @(*)begin
//        case(s)
//        0: begin
//                y[0]=in;
//                y[1]=0;       
//           end
//        1:  begin
//                y[0] =0;
//                y[1] =in;
//            end
            
//        endcase

         if (s==1'b0)
          begin
            y[0] =in;
            y[1] =0;
          end
         else 
            begin
                y[0] =0;
                y[1] =in; 
            end
    end
endmodule
