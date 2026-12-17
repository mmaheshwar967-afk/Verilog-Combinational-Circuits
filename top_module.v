`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 20:18:34
// Design Name: 
// Module Name: top_module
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


module top_module(
input [7:0]req,input [3:0]a,b,input[1:0]dest,output  [7:0]fn_act,output carry,borrow,ovf,zero,err,output [7:0] y0,y1,y2,y3
    );
    
    wire [2:0] op_w;
    wire valid_w;
    
    priority_encoder_8to3 pec(req,op_w,valid_w);
    decoder_3_8 dec(op_w,valid_w,fn_act);
    
    wire [3:0] sum_asb;
    wire cout_asb;
    wire [7:0] mux_in_1_result_asb_8_1;
    wire [7:0] mux_in_2_result_asb_8_1;
    wire overflow_flag;
    
    adder_subtractor acb(a,b,fn_act[1],sum_asb,cout_asb,overflow_flag);
    
    assign mux_in_1_result_asb_8_1 = {3'b000,cout_asb,sum_asb};
    assign mux_in_2_result_asb_8_1 = {4'b0000,sum_asb};
    wire[3:0]  gray_out;
    
    bin2gray b2g(a,gray_out);
    wire [7:0] mux_in_2_gray_out;

    assign mux_in_2_gray_out={4'b0000,gray_out};
    
    wire [3:0]bin_out;
      
    gray2bin g2b (a,bin_out);
    
    wire [7:0] mux_in_3_bin_out;
    assign mux_in_3_bin_out={4'b0000,bin_out};
    
    wire [3:0]ex3_out;
    wire ex3_invalid;
    
    bin2ex3 b2ex3(a,ex3_out,ex3_invalid);
    wire [7:0] mux_in_4_ex3_out;
    
    assign mux_in_4_ex3_out={4'b0000,ex3_out};
    
    wire [3:0] bcd_out;
    wire invalid_bcd;
   
    
    ex32bcd x3bcd (a,bcd_out,invalid_bcd);
    
    wire [7:0] mux_in_5_bcd_out;
    
    assign mux_in_5_bcd_out={4'b0000,bcd_out};
    
    wire [4:0] m21_i1;
    wire [4:0] m21_i2;
    wire [4:0] m21_out;
    assign m21_i1 = {cout_asb,sum_asb};
    assign m21_i2 = {1'b0,a};
    mux_2_1 m21(m21_i1,m21_i2,fn_act[7],m21_out);
    
    
    wire [3:0] tens_out_bcd;
    wire [3:0] ones_out_bcd;
    bin2bcd  b2bcd(m21_out,tens_out_bcd,ones_out_bcd);
    
    wire [7:0]mux_in_7_bcd_out;
    assign mux_in_7_bcd_out = {tens_out_bcd,ones_out_bcd};
    wire [7:0]mux_8_out; 
     
    mux_8_1 m81(mux_in_1_result_asb_8_1,mux_in_2_result_asb_8_1,mux_in_2_gray_out, mux_in_3_bin_out,mux_in_4_ex3_out,mux_in_5_bcd_out,mux_in_7_bcd_out,mux_in_7_bcd_out,op_w,mux_8_out);
      
    flag_logic fg(op_w,valid_w,cout_asb,overflow_flag,ex3_invalid,invalid_bcd,mux_8_out,carry,borrow,ovf,zero,err);
    
    demux_1_4 dmx(mux_8_out,dest,valid_w,y0,y1,y2,y3);
endmodule
