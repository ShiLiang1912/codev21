`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"



module P32_DIF_NTT(
input  wire clk,
input  wire rstn,
input  wire NTT_mode_singal,
input  wire enable,
input  wire SC_singal        ,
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


output wire [`DW-1:0] a_out_S5_1 , // 上支输出
output wire [`DW-1:0] a_out_S5_2 ,
output wire [`DW-1:0] a_out_S5_3 ,
output wire [`DW-1:0] a_out_S5_4 ,
output wire [`DW-1:0] a_out_S5_5 ,
output wire [`DW-1:0] a_out_S5_6 ,
output wire [`DW-1:0] a_out_S5_7 ,
output wire [`DW-1:0] a_out_S5_8 ,
output wire [`DW-1:0] a_out_S5_9 ,
output wire [`DW-1:0] a_out_S5_10,
output wire [`DW-1:0] a_out_S5_11,
output wire [`DW-1:0] a_out_S5_12,
output wire [`DW-1:0] a_out_S5_13,
output wire [`DW-1:0] a_out_S5_14,
output wire [`DW-1:0] a_out_S5_15,
output wire [`DW-1:0] a_out_S5_16,


output wire [`DW-1:0] b_out_S5_1 ,
output wire [`DW-1:0] b_out_S5_2 ,
output wire [`DW-1:0] b_out_S5_3 ,
output wire [`DW-1:0] b_out_S5_4 ,
output wire [`DW-1:0] b_out_S5_5 ,
output wire [`DW-1:0] b_out_S5_6 ,
output wire [`DW-1:0] b_out_S5_7 ,
output wire [`DW-1:0] b_out_S5_8 ,
output wire [`DW-1:0] b_out_S5_9 ,
output wire [`DW-1:0] b_out_S5_10,
output wire [`DW-1:0] b_out_S5_11,
output wire [`DW-1:0] b_out_S5_12,
output wire [`DW-1:0] b_out_S5_13,
output wire [`DW-1:0] b_out_S5_14,
output wire [`DW-1:0] b_out_S5_15,
output wire [`DW-1:0] b_out_S5_16,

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






wire [`DW-1:0] a_in_S2_1 , b_in_S2_1 ; 
wire [`DW-1:0] a_in_S2_2 , b_in_S2_2 ; 
wire [`DW-1:0] a_in_S2_3 , b_in_S2_3 ; 
wire [`DW-1:0] a_in_S2_4 , b_in_S2_4 ; 
wire [`DW-1:0] a_in_S2_5 , b_in_S2_5 ; 
wire [`DW-1:0] a_in_S2_6 , b_in_S2_6 ; 
wire [`DW-1:0] a_in_S2_7 , b_in_S2_7 ; 
wire [`DW-1:0] a_in_S2_8 , b_in_S2_8 ; 
wire [`DW-1:0] a_in_S2_9 , b_in_S2_9 ; 
wire [`DW-1:0] a_in_S2_10, b_in_S2_10; 
wire [`DW-1:0] a_in_S2_11, b_in_S2_11; 
wire [`DW-1:0] a_in_S2_12, b_in_S2_12; 
wire [`DW-1:0] a_in_S2_13, b_in_S2_13; 
wire [`DW-1:0] a_in_S2_14, b_in_S2_14; 
wire [`DW-1:0] a_in_S2_15, b_in_S2_15; 
wire [`DW-1:0] a_in_S2_16, b_in_S2_16;


wire [`DW-1:0] a_out_S2_1 , b_out_S2_1 ; 
wire [`DW-1:0] a_out_S2_2 , b_out_S2_2 ; 
wire [`DW-1:0] a_out_S2_3 , b_out_S2_3 ; 
wire [`DW-1:0] a_out_S2_4 , b_out_S2_4 ; 
wire [`DW-1:0] a_out_S2_5 , b_out_S2_5 ; 
wire [`DW-1:0] a_out_S2_6 , b_out_S2_6 ; 
wire [`DW-1:0] a_out_S2_7 , b_out_S2_7 ; 
wire [`DW-1:0] a_out_S2_8 , b_out_S2_8 ; 
wire [`DW-1:0] a_out_S2_9 , b_out_S2_9 ; 
wire [`DW-1:0] a_out_S2_10, b_out_S2_10; 
wire [`DW-1:0] a_out_S2_11, b_out_S2_11; 
wire [`DW-1:0] a_out_S2_12, b_out_S2_12; 
wire [`DW-1:0] a_out_S2_13, b_out_S2_13; 
wire [`DW-1:0] a_out_S2_14, b_out_S2_14; 
wire [`DW-1:0] a_out_S2_15, b_out_S2_15; 
wire [`DW-1:0] a_out_S2_16, b_out_S2_16;



wire [`DW-1:0] a_in_S3_1 , b_in_S3_1 ; 
wire [`DW-1:0] a_in_S3_2 , b_in_S3_2 ; 
wire [`DW-1:0] a_in_S3_3 , b_in_S3_3 ; 
wire [`DW-1:0] a_in_S3_4 , b_in_S3_4 ; 
wire [`DW-1:0] a_in_S3_5 , b_in_S3_5 ; 
wire [`DW-1:0] a_in_S3_6 , b_in_S3_6 ; 
wire [`DW-1:0] a_in_S3_7 , b_in_S3_7 ; 
wire [`DW-1:0] a_in_S3_8 , b_in_S3_8 ; 
wire [`DW-1:0] a_in_S3_9 , b_in_S3_9 ; 
wire [`DW-1:0] a_in_S3_10, b_in_S3_10; 
wire [`DW-1:0] a_in_S3_11, b_in_S3_11; 
wire [`DW-1:0] a_in_S3_12, b_in_S3_12; 
wire [`DW-1:0] a_in_S3_13, b_in_S3_13; 
wire [`DW-1:0] a_in_S3_14, b_in_S3_14; 
wire [`DW-1:0] a_in_S3_15, b_in_S3_15; 
wire [`DW-1:0] a_in_S3_16, b_in_S3_16;



wire [`DW-1:0] a_out_S3_1 , b_out_S3_1 ; 
wire [`DW-1:0] a_out_S3_2 , b_out_S3_2 ; 
wire [`DW-1:0] a_out_S3_3 , b_out_S3_3 ; 
wire [`DW-1:0] a_out_S3_4 , b_out_S3_4 ; 
wire [`DW-1:0] a_out_S3_5 , b_out_S3_5 ; 
wire [`DW-1:0] a_out_S3_6 , b_out_S3_6 ; 
wire [`DW-1:0] a_out_S3_7 , b_out_S3_7 ; 
wire [`DW-1:0] a_out_S3_8 , b_out_S3_8 ; 
wire [`DW-1:0] a_out_S3_9 , b_out_S3_9 ; 
wire [`DW-1:0] a_out_S3_10, b_out_S3_10; 
wire [`DW-1:0] a_out_S3_11, b_out_S3_11; 
wire [`DW-1:0] a_out_S3_12, b_out_S3_12; 
wire [`DW-1:0] a_out_S3_13, b_out_S3_13; 
wire [`DW-1:0] a_out_S3_14, b_out_S3_14; 
wire [`DW-1:0] a_out_S3_15, b_out_S3_15; 
wire [`DW-1:0] a_out_S3_16, b_out_S3_16;


wire [`DW-1:0] a_in_S4_1 , b_in_S4_1 ; 
wire [`DW-1:0] a_in_S4_2 , b_in_S4_2 ; 
wire [`DW-1:0] a_in_S4_3 , b_in_S4_3 ; 
wire [`DW-1:0] a_in_S4_4 , b_in_S4_4 ; 
wire [`DW-1:0] a_in_S4_5 , b_in_S4_5 ; 
wire [`DW-1:0] a_in_S4_6 , b_in_S4_6 ; 
wire [`DW-1:0] a_in_S4_7 , b_in_S4_7 ; 
wire [`DW-1:0] a_in_S4_8 , b_in_S4_8 ; 
wire [`DW-1:0] a_in_S4_9 , b_in_S4_9 ; 
wire [`DW-1:0] a_in_S4_10, b_in_S4_10; 
wire [`DW-1:0] a_in_S4_11, b_in_S4_11; 
wire [`DW-1:0] a_in_S4_12, b_in_S4_12; 
wire [`DW-1:0] a_in_S4_13, b_in_S4_13; 
wire [`DW-1:0] a_in_S4_14, b_in_S4_14; 
wire [`DW-1:0] a_in_S4_15, b_in_S4_15; 
wire [`DW-1:0] a_in_S4_16, b_in_S4_16;



wire [`DW-1:0] a_out_S4_1 , b_out_S4_1 ; 
wire [`DW-1:0] a_out_S4_2 , b_out_S4_2 ; 
wire [`DW-1:0] a_out_S4_3 , b_out_S4_3 ; 
wire [`DW-1:0] a_out_S4_4 , b_out_S4_4 ; 
wire [`DW-1:0] a_out_S4_5 , b_out_S4_5 ; 
wire [`DW-1:0] a_out_S4_6 , b_out_S4_6 ; 
wire [`DW-1:0] a_out_S4_7 , b_out_S4_7 ; 
wire [`DW-1:0] a_out_S4_8 , b_out_S4_8 ; 
wire [`DW-1:0] a_out_S4_9 , b_out_S4_9 ; 
wire [`DW-1:0] a_out_S4_10, b_out_S4_10; 
wire [`DW-1:0] a_out_S4_11, b_out_S4_11; 
wire [`DW-1:0] a_out_S4_12, b_out_S4_12; 
wire [`DW-1:0] a_out_S4_13, b_out_S4_13; 
wire [`DW-1:0] a_out_S4_14, b_out_S4_14; 
wire [`DW-1:0] a_out_S4_15, b_out_S4_15; 
wire [`DW-1:0] a_out_S4_16, b_out_S4_16;




wire [`DW-1:0] a_in_S5_1 , b_in_S5_1 ; 
wire [`DW-1:0] a_in_S5_2 , b_in_S5_2 ; 
wire [`DW-1:0] a_in_S5_3 , b_in_S5_3 ; 
wire [`DW-1:0] a_in_S5_4 , b_in_S5_4 ; 
wire [`DW-1:0] a_in_S5_5 , b_in_S5_5 ; 
wire [`DW-1:0] a_in_S5_6 , b_in_S5_6 ; 
wire [`DW-1:0] a_in_S5_7 , b_in_S5_7 ; 
wire [`DW-1:0] a_in_S5_8 , b_in_S5_8 ; 
wire [`DW-1:0] a_in_S5_9 , b_in_S5_9 ; 
wire [`DW-1:0] a_in_S5_10, b_in_S5_10; 
wire [`DW-1:0] a_in_S5_11, b_in_S5_11; 
wire [`DW-1:0] a_in_S5_12, b_in_S5_12; 
wire [`DW-1:0] a_in_S5_13, b_in_S5_13; 
wire [`DW-1:0] a_in_S5_14, b_in_S5_14; 
wire [`DW-1:0] a_in_S5_15, b_in_S5_15; 
wire [`DW-1:0] a_in_S5_16, b_in_S5_16;


wire [`DW-1:0] w_tw32_0 ;
wire [`DW-1:0] w_tw32_1 ;
wire [`DW-1:0] w_tw32_2 ;
wire [`DW-1:0] w_tw32_3 ;
wire [`DW-1:0] w_tw32_4 ;
wire [`DW-1:0] w_tw32_5 ;
wire [`DW-1:0] w_tw32_6 ;
wire [`DW-1:0] w_tw32_7 ;
wire [`DW-1:0] w_tw32_8 ;
wire [`DW-1:0] w_tw32_9 ;
wire [`DW-1:0] w_tw32_10;
wire [`DW-1:0] w_tw32_11;
wire [`DW-1:0] w_tw32_12;
wire [`DW-1:0] w_tw32_13;
wire [`DW-1:0] w_tw32_14;
wire [`DW-1:0] w_tw32_15;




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
//assign step_done = step1_done_r29;
assign step_done = step1_done_r30;
//6 cyvcles
//assign step_done = step1_done_r40;

//2st NTT advance  2 cloak cycle
//assign step_done_backup=step1_done_r34;
//assign step_done_backup=step1_done_r39;

//assign step_done_backup=step1_done_r09;

//assign step_done_backup=step1_done_r13;
//assign step_done_backup=step1_done_r14;
//assign step_done_backup=step1_done_r03;
//assign step_done_backup=step1_done_r21;
assign step_done_backup=step1_done_r20;
//assign step_done_backup=step1_done_r13;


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
	end
end










//===============================================
// S4阶段  -->  S5阶段
assign a_in_S5_1  = a_out_S4_1;
assign a_in_S5_2  = b_out_S4_1;
assign a_in_S5_3  = a_out_S4_3;
assign a_in_S5_4  = b_out_S4_3;
assign a_in_S5_5  = a_out_S4_5;
assign a_in_S5_6  = b_out_S4_5;
assign a_in_S5_7  = a_out_S4_7;
assign a_in_S5_8  = b_out_S4_7;
assign a_in_S5_9  = a_out_S4_9;
assign a_in_S5_10 = b_out_S4_9;
assign a_in_S5_11 = a_out_S4_11;
assign a_in_S5_12 = b_out_S4_11;
assign a_in_S5_13 = a_out_S4_13;
assign a_in_S5_14 = b_out_S4_13;
assign a_in_S5_15 = a_out_S4_15;
assign a_in_S5_16 = b_out_S4_15;

assign b_in_S5_1  = a_out_S4_2;
assign b_in_S5_2  = b_out_S4_2;
assign b_in_S5_3  = a_out_S4_4;
assign b_in_S5_4  = b_out_S4_4;
assign b_in_S5_5  = a_out_S4_6;
assign b_in_S5_6  = b_out_S4_6;
assign b_in_S5_7  = a_out_S4_8;
assign b_in_S5_8  = b_out_S4_8;
assign b_in_S5_9  = a_out_S4_10;
assign b_in_S5_10 = b_out_S4_10;
assign b_in_S5_11 = a_out_S4_12;
assign b_in_S5_12 = b_out_S4_12;
assign b_in_S5_13 = a_out_S4_14;
assign b_in_S5_14 = b_out_S4_14;
assign b_in_S5_15 = a_out_S4_16;
assign b_in_S5_16 = b_out_S4_16;



//===============================================
// S3阶段  -->  S4阶段
assign a_in_S4_1  = a_out_S3_1;
assign a_in_S4_2  = a_out_S3_2;
assign a_in_S4_3  = b_out_S3_1;
assign a_in_S4_4  = b_out_S3_2;
assign a_in_S4_5  = a_out_S3_5;
assign a_in_S4_6  = a_out_S3_6;
assign a_in_S4_7  = b_out_S3_5;
assign a_in_S4_8  = b_out_S3_6;
assign a_in_S4_9  = a_out_S3_9;
assign a_in_S4_10 = a_out_S3_10;
assign a_in_S4_11 = b_out_S3_9;
assign a_in_S4_12 = b_out_S3_10;
assign a_in_S4_13 = a_out_S3_13;
assign a_in_S4_14 = a_out_S3_14;
assign a_in_S4_15 = b_out_S3_13;
assign a_in_S4_16 = b_out_S3_14;

assign b_in_S4_1  = a_out_S3_3;
assign b_in_S4_2  = a_out_S3_4;
assign b_in_S4_3  = b_out_S3_3;
assign b_in_S4_4  = b_out_S3_4;
assign b_in_S4_5  = a_out_S3_7;
assign b_in_S4_6  = a_out_S3_8;
assign b_in_S4_7  = b_out_S3_7;
assign b_in_S4_8  = b_out_S3_8;
assign b_in_S4_9  = a_out_S3_11;
assign b_in_S4_10 = a_out_S3_12;
assign b_in_S4_11 = b_out_S3_11;
assign b_in_S4_12 = b_out_S3_12;
assign b_in_S4_13 = a_out_S3_15;
assign b_in_S4_14 = a_out_S3_16;
assign b_in_S4_15 = b_out_S3_15;
assign b_in_S4_16 = b_out_S3_16;



//===============================================
// S2阶段  -->  S3阶段
assign a_in_S3_1  = a_out_S2_1;   
assign a_in_S3_2  = a_out_S2_2;   
assign a_in_S3_3  = a_out_S2_3;   
assign a_in_S3_4  = a_out_S2_4;   
assign a_in_S3_5  = b_out_S2_1;   
assign a_in_S3_6  = b_out_S2_2;   
assign a_in_S3_7  = b_out_S2_3;   
assign a_in_S3_8  = b_out_S2_4;   
assign a_in_S3_9  = a_out_S2_9;   
assign a_in_S3_10 = a_out_S2_10;  
assign a_in_S3_11 = a_out_S2_11;  
assign a_in_S3_12 = a_out_S2_12;  
assign a_in_S3_13 = b_out_S2_9;   
assign a_in_S3_14 = b_out_S2_10;  
assign a_in_S3_15 = b_out_S2_11;  
assign a_in_S3_16 = b_out_S2_12;  

assign b_in_S3_1  = a_out_S2_5;   
assign b_in_S3_2  = a_out_S2_6;   
assign b_in_S3_3  = a_out_S2_7;   
assign b_in_S3_4  = a_out_S2_8;   
assign b_in_S3_5  = b_out_S2_5;   
assign b_in_S3_6  = b_out_S2_6;   
assign b_in_S3_7  = b_out_S2_7;   
assign b_in_S3_8  = b_out_S2_8;   
assign b_in_S3_9  = a_out_S2_13;  
assign b_in_S3_10 = a_out_S2_14;  
assign b_in_S3_11 = a_out_S2_15;  
assign b_in_S3_12 = a_out_S2_16;  
assign b_in_S3_13 = b_out_S2_13;  
assign b_in_S3_14 = b_out_S2_14;  
assign b_in_S3_15 = b_out_S2_15;  
assign b_in_S3_16 = b_out_S2_16;  




//===============================================
// S1阶段  -->  S2�?
assign a_in_S2_1  = a_out_S1_1;   
assign a_in_S2_2  = a_out_S1_2;   
assign a_in_S2_3  = a_out_S1_3;   
assign a_in_S2_4  = a_out_S1_4;   
assign a_in_S2_5  = a_out_S1_5;   
assign a_in_S2_6  = a_out_S1_6;   
assign a_in_S2_7  = a_out_S1_7;   
assign a_in_S2_8  = a_out_S1_8;   
assign a_in_S2_9  = b_out_S1_1;   
assign a_in_S2_10 = b_out_S1_2;   
assign a_in_S2_11 = b_out_S1_3;   
assign a_in_S2_12 = b_out_S1_4;   
assign a_in_S2_13 = b_out_S1_5;   
assign a_in_S2_14 = b_out_S1_6;   
assign a_in_S2_15 = b_out_S1_7;   
assign a_in_S2_16 = b_out_S1_8;   
                                  
assign b_in_S2_1  = a_out_S1_9 ;  
assign b_in_S2_2  = a_out_S1_10;  
assign b_in_S2_3  = a_out_S1_11;  
assign b_in_S2_4  = a_out_S1_12;  
assign b_in_S2_5  = a_out_S1_13;  
assign b_in_S2_6  = a_out_S1_14;  
assign b_in_S2_7  = a_out_S1_15;  
assign b_in_S2_8  = a_out_S1_16;  
assign b_in_S2_9  = b_out_S1_9 ;  
assign b_in_S2_10 = b_out_S1_10;  
assign b_in_S2_11 = b_out_S1_11;  
assign b_in_S2_12 = b_out_S1_12;  
assign b_in_S2_13 = b_out_S1_13;  
assign b_in_S2_14 = b_out_S1_14;  
assign b_in_S2_15 = b_out_S1_15;  
assign b_in_S2_16 = b_out_S1_16;  
 


assign w_tw32_0  = (NTT_mode_singal == 0 ) ? `tw32_0  : `tw32_f_0  ;
assign w_tw32_1  = (NTT_mode_singal == 0 ) ? `tw32_1  : `tw32_f_1  ;
assign w_tw32_2  = (NTT_mode_singal == 0 ) ? `tw32_2  : `tw32_f_2  ;
assign w_tw32_3  = (NTT_mode_singal == 0 ) ? `tw32_3  : `tw32_f_3  ;
assign w_tw32_4  = (NTT_mode_singal == 0 ) ? `tw32_4  : `tw32_f_4  ;
assign w_tw32_5  = (NTT_mode_singal == 0 ) ? `tw32_5  : `tw32_f_5  ;
assign w_tw32_6  = (NTT_mode_singal == 0 ) ? `tw32_6  : `tw32_f_6  ;
assign w_tw32_7  = (NTT_mode_singal == 0 ) ? `tw32_7  : `tw32_f_7  ;
assign w_tw32_8  = (NTT_mode_singal == 0 ) ? `tw32_8  : `tw32_f_8  ;
assign w_tw32_9  = (NTT_mode_singal == 0 ) ? `tw32_9  : `tw32_f_9  ;
assign w_tw32_10 = (NTT_mode_singal == 0 ) ? `tw32_10 : `tw32_f_10 ;
assign w_tw32_11 = (NTT_mode_singal == 0 ) ? `tw32_11 : `tw32_f_11 ;
assign w_tw32_12 = (NTT_mode_singal == 0 ) ? `tw32_12 : `tw32_f_12 ;
assign w_tw32_13 = (NTT_mode_singal == 0 ) ? `tw32_13 : `tw32_f_13 ;
assign w_tw32_14 = (NTT_mode_singal == 0 ) ? `tw32_14 : `tw32_f_14 ;
assign w_tw32_15 = (NTT_mode_singal == 0 ) ? `tw32_15 : `tw32_f_15 ;


// 蝶形单元的模块例�?
//==========================================
// �?1�?
DIF_BFU DIF_BFU_S1_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_1 ),.b_in(b_in_S1_1 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S1_1 ),.b_out(b_out_S1_1 ));
DIF_BFU DIF_BFU_S1_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_2 ),.b_in(b_in_S1_2 ),.Tw_in(w_tw32_1 ),.a_out(a_out_S1_2 ),.b_out(b_out_S1_2 ));
DIF_BFU DIF_BFU_S1_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_3 ),.b_in(b_in_S1_3 ),.Tw_in(w_tw32_2 ),.a_out(a_out_S1_3 ),.b_out(b_out_S1_3 ));
DIF_BFU DIF_BFU_S1_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_4 ),.b_in(b_in_S1_4 ),.Tw_in(w_tw32_3 ),.a_out(a_out_S1_4 ),.b_out(b_out_S1_4 ));
DIF_BFU DIF_BFU_S1_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_5 ),.b_in(b_in_S1_5 ),.Tw_in(w_tw32_4 ),.a_out(a_out_S1_5 ),.b_out(b_out_S1_5 ));
DIF_BFU DIF_BFU_S1_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_6 ),.b_in(b_in_S1_6 ),.Tw_in(w_tw32_5 ),.a_out(a_out_S1_6 ),.b_out(b_out_S1_6 ));
DIF_BFU DIF_BFU_S1_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_7 ),.b_in(b_in_S1_7 ),.Tw_in(w_tw32_6 ),.a_out(a_out_S1_7 ),.b_out(b_out_S1_7 ));
DIF_BFU DIF_BFU_S1_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_8 ),.b_in(b_in_S1_8 ),.Tw_in(w_tw32_7 ),.a_out(a_out_S1_8 ),.b_out(b_out_S1_8 ));
DIF_BFU DIF_BFU_S1_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_9 ),.b_in(b_in_S1_9 ),.Tw_in(w_tw32_8 ),.a_out(a_out_S1_9 ),.b_out(b_out_S1_9 ));
DIF_BFU DIF_BFU_S1_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_10),.b_in(b_in_S1_10),.Tw_in(w_tw32_9 ),.a_out(a_out_S1_10),.b_out(b_out_S1_10));
DIF_BFU DIF_BFU_S1_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_11),.b_in(b_in_S1_11),.Tw_in(w_tw32_10),.a_out(a_out_S1_11),.b_out(b_out_S1_11));
DIF_BFU DIF_BFU_S1_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_12),.b_in(b_in_S1_12),.Tw_in(w_tw32_11),.a_out(a_out_S1_12),.b_out(b_out_S1_12));
DIF_BFU DIF_BFU_S1_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_13),.b_in(b_in_S1_13),.Tw_in(w_tw32_12),.a_out(a_out_S1_13),.b_out(b_out_S1_13));
DIF_BFU DIF_BFU_S1_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_14),.b_in(b_in_S1_14),.Tw_in(w_tw32_13),.a_out(a_out_S1_14),.b_out(b_out_S1_14));
DIF_BFU DIF_BFU_S1_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_15),.b_in(b_in_S1_15),.Tw_in(w_tw32_14),.a_out(a_out_S1_15),.b_out(b_out_S1_15));
DIF_BFU DIF_BFU_S1_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_16),.b_in(b_in_S1_16),.Tw_in(w_tw32_15),.a_out(a_out_S1_16),.b_out(b_out_S1_16));










// �?2�?
DIF_BFU DIF_BFU_S2_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_1 ),.b_in(b_in_S2_1 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S2_1 ),.b_out(b_out_S2_1 ));
DIF_BFU DIF_BFU_S2_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_2 ),.b_in(b_in_S2_2 ),.Tw_in(w_tw32_2 ),.a_out(a_out_S2_2 ),.b_out(b_out_S2_2 ));
DIF_BFU DIF_BFU_S2_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_3 ),.b_in(b_in_S2_3 ),.Tw_in(w_tw32_4 ),.a_out(a_out_S2_3 ),.b_out(b_out_S2_3 ));
DIF_BFU DIF_BFU_S2_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_4 ),.b_in(b_in_S2_4 ),.Tw_in(w_tw32_6 ),.a_out(a_out_S2_4 ),.b_out(b_out_S2_4 ));
DIF_BFU DIF_BFU_S2_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_5 ),.b_in(b_in_S2_5 ),.Tw_in(w_tw32_8 ),.a_out(a_out_S2_5 ),.b_out(b_out_S2_5 ));
DIF_BFU DIF_BFU_S2_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_6 ),.b_in(b_in_S2_6 ),.Tw_in(w_tw32_10),.a_out(a_out_S2_6 ),.b_out(b_out_S2_6 ));
DIF_BFU DIF_BFU_S2_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_7 ),.b_in(b_in_S2_7 ),.Tw_in(w_tw32_12),.a_out(a_out_S2_7 ),.b_out(b_out_S2_7 ));
DIF_BFU DIF_BFU_S2_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_8 ),.b_in(b_in_S2_8 ),.Tw_in(w_tw32_14),.a_out(a_out_S2_8 ),.b_out(b_out_S2_8 ));
DIF_BFU DIF_BFU_S2_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_9 ),.b_in(b_in_S2_9 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S2_9 ),.b_out(b_out_S2_9 ));
DIF_BFU DIF_BFU_S2_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_10),.b_in(b_in_S2_10),.Tw_in(w_tw32_2 ),.a_out(a_out_S2_10),.b_out(b_out_S2_10));
DIF_BFU DIF_BFU_S2_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_11),.b_in(b_in_S2_11),.Tw_in(w_tw32_4 ),.a_out(a_out_S2_11),.b_out(b_out_S2_11));
DIF_BFU DIF_BFU_S2_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_12),.b_in(b_in_S2_12),.Tw_in(w_tw32_6 ),.a_out(a_out_S2_12),.b_out(b_out_S2_12));
DIF_BFU DIF_BFU_S2_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_13),.b_in(b_in_S2_13),.Tw_in(w_tw32_8 ),.a_out(a_out_S2_13),.b_out(b_out_S2_13));
DIF_BFU DIF_BFU_S2_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_14),.b_in(b_in_S2_14),.Tw_in(w_tw32_10),.a_out(a_out_S2_14),.b_out(b_out_S2_14));
DIF_BFU DIF_BFU_S2_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_15),.b_in(b_in_S2_15),.Tw_in(w_tw32_12),.a_out(a_out_S2_15),.b_out(b_out_S2_15));
DIF_BFU DIF_BFU_S2_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_16),.b_in(b_in_S2_16),.Tw_in(w_tw32_14),.a_out(a_out_S2_16),.b_out(b_out_S2_16));











// �?3�?
DIF_BFU DIF_BFU_S3_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_1 ),.b_in(b_in_S3_1 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S3_1 ),.b_out(b_out_S3_1 ));
DIF_BFU DIF_BFU_S3_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_2 ),.b_in(b_in_S3_2 ),.Tw_in(w_tw32_4 ),.a_out(a_out_S3_2 ),.b_out(b_out_S3_2 ));
DIF_BFU DIF_BFU_S3_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_3 ),.b_in(b_in_S3_3 ),.Tw_in(w_tw32_8 ),.a_out(a_out_S3_3 ),.b_out(b_out_S3_3 ));
DIF_BFU DIF_BFU_S3_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_4 ),.b_in(b_in_S3_4 ),.Tw_in(w_tw32_12),.a_out(a_out_S3_4 ),.b_out(b_out_S3_4 ));
DIF_BFU DIF_BFU_S3_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_5 ),.b_in(b_in_S3_5 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S3_5 ),.b_out(b_out_S3_5 ));
DIF_BFU DIF_BFU_S3_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_6 ),.b_in(b_in_S3_6 ),.Tw_in(w_tw32_4 ),.a_out(a_out_S3_6 ),.b_out(b_out_S3_6 ));
DIF_BFU DIF_BFU_S3_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_7 ),.b_in(b_in_S3_7 ),.Tw_in(w_tw32_8 ),.a_out(a_out_S3_7 ),.b_out(b_out_S3_7 ));
DIF_BFU DIF_BFU_S3_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_8 ),.b_in(b_in_S3_8 ),.Tw_in(w_tw32_12),.a_out(a_out_S3_8 ),.b_out(b_out_S3_8 ));
DIF_BFU DIF_BFU_S3_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_9 ),.b_in(b_in_S3_9 ),.Tw_in(w_tw32_0 ),.a_out(a_out_S3_9 ),.b_out(b_out_S3_9 ));
DIF_BFU DIF_BFU_S3_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_10),.b_in(b_in_S3_10),.Tw_in(w_tw32_4 ),.a_out(a_out_S3_10),.b_out(b_out_S3_10));
DIF_BFU DIF_BFU_S3_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_11),.b_in(b_in_S3_11),.Tw_in(w_tw32_8 ),.a_out(a_out_S3_11),.b_out(b_out_S3_11));
DIF_BFU DIF_BFU_S3_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_12),.b_in(b_in_S3_12),.Tw_in(w_tw32_12),.a_out(a_out_S3_12),.b_out(b_out_S3_12));
DIF_BFU DIF_BFU_S3_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_13),.b_in(b_in_S3_13),.Tw_in(w_tw32_0 ),.a_out(a_out_S3_13),.b_out(b_out_S3_13));
DIF_BFU DIF_BFU_S3_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_14),.b_in(b_in_S3_14),.Tw_in(w_tw32_4 ),.a_out(a_out_S3_14),.b_out(b_out_S3_14));
DIF_BFU DIF_BFU_S3_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_15),.b_in(b_in_S3_15),.Tw_in(w_tw32_8 ),.a_out(a_out_S3_15),.b_out(b_out_S3_15));
DIF_BFU DIF_BFU_S3_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_16),.b_in(b_in_S3_16),.Tw_in(w_tw32_12),.a_out(a_out_S3_16),.b_out(b_out_S3_16));










// �?4�?
DIF_BFU DIF_BFU_S4_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_1 ),.b_in(b_in_S4_1 ),.Tw_in(w_tw32_0),.a_out(a_out_S4_1 ),.b_out(b_out_S4_1 ));
DIF_BFU DIF_BFU_S4_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_2 ),.b_in(b_in_S4_2 ),.Tw_in(w_tw32_8),.a_out(a_out_S4_2 ),.b_out(b_out_S4_2 ));
DIF_BFU DIF_BFU_S4_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_3 ),.b_in(b_in_S4_3 ),.Tw_in(w_tw32_0),.a_out(a_out_S4_3 ),.b_out(b_out_S4_3 ));
DIF_BFU DIF_BFU_S4_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_4 ),.b_in(b_in_S4_4 ),.Tw_in(w_tw32_8),.a_out(a_out_S4_4 ),.b_out(b_out_S4_4 ));
DIF_BFU DIF_BFU_S4_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_5 ),.b_in(b_in_S4_5 ),.Tw_in(w_tw32_0),.a_out(a_out_S4_5 ),.b_out(b_out_S4_5 ));
DIF_BFU DIF_BFU_S4_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_6 ),.b_in(b_in_S4_6 ),.Tw_in(w_tw32_8),.a_out(a_out_S4_6 ),.b_out(b_out_S4_6 ));
DIF_BFU DIF_BFU_S4_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_7 ),.b_in(b_in_S4_7 ),.Tw_in(w_tw32_0),.a_out(a_out_S4_7 ),.b_out(b_out_S4_7 ));
DIF_BFU DIF_BFU_S4_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_8 ),.b_in(b_in_S4_8 ),.Tw_in(w_tw32_8),.a_out(a_out_S4_8 ),.b_out(b_out_S4_8 ));
DIF_BFU DIF_BFU_S4_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_9 ),.b_in(b_in_S4_9 ),.Tw_in(w_tw32_0),.a_out(a_out_S4_9 ),.b_out(b_out_S4_9 ));
DIF_BFU DIF_BFU_S4_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_10),.b_in(b_in_S4_10),.Tw_in(w_tw32_8),.a_out(a_out_S4_10),.b_out(b_out_S4_10));
DIF_BFU DIF_BFU_S4_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_11),.b_in(b_in_S4_11),.Tw_in(w_tw32_0),.a_out(a_out_S4_11),.b_out(b_out_S4_11));
DIF_BFU DIF_BFU_S4_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_12),.b_in(b_in_S4_12),.Tw_in(w_tw32_8),.a_out(a_out_S4_12),.b_out(b_out_S4_12));
DIF_BFU DIF_BFU_S4_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_13),.b_in(b_in_S4_13),.Tw_in(w_tw32_0),.a_out(a_out_S4_13),.b_out(b_out_S4_13));
DIF_BFU DIF_BFU_S4_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_14),.b_in(b_in_S4_14),.Tw_in(w_tw32_8),.a_out(a_out_S4_14),.b_out(b_out_S4_14));
DIF_BFU DIF_BFU_S4_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_15),.b_in(b_in_S4_15),.Tw_in(w_tw32_0),.a_out(a_out_S4_15),.b_out(b_out_S4_15));
DIF_BFU DIF_BFU_S4_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_16),.b_in(b_in_S4_16),.Tw_in(w_tw32_8),.a_out(a_out_S4_16),.b_out(b_out_S4_16));















// �?5�?
DIF_BFU DIF_BFU_S5_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_1 ),.b_in(b_in_S5_1 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_1 ),.b_out(b_out_S5_1 ));
DIF_BFU DIF_BFU_S5_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_2 ),.b_in(b_in_S5_2 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_2 ),.b_out(b_out_S5_2 ));
DIF_BFU DIF_BFU_S5_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_3 ),.b_in(b_in_S5_3 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_3 ),.b_out(b_out_S5_3 ));
DIF_BFU DIF_BFU_S5_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_4 ),.b_in(b_in_S5_4 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_4 ),.b_out(b_out_S5_4 ));
DIF_BFU DIF_BFU_S5_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_5 ),.b_in(b_in_S5_5 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_5 ),.b_out(b_out_S5_5 ));
DIF_BFU DIF_BFU_S5_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_6 ),.b_in(b_in_S5_6 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_6 ),.b_out(b_out_S5_6 ));
DIF_BFU DIF_BFU_S5_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_7 ),.b_in(b_in_S5_7 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_7 ),.b_out(b_out_S5_7 ));
DIF_BFU DIF_BFU_S5_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_8 ),.b_in(b_in_S5_8 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_8 ),.b_out(b_out_S5_8 ));
DIF_BFU DIF_BFU_S5_9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_9 ),.b_in(b_in_S5_9 ),.Tw_in(w_tw32_0),.a_out(a_out_S5_9 ),.b_out(b_out_S5_9 ));
DIF_BFU DIF_BFU_S5_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_10),.b_in(b_in_S5_10),.Tw_in(w_tw32_0),.a_out(a_out_S5_10),.b_out(b_out_S5_10));
DIF_BFU DIF_BFU_S5_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_11),.b_in(b_in_S5_11),.Tw_in(w_tw32_0),.a_out(a_out_S5_11),.b_out(b_out_S5_11));
DIF_BFU DIF_BFU_S5_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_12),.b_in(b_in_S5_12),.Tw_in(w_tw32_0),.a_out(a_out_S5_12),.b_out(b_out_S5_12));
DIF_BFU DIF_BFU_S5_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_13),.b_in(b_in_S5_13),.Tw_in(w_tw32_0),.a_out(a_out_S5_13),.b_out(b_out_S5_13));
DIF_BFU DIF_BFU_S5_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_14),.b_in(b_in_S5_14),.Tw_in(w_tw32_0),.a_out(a_out_S5_14),.b_out(b_out_S5_14));
DIF_BFU DIF_BFU_S5_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_15),.b_in(b_in_S5_15),.Tw_in(w_tw32_0),.a_out(a_out_S5_15),.b_out(b_out_S5_15));
DIF_BFU DIF_BFU_S5_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S5_16),.b_in(b_in_S5_16),.Tw_in(w_tw32_0),.a_out(a_out_S5_16),.b_out(b_out_S5_16));









endmodule








