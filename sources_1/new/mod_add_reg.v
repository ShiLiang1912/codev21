`timescale 1ns / 1ns
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/07/2025 03:25:47 PM
// Design Name: 
// Module Name: mod_add_reg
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


module mod_add_reg (
    input  wire                  clk,
    input  wire                  rstn,
    input  wire SC_singal        ,
    input wire                  enable,
    input  wire [`DW-1:0]        x_add_in,
    input  wire [`DW-1:0]        y_add_in,
    output wire  [`DW-1:0]        z_add_out,
    output reg            step_done
);


    SC_mod_add SC_mod_add(
    .clk       (clk      ),
    .rstn      (rstn     ),
    .x_add_in  (x_add_in ),
    .y_add_in  (y_add_in ),
    .SC_singal (SC_singal),  // SC_singal = 1 ，2个SUB_DW数据并行；
    .z_add_out (z_add_out)
    );

     always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
                step_done <= 1'b0;
        end else begin
//            step_done <= 1'b1;
                 step_done <= enable;
        end
    end


endmodule
