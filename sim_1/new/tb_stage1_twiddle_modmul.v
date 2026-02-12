`timescale 1ns / 1ns
`include"Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/01/2025 09:44:14 PM
// Design Name: 
// Module Name: tb_stage2_twiddle_modmul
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


module tb_stage1_twiddle_modmul();

reg  clk;
reg rstn;
reg enable;
reg [2:0] parallel;
//reg [5:0] stage2_modmul_cnt;
wire [`DW-1:0] tw_modmul_w1  ;
wire [`DW-1:0] tw_modmul_w2  ;
wire [`DW-1:0] tw_modmul_w3  ;
wire [`DW-1:0] tw_modmul_w4  ;
wire [`DW-1:0] tw_modmul_w5  ;
wire [`DW-1:0] tw_modmul_w6  ;
wire [`DW-1:0] tw_modmul_w7  ;
wire [`DW-1:0] tw_modmul_w8  ;
wire [`DW-1:0] tw_modmul_w9  ;
wire [`DW-1:0] tw_modmul_w10 ;
wire [`DW-1:0] tw_modmul_w11 ;
wire [`DW-1:0] tw_modmul_w12 ;
wire [`DW-1:0] tw_modmul_w13 ;
wire [`DW-1:0] tw_modmul_w14 ;
wire [`DW-1:0] tw_modmul_w15 ;
wire [`DW-1:0] tw_modmul_w16 ;
wire [`DW-1:0] tw_modmul_w17 ;
wire [`DW-1:0] tw_modmul_w18 ;
wire [`DW-1:0] tw_modmul_w19 ;
wire [`DW-1:0] tw_modmul_w20 ;
wire [`DW-1:0] tw_modmul_w21 ;
wire [`DW-1:0] tw_modmul_w22 ;
wire [`DW-1:0] tw_modmul_w23 ;
wire [`DW-1:0] tw_modmul_w24 ;
wire [`DW-1:0] tw_modmul_w25 ;
wire [`DW-1:0] tw_modmul_w26 ;
wire [`DW-1:0] tw_modmul_w27 ;
wire [`DW-1:0] tw_modmul_w28 ;
wire [`DW-1:0] tw_modmul_w29 ;
wire [`DW-1:0] tw_modmul_w30 ;
wire [`DW-1:0] tw_modmul_w31 ;
wire [`DW-1:0] tw_modmul_w32 ;

wire step_done;

stage1_twiddle_modmul stage1_twiddle_modmul_para_01(
    .clk(clk),
    .rstn(rstn),
    .enable(enable),
    .parallel(parallel),
//    .stage2_modmul_cnt(stage2_modmul_cnt),
    .tw_modmul_w1   (tw_modmul_w1),
    .tw_modmul_w2   (tw_modmul_w2),
    .tw_modmul_w3   (tw_modmul_w3),
    .tw_modmul_w4   (tw_modmul_w4),
    .tw_modmul_w5   (tw_modmul_w5),
    .tw_modmul_w6   (tw_modmul_w6),
    .tw_modmul_w7   (tw_modmul_w7),
    .tw_modmul_w8   (tw_modmul_w8),
    .tw_modmul_w9   (tw_modmul_w9),
    .tw_modmul_w10 (tw_modmul_w10),
    .tw_modmul_w11 (tw_modmul_w11),
    .tw_modmul_w12 (tw_modmul_w12),
    .tw_modmul_w13 (tw_modmul_w13),
    .tw_modmul_w14 (tw_modmul_w14),
    .tw_modmul_w15 (tw_modmul_w15),
    .tw_modmul_w16 (tw_modmul_w16),
    .tw_modmul_w17 (tw_modmul_w17),
    .tw_modmul_w18 (tw_modmul_w18),
    .tw_modmul_w19 (tw_modmul_w19),
    .tw_modmul_w20 (tw_modmul_w20),
    .tw_modmul_w21 (tw_modmul_w21),
    .tw_modmul_w22 (tw_modmul_w22),
    .tw_modmul_w23 (tw_modmul_w23),
    .tw_modmul_w24 (tw_modmul_w24),
    .tw_modmul_w25 (tw_modmul_w25),
    .tw_modmul_w26 (tw_modmul_w26),
    .tw_modmul_w27 (tw_modmul_w27),
    .tw_modmul_w28 (tw_modmul_w28),
    .tw_modmul_w29 (tw_modmul_w29),
    .tw_modmul_w30 (tw_modmul_w30),
    .tw_modmul_w31 (tw_modmul_w31),
    .tw_modmul_w32 (tw_modmul_w32),

    .step_done(step_done)
);



initial
begin
clk<=1'b1   ;
rstn<=1'b0   ;
enable    <=1'b0;
parallel<=3'b000;


#20
rstn<= 1'd1   ;
enable<=1'b1;



#1000  $stop();

end

always #5 clk=~clk;



endmodule
