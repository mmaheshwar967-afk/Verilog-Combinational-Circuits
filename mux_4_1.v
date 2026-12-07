`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 20:37:20
// Design Name: 
// Module Name: mux_4_1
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


module mux_4_1(input [1:0]s,input[3:0]i,output reg  y );
    always@(*)begin//    
        case(s)
            2'b00 :y=i[0];
            2'b01 :y=i[1];
            2'b10 :y=i[2];
            2'b11 :y=i[3];
            default : y=0;     
            
            endcase
//            if(s==2'b00)
//                y=i[0];
//            else 
//                if (s==2'b01)
//                    y=i[1];
//            else
//                if (s==2'b10)
//                    y=i[2];
//            else y=i[3];
    end
endmodule
