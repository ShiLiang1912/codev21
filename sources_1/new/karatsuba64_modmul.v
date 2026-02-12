`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:14:15 PM
// Design Name: 
// Module Name: karatsuba64_modmult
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
//10 cycles

module karatsuba64_modmul(
    input  wire clk,
    input  wire rstn,
    input  wire [`DW-1:0] x_mul_in,
    input  wire [`DW-1:0] y_mul_in,
    output reg  [`DW-1:0] z_mul_out
);
//    parameter M1 = `M;
//    parameter u1 = `u;
    wire [63:0] x_mul_in_ext;
    wire [63:0] y_mul_in_ext;


//    assign x_mul_in_ext = {(64-`DW){1'b0},x_mul_in[`DW-1:0]};
//    assign y_mul_in_ext = {(64-`DW){1'b0},y_mul_in[`DW-1:0]};
    assign x_mul_in_ext = { {(64-`DW){1'b0}}, x_mul_in[`DW-1:0] };
    assign y_mul_in_ext = { {(64-`DW){1'b0}}, y_mul_in[`DW-1:0] };


    wire [63:0] M1=`M;
    wire [63:0] u1=`u;

    wire [127:0] Z_r1, mul2_r, mul3_r;

    reg  [127:0] Z_r2,Z_r3,Z_r4,Z_r5,Z_r6,Z_r7;  //2*9 = 18
    //reg  [128  :0] mul2_r;

    wire [128-`DW :0] z_shift_ext;
    wire [63 : 0] z_shift;
//    wire [63    :0] mul1_shift;
    wire [126-`DW :0] mul2_shift_ext;
    wire [63 : 0] mul2_shift;
    wire [127:0] sub;
    wire [64:0] sub_low;
    wire [63:0] sub_correct;
    wire [63:0] P_d_ext;
    wire [63:0] P_d;
    wire sign;


    always@(posedge clk or negedge rstn)
    begin
      if(!rstn) 
        begin
          Z_r2  <= 0;
          Z_r3  <= 0;
          Z_r4  <= 0;	
          Z_r5  <= 0;	
          Z_r6  <= 0;	
          Z_r7  <= 0;	
          	  
        end
      else
        begin
          Z_r2  <= Z_r1;
          Z_r3  <= Z_r2;
          Z_r4  <= Z_r3;
          Z_r5  <= Z_r4;
          Z_r6  <= Z_r5;
          Z_r7  <= Z_r6;

        end
    end

    // === 三个 Karatsuba 乘法 ===
     
    karatsuba_mul #(.DATA_WIDTH(64)) mul1(.clk(clk), .rstn(rstn),.a(x_mul_in_ext), .b(y_mul_in_ext),.out(Z_r1));

    assign z_shift_ext = Z_r1 >> (`DW - 1);
    assign z_shift =z_shift_ext[63:0];
     
    karatsuba_mul #(.DATA_WIDTH(64)) mul2(.clk(clk), .rstn(rstn),.a(z_shift), .b(u1),.out(mul2_r));

    assign mul2_shift_ext = mul2_r >> (`DW + 1);
    assign mul2_shift = mul2_shift_ext[63:0];
     
    karatsuba_mul #(.DATA_WIDTH(64)) mul3(.clk(clk), .rstn(rstn),.a(mul2_shift), .b(M1),.out(mul3_r));

    // Barrett 约减
    assign sub = Z_r7 - mul3_r;
    assign sub_low = sub[`DW:0];
    assign {sign, sub_correct} = sub_low - M1;
    assign P_d_ext = (sign == 1) ? sub_low : sub_correct;

    assign P_d=P_d_ext[`DW-1:0];
    always @(posedge clk or negedge rstn) begin
        if(!rstn)
            z_mul_out <= 0;
        else
            z_mul_out <= P_d;
    end
endmodule

