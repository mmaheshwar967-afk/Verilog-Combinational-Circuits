`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 22:18:38
// Design Name: 
// Module Name: priority_encoder_8_3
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


/*module priority_encoder_8_3(input [7:0] req,output reg [2:0] op ,output reg valid );

    always @(*)
        begin 
            valid = 1'b1;
            casez(req)
                8'b1xxxxxxx : op = 3'b111; // 7 had high priorty
                8'b01xxxxxx : op = 3'b110;
                8'b001xxxxx : op = 3'b101;
                8'b0001xxxx : op = 3'b100;
                8'b00001xxx : op = 3'b011;
                8'b000001xx : op = 3'b010;
                8'b0000001x : op = 3'b001;
                8'b00000001 : op = 3'b000;
                
                default     :begin
                              op = 3'bx;
                              valid = 1'b0;
                            
                             end
            endcase
        end
endmodule


module tb_priority;
  reg [7:0]req_tb;
  wire [2:0]op_tb;
  wire valid_tb;
  
  priority_encoder_8_3 dut(req_tb,op_tb,valid_tb);
  
  initial begin
    req_tb = 0;
  end
  
  initial begin
    	req_tb = 8'b00000001;
    	$monitor("value of op is %b valid %b",op_tb,valid_tb);
    	#10;
    	req_tb = 8'bx1000001;
    	#10;
    	$finish();
    
  end
endmodule  */

`timescale 1ns/1ps

module priority_encoder_8to3 (
    input  wire [7:0] req,
    output reg  [2:0] op_code,
    output reg        valid
);
    always @(*) begin
        valid = 1'b1;
        casez (req)
            8'b1???????: op_code = 3'b111;
            8'b01??????: op_code = 3'b110;
            8'b001?????: op_code = 3'b101;
            8'b0001????: op_code = 3'b100;
            8'b00001???: op_code = 3'b011;
            8'b000001??: op_code = 3'b010;
            8'b0000001?: op_code = 3'b001;
            8'b00000001: op_code = 3'b000;
            default: begin
                op_code = 3'bxxx;
                valid   = 1'b0;
            end
        endcase
    end
endmodule

module tb_priority_encoder_8to3;
    reg  [7:0] req;
    wire [2:0] op_code;
    wire       valid;

    priority_encoder_8to3 dut (
        .req(req),
        .op_code(op_code),
        .valid(valid)
    );

    initial begin
        $monitor("t=%0t | req=%b | op_code=%b | valid=%b", $time, req, op_code, valid);
        req = 8'b0000_0000; #10;
        req = 8'b0000_0001; #10;
        req = 8'b1010_0101; #10;
        req = 8'b0101_1111; #10;
        req = 8'bx100_0001; #10;
        $finish;
    end
endmodule




