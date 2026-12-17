`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 19:39:33
// Design Name: 
// Module Name: flag_logic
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


/*module flag_logic(

    );
endmodule*/

module parameter_example #(parameter  a_width = 3,b_width=8,y_width=8)(input [a_width-1:0]a,input [b_width-1:0]b,output reg [y_width-1:0]y );
    integer i;
    parameter bound = 8;
    always @(*)
        begin
           for(i=0;i<bound;i=i+1)
            y = a+b;
        end
endmodule

module parameter_tb;
    parameter a_width = 16;
    parameter b_width = 16;
    parameter y_width = 16;
    
    reg [a_width-1:0]a_tb;
    reg [b_width-1:0]b_tb;
    wire[y_width-1:0]y_tb;
    integer i;
    
    parameter_example #(a_width,b_width,y_width) dut (a_tb,b_tb,y_tb);
    
    initial begin
        {a_tb,b_tb} = 0;
    end
    
    initial begin
        #10;
        a_tb = 16'b 0000_1111_0000_1010;
        b_tb = 16'b 1010_0000_1110_0011;
        #3;
        for(i=0; i<8; i=i+1) begin
            $display(" time %t Iteration=%0d, A=%b, B=%b, Y=%b",$time,
                      i, a_tb, b_tb, y_tb);
        end
        $finish();
    end
    
endmodule
