`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"



module P64_DIF_NTT_CONFIG(
input  wire clk,
input  wire rstn,
input  wire NTT_mode_singal,
input  wire SC_singal,
input  wire enable,
input  wire sel,
input  wire [`DW-1:0] a_in_S1_1 , // 上支输入 
input  wire [`DW-1:0] a_in_S1_2 ,
input  wire [`DW-1:0] a_in_S1_3 ,
input  wire [`DW-1:0] a_in_S1_4 ,
input  wire [`DW-1:0] a_in_S1_5 ,
input  wire [`DW-1:0] a_in_S1_6 ,
input  wire [`DW-1:0] a_in_S1_7 ,
input  wire [`DW-1:0] a_in_S1_8 ,
input  wire [`DW-1:0] a_in_S1_9 ,
input  wire [`DW-1:0] a_in_S1_10,
input  wire [`DW-1:0] a_in_S1_11,
input  wire [`DW-1:0] a_in_S1_12,
input  wire [`DW-1:0] a_in_S1_13,
input  wire [`DW-1:0] a_in_S1_14,
input  wire [`DW-1:0] a_in_S1_15,
input  wire [`DW-1:0] a_in_S1_16,
input  wire [`DW-1:0] a_in_S1_17,
input  wire [`DW-1:0] a_in_S1_18,
input  wire [`DW-1:0] a_in_S1_19,
input  wire [`DW-1:0] a_in_S1_20,
input  wire [`DW-1:0] a_in_S1_21,
input  wire [`DW-1:0] a_in_S1_22,
input  wire [`DW-1:0] a_in_S1_23,
input  wire [`DW-1:0] a_in_S1_24,
input  wire [`DW-1:0] a_in_S1_25,
input  wire [`DW-1:0] a_in_S1_26,
input  wire [`DW-1:0] a_in_S1_27,
input  wire [`DW-1:0] a_in_S1_28,
input  wire [`DW-1:0] a_in_S1_29,
input  wire [`DW-1:0] a_in_S1_30,
input  wire [`DW-1:0] a_in_S1_31,
input  wire [`DW-1:0] a_in_S1_32,

input  wire [`DW-1:0] b_in_S1_1 , // 下支输入 
input  wire [`DW-1:0] b_in_S1_2 ,
input  wire [`DW-1:0] b_in_S1_3 ,
input  wire [`DW-1:0] b_in_S1_4 ,
input  wire [`DW-1:0] b_in_S1_5 ,
input  wire [`DW-1:0] b_in_S1_6 ,
input  wire [`DW-1:0] b_in_S1_7 ,
input  wire [`DW-1:0] b_in_S1_8 ,
input  wire [`DW-1:0] b_in_S1_9 ,
input  wire [`DW-1:0] b_in_S1_10,
input  wire [`DW-1:0] b_in_S1_11,
input  wire [`DW-1:0] b_in_S1_12,
input  wire [`DW-1:0] b_in_S1_13,
input  wire [`DW-1:0] b_in_S1_14,
input  wire [`DW-1:0] b_in_S1_15,
input  wire [`DW-1:0] b_in_S1_16,
input  wire [`DW-1:0] b_in_S1_17,
input  wire [`DW-1:0] b_in_S1_18,
input  wire [`DW-1:0] b_in_S1_19,
input  wire [`DW-1:0] b_in_S1_20,
input  wire [`DW-1:0] b_in_S1_21,
input  wire [`DW-1:0] b_in_S1_22,
input  wire [`DW-1:0] b_in_S1_23,
input  wire [`DW-1:0] b_in_S1_24,
input  wire [`DW-1:0] b_in_S1_25,
input  wire [`DW-1:0] b_in_S1_26,
input  wire [`DW-1:0] b_in_S1_27,
input  wire [`DW-1:0] b_in_S1_28,
input  wire [`DW-1:0] b_in_S1_29,
input  wire [`DW-1:0] b_in_S1_30,
input  wire [`DW-1:0] b_in_S1_31,
input  wire [`DW-1:0] b_in_S1_32,

output wire [`DW-1:0] a_out_S6_1 , // 上支输出
output wire [`DW-1:0] a_out_S6_2 ,
output wire [`DW-1:0] a_out_S6_3 ,
output wire [`DW-1:0] a_out_S6_4 ,
output wire [`DW-1:0] a_out_S6_5 ,
output wire [`DW-1:0] a_out_S6_6 ,
output wire [`DW-1:0] a_out_S6_7 ,
output wire [`DW-1:0] a_out_S6_8 ,
output wire [`DW-1:0] a_out_S6_9 ,
output wire [`DW-1:0] a_out_S6_10,
output wire [`DW-1:0] a_out_S6_11,
output wire [`DW-1:0] a_out_S6_12,
output wire [`DW-1:0] a_out_S6_13,
output wire [`DW-1:0] a_out_S6_14,
output wire [`DW-1:0] a_out_S6_15,
output wire [`DW-1:0] a_out_S6_16,
output wire [`DW-1:0] a_out_S6_17,
output wire [`DW-1:0] a_out_S6_18,
output wire [`DW-1:0] a_out_S6_19,
output wire [`DW-1:0] a_out_S6_20,
output wire [`DW-1:0] a_out_S6_21,
output wire [`DW-1:0] a_out_S6_22,
output wire [`DW-1:0] a_out_S6_23,
output wire [`DW-1:0] a_out_S6_24,
output wire [`DW-1:0] a_out_S6_25,
output wire [`DW-1:0] a_out_S6_26,
output wire [`DW-1:0] a_out_S6_27,
output wire [`DW-1:0] a_out_S6_28,
output wire [`DW-1:0] a_out_S6_29,
output wire [`DW-1:0] a_out_S6_30,
output wire [`DW-1:0] a_out_S6_31,
output wire [`DW-1:0] a_out_S6_32,

output wire [`DW-1:0] b_out_S6_1 ,
output wire [`DW-1:0] b_out_S6_2 ,
output wire [`DW-1:0] b_out_S6_3 ,
output wire [`DW-1:0] b_out_S6_4 ,
output wire [`DW-1:0] b_out_S6_5 ,
output wire [`DW-1:0] b_out_S6_6 ,
output wire [`DW-1:0] b_out_S6_7 ,
output wire [`DW-1:0] b_out_S6_8 ,
output wire [`DW-1:0] b_out_S6_9 ,
output wire [`DW-1:0] b_out_S6_10,
output wire [`DW-1:0] b_out_S6_11,
output wire [`DW-1:0] b_out_S6_12,
output wire [`DW-1:0] b_out_S6_13,
output wire [`DW-1:0] b_out_S6_14,
output wire [`DW-1:0] b_out_S6_15,
output wire [`DW-1:0] b_out_S6_16,
output wire [`DW-1:0] b_out_S6_17,
output wire [`DW-1:0] b_out_S6_18,
output wire [`DW-1:0] b_out_S6_19,
output wire [`DW-1:0] b_out_S6_20,
output wire [`DW-1:0] b_out_S6_21,
output wire [`DW-1:0] b_out_S6_22,
output wire [`DW-1:0] b_out_S6_23,
output wire [`DW-1:0] b_out_S6_24,
output wire [`DW-1:0] b_out_S6_25,
output wire [`DW-1:0] b_out_S6_26,
output wire [`DW-1:0] b_out_S6_27,
output wire [`DW-1:0] b_out_S6_28,
output wire [`DW-1:0] b_out_S6_29,
output wire [`DW-1:0] b_out_S6_30,
output wire [`DW-1:0] b_out_S6_31,
output wire [`DW-1:0] b_out_S6_32,
output wire            step_done,
output wire            step_done_backup

);



//========================== 信号定义 ===========================


wire [`DW-1:0]  a_out_S1_1 , b_out_S1_1 ; 
wire [`DW-1:0]  a_out_S1_2 , b_out_S1_2 ; 
wire [`DW-1:0]  a_out_S1_3 , b_out_S1_3 ; 
wire [`DW-1:0]  a_out_S1_4 , b_out_S1_4 ; 
wire [`DW-1:0]  a_out_S1_5 , b_out_S1_5 ; 
wire [`DW-1:0]  a_out_S1_6 , b_out_S1_6 ; 
wire [`DW-1:0]  a_out_S1_7 , b_out_S1_7 ; 
wire [`DW-1:0]  a_out_S1_8 , b_out_S1_8 ; 
wire [`DW-1:0]  a_out_S1_9 , b_out_S1_9 ; 
wire [`DW-1:0]  a_out_S1_10, b_out_S1_10; 
wire [`DW-1:0]  a_out_S1_11, b_out_S1_11; 
wire [`DW-1:0]  a_out_S1_12, b_out_S1_12; 
wire [`DW-1:0]  a_out_S1_13, b_out_S1_13; 
wire [`DW-1:0]  a_out_S1_14, b_out_S1_14; 
wire [`DW-1:0]  a_out_S1_15, b_out_S1_15; 
wire [`DW-1:0]  a_out_S1_16, b_out_S1_16;
wire [`DW-1:0]  a_out_S1_17, b_out_S1_17; 
wire [`DW-1:0]  a_out_S1_18, b_out_S1_18; 
wire [`DW-1:0]  a_out_S1_19, b_out_S1_19; 
wire [`DW-1:0]  a_out_S1_20, b_out_S1_20; 
wire [`DW-1:0]  a_out_S1_21, b_out_S1_21; 
wire [`DW-1:0]  a_out_S1_22, b_out_S1_22; 
wire [`DW-1:0]  a_out_S1_23, b_out_S1_23; 
wire [`DW-1:0]  a_out_S1_24, b_out_S1_24; 
wire [`DW-1:0]  a_out_S1_25, b_out_S1_25; 
wire [`DW-1:0]  a_out_S1_26, b_out_S1_26; 
wire [`DW-1:0]  a_out_S1_27, b_out_S1_27; 
wire [`DW-1:0]  a_out_S1_28, b_out_S1_28; 
wire [`DW-1:0]  a_out_S1_29, b_out_S1_29; 
wire [`DW-1:0]  a_out_S1_30, b_out_S1_30; 
wire [`DW-1:0]  a_out_S1_31, b_out_S1_31; 
wire [`DW-1:0]  a_out_S1_32, b_out_S1_32;


wire [`DW-1:0]  a_in_S2_para01_1 ;
wire [`DW-1:0]  a_in_S2_para01_2 ;
wire [`DW-1:0]  a_in_S2_para01_3 ;
wire [`DW-1:0]  a_in_S2_para01_4 ;
wire [`DW-1:0]  a_in_S2_para01_5 ;
wire [`DW-1:0]  a_in_S2_para01_6 ;
wire [`DW-1:0]  a_in_S2_para01_7 ;
wire [`DW-1:0]  a_in_S2_para01_8 ;
wire [`DW-1:0]  a_in_S2_para01_9 ;
wire [`DW-1:0]  a_in_S2_para01_10;
wire [`DW-1:0]  a_in_S2_para01_11;
wire [`DW-1:0]  a_in_S2_para01_12;
wire [`DW-1:0]  a_in_S2_para01_13;
wire [`DW-1:0]  a_in_S2_para01_14;
wire [`DW-1:0]  a_in_S2_para01_15;
wire [`DW-1:0]  a_in_S2_para01_16;
wire [`DW-1:0]  b_in_S2_para01_1 ;
wire [`DW-1:0]  b_in_S2_para01_2 ;
wire [`DW-1:0]  b_in_S2_para01_3 ;
wire [`DW-1:0]  b_in_S2_para01_4 ;
wire [`DW-1:0]  b_in_S2_para01_5 ;
wire [`DW-1:0]  b_in_S2_para01_6 ;
wire [`DW-1:0]  b_in_S2_para01_7 ;
wire [`DW-1:0]  b_in_S2_para01_8 ;
wire [`DW-1:0]  b_in_S2_para01_9 ;
wire [`DW-1:0]  b_in_S2_para01_10;
wire [`DW-1:0]  b_in_S2_para01_11;
wire [`DW-1:0]  b_in_S2_para01_12;
wire [`DW-1:0]  b_in_S2_para01_13;
wire [`DW-1:0]  b_in_S2_para01_14;
wire [`DW-1:0]  b_in_S2_para01_15;
wire [`DW-1:0]  b_in_S2_para01_16;


wire [`DW-1:0]  a_in_S2_para02_1 ;
wire [`DW-1:0]  a_in_S2_para02_2 ;
wire [`DW-1:0]  a_in_S2_para02_3 ;
wire [`DW-1:0]  a_in_S2_para02_4 ;
wire [`DW-1:0]  a_in_S2_para02_5 ;
wire [`DW-1:0]  a_in_S2_para02_6 ;
wire [`DW-1:0]  a_in_S2_para02_7 ;
wire [`DW-1:0]  a_in_S2_para02_8 ;
wire [`DW-1:0]  a_in_S2_para02_9 ;
wire [`DW-1:0]  a_in_S2_para02_10;
wire [`DW-1:0]  a_in_S2_para02_11;
wire [`DW-1:0]  a_in_S2_para02_12;
wire [`DW-1:0]  a_in_S2_para02_13;
wire [`DW-1:0]  a_in_S2_para02_14;
wire [`DW-1:0]  a_in_S2_para02_15;
wire [`DW-1:0]  a_in_S2_para02_16;
wire [`DW-1:0]  b_in_S2_para02_1 ;
wire [`DW-1:0]  b_in_S2_para02_2 ;
wire [`DW-1:0]  b_in_S2_para02_3 ;
wire [`DW-1:0]  b_in_S2_para02_4 ;
wire [`DW-1:0]  b_in_S2_para02_5 ;
wire [`DW-1:0]  b_in_S2_para02_6 ;
wire [`DW-1:0]  b_in_S2_para02_7 ;
wire [`DW-1:0]  b_in_S2_para02_8 ;
wire [`DW-1:0]  b_in_S2_para02_9 ;
wire [`DW-1:0]  b_in_S2_para02_10;
wire [`DW-1:0]  b_in_S2_para02_11;
wire [`DW-1:0]  b_in_S2_para02_12;
wire [`DW-1:0]  b_in_S2_para02_13;
wire [`DW-1:0]  b_in_S2_para02_14;
wire [`DW-1:0]  b_in_S2_para02_15;
wire [`DW-1:0]  b_in_S2_para02_16;

wire [`DW-1:0] w_tw64_0  ;
wire [`DW-1:0] w_tw64_1  ;
wire [`DW-1:0] w_tw64_2  ;
wire [`DW-1:0] w_tw64_3  ;
wire [`DW-1:0] w_tw64_4  ;
wire [`DW-1:0] w_tw64_5  ;
wire [`DW-1:0] w_tw64_6  ;
wire [`DW-1:0] w_tw64_7  ;
wire [`DW-1:0] w_tw64_8  ;
wire [`DW-1:0] w_tw64_9  ;
wire [`DW-1:0] w_tw64_10 ;
wire [`DW-1:0] w_tw64_11 ;
wire [`DW-1:0] w_tw64_12 ;
wire [`DW-1:0] w_tw64_13 ;
wire [`DW-1:0] w_tw64_14 ;
wire [`DW-1:0] w_tw64_15 ;
wire [`DW-1:0] w_tw64_16 ;
wire [`DW-1:0] w_tw64_17 ;
wire [`DW-1:0] w_tw64_18 ;
wire [`DW-1:0] w_tw64_19 ;
wire [`DW-1:0] w_tw64_20 ;
wire [`DW-1:0] w_tw64_21 ;
wire [`DW-1:0] w_tw64_22 ;
wire [`DW-1:0] w_tw64_23 ;
wire [`DW-1:0] w_tw64_24 ;
wire [`DW-1:0] w_tw64_25 ;
wire [`DW-1:0] w_tw64_26 ;
wire [`DW-1:0] w_tw64_27 ;
wire [`DW-1:0] w_tw64_28 ;
wire [`DW-1:0] w_tw64_29 ;
wire [`DW-1:0] w_tw64_30 ;
wire [`DW-1:0] w_tw64_31 ;

reg step1_done_r01;
reg step1_done_r02;
reg step1_done_r03;
reg step1_done_r04;
reg step1_done_r05;
reg step1_done_r06;
reg step1_done_r07;
reg step1_done_r08;
reg step1_done_r09;
reg step1_done_r10;
reg step1_done_r11;
reg step1_done_r12;
reg step1_done_r13;
reg step1_done_r14;
reg step1_done_r15;
reg step1_done_r16;
reg step1_done_r17;
reg step1_done_r18;
reg step1_done_r19;
reg step1_done_r20;
reg step1_done_r21;
reg step1_done_r22;
reg step1_done_r23;
reg step1_done_r24;
reg step1_done_r25;
reg step1_done_r26;
reg step1_done_r27;
reg step1_done_r28;
reg step1_done_r29;
reg step1_done_r30;
reg step1_done_r31;
reg step1_done_r32;
reg step1_done_r33;
reg step1_done_r34;
reg step1_done_r35;
reg step1_done_r36;
reg step1_done_r37;
reg step1_done_r38;
reg step1_done_r39;
reg step1_done_r40;
reg step1_done_r41;
reg step1_done_r42;
reg step1_done_r43;
reg step1_done_r44;
reg step1_done_r45;
reg step1_done_r46;
reg step1_done_r47;
reg step1_done_r48;
reg step1_done_r49;
reg step1_done_r50;

reg step1_done_r51;
reg step1_done_r52;
reg step1_done_r53;
reg step1_done_r54;
reg step1_done_r55;
reg step1_done_r56;
reg step1_done_r57;
reg step1_done_r58;
reg step1_done_r59;
reg step1_done_r60;
reg step1_done_r61;
reg step1_done_r62;
reg step1_done_r63;
reg step1_done_r64;
reg step1_done_r65;
reg step1_done_r66;
reg step1_done_r67;
reg step1_done_r68;
reg step1_done_r69;
reg step1_done_r70;
reg step1_done_r71;
reg step1_done_r72;
reg step1_done_r73;
reg step1_done_r74;
reg step1_done_r75;
reg step1_done_r76;
reg step1_done_r77;
reg step1_done_r78;
reg step1_done_r79;


wire step_done1,step_done2;
wire step_done_backup1,step_done_backup2;

//DIT NTT
////delay 2 cloak cycle
//assign step_done = step1_done_r39;

//assign step_done = step1_done_r37;


//1st NTT advance  2 cloak cycle
//assign step_done = step1_done_r35;


////2st NTT advance  2 cloak cycle
////assign step_done_backup=step1_done_r34;




//DIF NTT
////delay 2 cloak cycle
//assign step_done = step1_done_r44;


//assign step_done = step1_done_r42;


//1st NTT advance  2 cloak cycle
//assign step_done = step1_done_r35;
//5 cyvcles
//assign step_done = step1_done_r36;
assign step_done = (sel) ? step1_done_r36:step1_done_r30;
//6 cyvcles
//assign step_done = step1_done_r40;

//2st NTT advance  2 cloak cycle
//assign step_done_backup=step1_done_r34;
//assign step_done_backup=step1_done_r39;

//assign step_done_backup=step1_done_r09;

//assign step_done_backup=step1_done_r13;
//assign step_done_backup=step1_done_r14;
//assign step_done_backup=step1_done_r10;
assign step_done_backup=step1_done_r11;



always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
    begin
      step1_done_r01 <= 0;
      step1_done_r02 <= 0;
      step1_done_r03 <= 0;
      step1_done_r04 <= 0;
      step1_done_r05 <= 0;
      step1_done_r06 <= 0;
      step1_done_r07 <= 0;
      step1_done_r08 <= 0;
      step1_done_r09 <= 0;
      step1_done_r10 <= 0;
      step1_done_r11 <= 0;
      step1_done_r12 <= 0;
      step1_done_r13 <= 0;
      step1_done_r14 <= 0;
      step1_done_r15 <= 0;
      step1_done_r16 <= 0;
      step1_done_r17 <= 0;
      step1_done_r18 <= 0;
      step1_done_r19 <= 0;
      step1_done_r20 <= 0;
      step1_done_r21 <= 0;
      step1_done_r22 <= 0;
      step1_done_r23 <= 0;
      step1_done_r24 <= 0;
      step1_done_r25 <= 0;
      step1_done_r26 <= 0;
      step1_done_r27 <= 0;
      step1_done_r28 <= 0;
      step1_done_r29 <= 0;
      step1_done_r30 <= 0;
      step1_done_r31 <= 0;
      step1_done_r32 <= 0;
      step1_done_r33 <= 0;
      step1_done_r34 <= 0;
      step1_done_r35 <= 0;
      step1_done_r36 <= 0;
      step1_done_r37 <= 0;
      step1_done_r38 <= 0;
      step1_done_r39 <= 0;
      step1_done_r40 <= 0;
      step1_done_r41 <= 0;
      step1_done_r42 <= 0;
      step1_done_r43 <= 0;
      step1_done_r44 <= 0;
      step1_done_r45 <= 0;
      step1_done_r46 <= 0;
      step1_done_r47 <= 0;
      step1_done_r48 <= 0;
      step1_done_r49 <= 0;
      step1_done_r50 <= 0;  
      step1_done_r51 <= 0;
      step1_done_r52 <= 0;
      step1_done_r53 <= 0;
      step1_done_r54 <= 0;
      step1_done_r55 <= 0;
      step1_done_r56 <= 0;
      step1_done_r57 <= 0;
      step1_done_r58 <= 0;
      step1_done_r59 <= 0;
      step1_done_r60 <= 0;
      step1_done_r61 <= 0;
      step1_done_r62 <= 0;
      step1_done_r63 <= 0;
      step1_done_r64 <= 0;
      step1_done_r65 <= 0;
      step1_done_r66 <= 0;
      step1_done_r67 <= 0;
      step1_done_r68 <= 0;
      step1_done_r69 <= 0;
      step1_done_r70 <= 0;
      step1_done_r71 <= 0;
      step1_done_r72 <= 0;
      step1_done_r73 <= 0;
      step1_done_r74 <= 0;
      step1_done_r75 <= 0;
      step1_done_r76 <= 0;
      step1_done_r77 <= 0;
      step1_done_r78 <= 0;
      step1_done_r79 <= 0;

	end
  else 
    begin
      step1_done_r01 <= enable;
      step1_done_r02 <= step1_done_r01;
      step1_done_r03 <= step1_done_r02;
      step1_done_r04 <= step1_done_r03;
      step1_done_r05 <= step1_done_r04;
      step1_done_r06 <= step1_done_r05;
      step1_done_r07 <= step1_done_r06;
      step1_done_r08 <= step1_done_r07;
      step1_done_r09 <= step1_done_r08;
      step1_done_r10 <= step1_done_r09;
      step1_done_r11 <= step1_done_r10;
      step1_done_r12 <= step1_done_r11;
      step1_done_r13 <= step1_done_r12;
      step1_done_r14 <= step1_done_r13;
      step1_done_r15 <= step1_done_r14;
      step1_done_r16 <= step1_done_r15;
      step1_done_r17 <= step1_done_r16;
      step1_done_r18 <= step1_done_r17;
      step1_done_r19 <= step1_done_r18;
      step1_done_r20 <= step1_done_r19;
      step1_done_r21 <= step1_done_r20;
      step1_done_r22 <= step1_done_r21;
      step1_done_r23 <= step1_done_r22;
      step1_done_r24 <= step1_done_r23;
      step1_done_r25 <= step1_done_r24;
      step1_done_r26 <= step1_done_r25;
      step1_done_r27 <= step1_done_r26;
      step1_done_r28 <= step1_done_r27;
      step1_done_r29 <= step1_done_r28;
      step1_done_r30 <= step1_done_r29;
      step1_done_r31 <= step1_done_r30;
      step1_done_r32 <= step1_done_r31;
      step1_done_r33 <= step1_done_r32;
      step1_done_r34 <= step1_done_r33;
      step1_done_r35 <= step1_done_r34;
      step1_done_r36 <= step1_done_r35;
      step1_done_r37 <= step1_done_r36;
      step1_done_r38 <= step1_done_r37;
      step1_done_r39 <= step1_done_r38;
      step1_done_r40 <= step1_done_r39;
      step1_done_r41 <= step1_done_r40;
      step1_done_r42 <= step1_done_r41;
      step1_done_r43 <= step1_done_r42;
      step1_done_r44 <= step1_done_r43;
      step1_done_r45 <= step1_done_r44;
      step1_done_r46 <= step1_done_r45;
      step1_done_r47 <= step1_done_r46;
      step1_done_r48 <= step1_done_r47;
      step1_done_r49 <= step1_done_r48;
      step1_done_r50 <= step1_done_r49; 
      step1_done_r51 <= step1_done_r50;
      step1_done_r52 <= step1_done_r51;
      step1_done_r53 <= step1_done_r52;
      step1_done_r54 <= step1_done_r53;
      step1_done_r55 <= step1_done_r54;
      step1_done_r56 <= step1_done_r55;
      step1_done_r57 <= step1_done_r56;
      step1_done_r58 <= step1_done_r57;
      step1_done_r59 <= step1_done_r58;
      step1_done_r60 <= step1_done_r59;
      step1_done_r61 <= step1_done_r60;
      step1_done_r62 <= step1_done_r61;
      step1_done_r63 <= step1_done_r62;
      step1_done_r64 <= step1_done_r63;
      step1_done_r65 <= step1_done_r64;
      step1_done_r66 <= step1_done_r65;
      step1_done_r67 <= step1_done_r66;
      step1_done_r68 <= step1_done_r67;
      step1_done_r69 <= step1_done_r68;
      step1_done_r70 <= step1_done_r69;
      step1_done_r71 <= step1_done_r70;
      step1_done_r72 <= step1_done_r71;
      step1_done_r73 <= step1_done_r72;
      step1_done_r74 <= step1_done_r73;
      step1_done_r75 <= step1_done_r74;
      step1_done_r76 <= step1_done_r75;
      step1_done_r77 <= step1_done_r76;
      step1_done_r78 <= step1_done_r77;
      step1_done_r79 <= step1_done_r78;

	end
end


assign w_tw64_0   = (NTT_mode_singal == 0 ) ? `tw64_0  : `tw64_f_0  ;
assign w_tw64_1   = (NTT_mode_singal == 0 ) ? `tw64_1  : `tw64_f_1  ;
assign w_tw64_2   = (NTT_mode_singal == 0 ) ? `tw64_2  : `tw64_f_2  ;
assign w_tw64_3   = (NTT_mode_singal == 0 ) ? `tw64_3  : `tw64_f_3  ;
assign w_tw64_4   = (NTT_mode_singal == 0 ) ? `tw64_4  : `tw64_f_4  ;
assign w_tw64_5   = (NTT_mode_singal == 0 ) ? `tw64_5  : `tw64_f_5  ;
assign w_tw64_6   = (NTT_mode_singal == 0 ) ? `tw64_6  : `tw64_f_6  ;
assign w_tw64_7   = (NTT_mode_singal == 0 ) ? `tw64_7  : `tw64_f_7  ;
assign w_tw64_8   = (NTT_mode_singal == 0 ) ? `tw64_8  : `tw64_f_8  ;
assign w_tw64_9   = (NTT_mode_singal == 0 ) ? `tw64_9  : `tw64_f_9  ;
assign w_tw64_10  = (NTT_mode_singal == 0 ) ? `tw64_10 : `tw64_f_10 ;
assign w_tw64_11  = (NTT_mode_singal == 0 ) ? `tw64_11 : `tw64_f_11 ;
assign w_tw64_12  = (NTT_mode_singal == 0 ) ? `tw64_12 : `tw64_f_12 ;
assign w_tw64_13  = (NTT_mode_singal == 0 ) ? `tw64_13 : `tw64_f_13 ;
assign w_tw64_14  = (NTT_mode_singal == 0 ) ? `tw64_14 : `tw64_f_14 ;
assign w_tw64_15  = (NTT_mode_singal == 0 ) ? `tw64_15 : `tw64_f_15 ;
assign w_tw64_16  = (NTT_mode_singal == 0 ) ? `tw64_16 : `tw64_f_16 ;
assign w_tw64_17  = (NTT_mode_singal == 0 ) ? `tw64_17 : `tw64_f_17 ;
assign w_tw64_18  = (NTT_mode_singal == 0 ) ? `tw64_18 : `tw64_f_18 ;
assign w_tw64_19  = (NTT_mode_singal == 0 ) ? `tw64_19 : `tw64_f_19 ;
assign w_tw64_20  = (NTT_mode_singal == 0 ) ? `tw64_20 : `tw64_f_20 ;
assign w_tw64_21  = (NTT_mode_singal == 0 ) ? `tw64_21 : `tw64_f_21 ;
assign w_tw64_22  = (NTT_mode_singal == 0 ) ? `tw64_22 : `tw64_f_22 ;
assign w_tw64_23  = (NTT_mode_singal == 0 ) ? `tw64_23 : `tw64_f_23 ;
assign w_tw64_24  = (NTT_mode_singal == 0 ) ? `tw64_24 : `tw64_f_24 ;
assign w_tw64_25  = (NTT_mode_singal == 0 ) ? `tw64_25 : `tw64_f_25 ;
assign w_tw64_26  = (NTT_mode_singal == 0 ) ? `tw64_26 : `tw64_f_26 ;
assign w_tw64_27  = (NTT_mode_singal == 0 ) ? `tw64_27 : `tw64_f_27 ;
assign w_tw64_28  = (NTT_mode_singal == 0 ) ? `tw64_28 : `tw64_f_28 ;
assign w_tw64_29  = (NTT_mode_singal == 0 ) ? `tw64_29 : `tw64_f_29 ;
assign w_tw64_30  = (NTT_mode_singal == 0 ) ? `tw64_30 : `tw64_f_30 ;
assign w_tw64_31  = (NTT_mode_singal == 0 ) ? `tw64_31 : `tw64_f_31 ;

// 蝶形单元的模块例�?
//==========================================
// �?1�?
DIF_BFU DIF_BFU_S1_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_1 ),.b_in(b_in_S1_1 ),.Tw_in(w_tw64_0 ),.a_out(a_out_S1_1 ),.b_out(b_out_S1_1 ));
DIF_BFU DIF_BFU_S1_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_2 ),.b_in(b_in_S1_2 ),.Tw_in(w_tw64_1 ),.a_out(a_out_S1_2 ),.b_out(b_out_S1_2 ));
DIF_BFU DIF_BFU_S1_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_3 ),.b_in(b_in_S1_3 ),.Tw_in(w_tw64_2 ),.a_out(a_out_S1_3 ),.b_out(b_out_S1_3 ));
DIF_BFU DIF_BFU_S1_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_4 ),.b_in(b_in_S1_4 ),.Tw_in(w_tw64_3 ),.a_out(a_out_S1_4 ),.b_out(b_out_S1_4 ));
DIF_BFU DIF_BFU_S1_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_5 ),.b_in(b_in_S1_5 ),.Tw_in(w_tw64_4 ),.a_out(a_out_S1_5 ),.b_out(b_out_S1_5 ));
DIF_BFU DIF_BFU_S1_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_6 ),.b_in(b_in_S1_6 ),.Tw_in(w_tw64_5 ),.a_out(a_out_S1_6 ),.b_out(b_out_S1_6 ));
DIF_BFU DIF_BFU_S1_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_7 ),.b_in(b_in_S1_7 ),.Tw_in(w_tw64_6 ),.a_out(a_out_S1_7 ),.b_out(b_out_S1_7 ));
DIF_BFU DIF_BFU_S1_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_8 ),.b_in(b_in_S1_8 ),.Tw_in(w_tw64_7 ),.a_out(a_out_S1_8 ),.b_out(b_out_S1_8 ));
DIF_BFU DIF_BFU_S1_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_9 ),.b_in(b_in_S1_9 ),.Tw_in(w_tw64_8 ),.a_out(a_out_S1_9 ),.b_out(b_out_S1_9 ));
DIF_BFU DIF_BFU_S1_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_10),.b_in(b_in_S1_10),.Tw_in(w_tw64_9 ),.a_out(a_out_S1_10),.b_out(b_out_S1_10));
DIF_BFU DIF_BFU_S1_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_11),.b_in(b_in_S1_11),.Tw_in(w_tw64_10),.a_out(a_out_S1_11),.b_out(b_out_S1_11));
DIF_BFU DIF_BFU_S1_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_12),.b_in(b_in_S1_12),.Tw_in(w_tw64_11),.a_out(a_out_S1_12),.b_out(b_out_S1_12));
DIF_BFU DIF_BFU_S1_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_13),.b_in(b_in_S1_13),.Tw_in(w_tw64_12),.a_out(a_out_S1_13),.b_out(b_out_S1_13));
DIF_BFU DIF_BFU_S1_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_14),.b_in(b_in_S1_14),.Tw_in(w_tw64_13),.a_out(a_out_S1_14),.b_out(b_out_S1_14));
DIF_BFU DIF_BFU_S1_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_15),.b_in(b_in_S1_15),.Tw_in(w_tw64_14),.a_out(a_out_S1_15),.b_out(b_out_S1_15));
DIF_BFU DIF_BFU_S1_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_16),.b_in(b_in_S1_16),.Tw_in(w_tw64_15),.a_out(a_out_S1_16),.b_out(b_out_S1_16));
DIF_BFU DIF_BFU_S1_17(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_17),.b_in(b_in_S1_17),.Tw_in(w_tw64_16),.a_out(a_out_S1_17),.b_out(b_out_S1_17));
DIF_BFU DIF_BFU_S1_18(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_18),.b_in(b_in_S1_18),.Tw_in(w_tw64_17),.a_out(a_out_S1_18),.b_out(b_out_S1_18));
DIF_BFU DIF_BFU_S1_19(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_19),.b_in(b_in_S1_19),.Tw_in(w_tw64_18),.a_out(a_out_S1_19),.b_out(b_out_S1_19));
DIF_BFU DIF_BFU_S1_20(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_20),.b_in(b_in_S1_20),.Tw_in(w_tw64_19),.a_out(a_out_S1_20),.b_out(b_out_S1_20));
DIF_BFU DIF_BFU_S1_21(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_21),.b_in(b_in_S1_21),.Tw_in(w_tw64_20),.a_out(a_out_S1_21),.b_out(b_out_S1_21));
DIF_BFU DIF_BFU_S1_22(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_22),.b_in(b_in_S1_22),.Tw_in(w_tw64_21),.a_out(a_out_S1_22),.b_out(b_out_S1_22));
DIF_BFU DIF_BFU_S1_23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_23),.b_in(b_in_S1_23),.Tw_in(w_tw64_22),.a_out(a_out_S1_23),.b_out(b_out_S1_23));
DIF_BFU DIF_BFU_S1_24(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_24),.b_in(b_in_S1_24),.Tw_in(w_tw64_23),.a_out(a_out_S1_24),.b_out(b_out_S1_24));
DIF_BFU DIF_BFU_S1_25(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_25),.b_in(b_in_S1_25),.Tw_in(w_tw64_24),.a_out(a_out_S1_25),.b_out(b_out_S1_25));
DIF_BFU DIF_BFU_S1_26(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_26),.b_in(b_in_S1_26),.Tw_in(w_tw64_25),.a_out(a_out_S1_26),.b_out(b_out_S1_26));
DIF_BFU DIF_BFU_S1_27(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_27),.b_in(b_in_S1_27),.Tw_in(w_tw64_26),.a_out(a_out_S1_27),.b_out(b_out_S1_27));
DIF_BFU DIF_BFU_S1_28(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_28),.b_in(b_in_S1_28),.Tw_in(w_tw64_27),.a_out(a_out_S1_28),.b_out(b_out_S1_28));
DIF_BFU DIF_BFU_S1_29(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_29),.b_in(b_in_S1_29),.Tw_in(w_tw64_28),.a_out(a_out_S1_29),.b_out(b_out_S1_29));
DIF_BFU DIF_BFU_S1_30(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_30),.b_in(b_in_S1_30),.Tw_in(w_tw64_29),.a_out(a_out_S1_30),.b_out(b_out_S1_30));
DIF_BFU DIF_BFU_S1_31(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_31),.b_in(b_in_S1_31),.Tw_in(w_tw64_30),.a_out(a_out_S1_31),.b_out(b_out_S1_31));
DIF_BFU DIF_BFU_S1_32(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_32),.b_in(b_in_S1_32),.Tw_in(w_tw64_31),.a_out(a_out_S1_32),.b_out(b_out_S1_32));




assign a_in_S2_para01_1   = (sel)? a_out_S1_1:a_in_S1_1;
assign a_in_S2_para01_2   = (sel)? a_out_S1_2:a_in_S1_2;   
assign a_in_S2_para01_3   = (sel)? a_out_S1_3:a_in_S1_3;   
assign a_in_S2_para01_4   = (sel)? a_out_S1_4:a_in_S1_4;   
assign a_in_S2_para01_5   = (sel)? a_out_S1_5:a_in_S1_5;  
assign a_in_S2_para01_6   = (sel)? a_out_S1_6:a_in_S1_6;  
assign a_in_S2_para01_7   = (sel)? a_out_S1_7:a_in_S1_7;  
assign a_in_S2_para01_8   = (sel)? a_out_S1_8:a_in_S1_8;   
assign a_in_S2_para01_9   = (sel)? a_out_S1_9:a_in_S1_9;  
assign a_in_S2_para01_10 = (sel)? a_out_S1_10:a_in_S1_10; 
assign a_in_S2_para01_11 = (sel)? a_out_S1_11:a_in_S1_11;  
assign a_in_S2_para01_12 = (sel)? a_out_S1_12:a_in_S1_12; 
assign a_in_S2_para01_13 = (sel)? a_out_S1_13:a_in_S1_13; 
assign a_in_S2_para01_14 = (sel)? a_out_S1_14:a_in_S1_14; 
assign a_in_S2_para01_15 = (sel)? a_out_S1_15:a_in_S1_15; 
assign a_in_S2_para01_16 = (sel)? a_out_S1_16:a_in_S1_16;
assign b_in_S2_para01_1   = (sel)? a_out_S1_17:a_in_S1_17;  
assign b_in_S2_para01_2   = (sel)? a_out_S1_18:a_in_S1_18;  
assign b_in_S2_para01_3   = (sel)? a_out_S1_19:a_in_S1_19;  
assign b_in_S2_para01_4   = (sel)? a_out_S1_20:a_in_S1_20;  
assign b_in_S2_para01_5   = (sel)? a_out_S1_21:a_in_S1_21;  
assign b_in_S2_para01_6   = (sel)? a_out_S1_22:a_in_S1_22;  
assign b_in_S2_para01_7   = (sel)? a_out_S1_23:a_in_S1_23;  
assign b_in_S2_para01_8   = (sel)? a_out_S1_24:a_in_S1_24; 
assign b_in_S2_para01_9   = (sel)? a_out_S1_25:a_in_S1_25; 
assign b_in_S2_para01_10  = (sel)? a_out_S1_26:a_in_S1_26; 
assign b_in_S2_para01_11  = (sel)? a_out_S1_27:a_in_S1_27; 
assign b_in_S2_para01_12  = (sel)? a_out_S1_28:a_in_S1_28; 
assign b_in_S2_para01_13  = (sel)? a_out_S1_29:a_in_S1_29; 
assign b_in_S2_para01_14  = (sel)? a_out_S1_30:a_in_S1_30; 
assign b_in_S2_para01_15  = (sel)? a_out_S1_31:a_in_S1_31; 
assign b_in_S2_para01_16  = (sel)? a_out_S1_32:a_in_S1_32;                        



assign a_in_S2_para02_1   = (sel)? b_out_S1_1  : b_in_S1_1;
assign a_in_S2_para02_2   = (sel)? b_out_S1_2  : b_in_S1_2;
assign a_in_S2_para02_3   = (sel)? b_out_S1_3  : b_in_S1_3;
assign a_in_S2_para02_4   = (sel)? b_out_S1_4  : b_in_S1_4;
assign a_in_S2_para02_5   = (sel)? b_out_S1_5  : b_in_S1_5;
assign a_in_S2_para02_6   = (sel)? b_out_S1_6  : b_in_S1_6;
assign a_in_S2_para02_7   = (sel)? b_out_S1_7  : b_in_S1_7;
assign a_in_S2_para02_8   = (sel)? b_out_S1_8  : b_in_S1_8;
assign a_in_S2_para02_9   = (sel)? b_out_S1_9  : b_in_S1_9;
assign a_in_S2_para02_10  = (sel)? b_out_S1_10 : b_in_S1_10;
assign a_in_S2_para02_11  = (sel)? b_out_S1_11 : b_in_S1_11;
assign a_in_S2_para02_12  = (sel)? b_out_S1_12 : b_in_S1_12;
assign a_in_S2_para02_13  = (sel)? b_out_S1_13 : b_in_S1_13;
assign a_in_S2_para02_14  = (sel)? b_out_S1_14 : b_in_S1_14;
assign a_in_S2_para02_15  = (sel)? b_out_S1_15 : b_in_S1_15;
assign a_in_S2_para02_16  = (sel)? b_out_S1_16 : b_in_S1_16;
assign b_in_S2_para02_1   = (sel)? b_out_S1_17 : b_in_S1_17;
assign b_in_S2_para02_2   = (sel)? b_out_S1_18 : b_in_S1_18;
assign b_in_S2_para02_3   = (sel)? b_out_S1_19 : b_in_S1_19;
assign b_in_S2_para02_4   = (sel)? b_out_S1_20 : b_in_S1_20;
assign b_in_S2_para02_5   = (sel)? b_out_S1_21 : b_in_S1_21;
assign b_in_S2_para02_6   = (sel)? b_out_S1_22 : b_in_S1_22;
assign b_in_S2_para02_7   = (sel)? b_out_S1_23 : b_in_S1_23;
assign b_in_S2_para02_8   = (sel)? b_out_S1_24 : b_in_S1_24;
assign b_in_S2_para02_9   = (sel)? b_out_S1_25 : b_in_S1_25;
assign b_in_S2_para02_10  = (sel)? b_out_S1_26 : b_in_S1_26;
assign b_in_S2_para02_11  = (sel)? b_out_S1_27 : b_in_S1_27;
assign b_in_S2_para02_12  = (sel)? b_out_S1_28 : b_in_S1_28;
assign b_in_S2_para02_13  = (sel)? b_out_S1_29 : b_in_S1_29;
assign b_in_S2_para02_14  = (sel)? b_out_S1_30 : b_in_S1_30;
assign b_in_S2_para02_15  = (sel)? b_out_S1_31 : b_in_S1_31;
assign b_in_S2_para02_16  = (sel)? b_out_S1_32 : b_in_S1_32;



P32_DIF_NTT P32_DIF_NTT_para01(
  .clk        (clk              ),
  .rstn       (rstn             ),
  .NTT_mode_singal(NTT_mode_singal ),
  .enable     (1'b1       ),
  .SC_singal (SC_singal ),
  .a_in_S1_1   (a_in_S2_para01_1 ),
  .a_in_S1_2   (a_in_S2_para01_2 ),
  .a_in_S1_3   (a_in_S2_para01_3 ),
  .a_in_S1_4   (a_in_S2_para01_4 ),
  .a_in_S1_5   (a_in_S2_para01_5 ),
  .a_in_S1_6   (a_in_S2_para01_6 ),
  .a_in_S1_7   (a_in_S2_para01_7 ),
  .a_in_S1_8   (a_in_S2_para01_8 ),
  .a_in_S1_9   (a_in_S2_para01_9 ),
  .a_in_S1_10  (a_in_S2_para01_10),
  .a_in_S1_11  (a_in_S2_para01_11),
  .a_in_S1_12  (a_in_S2_para01_12),
  .a_in_S1_13  (a_in_S2_para01_13),
  .a_in_S1_14  (a_in_S2_para01_14),
  .a_in_S1_15  (a_in_S2_para01_15),
  .a_in_S1_16  (a_in_S2_para01_16),
  .b_in_S1_1   (b_in_S2_para01_1 ),
  .b_in_S1_2   (b_in_S2_para01_2 ),
  .b_in_S1_3   (b_in_S2_para01_3 ),
  .b_in_S1_4   (b_in_S2_para01_4 ),
  .b_in_S1_5   (b_in_S2_para01_5 ),
  .b_in_S1_6   (b_in_S2_para01_6 ),
  .b_in_S1_7   (b_in_S2_para01_7 ),
  .b_in_S1_8   (b_in_S2_para01_8 ),
  .b_in_S1_9   (b_in_S2_para01_9 ),
  .b_in_S1_10  (b_in_S2_para01_10),
  .b_in_S1_11  (b_in_S2_para01_11),
  .b_in_S1_12  (b_in_S2_para01_12),
  .b_in_S1_13  (b_in_S2_para01_13),
  .b_in_S1_14  (b_in_S2_para01_14),
  .b_in_S1_15  (b_in_S2_para01_15),
  .b_in_S1_16  (b_in_S2_para01_16),
  
  .a_out_S5_1  (a_out_S6_1),
  .a_out_S5_2  (a_out_S6_2),
  .a_out_S5_3  (a_out_S6_3),
  .a_out_S5_4  (a_out_S6_4),
  .a_out_S5_5  (a_out_S6_5),
  .a_out_S5_6  (a_out_S6_6),
  .a_out_S5_7  (a_out_S6_7),
  .a_out_S5_8  (a_out_S6_8),
  .a_out_S5_9  (a_out_S6_9),
  .a_out_S5_10 (a_out_S6_10),
  .a_out_S5_11 (a_out_S6_11),
  .a_out_S5_12 (a_out_S6_12),
  .a_out_S5_13 (a_out_S6_13),
  .a_out_S5_14 (a_out_S6_14),
  .a_out_S5_15 (a_out_S6_15),
  .a_out_S5_16 (a_out_S6_16),
  .b_out_S5_1  (b_out_S6_1),
  .b_out_S5_2  (b_out_S6_2),
  .b_out_S5_3  (b_out_S6_3),
  .b_out_S5_4  (b_out_S6_4),
  .b_out_S5_5  (b_out_S6_5),
  .b_out_S5_6  (b_out_S6_6),
  .b_out_S5_7  (b_out_S6_7),
  .b_out_S5_8  (b_out_S6_8),
  .b_out_S5_9  (b_out_S6_9),
  .b_out_S5_10 (b_out_S6_10),
  .b_out_S5_11 (b_out_S6_11),
  .b_out_S5_12 (b_out_S6_12),
  .b_out_S5_13 (b_out_S6_13),
  .b_out_S5_14 (b_out_S6_14),
  .b_out_S5_15 (b_out_S6_15),
  .b_out_S5_16 (b_out_S6_16),
  .step_done (step_done1),
  .step_done_backup (step_done_backup1)
);








P32_DIF_NTT P32_DIF_NTT_para02(
  .clk        (clk              ),
  .rstn       (rstn             ),
  .NTT_mode_singal(NTT_mode_singal ),
  .enable     (1'b1       ),
  .SC_singal (SC_singal ),
  .a_in_S1_1   (a_in_S2_para02_1 ),
  .a_in_S1_2   (a_in_S2_para02_2 ),
  .a_in_S1_3   (a_in_S2_para02_3) ,
  .a_in_S1_4   (a_in_S2_para02_4 ),
  .a_in_S1_5   (a_in_S2_para02_5 ),
  .a_in_S1_6   (a_in_S2_para02_6 ),
  .a_in_S1_7   (a_in_S2_para02_7 ),
  .a_in_S1_8   (a_in_S2_para02_8 ),
  .a_in_S1_9   (a_in_S2_para02_9 ),
  .a_in_S1_10  (a_in_S2_para02_10),
  .a_in_S1_11  (a_in_S2_para02_11),
  .a_in_S1_12  (a_in_S2_para02_12),
  .a_in_S1_13  (a_in_S2_para02_13),
  .a_in_S1_14  (a_in_S2_para02_14),
  .a_in_S1_15  (a_in_S2_para02_15),
  .a_in_S1_16  (a_in_S2_para02_16),
  .b_in_S1_1   (b_in_S2_para02_1 ),
  .b_in_S1_2   (b_in_S2_para02_2 ),
  .b_in_S1_3   (b_in_S2_para02_3 ),
  .b_in_S1_4   (b_in_S2_para02_4 ),
  .b_in_S1_5   (b_in_S2_para02_5 ),
  .b_in_S1_6   (b_in_S2_para02_6 ),
  .b_in_S1_7   (b_in_S2_para02_7 ),
  .b_in_S1_8   (b_in_S2_para02_8 ),
  .b_in_S1_9   (b_in_S2_para02_9 ),
  .b_in_S1_10  (b_in_S2_para02_10),
  .b_in_S1_11  (b_in_S2_para02_11),
  .b_in_S1_12  (b_in_S2_para02_12),
  .b_in_S1_13  (b_in_S2_para02_13),
  .b_in_S1_14  (b_in_S2_para02_14),
  .b_in_S1_15  (b_in_S2_para02_15),
  .b_in_S1_16  (b_in_S2_para02_16),
  
  .a_out_S5_1  (a_out_S6_17),
  .a_out_S5_2  (a_out_S6_18),
  .a_out_S5_3  (a_out_S6_19),
  .a_out_S5_4  (a_out_S6_20),
  .a_out_S5_5  (a_out_S6_21),
  .a_out_S5_6  (a_out_S6_22),
  .a_out_S5_7  (a_out_S6_23),
  .a_out_S5_8  (a_out_S6_24),
  .a_out_S5_9  (a_out_S6_25),
  .a_out_S5_10 (a_out_S6_26),
  .a_out_S5_11 (a_out_S6_27),
  .a_out_S5_12 (a_out_S6_28),
  .a_out_S5_13 (a_out_S6_29),
  .a_out_S5_14 (a_out_S6_30),
  .a_out_S5_15 (a_out_S6_31),
  .a_out_S5_16 (a_out_S6_32),
  .b_out_S5_1  (b_out_S6_17),
  .b_out_S5_2  (b_out_S6_18),
  .b_out_S5_3  (b_out_S6_19),
  .b_out_S5_4  (b_out_S6_20),
  .b_out_S5_5  (b_out_S6_21),
  .b_out_S5_6  (b_out_S6_22),
  .b_out_S5_7  (b_out_S6_23),
  .b_out_S5_8  (b_out_S6_24),
  .b_out_S5_9  (b_out_S6_25),
  .b_out_S5_10 (b_out_S6_26),
  .b_out_S5_11 (b_out_S6_27),
  .b_out_S5_12 (b_out_S6_28),
  .b_out_S5_13 (b_out_S6_29),
  .b_out_S5_14 (b_out_S6_30),
  .b_out_S5_15 (b_out_S6_31),
  .b_out_S5_16 (b_out_S6_32),
  .step_done (step_done2),
  .step_done_backup (step_done_backup2)
);





endmodule







