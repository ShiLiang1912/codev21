`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 22:45:17
// Design Name: 
// Module Name: Stage3_ModMul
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

    
 module Stage3_ModMul(
    input  wire          clk,
    input  wire          rstn,
    input  wire          stage3_tw_en,
    input  wire          step8_en,
    input  wire SC_singal,
    input  wire [`DW-1:0] a_step8_in_para01_00,
    input  wire [`DW-1:0] a_step8_in_para01_01,
    input  wire [`DW-1:0] a_step8_in_para01_02,
    input  wire [`DW-1:0] a_step8_in_para01_03,
    input  wire [`DW-1:0] a_step8_in_para01_04,
    input  wire [`DW-1:0] a_step8_in_para01_05,
    input  wire [`DW-1:0] a_step8_in_para01_06,
    input  wire [`DW-1:0] a_step8_in_para01_07,
    input  wire [`DW-1:0] a_step8_in_para02_00,
    input  wire [`DW-1:0] a_step8_in_para02_01,
    input  wire [`DW-1:0] a_step8_in_para02_02,
    input  wire [`DW-1:0] a_step8_in_para02_03,
    input  wire [`DW-1:0] a_step8_in_para02_04,
    input  wire [`DW-1:0] a_step8_in_para02_05,
    input  wire [`DW-1:0] a_step8_in_para02_06,
    input  wire [`DW-1:0] a_step8_in_para02_07,
    input  wire [`DW-1:0] a_step8_in_para03_00,
    input  wire [`DW-1:0] a_step8_in_para03_01,
    input  wire [`DW-1:0] a_step8_in_para03_02,
    input  wire [`DW-1:0] a_step8_in_para03_03,
    input  wire [`DW-1:0] a_step8_in_para03_04,
    input  wire [`DW-1:0] a_step8_in_para03_05,
    input  wire [`DW-1:0] a_step8_in_para03_06,
    input  wire [`DW-1:0] a_step8_in_para03_07,
    input  wire [`DW-1:0] a_step8_in_para04_00,
    input  wire [`DW-1:0] a_step8_in_para04_01,
    input  wire [`DW-1:0] a_step8_in_para04_02,
    input  wire [`DW-1:0] a_step8_in_para04_03,
    input  wire [`DW-1:0] a_step8_in_para04_04,
    input  wire [`DW-1:0] a_step8_in_para04_05,
    input  wire [`DW-1:0] a_step8_in_para04_06,
    input  wire [`DW-1:0] a_step8_in_para04_07,
   
    input  wire [`DW-1:0] b_step8_in_para01_00,
    input  wire [`DW-1:0] b_step8_in_para01_01,
    input  wire [`DW-1:0] b_step8_in_para01_02,
    input  wire [`DW-1:0] b_step8_in_para01_03,
    input  wire [`DW-1:0] b_step8_in_para01_04,
    input  wire [`DW-1:0] b_step8_in_para01_05,
    input  wire [`DW-1:0] b_step8_in_para01_06,
    input  wire [`DW-1:0] b_step8_in_para01_07,
    input  wire [`DW-1:0] b_step8_in_para02_00,
    input  wire [`DW-1:0] b_step8_in_para02_01,
    input  wire [`DW-1:0] b_step8_in_para02_02,
    input  wire [`DW-1:0] b_step8_in_para02_03,
    input  wire [`DW-1:0] b_step8_in_para02_04,
    input  wire [`DW-1:0] b_step8_in_para02_05,
    input  wire [`DW-1:0] b_step8_in_para02_06,
    input  wire [`DW-1:0] b_step8_in_para02_07,
    input  wire [`DW-1:0] b_step8_in_para03_00,
    input  wire [`DW-1:0] b_step8_in_para03_01,
    input  wire [`DW-1:0] b_step8_in_para03_02,
    input  wire [`DW-1:0] b_step8_in_para03_03,
    input  wire [`DW-1:0] b_step8_in_para03_04,
    input  wire [`DW-1:0] b_step8_in_para03_05,
    input  wire [`DW-1:0] b_step8_in_para03_06,
    input  wire [`DW-1:0] b_step8_in_para03_07,
    input  wire [`DW-1:0] b_step8_in_para04_00,
    input  wire [`DW-1:0] b_step8_in_para04_01,
    input  wire [`DW-1:0] b_step8_in_para04_02,
    input  wire [`DW-1:0] b_step8_in_para04_03,
    input  wire [`DW-1:0] b_step8_in_para04_04,
    input  wire [`DW-1:0] b_step8_in_para04_05,
    input  wire [`DW-1:0] b_step8_in_para04_06,
    input  wire [`DW-1:0] b_step8_in_para04_07,
   
    output wire [`DW-1:0] a_step8_out_para01_00,
    output wire [`DW-1:0] a_step8_out_para01_01,
    output wire [`DW-1:0] a_step8_out_para01_02,
    output wire [`DW-1:0] a_step8_out_para01_03,
    output wire [`DW-1:0] a_step8_out_para01_04,
    output wire [`DW-1:0] a_step8_out_para01_05,
    output wire [`DW-1:0] a_step8_out_para01_06,
    output wire [`DW-1:0] a_step8_out_para01_07,
    output wire [`DW-1:0] a_step8_out_para02_00,
    output wire [`DW-1:0] a_step8_out_para02_01,
    output wire [`DW-1:0] a_step8_out_para02_02,
    output wire [`DW-1:0] a_step8_out_para02_03,
    output wire [`DW-1:0] a_step8_out_para02_04,
    output wire [`DW-1:0] a_step8_out_para02_05,
    output wire [`DW-1:0] a_step8_out_para02_06,
    output wire [`DW-1:0] a_step8_out_para02_07,
    output wire [`DW-1:0] a_step8_out_para03_00,
    output wire [`DW-1:0] a_step8_out_para03_01,
    output wire [`DW-1:0] a_step8_out_para03_02,
    output wire [`DW-1:0] a_step8_out_para03_03,
    output wire [`DW-1:0] a_step8_out_para03_04,
    output wire [`DW-1:0] a_step8_out_para03_05,
    output wire [`DW-1:0] a_step8_out_para03_06,
    output wire [`DW-1:0] a_step8_out_para03_07,
    output wire [`DW-1:0] a_step8_out_para04_00,
    output wire [`DW-1:0] a_step8_out_para04_01,
    output wire [`DW-1:0] a_step8_out_para04_02,
    output wire [`DW-1:0] a_step8_out_para04_03,
    output wire [`DW-1:0] a_step8_out_para04_04,
    output wire [`DW-1:0] a_step8_out_para04_05,
    output wire [`DW-1:0] a_step8_out_para04_06,
    output wire [`DW-1:0] a_step8_out_para04_07,
    
    output wire [`DW-1:0] b_step8_out_para01_00,
    output wire [`DW-1:0] b_step8_out_para01_01,
    output wire [`DW-1:0] b_step8_out_para01_02,
    output wire [`DW-1:0] b_step8_out_para01_03,
    output wire [`DW-1:0] b_step8_out_para01_04,
    output wire [`DW-1:0] b_step8_out_para01_05,
    output wire [`DW-1:0] b_step8_out_para01_06,
    output wire [`DW-1:0] b_step8_out_para01_07,
    output wire [`DW-1:0] b_step8_out_para02_00,
    output wire [`DW-1:0] b_step8_out_para02_01,
    output wire [`DW-1:0] b_step8_out_para02_02,
    output wire [`DW-1:0] b_step8_out_para02_03,
    output wire [`DW-1:0] b_step8_out_para02_04,
    output wire [`DW-1:0] b_step8_out_para02_05,
    output wire [`DW-1:0] b_step8_out_para02_06,
    output wire [`DW-1:0] b_step8_out_para02_07,
    output wire [`DW-1:0] b_step8_out_para03_00,
    output wire [`DW-1:0] b_step8_out_para03_01,
    output wire [`DW-1:0] b_step8_out_para03_02,
    output wire [`DW-1:0] b_step8_out_para03_03,
    output wire [`DW-1:0] b_step8_out_para03_04,
    output wire [`DW-1:0] b_step8_out_para03_05,
    output wire [`DW-1:0] b_step8_out_para03_06,
    output wire [`DW-1:0] b_step8_out_para03_07,
    output wire [`DW-1:0] b_step8_out_para04_00,
    output wire [`DW-1:0] b_step8_out_para04_01,
    output wire [`DW-1:0] b_step8_out_para04_02,
    output wire [`DW-1:0] b_step8_out_para04_03,
    output wire [`DW-1:0] b_step8_out_para04_04,
    output wire [`DW-1:0] b_step8_out_para04_05,
    output wire [`DW-1:0] b_step8_out_para04_06,
    output wire [`DW-1:0] b_step8_out_para04_07,
   
    output wire step8_done
);

  

    
wire [`DW-1:0] tw_step8_para01_w01  ;
wire [`DW-1:0] tw_step8_para01_w02  ;
wire [`DW-1:0] tw_step8_para01_w03  ;
wire [`DW-1:0] tw_step8_para01_w04  ;
wire [`DW-1:0] tw_step8_para01_w05  ;
wire [`DW-1:0] tw_step8_para01_w06  ;
wire [`DW-1:0] tw_step8_para01_w07  ;
wire [`DW-1:0] tw_step8_para01_w08  ;
wire [`DW-1:0] tw_step8_para01_w09  ;
wire [`DW-1:0] tw_step8_para01_w10  ;
wire [`DW-1:0] tw_step8_para01_w11  ;
wire [`DW-1:0] tw_step8_para01_w12  ;
wire [`DW-1:0] tw_step8_para01_w13  ;
wire [`DW-1:0] tw_step8_para01_w14  ;
wire [`DW-1:0] tw_step8_para01_w15  ;
wire [`DW-1:0] tw_step8_para01_w16  ;
wire [`DW-1:0] tw_step8_para02_w01  ;
wire [`DW-1:0] tw_step8_para02_w02  ;
wire [`DW-1:0] tw_step8_para02_w03  ;
wire [`DW-1:0] tw_step8_para02_w04  ;
wire [`DW-1:0] tw_step8_para02_w05  ;
wire [`DW-1:0] tw_step8_para02_w06  ;
wire [`DW-1:0] tw_step8_para02_w07  ;
wire [`DW-1:0] tw_step8_para02_w08  ;
wire [`DW-1:0] tw_step8_para02_w09  ;
wire [`DW-1:0] tw_step8_para02_w10  ;
wire [`DW-1:0] tw_step8_para02_w11  ;
wire [`DW-1:0] tw_step8_para02_w12  ;
wire [`DW-1:0] tw_step8_para02_w13  ;
wire [`DW-1:0] tw_step8_para02_w14  ;
wire [`DW-1:0] tw_step8_para02_w15  ;
wire [`DW-1:0] tw_step8_para02_w16  ;
wire [`DW-1:0] tw_step8_para03_w01  ;
wire [`DW-1:0] tw_step8_para03_w02  ;
wire [`DW-1:0] tw_step8_para03_w03  ;
wire [`DW-1:0] tw_step8_para03_w04  ;
wire [`DW-1:0] tw_step8_para03_w05  ;
wire [`DW-1:0] tw_step8_para03_w06  ;
wire [`DW-1:0] tw_step8_para03_w07  ;
wire [`DW-1:0] tw_step8_para03_w08  ;
wire [`DW-1:0] tw_step8_para03_w09  ;
wire [`DW-1:0] tw_step8_para03_w10  ;
wire [`DW-1:0] tw_step8_para03_w11  ;
wire [`DW-1:0] tw_step8_para03_w12  ;
wire [`DW-1:0] tw_step8_para03_w13  ;
wire [`DW-1:0] tw_step8_para03_w14  ;
wire [`DW-1:0] tw_step8_para03_w15  ;
wire [`DW-1:0] tw_step8_para03_w16  ;
wire [`DW-1:0] tw_step8_para04_w01  ;
wire [`DW-1:0] tw_step8_para04_w02  ;
wire [`DW-1:0] tw_step8_para04_w03  ;
wire [`DW-1:0] tw_step8_para04_w04  ;
wire [`DW-1:0] tw_step8_para04_w05  ;
wire [`DW-1:0] tw_step8_para04_w06  ;
wire [`DW-1:0] tw_step8_para04_w07  ;
wire [`DW-1:0] tw_step8_para04_w08  ;
wire [`DW-1:0] tw_step8_para04_w09  ;
wire [`DW-1:0] tw_step8_para04_w10  ;
wire [`DW-1:0] tw_step8_para04_w11  ;
wire [`DW-1:0] tw_step8_para04_w12  ;
wire [`DW-1:0] tw_step8_para04_w13  ;
wire [`DW-1:0] tw_step8_para04_w14  ;
wire [`DW-1:0] tw_step8_para04_w15  ;
wire [`DW-1:0] tw_step8_para04_w16  ;


wire step8_done1, step8_done2, step8_done3, step8_done4, step8_done5, step8_done6, step8_done7, step8_done8;
wire step8_done9, step8_done10, step8_done11, step8_done12, step8_done13, step8_done14, step8_done15, step8_done16;
wire step8_done17, step8_done18, step8_done19, step8_done20, step8_done21, step8_done22, step8_done23, step8_done24;
wire step8_done25, step8_done26, step8_done27, step8_done28, step8_done29, step8_done30, step8_done31, step8_done32;


assign step8_done = step8_done1 & step8_done2 & step8_done3 & step8_done4 ;

stage3_twiddle_modmul stage3_twiddle_modmul_para01(
    .clk(clk),
    .rstn(rstn),
    .enable(stage3_tw_en),
    .parallel(4'b0000),
    .SC_singal (SC_singal ),
    //.stage3_modmul_cnt(stage3_modmul_cnt),
    .tw_modmul_w1 (tw_step8_para01_w01),
    .tw_modmul_w2 (tw_step8_para01_w02),
    .tw_modmul_w3 (tw_step8_para01_w03),
    .tw_modmul_w4 (tw_step8_para01_w04),
    .tw_modmul_w5 (tw_step8_para01_w05),
    .tw_modmul_w6 (tw_step8_para01_w06),
    .tw_modmul_w7 (tw_step8_para01_w07),
    .tw_modmul_w8 (tw_step8_para01_w08),
    .tw_modmul_w9 (tw_step8_para01_w09),
    .tw_modmul_w10 (tw_step8_para01_w10),
    .tw_modmul_w11 (tw_step8_para01_w11),
    .tw_modmul_w12 (tw_step8_para01_w12),
    .tw_modmul_w13 (tw_step8_para01_w13),
    .tw_modmul_w14 (tw_step8_para01_w14),
    .tw_modmul_w15 (tw_step8_para01_w15),
    .tw_modmul_w16 (tw_step8_para01_w16),
    .step_done(stage3_tw_modmul_done1),
    .step_done_backup(stage3_tw_modmul_done_backup1)
);

stage3_twiddle_modmul stage3_twiddle_modmul_para02(
    .clk(clk),
    .rstn(rstn),
    .enable(stage3_tw_en),
    .parallel(4'b0001),
    .SC_singal (SC_singal ),
    //.stage3_modmul_cnt(stage3_modmul_cnt),
    .tw_modmul_w1 (tw_step8_para02_w01),
    .tw_modmul_w2 (tw_step8_para02_w02),
    .tw_modmul_w3 (tw_step8_para02_w03),
    .tw_modmul_w4 (tw_step8_para02_w04),
    .tw_modmul_w5 (tw_step8_para02_w05),
    .tw_modmul_w6 (tw_step8_para02_w06),
    .tw_modmul_w7 (tw_step8_para02_w07),
    .tw_modmul_w8 (tw_step8_para02_w08),
    .tw_modmul_w9 (tw_step8_para02_w09),
    .tw_modmul_w10 (tw_step8_para02_w10),
    .tw_modmul_w11 (tw_step8_para02_w11),
    .tw_modmul_w12 (tw_step8_para02_w12),
    .tw_modmul_w13 (tw_step8_para02_w13),
    .tw_modmul_w14 (tw_step8_para02_w14),
    .tw_modmul_w15 (tw_step8_para02_w15),
    .tw_modmul_w16 (tw_step8_para02_w16),
    .step_done(stage3_tw_modmul_done2),
    .step_done_backup(stage3_tw_modmul_done_backup2)
);

stage3_twiddle_modmul stage3_twiddle_modmul_para03(
    .clk(clk),
    .rstn(rstn),
    .enable(stage3_tw_en),
    .parallel(4'b0010),
    .SC_singal (SC_singal ),
    //.stage3_modmul_cnt(stage3_modmul_cnt),
    .tw_modmul_w1 (tw_step8_para03_w01),
    .tw_modmul_w2 (tw_step8_para03_w02),
    .tw_modmul_w3 (tw_step8_para03_w03),
    .tw_modmul_w4 (tw_step8_para03_w04),
    .tw_modmul_w5 (tw_step8_para03_w05),
    .tw_modmul_w6 (tw_step8_para03_w06),
    .tw_modmul_w7 (tw_step8_para03_w07),
    .tw_modmul_w8 (tw_step8_para03_w08),
    .tw_modmul_w9 (tw_step8_para03_w09),
    .tw_modmul_w10 (tw_step8_para03_w10),
    .tw_modmul_w11 (tw_step8_para03_w11),
    .tw_modmul_w12 (tw_step8_para03_w12),
    .tw_modmul_w13 (tw_step8_para03_w13),
    .tw_modmul_w14 (tw_step8_para03_w14),
    .tw_modmul_w15 (tw_step8_para03_w15),
    .tw_modmul_w16 (tw_step8_para03_w16),
    .step_done(stage3_tw_modmul_done3),
    .step_done_backup(stage3_tw_modmul_done_backup3)
);

stage3_twiddle_modmul stage3_twiddle_modmul_para04(
    .clk(clk),
    .rstn(rstn),
    .enable(stage3_tw_en),
    .parallel(4'b0011),
    .SC_singal (SC_singal ),
    //.stage3_modmul_cnt(stage3_modmul_cnt),
    .tw_modmul_w1 (tw_step8_para04_w01),
    .tw_modmul_w2 (tw_step8_para04_w02),
    .tw_modmul_w3 (tw_step8_para04_w03),
    .tw_modmul_w4 (tw_step8_para04_w04),
    .tw_modmul_w5 (tw_step8_para04_w05),
    .tw_modmul_w6 (tw_step8_para04_w06),
    .tw_modmul_w7 (tw_step8_para04_w07),
    .tw_modmul_w8 (tw_step8_para04_w08),
    .tw_modmul_w9 (tw_step8_para04_w09),
    .tw_modmul_w10 (tw_step8_para04_w10),
    .tw_modmul_w11 (tw_step8_para04_w11),
    .tw_modmul_w12 (tw_step8_para04_w12),
    .tw_modmul_w13 (tw_step8_para04_w13),
    .tw_modmul_w14 (tw_step8_para04_w14),
    .tw_modmul_w15 (tw_step8_para04_w15),
    .tw_modmul_w16 (tw_step8_para04_w16),
    .step_done(stage3_tw_modmul_done4),
    .step_done_backup(stage3_tw_modmul_done_backup4)
);






Second_step_mod_mul_16 Stage3_Second_step_1(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step8_en),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step8_in_para01_00),
    .a_in_2  (a_step8_in_para01_01),
    .a_in_3  (a_step8_in_para01_02),
    .a_in_4  (a_step8_in_para01_03),
    .a_in_5  (a_step8_in_para01_04),
    .a_in_6  (a_step8_in_para01_05),
    .a_in_7  (a_step8_in_para01_06),
    .a_in_8  (a_step8_in_para01_07),

    .b_in_1  (b_step8_in_para01_00),
    .b_in_2  (b_step8_in_para01_01),
    .b_in_3  (b_step8_in_para01_02),
    .b_in_4  (b_step8_in_para01_03),
    .b_in_5  (b_step8_in_para01_04),
    .b_in_6  (b_step8_in_para01_05),
    .b_in_7  (b_step8_in_para01_06),
    .b_in_8  (b_step8_in_para01_07),

    .tw_w1  (tw_step8_para01_w01),
    .tw_w2  (tw_step8_para01_w02),
    .tw_w3  (tw_step8_para01_w03),
    .tw_w4  (tw_step8_para01_w04),
    .tw_w5  (tw_step8_para01_w05),
    .tw_w6  (tw_step8_para01_w06),
    .tw_w7  (tw_step8_para01_w07),
    .tw_w8  (tw_step8_para01_w08),
    .tw_w9  (tw_step8_para01_w09),
    .tw_w10 (tw_step8_para01_w10),
    .tw_w11 (tw_step8_para01_w11),
    .tw_w12 (tw_step8_para01_w12),
    .tw_w13 (tw_step8_para01_w13),
    .tw_w14 (tw_step8_para01_w14),
    .tw_w15 (tw_step8_para01_w15),
    .tw_w16 (tw_step8_para01_w16),

    .a_out_1 (a_step8_out_para01_00),
    .a_out_2 (a_step8_out_para01_01),
    .a_out_3 (a_step8_out_para01_02),
    .a_out_4 (a_step8_out_para01_03),
    .a_out_5 (a_step8_out_para01_04),
    .a_out_6 (a_step8_out_para01_05),
    .a_out_7 (a_step8_out_para01_06),
    .a_out_8 (a_step8_out_para01_07),

    .b_out_1 (b_step8_out_para01_00),
    .b_out_2 (b_step8_out_para01_01),
    .b_out_3 (b_step8_out_para01_02),
    .b_out_4 (b_step8_out_para01_03),
    .b_out_5 (b_step8_out_para01_04),
    .b_out_6 (b_step8_out_para01_05),
    .b_out_7 (b_step8_out_para01_06),
    .b_out_8 (b_step8_out_para01_07),

    .step_done(step8_done1)
);

Second_step_mod_mul_16 Stage3_Second_step_2(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step8_en),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step8_in_para02_00),
    .a_in_2  (a_step8_in_para02_01),
    .a_in_3  (a_step8_in_para02_02),
    .a_in_4  (a_step8_in_para02_03),
    .a_in_5  (a_step8_in_para02_04),
    .a_in_6  (a_step8_in_para02_05),
    .a_in_7  (a_step8_in_para02_06),
    .a_in_8  (a_step8_in_para02_07),

    .b_in_1  (b_step8_in_para02_00),
    .b_in_2  (b_step8_in_para02_01),
    .b_in_3  (b_step8_in_para02_02),
    .b_in_4  (b_step8_in_para02_03),
    .b_in_5  (b_step8_in_para02_04),
    .b_in_6  (b_step8_in_para02_05),
    .b_in_7  (b_step8_in_para02_06),
    .b_in_8  (b_step8_in_para02_07),

    .tw_w1  (tw_step8_para02_w01),
    .tw_w2  (tw_step8_para02_w02),
    .tw_w3  (tw_step8_para02_w03),
    .tw_w4  (tw_step8_para02_w04),
    .tw_w5  (tw_step8_para02_w05),
    .tw_w6  (tw_step8_para02_w06),
    .tw_w7  (tw_step8_para02_w07),
    .tw_w8  (tw_step8_para02_w08),
    .tw_w9  (tw_step8_para02_w09),
    .tw_w10 (tw_step8_para02_w10),
    .tw_w11 (tw_step8_para02_w11),
    .tw_w12 (tw_step8_para02_w12),
    .tw_w13 (tw_step8_para02_w13),
    .tw_w14 (tw_step8_para02_w14),
    .tw_w15 (tw_step8_para02_w15),
    .tw_w16 (tw_step8_para02_w16),

    .a_out_1 (a_step8_out_para02_00),
    .a_out_2 (a_step8_out_para02_01),
    .a_out_3 (a_step8_out_para02_02),
    .a_out_4 (a_step8_out_para02_03),
    .a_out_5 (a_step8_out_para02_04),
    .a_out_6 (a_step8_out_para02_05),
    .a_out_7 (a_step8_out_para02_06),
    .a_out_8 (a_step8_out_para02_07),

    .b_out_1 (b_step8_out_para02_00),
    .b_out_2 (b_step8_out_para02_01),
    .b_out_3 (b_step8_out_para02_02),
    .b_out_4 (b_step8_out_para02_03),
    .b_out_5 (b_step8_out_para02_04),
    .b_out_6 (b_step8_out_para02_05),
    .b_out_7 (b_step8_out_para02_06),
    .b_out_8 (b_step8_out_para02_07),

    .step_done(step8_done2)
);

Second_step_mod_mul_16 Stage3_Second_step_3(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step8_en),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step8_in_para03_00),
    .a_in_2  (a_step8_in_para03_01),
    .a_in_3  (a_step8_in_para03_02),
    .a_in_4  (a_step8_in_para03_03),
    .a_in_5  (a_step8_in_para03_04),
    .a_in_6  (a_step8_in_para03_05),
    .a_in_7  (a_step8_in_para03_06),
    .a_in_8  (a_step8_in_para03_07),

    .b_in_1  (b_step8_in_para03_00),
    .b_in_2  (b_step8_in_para03_01),
    .b_in_3  (b_step8_in_para03_02),
    .b_in_4  (b_step8_in_para03_03),
    .b_in_5  (b_step8_in_para03_04),
    .b_in_6  (b_step8_in_para03_05),
    .b_in_7  (b_step8_in_para03_06),
    .b_in_8  (b_step8_in_para03_07),

    .tw_w1  (tw_step8_para03_w01),
    .tw_w2  (tw_step8_para03_w02),
    .tw_w3  (tw_step8_para03_w03),
    .tw_w4  (tw_step8_para03_w04),
    .tw_w5  (tw_step8_para03_w05),
    .tw_w6  (tw_step8_para03_w06),
    .tw_w7  (tw_step8_para03_w07),
    .tw_w8  (tw_step8_para03_w08),
    .tw_w9  (tw_step8_para03_w09),
    .tw_w10 (tw_step8_para03_w10),
    .tw_w11 (tw_step8_para03_w11),
    .tw_w12 (tw_step8_para03_w12),
    .tw_w13 (tw_step8_para03_w13),
    .tw_w14 (tw_step8_para03_w14),
    .tw_w15 (tw_step8_para03_w15),
    .tw_w16 (tw_step8_para03_w16),

    .a_out_1 (a_step8_out_para03_00),
    .a_out_2 (a_step8_out_para03_01),
    .a_out_3 (a_step8_out_para03_02),
    .a_out_4 (a_step8_out_para03_03),
    .a_out_5 (a_step8_out_para03_04),
    .a_out_6 (a_step8_out_para03_05),
    .a_out_7 (a_step8_out_para03_06),
    .a_out_8 (a_step8_out_para03_07),

    .b_out_1 (b_step8_out_para03_00),
    .b_out_2 (b_step8_out_para03_01),
    .b_out_3 (b_step8_out_para03_02),
    .b_out_4 (b_step8_out_para03_03),
    .b_out_5 (b_step8_out_para03_04),
    .b_out_6 (b_step8_out_para03_05),
    .b_out_7 (b_step8_out_para03_06),
    .b_out_8 (b_step8_out_para03_07),

    .step_done(step8_done3)
);

Second_step_mod_mul_16 Stage3_Second_step_4(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step8_en),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step8_in_para04_00),
    .a_in_2  (a_step8_in_para04_01),
    .a_in_3  (a_step8_in_para04_02),
    .a_in_4  (a_step8_in_para04_03),
    .a_in_5  (a_step8_in_para04_04),
    .a_in_6  (a_step8_in_para04_05),
    .a_in_7  (a_step8_in_para04_06),
    .a_in_8  (a_step8_in_para04_07),

    .b_in_1  (b_step8_in_para04_00),
    .b_in_2  (b_step8_in_para04_01),
    .b_in_3  (b_step8_in_para04_02),
    .b_in_4  (b_step8_in_para04_03),
    .b_in_5  (b_step8_in_para04_04),
    .b_in_6  (b_step8_in_para04_05),
    .b_in_7  (b_step8_in_para04_06),
    .b_in_8  (b_step8_in_para04_07),

    .tw_w1  (tw_step8_para04_w01),
    .tw_w2  (tw_step8_para04_w02),
    .tw_w3  (tw_step8_para04_w03),
    .tw_w4  (tw_step8_para04_w04),
    .tw_w5  (tw_step8_para04_w05),
    .tw_w6  (tw_step8_para04_w06),
    .tw_w7  (tw_step8_para04_w07),
    .tw_w8  (tw_step8_para04_w08),
    .tw_w9  (tw_step8_para04_w09),
    .tw_w10 (tw_step8_para04_w10),
    .tw_w11 (tw_step8_para04_w11),
    .tw_w12 (tw_step8_para04_w12),
    .tw_w13 (tw_step8_para04_w13),
    .tw_w14 (tw_step8_para04_w14),
    .tw_w15 (tw_step8_para04_w15),
    .tw_w16 (tw_step8_para04_w16),

    .a_out_1 (a_step8_out_para04_00),
    .a_out_2 (a_step8_out_para04_01),
    .a_out_3 (a_step8_out_para04_02),
    .a_out_4 (a_step8_out_para04_03),
    .a_out_5 (a_step8_out_para04_04),
    .a_out_6 (a_step8_out_para04_05),
    .a_out_7 (a_step8_out_para04_06),
    .a_out_8 (a_step8_out_para04_07),

    .b_out_1 (b_step8_out_para04_00),
    .b_out_2 (b_step8_out_para04_01),
    .b_out_3 (b_step8_out_para04_02),
    .b_out_4 (b_step8_out_para04_03),
    .b_out_5 (b_step8_out_para04_04),
    .b_out_6 (b_step8_out_para04_05),
    .b_out_7 (b_step8_out_para04_06),
    .b_out_8 (b_step8_out_para04_07),

    .step_done(step8_done4)
);





endmodule
