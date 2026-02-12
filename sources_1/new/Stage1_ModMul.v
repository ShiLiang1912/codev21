`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 22:40:43
// Design Name: 
// Module Name: Stage1_ModMul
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


module Stage1_ModMul(
    input  wire          clk,
    input  wire          rstn,
    input  wire          stage1_tw_en_1,
    input  wire          stage1_tw_en_2,
    input  wire          step2_en_1,
    input  wire          step2_en_2,
    input  wire SC_singal,
    input wire  [2:0]           sel,
    input  wire [`DW-1:0] a_step2_in_para01_00,
    input  wire [`DW-1:0] a_step2_in_para01_01,
    input  wire [`DW-1:0] a_step2_in_para01_02,
    input  wire [`DW-1:0] a_step2_in_para01_03,
    input  wire [`DW-1:0] a_step2_in_para01_04,
    input  wire [`DW-1:0] a_step2_in_para01_05,
    input  wire [`DW-1:0] a_step2_in_para01_06,
    input  wire [`DW-1:0] a_step2_in_para01_07,
    input  wire [`DW-1:0] a_step2_in_para01_08,
    input  wire [`DW-1:0] a_step2_in_para01_09,
    input  wire [`DW-1:0] a_step2_in_para01_10,
    input  wire [`DW-1:0] a_step2_in_para01_11,
    input  wire [`DW-1:0] a_step2_in_para01_12,
    input  wire [`DW-1:0] a_step2_in_para01_13,
    input  wire [`DW-1:0] a_step2_in_para01_14,
    input  wire [`DW-1:0] a_step2_in_para01_15,
    input  wire [`DW-1:0] a_step2_in_para02_00,
    input  wire [`DW-1:0] a_step2_in_para02_01,
    input  wire [`DW-1:0] a_step2_in_para02_02,
    input  wire [`DW-1:0] a_step2_in_para02_03,
    input  wire [`DW-1:0] a_step2_in_para02_04,
    input  wire [`DW-1:0] a_step2_in_para02_05,
    input  wire [`DW-1:0] a_step2_in_para02_06,
    input  wire [`DW-1:0] a_step2_in_para02_07,
    input  wire [`DW-1:0] a_step2_in_para02_08,
    input  wire [`DW-1:0] a_step2_in_para02_09,
    input  wire [`DW-1:0] a_step2_in_para02_10,
    input  wire [`DW-1:0] a_step2_in_para02_11,
    input  wire [`DW-1:0] a_step2_in_para02_12,
    input  wire [`DW-1:0] a_step2_in_para02_13,
    input  wire [`DW-1:0] a_step2_in_para02_14,
    input  wire [`DW-1:0] a_step2_in_para02_15,
    
    
    input  wire [`DW-1:0] b_step2_in_para01_00,
    input  wire [`DW-1:0] b_step2_in_para01_01,
    input  wire [`DW-1:0] b_step2_in_para01_02,
    input  wire [`DW-1:0] b_step2_in_para01_03,
    input  wire [`DW-1:0] b_step2_in_para01_04,
    input  wire [`DW-1:0] b_step2_in_para01_05,
    input  wire [`DW-1:0] b_step2_in_para01_06,
    input  wire [`DW-1:0] b_step2_in_para01_07,
    input  wire [`DW-1:0] b_step2_in_para01_08,
    input  wire [`DW-1:0] b_step2_in_para01_09,
    input  wire [`DW-1:0] b_step2_in_para01_10,
    input  wire [`DW-1:0] b_step2_in_para01_11,
    input  wire [`DW-1:0] b_step2_in_para01_12,
    input  wire [`DW-1:0] b_step2_in_para01_13,
    input  wire [`DW-1:0] b_step2_in_para01_14,
    input  wire [`DW-1:0] b_step2_in_para01_15,
    input  wire [`DW-1:0] b_step2_in_para02_00,
    input  wire [`DW-1:0] b_step2_in_para02_01,
    input  wire [`DW-1:0] b_step2_in_para02_02,
    input  wire [`DW-1:0] b_step2_in_para02_03,
    input  wire [`DW-1:0] b_step2_in_para02_04,
    input  wire [`DW-1:0] b_step2_in_para02_05,
    input  wire [`DW-1:0] b_step2_in_para02_06,
    input  wire [`DW-1:0] b_step2_in_para02_07,
    input  wire [`DW-1:0] b_step2_in_para02_08,
    input  wire [`DW-1:0] b_step2_in_para02_09,
    input  wire [`DW-1:0] b_step2_in_para02_10,
    input  wire [`DW-1:0] b_step2_in_para02_11,
    input  wire [`DW-1:0] b_step2_in_para02_12,
    input  wire [`DW-1:0] b_step2_in_para02_13,
    input  wire [`DW-1:0] b_step2_in_para02_14,
    input  wire [`DW-1:0] b_step2_in_para02_15,
    
    
    output wire [`DW-1:0] a_step2_out_para01_00,
    output wire [`DW-1:0] a_step2_out_para01_01,
    output wire [`DW-1:0] a_step2_out_para01_02,
    output wire [`DW-1:0] a_step2_out_para01_03,
    output wire [`DW-1:0] a_step2_out_para01_04,
    output wire [`DW-1:0] a_step2_out_para01_05,
    output wire [`DW-1:0] a_step2_out_para01_06,
    output wire [`DW-1:0] a_step2_out_para01_07,
    output wire [`DW-1:0] a_step2_out_para01_08,
    output wire [`DW-1:0] a_step2_out_para01_09,
    output wire [`DW-1:0] a_step2_out_para01_10,
    output wire [`DW-1:0] a_step2_out_para01_11,
    output wire [`DW-1:0] a_step2_out_para01_12,
    output wire [`DW-1:0] a_step2_out_para01_13,
    output wire [`DW-1:0] a_step2_out_para01_14,
    output wire [`DW-1:0] a_step2_out_para01_15,
    output wire [`DW-1:0] a_step2_out_para02_00,
    output wire [`DW-1:0] a_step2_out_para02_01,
    output wire [`DW-1:0] a_step2_out_para02_02,
    output wire [`DW-1:0] a_step2_out_para02_03,
    output wire [`DW-1:0] a_step2_out_para02_04,
    output wire [`DW-1:0] a_step2_out_para02_05,
    output wire [`DW-1:0] a_step2_out_para02_06,
    output wire [`DW-1:0] a_step2_out_para02_07,
    output wire [`DW-1:0] a_step2_out_para02_08,
    output wire [`DW-1:0] a_step2_out_para02_09,
    output wire [`DW-1:0] a_step2_out_para02_10,
    output wire [`DW-1:0] a_step2_out_para02_11,
    output wire [`DW-1:0] a_step2_out_para02_12,
    output wire [`DW-1:0] a_step2_out_para02_13,
    output wire [`DW-1:0] a_step2_out_para02_14,
    output wire [`DW-1:0] a_step2_out_para02_15,
    
    
    output wire [`DW-1:0] b_step2_out_para01_00,
    output wire [`DW-1:0] b_step2_out_para01_01,
    output wire [`DW-1:0] b_step2_out_para01_02,
    output wire [`DW-1:0] b_step2_out_para01_03,
    output wire [`DW-1:0] b_step2_out_para01_04,
    output wire [`DW-1:0] b_step2_out_para01_05,
    output wire [`DW-1:0] b_step2_out_para01_06,
    output wire [`DW-1:0] b_step2_out_para01_07,
    output wire [`DW-1:0] b_step2_out_para01_08,
    output wire [`DW-1:0] b_step2_out_para01_09,
    output wire [`DW-1:0] b_step2_out_para01_10,
    output wire [`DW-1:0] b_step2_out_para01_11,
    output wire [`DW-1:0] b_step2_out_para01_12,
    output wire [`DW-1:0] b_step2_out_para01_13,
    output wire [`DW-1:0] b_step2_out_para01_14,
    output wire [`DW-1:0] b_step2_out_para01_15,
    output wire [`DW-1:0] b_step2_out_para02_00,
    output wire [`DW-1:0] b_step2_out_para02_01,
    output wire [`DW-1:0] b_step2_out_para02_02,
    output wire [`DW-1:0] b_step2_out_para02_03,
    output wire [`DW-1:0] b_step2_out_para02_04,
    output wire [`DW-1:0] b_step2_out_para02_05,
    output wire [`DW-1:0] b_step2_out_para02_06,
    output wire [`DW-1:0] b_step2_out_para02_07,
    output wire [`DW-1:0] b_step2_out_para02_08,
    output wire [`DW-1:0] b_step2_out_para02_09,
    output wire [`DW-1:0] b_step2_out_para02_10,
    output wire [`DW-1:0] b_step2_out_para02_11,
    output wire [`DW-1:0] b_step2_out_para02_12,
    output wire [`DW-1:0] b_step2_out_para02_13,
    output wire [`DW-1:0] b_step2_out_para02_14,
    output wire [`DW-1:0] b_step2_out_para02_15,
   
    output wire step2_done_1,
    output wire step2_done_2
);


    
    
    
    
    
    
 




wire [`DW-1:0] tw_step2_para01_w01  ;
wire [`DW-1:0] tw_step2_para01_w02  ;
wire [`DW-1:0] tw_step2_para01_w03  ;
wire [`DW-1:0] tw_step2_para01_w04  ;
wire [`DW-1:0] tw_step2_para01_w05  ;
wire [`DW-1:0] tw_step2_para01_w06  ;
wire [`DW-1:0] tw_step2_para01_w07  ;
wire [`DW-1:0] tw_step2_para01_w08  ;
wire [`DW-1:0] tw_step2_para01_w09  ;
wire [`DW-1:0] tw_step2_para01_w10  ;
wire [`DW-1:0] tw_step2_para01_w11  ;
wire [`DW-1:0] tw_step2_para01_w12  ;
wire [`DW-1:0] tw_step2_para01_w13  ;
wire [`DW-1:0] tw_step2_para01_w14  ;
wire [`DW-1:0] tw_step2_para01_w15  ;
wire [`DW-1:0] tw_step2_para01_w16  ;
wire [`DW-1:0] tw_step2_para01_w17  ;
wire [`DW-1:0] tw_step2_para01_w18  ;
wire [`DW-1:0] tw_step2_para01_w19  ;
wire [`DW-1:0] tw_step2_para01_w20  ;
wire [`DW-1:0] tw_step2_para01_w21  ;
wire [`DW-1:0] tw_step2_para01_w22  ;
wire [`DW-1:0] tw_step2_para01_w23  ;
wire [`DW-1:0] tw_step2_para01_w24  ;
wire [`DW-1:0] tw_step2_para01_w25  ;
wire [`DW-1:0] tw_step2_para01_w26  ;
wire [`DW-1:0] tw_step2_para01_w27  ;
wire [`DW-1:0] tw_step2_para01_w28  ;
wire [`DW-1:0] tw_step2_para01_w29  ;
wire [`DW-1:0] tw_step2_para01_w30  ;
wire [`DW-1:0] tw_step2_para01_w31  ;
wire [`DW-1:0] tw_step2_para01_w32  ;
wire [`DW-1:0] tw_step2_para02_w01  ;
wire [`DW-1:0] tw_step2_para02_w02  ;
wire [`DW-1:0] tw_step2_para02_w03  ;
wire [`DW-1:0] tw_step2_para02_w04  ;
wire [`DW-1:0] tw_step2_para02_w05  ;
wire [`DW-1:0] tw_step2_para02_w06  ;
wire [`DW-1:0] tw_step2_para02_w07  ;
wire [`DW-1:0] tw_step2_para02_w08  ;
wire [`DW-1:0] tw_step2_para02_w09  ;
wire [`DW-1:0] tw_step2_para02_w10  ;
wire [`DW-1:0] tw_step2_para02_w11  ;
wire [`DW-1:0] tw_step2_para02_w12  ;
wire [`DW-1:0] tw_step2_para02_w13  ;
wire [`DW-1:0] tw_step2_para02_w14  ;
wire [`DW-1:0] tw_step2_para02_w15  ;
wire [`DW-1:0] tw_step2_para02_w16  ;
wire [`DW-1:0] tw_step2_para02_w17  ;
wire [`DW-1:0] tw_step2_para02_w18  ;
wire [`DW-1:0] tw_step2_para02_w19  ;
wire [`DW-1:0] tw_step2_para02_w20  ;
wire [`DW-1:0] tw_step2_para02_w21  ;
wire [`DW-1:0] tw_step2_para02_w22  ;
wire [`DW-1:0] tw_step2_para02_w23  ;
wire [`DW-1:0] tw_step2_para02_w24  ;
wire [`DW-1:0] tw_step2_para02_w25  ;
wire [`DW-1:0] tw_step2_para02_w26  ;
wire [`DW-1:0] tw_step2_para02_w27  ;
wire [`DW-1:0] tw_step2_para02_w28  ;
wire [`DW-1:0] tw_step2_para02_w29  ;
wire [`DW-1:0] tw_step2_para02_w30  ;
wire [`DW-1:0] tw_step2_para02_w31  ;
wire [`DW-1:0] tw_step2_para02_w32  ;


//MOD MUL 
wire step2_done1, step2_done2,step2_done3, step2_done4,step2_done5, step2_done6,step2_done7, step2_done8;
//wire step2_done9, step2_done10,step2_done11, step2_done12,step2_done13, step2_done14,step2_done15, step2_done16;
//assign step2_done = step2_done1 & step2_done2 & step2_done3 & step2_done4  
//                                             & step2_done5 & step2_done6 & step2_done7 & step2_done8 ;

assign step2_done_1 = step2_done1   ;

assign step2_done_2 = step2_done2  ;
                   
stage1_twiddle_modmul stage1_twiddle_modmul_para01(
    .clk(clk),
    .rstn(rstn),
    .enable(stage1_tw_en_1),
    .sel(sel),
    .parallel(3'b000),
    .SC_singal (SC_singal ),
    //.stage2_modmul_cnt(stage2_modmul_cnt),
    .tw_modmul_w1 (tw_step2_para01_w01),
    .tw_modmul_w2 (tw_step2_para01_w02),
    .tw_modmul_w3 (tw_step2_para01_w03),
    .tw_modmul_w4 (tw_step2_para01_w04),
    .tw_modmul_w5 (tw_step2_para01_w05),
    .tw_modmul_w6 (tw_step2_para01_w06),
    .tw_modmul_w7 (tw_step2_para01_w07),
    .tw_modmul_w8 (tw_step2_para01_w08),
    .tw_modmul_w9 (tw_step2_para01_w09),
    .tw_modmul_w10 (tw_step2_para01_w10),
    .tw_modmul_w11 (tw_step2_para01_w11),
    .tw_modmul_w12 (tw_step2_para01_w12),
    .tw_modmul_w13 (tw_step2_para01_w13),
    .tw_modmul_w14 (tw_step2_para01_w14),
    .tw_modmul_w15 (tw_step2_para01_w15),
    .tw_modmul_w16 (tw_step2_para01_w16),
    .tw_modmul_w17 (tw_step2_para01_w17),
    .tw_modmul_w18 (tw_step2_para01_w18),
    .tw_modmul_w19 (tw_step2_para01_w19),
    .tw_modmul_w20 (tw_step2_para01_w20),
    .tw_modmul_w21 (tw_step2_para01_w21),
    .tw_modmul_w22 (tw_step2_para01_w22),
    .tw_modmul_w23 (tw_step2_para01_w23),
    .tw_modmul_w24 (tw_step2_para01_w24),
    .tw_modmul_w25 (tw_step2_para01_w25),
    .tw_modmul_w26 (tw_step2_para01_w26),
    .tw_modmul_w27 (tw_step2_para01_w27),
    .tw_modmul_w28 (tw_step2_para01_w28),
    .tw_modmul_w29 (tw_step2_para01_w29),
    .tw_modmul_w30 (tw_step2_para01_w30),
    .tw_modmul_w31 (tw_step2_para01_w31),
    .tw_modmul_w32 (tw_step2_para01_w32),
    .step_done(stage1_tw_modmul_done1),
    .step_done_backup(stage1_tw_modmul_done_backup1)
);

stage1_twiddle_modmul stage1_twiddle_modmul_para02(
    .clk(clk),
    .rstn(rstn),
    .enable(stage1_tw_en_2),
    .sel(sel),
    .parallel(3'b001),
    .SC_singal (SC_singal ),
    //.stage2_modmul_cnt(stage2_modmul_cnt),
    .tw_modmul_w1 (tw_step2_para02_w01),
    .tw_modmul_w2 (tw_step2_para02_w02),
    .tw_modmul_w3 (tw_step2_para02_w03),
    .tw_modmul_w4 (tw_step2_para02_w04),
    .tw_modmul_w5 (tw_step2_para02_w05),
    .tw_modmul_w6 (tw_step2_para02_w06),
    .tw_modmul_w7 (tw_step2_para02_w07),
    .tw_modmul_w8 (tw_step2_para02_w08),
    .tw_modmul_w9 (tw_step2_para02_w09),
    .tw_modmul_w10 (tw_step2_para02_w10),
    .tw_modmul_w11 (tw_step2_para02_w11),
    .tw_modmul_w12 (tw_step2_para02_w12),
    .tw_modmul_w13 (tw_step2_para02_w13),
    .tw_modmul_w14 (tw_step2_para02_w14),
    .tw_modmul_w15 (tw_step2_para02_w15),
    .tw_modmul_w16 (tw_step2_para02_w16),
    .tw_modmul_w17 (tw_step2_para02_w17),
    .tw_modmul_w18 (tw_step2_para02_w18),
    .tw_modmul_w19 (tw_step2_para02_w19),
    .tw_modmul_w20 (tw_step2_para02_w20),
    .tw_modmul_w21 (tw_step2_para02_w21),
    .tw_modmul_w22 (tw_step2_para02_w22),
    .tw_modmul_w23 (tw_step2_para02_w23),
    .tw_modmul_w24 (tw_step2_para02_w24),
    .tw_modmul_w25 (tw_step2_para02_w25),
    .tw_modmul_w26 (tw_step2_para02_w26),
    .tw_modmul_w27 (tw_step2_para02_w27),
    .tw_modmul_w28 (tw_step2_para02_w28),
    .tw_modmul_w29 (tw_step2_para02_w29),
    .tw_modmul_w30 (tw_step2_para02_w30),
    .tw_modmul_w31 (tw_step2_para02_w31),
    .tw_modmul_w32 (tw_step2_para02_w32),
    .step_done(stage1_tw_modmul_done2),
    .step_done_backup(stage1_tw_modmul_done_backup2)
);



////reg stage1_tw_en_d1;
////reg stage1_tw_en_d2;
//wire step2_en;   // 第二�?

////always @(posedge clk or negedge rstn) begin
////    if (!rstn) begin
////        stage1_tw_en_d1 <= 1'b0;
//////        stage1_tw_en_d2<= 1'b0;
////        step2_en       <= 1'b0;
////    end else begin
////        stage1_tw_en_d1 <= stage1_tw_en;  // 第一�?
//////        stage1_tw_en_d2    <= stage1_tw_en_d1;
////        step2_en       <= stage1_tw_en_d1;  // 第二�?
////    end
////end


//assign step2_en=stage1_tw_modmul_done1&stage1_tw_modmul_done2&stage1_tw_modmul_done3&stage1_tw_modmul_done4&stage1_tw_modmul_done5&stage1_tw_modmul_done6&stage1_tw_modmul_done7&stage1_tw_modmul_done8;
//assign step2_en_1=stage1_tw_modmul_done1;
//assign step2_en_2=stage1_tw_modmul_done2;


Second_step_mod_mul_32 Stage1_Second_step_1(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step2_en_1),
    .sel(sel[0]),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step2_in_para01_00),
    .a_in_2  (a_step2_in_para01_01),
    .a_in_3  (a_step2_in_para01_02),
    .a_in_4  (a_step2_in_para01_03),
    .a_in_5  (a_step2_in_para01_04),
    .a_in_6  (a_step2_in_para01_05),
    .a_in_7  (a_step2_in_para01_06),
    .a_in_8  (a_step2_in_para01_07),
    .a_in_9  (a_step2_in_para01_08),
    .a_in_10 (a_step2_in_para01_09),
    .a_in_11 (a_step2_in_para01_10),
    .a_in_12 (a_step2_in_para01_11),
    .a_in_13 (a_step2_in_para01_12),
    .a_in_14 (a_step2_in_para01_13),
    .a_in_15 (a_step2_in_para01_14),
    .a_in_16 (a_step2_in_para01_15),

    .b_in_1  (b_step2_in_para01_00),
    .b_in_2  (b_step2_in_para01_01),
    .b_in_3  (b_step2_in_para01_02),
    .b_in_4  (b_step2_in_para01_03),
    .b_in_5  (b_step2_in_para01_04),
    .b_in_6  (b_step2_in_para01_05),
    .b_in_7  (b_step2_in_para01_06),
    .b_in_8  (b_step2_in_para01_07),
    .b_in_9  (b_step2_in_para01_08),
    .b_in_10 (b_step2_in_para01_09),
    .b_in_11 (b_step2_in_para01_10),
    .b_in_12 (b_step2_in_para01_11),
    .b_in_13 (b_step2_in_para01_12),
    .b_in_14 (b_step2_in_para01_13),
    .b_in_15 (b_step2_in_para01_14),
    .b_in_16 (b_step2_in_para01_15),

    .tw_w1  (tw_step2_para01_w01),
    .tw_w2  (tw_step2_para01_w02),
    .tw_w3  (tw_step2_para01_w03),
    .tw_w4  (tw_step2_para01_w04),
    .tw_w5  (tw_step2_para01_w05),
    .tw_w6  (tw_step2_para01_w06),
    .tw_w7  (tw_step2_para01_w07),
    .tw_w8  (tw_step2_para01_w08),
    .tw_w9  (tw_step2_para01_w09),
    .tw_w10 (tw_step2_para01_w10),
    .tw_w11 (tw_step2_para01_w11),
    .tw_w12 (tw_step2_para01_w12),
    .tw_w13 (tw_step2_para01_w13),
    .tw_w14 (tw_step2_para01_w14),
    .tw_w15 (tw_step2_para01_w15),
    .tw_w16 (tw_step2_para01_w16),
    .tw_w17 (tw_step2_para01_w17),
    .tw_w18 (tw_step2_para01_w18),
    .tw_w19 (tw_step2_para01_w19),
    .tw_w20 (tw_step2_para01_w20),
    .tw_w21 (tw_step2_para01_w21),
    .tw_w22 (tw_step2_para01_w22),
    .tw_w23 (tw_step2_para01_w23),
    .tw_w24 (tw_step2_para01_w24),
    .tw_w25 (tw_step2_para01_w25),
    .tw_w26 (tw_step2_para01_w26),
    .tw_w27 (tw_step2_para01_w27),
    .tw_w28 (tw_step2_para01_w28),
    .tw_w29 (tw_step2_para01_w29),
    .tw_w30 (tw_step2_para01_w30),
    .tw_w31 (tw_step2_para01_w31),
    .tw_w32 (tw_step2_para01_w32),

    .a_out_1 (a_step2_out_para01_00),
    .a_out_2 (a_step2_out_para01_01),
    .a_out_3 (a_step2_out_para01_02),
    .a_out_4 (a_step2_out_para01_03),
    .a_out_5 (a_step2_out_para01_04),
    .a_out_6 (a_step2_out_para01_05),
    .a_out_7 (a_step2_out_para01_06),
    .a_out_8 (a_step2_out_para01_07),
    .a_out_9 (a_step2_out_para01_08),
    .a_out_10(a_step2_out_para01_09),
    .a_out_11(a_step2_out_para01_10),
    .a_out_12(a_step2_out_para01_11),
    .a_out_13(a_step2_out_para01_12),
    .a_out_14(a_step2_out_para01_13),
    .a_out_15(a_step2_out_para01_14),
    .a_out_16(a_step2_out_para01_15),

    .b_out_1 (b_step2_out_para01_00),
    .b_out_2 (b_step2_out_para01_01),
    .b_out_3 (b_step2_out_para01_02),
    .b_out_4 (b_step2_out_para01_03),
    .b_out_5 (b_step2_out_para01_04),
    .b_out_6 (b_step2_out_para01_05),
    .b_out_7 (b_step2_out_para01_06),
    .b_out_8 (b_step2_out_para01_07),
    .b_out_9 (b_step2_out_para01_08),
    .b_out_10(b_step2_out_para01_09),
    .b_out_11(b_step2_out_para01_10),
    .b_out_12(b_step2_out_para01_11),
    .b_out_13(b_step2_out_para01_12),
    .b_out_14(b_step2_out_para01_13),
    .b_out_15(b_step2_out_para01_14),
    .b_out_16(b_step2_out_para01_15),

    .step_done(step2_done1)
);

Second_step_mod_mul_32 Stage1_Second_step_2(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step2_en_2),
    .sel(sel[0]),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step2_in_para02_00),
    .a_in_2  (a_step2_in_para02_01),
    .a_in_3  (a_step2_in_para02_02),
    .a_in_4  (a_step2_in_para02_03),
    .a_in_5  (a_step2_in_para02_04),
    .a_in_6  (a_step2_in_para02_05),
    .a_in_7  (a_step2_in_para02_06),
    .a_in_8  (a_step2_in_para02_07),
    .a_in_9  (a_step2_in_para02_08),
    .a_in_10 (a_step2_in_para02_09),
    .a_in_11 (a_step2_in_para02_10),
    .a_in_12 (a_step2_in_para02_11),
    .a_in_13 (a_step2_in_para02_12),
    .a_in_14 (a_step2_in_para02_13),
    .a_in_15 (a_step2_in_para02_14),
    .a_in_16 (a_step2_in_para02_15),

    .b_in_1  (b_step2_in_para02_00),
    .b_in_2  (b_step2_in_para02_01),
    .b_in_3  (b_step2_in_para02_02),
    .b_in_4  (b_step2_in_para02_03),
    .b_in_5  (b_step2_in_para02_04),
    .b_in_6  (b_step2_in_para02_05),
    .b_in_7  (b_step2_in_para02_06),
    .b_in_8  (b_step2_in_para02_07),
    .b_in_9  (b_step2_in_para02_08),
    .b_in_10 (b_step2_in_para02_09),
    .b_in_11 (b_step2_in_para02_10),
    .b_in_12 (b_step2_in_para02_11),
    .b_in_13 (b_step2_in_para02_12),
    .b_in_14 (b_step2_in_para02_13),
    .b_in_15 (b_step2_in_para02_14),
    .b_in_16 (b_step2_in_para02_15),

    .tw_w1  (tw_step2_para02_w01),
    .tw_w2  (tw_step2_para02_w02),
    .tw_w3  (tw_step2_para02_w03),
    .tw_w4  (tw_step2_para02_w04),
    .tw_w5  (tw_step2_para02_w05),
    .tw_w6  (tw_step2_para02_w06),
    .tw_w7  (tw_step2_para02_w07),
    .tw_w8  (tw_step2_para02_w08),
    .tw_w9  (tw_step2_para02_w09),
    .tw_w10 (tw_step2_para02_w10),
    .tw_w11 (tw_step2_para02_w11),
    .tw_w12 (tw_step2_para02_w12),
    .tw_w13 (tw_step2_para02_w13),
    .tw_w14 (tw_step2_para02_w14),
    .tw_w15 (tw_step2_para02_w15),
    .tw_w16 (tw_step2_para02_w16),
    .tw_w17 (tw_step2_para02_w17),
    .tw_w18 (tw_step2_para02_w18),
    .tw_w19 (tw_step2_para02_w19),
    .tw_w20 (tw_step2_para02_w20),
    .tw_w21 (tw_step2_para02_w21),
    .tw_w22 (tw_step2_para02_w22),
    .tw_w23 (tw_step2_para02_w23),
    .tw_w24 (tw_step2_para02_w24),
    .tw_w25 (tw_step2_para02_w25),
    .tw_w26 (tw_step2_para02_w26),
    .tw_w27 (tw_step2_para02_w27),
    .tw_w28 (tw_step2_para02_w28),
    .tw_w29 (tw_step2_para02_w29),
    .tw_w30 (tw_step2_para02_w30),
    .tw_w31 (tw_step2_para02_w31),
    .tw_w32 (tw_step2_para02_w32),

    .a_out_1 (a_step2_out_para02_00),
    .a_out_2 (a_step2_out_para02_01),
    .a_out_3 (a_step2_out_para02_02),
    .a_out_4 (a_step2_out_para02_03),
    .a_out_5 (a_step2_out_para02_04),
    .a_out_6 (a_step2_out_para02_05),
    .a_out_7 (a_step2_out_para02_06),
    .a_out_8 (a_step2_out_para02_07),
    .a_out_9 (a_step2_out_para02_08),
    .a_out_10(a_step2_out_para02_09),
    .a_out_11(a_step2_out_para02_10),
    .a_out_12(a_step2_out_para02_11),
    .a_out_13(a_step2_out_para02_12),
    .a_out_14(a_step2_out_para02_13),
    .a_out_15(a_step2_out_para02_14),
    .a_out_16(a_step2_out_para02_15),

    .b_out_1 (b_step2_out_para02_00),
    .b_out_2 (b_step2_out_para02_01),
    .b_out_3 (b_step2_out_para02_02),
    .b_out_4 (b_step2_out_para02_03),
    .b_out_5 (b_step2_out_para02_04),
    .b_out_6 (b_step2_out_para02_05),
    .b_out_7 (b_step2_out_para02_06),
    .b_out_8 (b_step2_out_para02_07),
    .b_out_9 (b_step2_out_para02_08),
    .b_out_10(b_step2_out_para02_09),
    .b_out_11(b_step2_out_para02_10),
    .b_out_12(b_step2_out_para02_11),
    .b_out_13(b_step2_out_para02_12),
    .b_out_14(b_step2_out_para02_13),
    .b_out_15(b_step2_out_para02_14),
    .b_out_16(b_step2_out_para02_15),

    .step_done(step2_done2)
);




endmodule
