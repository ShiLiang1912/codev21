`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 22:44:27
// Design Name: 
// Module Name: Stage2_ModMul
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


module Stage2_ModMul(
    input  wire          clk,
    input  wire          rstn,
    input  wire          stage2_tw_en,
    input  wire          step5_en,
    input  wire SC_singal,
    input  wire [`DW-1:0] a_step5_in_para01_00,
    input  wire [`DW-1:0] a_step5_in_para01_01,
    input  wire [`DW-1:0] a_step5_in_para01_02,
    input  wire [`DW-1:0] a_step5_in_para01_03,
    input  wire [`DW-1:0] a_step5_in_para01_04,
    input  wire [`DW-1:0] a_step5_in_para01_05,
    input  wire [`DW-1:0] a_step5_in_para01_06,
    input  wire [`DW-1:0] a_step5_in_para01_07,
    input  wire [`DW-1:0] a_step5_in_para01_08,
    input  wire [`DW-1:0] a_step5_in_para01_09,
    input  wire [`DW-1:0] a_step5_in_para01_10,
    input  wire [`DW-1:0] a_step5_in_para01_11,
    input  wire [`DW-1:0] a_step5_in_para01_12,
    input  wire [`DW-1:0] a_step5_in_para01_13,
    input  wire [`DW-1:0] a_step5_in_para01_14,
    input  wire [`DW-1:0] a_step5_in_para01_15,
    input  wire [`DW-1:0] a_step5_in_para01_16,
    input  wire [`DW-1:0] a_step5_in_para01_17,
    input  wire [`DW-1:0] a_step5_in_para01_18,
    input  wire [`DW-1:0] a_step5_in_para01_19,
    input  wire [`DW-1:0] a_step5_in_para01_20,
    input  wire [`DW-1:0] a_step5_in_para01_21,
    input  wire [`DW-1:0] a_step5_in_para01_22,
    input  wire [`DW-1:0] a_step5_in_para01_23,
    input  wire [`DW-1:0] a_step5_in_para01_24,
    input  wire [`DW-1:0] a_step5_in_para01_25,
    input  wire [`DW-1:0] a_step5_in_para01_26,
    input  wire [`DW-1:0] a_step5_in_para01_27,
    input  wire [`DW-1:0] a_step5_in_para01_28,
    input  wire [`DW-1:0] a_step5_in_para01_29,
    input  wire [`DW-1:0] a_step5_in_para01_30,
    input  wire [`DW-1:0] a_step5_in_para01_31,
   
    input  wire [`DW-1:0] b_step5_in_para01_00,
    input  wire [`DW-1:0] b_step5_in_para01_01,
    input  wire [`DW-1:0] b_step5_in_para01_02,
    input  wire [`DW-1:0] b_step5_in_para01_03,
    input  wire [`DW-1:0] b_step5_in_para01_04,
    input  wire [`DW-1:0] b_step5_in_para01_05,
    input  wire [`DW-1:0] b_step5_in_para01_06,
    input  wire [`DW-1:0] b_step5_in_para01_07,
    input  wire [`DW-1:0] b_step5_in_para01_08,
    input  wire [`DW-1:0] b_step5_in_para01_09,
    input  wire [`DW-1:0] b_step5_in_para01_10,
    input  wire [`DW-1:0] b_step5_in_para01_11,
    input  wire [`DW-1:0] b_step5_in_para01_12,
    input  wire [`DW-1:0] b_step5_in_para01_13,
    input  wire [`DW-1:0] b_step5_in_para01_14,
    input  wire [`DW-1:0] b_step5_in_para01_15,
    input  wire [`DW-1:0] b_step5_in_para01_16,
    input  wire [`DW-1:0] b_step5_in_para01_17,
    input  wire [`DW-1:0] b_step5_in_para01_18,
    input  wire [`DW-1:0] b_step5_in_para01_19,
    input  wire [`DW-1:0] b_step5_in_para01_20,
    input  wire [`DW-1:0] b_step5_in_para01_21,
    input  wire [`DW-1:0] b_step5_in_para01_22,
    input  wire [`DW-1:0] b_step5_in_para01_23,
    input  wire [`DW-1:0] b_step5_in_para01_24,
    input  wire [`DW-1:0] b_step5_in_para01_25,
    input  wire [`DW-1:0] b_step5_in_para01_26,
    input  wire [`DW-1:0] b_step5_in_para01_27,
    input  wire [`DW-1:0] b_step5_in_para01_28,
    input  wire [`DW-1:0] b_step5_in_para01_29,
    input  wire [`DW-1:0] b_step5_in_para01_30,
    input  wire [`DW-1:0] b_step5_in_para01_31,
  
    output wire [`DW-1:0] a_step5_out_para01_00,
    output wire [`DW-1:0] a_step5_out_para01_01,
    output wire [`DW-1:0] a_step5_out_para01_02,
    output wire [`DW-1:0] a_step5_out_para01_03,
    output wire [`DW-1:0] a_step5_out_para01_04,
    output wire [`DW-1:0] a_step5_out_para01_05,
    output wire [`DW-1:0] a_step5_out_para01_06,
    output wire [`DW-1:0] a_step5_out_para01_07,
    output wire [`DW-1:0] a_step5_out_para01_08,
    output wire [`DW-1:0] a_step5_out_para01_09,
    output wire [`DW-1:0] a_step5_out_para01_10,
    output wire [`DW-1:0] a_step5_out_para01_11,
    output wire [`DW-1:0] a_step5_out_para01_12,
    output wire [`DW-1:0] a_step5_out_para01_13,
    output wire [`DW-1:0] a_step5_out_para01_14,
    output wire [`DW-1:0] a_step5_out_para01_15,
    output wire [`DW-1:0] a_step5_out_para01_16,
    output wire [`DW-1:0] a_step5_out_para01_17,
    output wire [`DW-1:0] a_step5_out_para01_18,
    output wire [`DW-1:0] a_step5_out_para01_19,
    output wire [`DW-1:0] a_step5_out_para01_20,
    output wire [`DW-1:0] a_step5_out_para01_21,
    output wire [`DW-1:0] a_step5_out_para01_22,
    output wire [`DW-1:0] a_step5_out_para01_23,
    output wire [`DW-1:0] a_step5_out_para01_24,
    output wire [`DW-1:0] a_step5_out_para01_25,
    output wire [`DW-1:0] a_step5_out_para01_26,
    output wire [`DW-1:0] a_step5_out_para01_27,
    output wire [`DW-1:0] a_step5_out_para01_28,
    output wire [`DW-1:0] a_step5_out_para01_29,
    output wire [`DW-1:0] a_step5_out_para01_30,
    output wire [`DW-1:0] a_step5_out_para01_31,
    
    output wire [`DW-1:0] b_step5_out_para01_00,
    output wire [`DW-1:0] b_step5_out_para01_01,
    output wire [`DW-1:0] b_step5_out_para01_02,
    output wire [`DW-1:0] b_step5_out_para01_03,
    output wire [`DW-1:0] b_step5_out_para01_04,
    output wire [`DW-1:0] b_step5_out_para01_05,
    output wire [`DW-1:0] b_step5_out_para01_06,
    output wire [`DW-1:0] b_step5_out_para01_07,
    output wire [`DW-1:0] b_step5_out_para01_08,
    output wire [`DW-1:0] b_step5_out_para01_09,
    output wire [`DW-1:0] b_step5_out_para01_10,
    output wire [`DW-1:0] b_step5_out_para01_11,
    output wire [`DW-1:0] b_step5_out_para01_12,
    output wire [`DW-1:0] b_step5_out_para01_13,
    output wire [`DW-1:0] b_step5_out_para01_14,
    output wire [`DW-1:0] b_step5_out_para01_15,
    output wire [`DW-1:0] b_step5_out_para01_16,
    output wire [`DW-1:0] b_step5_out_para01_17,
    output wire [`DW-1:0] b_step5_out_para01_18,
    output wire [`DW-1:0] b_step5_out_para01_19,
    output wire [`DW-1:0] b_step5_out_para01_20,
    output wire [`DW-1:0] b_step5_out_para01_21,
    output wire [`DW-1:0] b_step5_out_para01_22,
    output wire [`DW-1:0] b_step5_out_para01_23,
    output wire [`DW-1:0] b_step5_out_para01_24,
    output wire [`DW-1:0] b_step5_out_para01_25,
    output wire [`DW-1:0] b_step5_out_para01_26,
    output wire [`DW-1:0] b_step5_out_para01_27,
    output wire [`DW-1:0] b_step5_out_para01_28,
    output wire [`DW-1:0] b_step5_out_para01_29,
    output wire [`DW-1:0] b_step5_out_para01_30,
    output wire [`DW-1:0] b_step5_out_para01_31,
   
    output wire step5_done
);


    

    
wire [`DW-1:0] tw_step5_para01_w01  ;
wire [`DW-1:0] tw_step5_para01_w02  ;
wire [`DW-1:0] tw_step5_para01_w03  ;
wire [`DW-1:0] tw_step5_para01_w04  ;
wire [`DW-1:0] tw_step5_para01_w05  ;
wire [`DW-1:0] tw_step5_para01_w06  ;
wire [`DW-1:0] tw_step5_para01_w07  ;
wire [`DW-1:0] tw_step5_para01_w08  ;
wire [`DW-1:0] tw_step5_para01_w09  ;
wire [`DW-1:0] tw_step5_para01_w10  ;
wire [`DW-1:0] tw_step5_para01_w11  ;
wire [`DW-1:0] tw_step5_para01_w12  ;
wire [`DW-1:0] tw_step5_para01_w13  ;
wire [`DW-1:0] tw_step5_para01_w14  ;
wire [`DW-1:0] tw_step5_para01_w15  ;
wire [`DW-1:0] tw_step5_para01_w16  ;
wire [`DW-1:0] tw_step5_para01_w17  ;
wire [`DW-1:0] tw_step5_para01_w18  ;
wire [`DW-1:0] tw_step5_para01_w19  ;
wire [`DW-1:0] tw_step5_para01_w20  ;
wire [`DW-1:0] tw_step5_para01_w21  ;
wire [`DW-1:0] tw_step5_para01_w22  ;
wire [`DW-1:0] tw_step5_para01_w23  ;
wire [`DW-1:0] tw_step5_para01_w24  ;
wire [`DW-1:0] tw_step5_para01_w25  ;
wire [`DW-1:0] tw_step5_para01_w26  ;
wire [`DW-1:0] tw_step5_para01_w27  ;
wire [`DW-1:0] tw_step5_para01_w28  ;
wire [`DW-1:0] tw_step5_para01_w29  ;
wire [`DW-1:0] tw_step5_para01_w30  ;
wire [`DW-1:0] tw_step5_para01_w31  ;
wire [`DW-1:0] tw_step5_para01_w32  ;
wire [`DW-1:0] tw_step5_para01_w33  ;
wire [`DW-1:0] tw_step5_para01_w34  ;
wire [`DW-1:0] tw_step5_para01_w35  ;
wire [`DW-1:0] tw_step5_para01_w36  ;
wire [`DW-1:0] tw_step5_para01_w37  ;
wire [`DW-1:0] tw_step5_para01_w38  ;
wire [`DW-1:0] tw_step5_para01_w39  ;
wire [`DW-1:0] tw_step5_para01_w40  ;
wire [`DW-1:0] tw_step5_para01_w41  ;
wire [`DW-1:0] tw_step5_para01_w42  ;
wire [`DW-1:0] tw_step5_para01_w43  ;
wire [`DW-1:0] tw_step5_para01_w44  ;
wire [`DW-1:0] tw_step5_para01_w45  ;
wire [`DW-1:0] tw_step5_para01_w46  ;
wire [`DW-1:0] tw_step5_para01_w47  ;
wire [`DW-1:0] tw_step5_para01_w48  ;
wire [`DW-1:0] tw_step5_para01_w49  ;
wire [`DW-1:0] tw_step5_para01_w50  ;
wire [`DW-1:0] tw_step5_para01_w51  ;
wire [`DW-1:0] tw_step5_para01_w52  ;
wire [`DW-1:0] tw_step5_para01_w53  ;
wire [`DW-1:0] tw_step5_para01_w54  ;
wire [`DW-1:0] tw_step5_para01_w55  ;
wire [`DW-1:0] tw_step5_para01_w56  ;
wire [`DW-1:0] tw_step5_para01_w57  ;
wire [`DW-1:0] tw_step5_para01_w58  ;
wire [`DW-1:0] tw_step5_para01_w59  ;
wire [`DW-1:0] tw_step5_para01_w60  ;
wire [`DW-1:0] tw_step5_para01_w61  ;
wire [`DW-1:0] tw_step5_para01_w62  ;
wire [`DW-1:0] tw_step5_para01_w63  ;
wire [`DW-1:0] tw_step5_para01_w64  ;



//twiddle factor mod mul
wire stage2_tw_modmul_done1, stage2_tw_modmul_done2,stage2_tw_modmul_done3, stage2_tw_modmul_done4,stage2_tw_modmul_done5, stage2_tw_modmul_done6,stage2_tw_modmul_done7, stage2_tw_modmul_done8;
//wire tw_modmul_done9, tw_modmul_done10,tw_modmul_done11, tw_modmul_done12,tw_modmul_done13, tw_modmul_done14,tw_modmul_done15, tw_modmul_done16;  




//mod mul 
wire step5_done1, step5_done2,step5_done3, step5_done4,step5_done5, step5_done6,step5_done7, step5_done8;
//wire step5_done9, step5_done10,step5_done11, step5_done12,step5_done13, step5_done14,step5_done15, step5_done16;

assign step5_done = step5_done1  ;



stage2_twiddle_modmul stage2_twiddle_modmul_para01(
    .clk(clk),
    .rstn(rstn),
    .enable(stage2_tw_en),
    .parallel(2'b00),
    .SC_singal (SC_singal ),
    //.stage2_modmul_cnt(stage2_modmul_cnt),
    .tw_modmul_w1 (tw_step5_para01_w01),
    .tw_modmul_w2 (tw_step5_para01_w02),
    .tw_modmul_w3 (tw_step5_para01_w03),
    .tw_modmul_w4 (tw_step5_para01_w04),
    .tw_modmul_w5 (tw_step5_para01_w05),
    .tw_modmul_w6 (tw_step5_para01_w06),
    .tw_modmul_w7 (tw_step5_para01_w07),
    .tw_modmul_w8 (tw_step5_para01_w08),
    .tw_modmul_w9 (tw_step5_para01_w09),
    .tw_modmul_w10 (tw_step5_para01_w10),
    .tw_modmul_w11 (tw_step5_para01_w11),
    .tw_modmul_w12 (tw_step5_para01_w12),
    .tw_modmul_w13 (tw_step5_para01_w13),
    .tw_modmul_w14 (tw_step5_para01_w14),
    .tw_modmul_w15 (tw_step5_para01_w15),
    .tw_modmul_w16 (tw_step5_para01_w16),
    .tw_modmul_w17 (tw_step5_para01_w17),
    .tw_modmul_w18 (tw_step5_para01_w18),
    .tw_modmul_w19 (tw_step5_para01_w19),
    .tw_modmul_w20 (tw_step5_para01_w20),
    .tw_modmul_w21 (tw_step5_para01_w21),
    .tw_modmul_w22 (tw_step5_para01_w22),
    .tw_modmul_w23 (tw_step5_para01_w23),
    .tw_modmul_w24 (tw_step5_para01_w24),
    .tw_modmul_w25 (tw_step5_para01_w25),
    .tw_modmul_w26 (tw_step5_para01_w26),
    .tw_modmul_w27 (tw_step5_para01_w27),
    .tw_modmul_w28 (tw_step5_para01_w28),
    .tw_modmul_w29 (tw_step5_para01_w29),
    .tw_modmul_w30 (tw_step5_para01_w30),
    .tw_modmul_w31 (tw_step5_para01_w31),
    .tw_modmul_w32 (tw_step5_para01_w32),
    .tw_modmul_w33 (tw_step5_para01_w33),
    .tw_modmul_w34 (tw_step5_para01_w34),
    .tw_modmul_w35 (tw_step5_para01_w35),
    .tw_modmul_w36 (tw_step5_para01_w36),
    .tw_modmul_w37 (tw_step5_para01_w37),
    .tw_modmul_w38 (tw_step5_para01_w38),
    .tw_modmul_w39 (tw_step5_para01_w39),
    .tw_modmul_w40 (tw_step5_para01_w40),
    .tw_modmul_w41 (tw_step5_para01_w41),
    .tw_modmul_w42 (tw_step5_para01_w42),
    .tw_modmul_w43 (tw_step5_para01_w43),
    .tw_modmul_w44 (tw_step5_para01_w44),
    .tw_modmul_w45 (tw_step5_para01_w45),
    .tw_modmul_w46 (tw_step5_para01_w46),
    .tw_modmul_w47 (tw_step5_para01_w47),
    .tw_modmul_w48 (tw_step5_para01_w48),
    .tw_modmul_w49 (tw_step5_para01_w49),
    .tw_modmul_w50 (tw_step5_para01_w50),
    .tw_modmul_w51 (tw_step5_para01_w51),
    .tw_modmul_w52 (tw_step5_para01_w52),
    .tw_modmul_w53 (tw_step5_para01_w53),
    .tw_modmul_w54 (tw_step5_para01_w54),
    .tw_modmul_w55 (tw_step5_para01_w55),
    .tw_modmul_w56 (tw_step5_para01_w56),
    .tw_modmul_w57 (tw_step5_para01_w57),
    .tw_modmul_w58 (tw_step5_para01_w58),
    .tw_modmul_w59 (tw_step5_para01_w59),
    .tw_modmul_w60 (tw_step5_para01_w60),
    .tw_modmul_w61 (tw_step5_para01_w61),
    .tw_modmul_w62 (tw_step5_para01_w62),
    .tw_modmul_w63 (tw_step5_para01_w63),
    .tw_modmul_w64 (tw_step5_para01_w64),
    .step_done(stage2_tw_modmul_done1),
    .step_done_backup(stage2_tw_modmul_done_backup1)
);











Second_step Stage2_Second_step_1(
    .clk      (clk             ),
    .rstn     (rstn            ),
    .enable   (step5_en        ),
    .SC_singal (SC_singal ),
    .a_in_1  (a_step5_in_para01_00),
    .a_in_2  (a_step5_in_para01_01),
    .a_in_3  (a_step5_in_para01_02),
    .a_in_4  (a_step5_in_para01_03),
    .a_in_5  (a_step5_in_para01_04),
    .a_in_6  (a_step5_in_para01_05),
    .a_in_7  (a_step5_in_para01_06),
    .a_in_8  (a_step5_in_para01_07),
    .a_in_9  (a_step5_in_para01_08),
    .a_in_10 (a_step5_in_para01_09),
    .a_in_11 (a_step5_in_para01_10),
    .a_in_12 (a_step5_in_para01_11),
    .a_in_13 (a_step5_in_para01_12),
    .a_in_14 (a_step5_in_para01_13),
    .a_in_15 (a_step5_in_para01_14),
    .a_in_16 (a_step5_in_para01_15),
    .a_in_17 (a_step5_in_para01_16),
    .a_in_18 (a_step5_in_para01_17),
    .a_in_19 (a_step5_in_para01_18),
    .a_in_20 (a_step5_in_para01_19),
    .a_in_21 (a_step5_in_para01_20),
    .a_in_22 (a_step5_in_para01_21),
    .a_in_23 (a_step5_in_para01_22),
    .a_in_24 (a_step5_in_para01_23),
    .a_in_25 (a_step5_in_para01_24),
    .a_in_26 (a_step5_in_para01_25),
    .a_in_27 (a_step5_in_para01_26),
    .a_in_28 (a_step5_in_para01_27),
    .a_in_29 (a_step5_in_para01_28),
    .a_in_30 (a_step5_in_para01_29),
    .a_in_31 (a_step5_in_para01_30),
    .a_in_32 (a_step5_in_para01_31),

    .b_in_1  (b_step5_in_para01_00),
    .b_in_2  (b_step5_in_para01_01),
    .b_in_3  (b_step5_in_para01_02),
    .b_in_4  (b_step5_in_para01_03),
    .b_in_5  (b_step5_in_para01_04),
    .b_in_6  (b_step5_in_para01_05),
    .b_in_7  (b_step5_in_para01_06),
    .b_in_8  (b_step5_in_para01_07),
    .b_in_9  (b_step5_in_para01_08),
    .b_in_10 (b_step5_in_para01_09),
    .b_in_11 (b_step5_in_para01_10),
    .b_in_12 (b_step5_in_para01_11),
    .b_in_13 (b_step5_in_para01_12),
    .b_in_14 (b_step5_in_para01_13),
    .b_in_15 (b_step5_in_para01_14),
    .b_in_16 (b_step5_in_para01_15),
    .b_in_17 (b_step5_in_para01_16),
    .b_in_18 (b_step5_in_para01_17),
    .b_in_19 (b_step5_in_para01_18),
    .b_in_20 (b_step5_in_para01_19),
    .b_in_21 (b_step5_in_para01_20),
    .b_in_22 (b_step5_in_para01_21),
    .b_in_23 (b_step5_in_para01_22),
    .b_in_24 (b_step5_in_para01_23),
    .b_in_25 (b_step5_in_para01_24),
    .b_in_26 (b_step5_in_para01_25),
    .b_in_27 (b_step5_in_para01_26),
    .b_in_28 (b_step5_in_para01_27),
    .b_in_29 (b_step5_in_para01_28),
    .b_in_30 (b_step5_in_para01_29),
    .b_in_31 (b_step5_in_para01_30),
    .b_in_32 (b_step5_in_para01_31),

    .tw_w1  (tw_step5_para01_w01),
    .tw_w2  (tw_step5_para01_w02),
    .tw_w3  (tw_step5_para01_w03),
    .tw_w4  (tw_step5_para01_w04),
    .tw_w5  (tw_step5_para01_w05),
    .tw_w6  (tw_step5_para01_w06),
    .tw_w7  (tw_step5_para01_w07),
    .tw_w8  (tw_step5_para01_w08),
    .tw_w9  (tw_step5_para01_w09),
    .tw_w10 (tw_step5_para01_w10),
    .tw_w11 (tw_step5_para01_w11),
    .tw_w12 (tw_step5_para01_w12),
    .tw_w13 (tw_step5_para01_w13),
    .tw_w14 (tw_step5_para01_w14),
    .tw_w15 (tw_step5_para01_w15),
    .tw_w16 (tw_step5_para01_w16),
    .tw_w17 (tw_step5_para01_w17),
    .tw_w18 (tw_step5_para01_w18),
    .tw_w19 (tw_step5_para01_w19),
    .tw_w20 (tw_step5_para01_w20),
    .tw_w21 (tw_step5_para01_w21),
    .tw_w22 (tw_step5_para01_w22),
    .tw_w23 (tw_step5_para01_w23),
    .tw_w24 (tw_step5_para01_w24),
    .tw_w25 (tw_step5_para01_w25),
    .tw_w26 (tw_step5_para01_w26),
    .tw_w27 (tw_step5_para01_w27),
    .tw_w28 (tw_step5_para01_w28),
    .tw_w29 (tw_step5_para01_w29),
    .tw_w30 (tw_step5_para01_w30),
    .tw_w31 (tw_step5_para01_w31),
    .tw_w32 (tw_step5_para01_w32),
    .tw_w33 (tw_step5_para01_w33),
    .tw_w34 (tw_step5_para01_w34),
    .tw_w35 (tw_step5_para01_w35),
    .tw_w36 (tw_step5_para01_w36),
    .tw_w37 (tw_step5_para01_w37),
    .tw_w38 (tw_step5_para01_w38),
    .tw_w39 (tw_step5_para01_w39),
    .tw_w40 (tw_step5_para01_w40),
    .tw_w41 (tw_step5_para01_w41),
    .tw_w42 (tw_step5_para01_w42),
    .tw_w43 (tw_step5_para01_w43),
    .tw_w44 (tw_step5_para01_w44),
    .tw_w45 (tw_step5_para01_w45),
    .tw_w46 (tw_step5_para01_w46),
    .tw_w47 (tw_step5_para01_w47),
    .tw_w48 (tw_step5_para01_w48),
    .tw_w49 (tw_step5_para01_w49),
    .tw_w50 (tw_step5_para01_w50),
    .tw_w51 (tw_step5_para01_w51),
    .tw_w52 (tw_step5_para01_w52),
    .tw_w53 (tw_step5_para01_w53),
    .tw_w54 (tw_step5_para01_w54),
    .tw_w55 (tw_step5_para01_w55),
    .tw_w56 (tw_step5_para01_w56),
    .tw_w57 (tw_step5_para01_w57),
    .tw_w58 (tw_step5_para01_w58),
    .tw_w59 (tw_step5_para01_w59),
    .tw_w60 (tw_step5_para01_w60),
    .tw_w61 (tw_step5_para01_w61),
    .tw_w62 (tw_step5_para01_w62),
    .tw_w63 (tw_step5_para01_w63),
    .tw_w64 (tw_step5_para01_w64),

    .a_out_1 (a_step5_out_para01_00),
    .a_out_2 (a_step5_out_para01_01),
    .a_out_3 (a_step5_out_para01_02),
    .a_out_4 (a_step5_out_para01_03),
    .a_out_5 (a_step5_out_para01_04),
    .a_out_6 (a_step5_out_para01_05),
    .a_out_7 (a_step5_out_para01_06),
    .a_out_8 (a_step5_out_para01_07),
    .a_out_9 (a_step5_out_para01_08),
    .a_out_10(a_step5_out_para01_09),
    .a_out_11(a_step5_out_para01_10),
    .a_out_12(a_step5_out_para01_11),
    .a_out_13(a_step5_out_para01_12),
    .a_out_14(a_step5_out_para01_13),
    .a_out_15(a_step5_out_para01_14),
    .a_out_16(a_step5_out_para01_15),
    .a_out_17(a_step5_out_para01_16),
    .a_out_18(a_step5_out_para01_17),
    .a_out_19(a_step5_out_para01_18),
    .a_out_20(a_step5_out_para01_19),
    .a_out_21(a_step5_out_para01_20),
    .a_out_22(a_step5_out_para01_21),
    .a_out_23(a_step5_out_para01_22),
    .a_out_24(a_step5_out_para01_23),
    .a_out_25(a_step5_out_para01_24),
    .a_out_26(a_step5_out_para01_25),
    .a_out_27(a_step5_out_para01_26),
    .a_out_28(a_step5_out_para01_27),
    .a_out_29(a_step5_out_para01_28),
    .a_out_30(a_step5_out_para01_29),
    .a_out_31(a_step5_out_para01_30),
    .a_out_32(a_step5_out_para01_31),

    .b_out_1 (b_step5_out_para01_00),
    .b_out_2 (b_step5_out_para01_01),
    .b_out_3 (b_step5_out_para01_02),
    .b_out_4 (b_step5_out_para01_03),
    .b_out_5 (b_step5_out_para01_04),
    .b_out_6 (b_step5_out_para01_05),
    .b_out_7 (b_step5_out_para01_06),
    .b_out_8 (b_step5_out_para01_07),
    .b_out_9 (b_step5_out_para01_08),
    .b_out_10(b_step5_out_para01_09),
    .b_out_11(b_step5_out_para01_10),
    .b_out_12(b_step5_out_para01_11),
    .b_out_13(b_step5_out_para01_12),
    .b_out_14(b_step5_out_para01_13),
    .b_out_15(b_step5_out_para01_14),
    .b_out_16(b_step5_out_para01_15),
    .b_out_17(b_step5_out_para01_16),
    .b_out_18(b_step5_out_para01_17),
    .b_out_19(b_step5_out_para01_18),
    .b_out_20(b_step5_out_para01_19),
    .b_out_21(b_step5_out_para01_20),
    .b_out_22(b_step5_out_para01_21),
    .b_out_23(b_step5_out_para01_22),
    .b_out_24(b_step5_out_para01_23),
    .b_out_25(b_step5_out_para01_24),
    .b_out_26(b_step5_out_para01_25),
    .b_out_27(b_step5_out_para01_26),
    .b_out_28(b_step5_out_para01_27),
    .b_out_29(b_step5_out_para01_28),
    .b_out_30(b_step5_out_para01_29),
    .b_out_31(b_step5_out_para01_30),
    .b_out_32(b_step5_out_para01_31),

    .step_done(step5_done1)
);




endmodule
