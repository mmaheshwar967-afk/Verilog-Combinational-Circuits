`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 19:18:13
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


module mux_2_1(input s,input[1:0]i,output reg y);
    always@(s,i)
        begin
//            case(s)
//            0: y=i[0];
//            1: y=i[1];
//            default : y=0;//latch formed output connected to input defaut value
    
//            endcase 
              //code using if else stmt
              
              if(s)
                y=i[1];
              else 
                y=i[0];
              
              
              
         end
         
      
endmodule
