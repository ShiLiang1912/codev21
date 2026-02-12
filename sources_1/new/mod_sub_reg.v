`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/07/2025 03:26:52 PM
// Design Name: 
// Module Name: mod_sub_reg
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


module mod_sub_reg (
    input  wire              clk,
    input  wire              rstn,         // 异步�?
    input  wire SC_singal        ,
    input wire                  enable,
    input  wire [`DW-1:0]    x_sub_in,
    input  wire [`DW-1:0]    y_sub_in,
    output wire  [`DW-1:0]    z_sub_out,
    output reg            step_done
);


    
    //one mod sub
    SC_mod_sub SC_mod_sub(
    .clk       (clk       ),
    .rstn      (rstn      ),
    .x_sub_in  (x_sub_in  ),
    .y_sub_in  (y_sub_in  ),
    .SC_singal (SC_singal ),
    .z_sub_out (z_sub_out )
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

