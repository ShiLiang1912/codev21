`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/28/2025 03:32:39 AM
// Design Name: 
// Module Name: P2_NTT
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



module P2_NTT(
input  wire clk,
input  wire rstn,
input  wire SC_singal        ,
input  wire enable,
input  wire [`DW-1:0] a_in, // 上支输入 
input  wire [`DW-1:0] b_in , // 下支输入 

output wire [`DW-1:0] a_out, // 上支输出
output wire [`DW-1:0] b_out, // 下支输出

output wire            step_done

);

wire step_done1,step_done2;

assign step_done=step_done1&step_done2;


mod_add_reg mod_add_reg (
.clk(clk), 
.rstn(rstn), 
.SC_singal (SC_singal ),
.enable(enable),
.x_add_in(a_in), 
.y_add_in(b_in), 
.z_add_out (a_out),
.step_done(step_done1)
);


mod_sub_reg mod_sub_reg (
.clk(clk), 
.rstn(rstn), 
.SC_singal (SC_singal ),
.enable(enable),
.x_sub_in(a_in), 
.y_sub_in(b_in), 
.z_sub_out (b_out),
.step_done(step_done2)
);




endmodule

