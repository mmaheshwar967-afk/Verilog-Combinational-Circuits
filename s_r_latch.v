`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 19:42:16
// Design Name: 
// Module Name: s_r_latch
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


module s_r_latch( input enb,rst,s,r, output reg q,q_bar

    );
    
    //reset logic
    //synch reset
    always @(enb)begin  //triggrr inide block when o to 1
        if (enb ) begin //when en is 1
            if (rst)begin
                q     <=    1'b0;
                q_bar <=    1'b1;
            end
            
            
            else   if(s==0 && r==0)begin //en 1 rst 0 another if stmt checks this else is for if (rst)
                        q     <=   q;
                        q_bar <=  q_bar;
                    end   
            
            else if (s==0 && r==1)begin
                        q     <=   1'b0;
                        q_bar <=   1'b1;
                    end
            
            else if (s==1 && r==0)begin
                        q     <=   1'b1;
                        q_bar <=   1'b0;
                    end
            
           else if (s==1 && r==1)begin
                        q     <=   1'bx;
                        q_bar <=   1'bx;
                    end
       end       
    end
endmodule
