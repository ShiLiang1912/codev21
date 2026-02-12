`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"



module P16_DIF_NTT(
input  wire clk,
input  wire rstn,
input  wire NTT_mode_singal,
input  wire SC_singal,
input  wire enable,
input  wire [`DW-1:0] a_in_S1_1 , // 上支输入 
input  wire [`DW-1:0] a_in_S1_2 ,
input  wire [`DW-1:0] a_in_S1_3 ,
input  wire [`DW-1:0] a_in_S1_4 ,
input  wire [`DW-1:0] a_in_S1_5 ,
input  wire [`DW-1:0] a_in_S1_6 ,
input  wire [`DW-1:0] a_in_S1_7 ,
input  wire [`DW-1:0] a_in_S1_8 ,

input  wire [`DW-1:0] b_in_S1_1 , // 下支输入 
input  wire [`DW-1:0] b_in_S1_2 ,
input  wire [`DW-1:0] b_in_S1_3 ,
input  wire [`DW-1:0] b_in_S1_4 ,
input  wire [`DW-1:0] b_in_S1_5 ,
input  wire [`DW-1:0] b_in_S1_6 ,
input  wire [`DW-1:0] b_in_S1_7 ,
input  wire [`DW-1:0] b_in_S1_8 ,

output wire [`DW-1:0] a_out_S4_1 , // 上支输出
output wire [`DW-1:0] a_out_S4_2 ,
output wire [`DW-1:0] a_out_S4_3 ,
output wire [`DW-1:0] a_out_S4_4 ,
output wire [`DW-1:0] a_out_S4_5 ,
output wire [`DW-1:0] a_out_S4_6 ,
output wire [`DW-1:0] a_out_S4_7 ,
output wire [`DW-1:0] a_out_S4_8 ,

output wire [`DW-1:0] b_out_S4_1 , // 下支输出
output wire [`DW-1:0] b_out_S4_2 ,
output wire [`DW-1:0] b_out_S4_3 ,
output wire [`DW-1:0] b_out_S4_4 ,
output wire [`DW-1:0] b_out_S4_5 ,
output wire [`DW-1:0] b_out_S4_6 ,
output wire [`DW-1:0] b_out_S4_7 ,
output wire [`DW-1:0] b_out_S4_8 ,

output wire            step_done,
output wire            step_done_backup
);



//========================== 信号定义 ===========================


wire [`DW-1:0]  a_in_S4_1 , b_in_S4_1 , a_out_S1_1 , b_out_S1_1 ; 
wire [`DW-1:0]  a_in_S4_2 , b_in_S4_2 , a_out_S1_2 , b_out_S1_2 ; 
wire [`DW-1:0]  a_in_S4_3 , b_in_S4_3 , a_out_S1_3 , b_out_S1_3 ; 
wire [`DW-1:0]  a_in_S4_4 , b_in_S4_4 , a_out_S1_4 , b_out_S1_4 ; 
wire [`DW-1:0]  a_in_S4_5 , b_in_S4_5 , a_out_S1_5 , b_out_S1_5 ; 
wire [`DW-1:0]  a_in_S4_6 , b_in_S4_6 , a_out_S1_6 , b_out_S1_6 ; 
wire [`DW-1:0]  a_in_S4_7 , b_in_S4_7 , a_out_S1_7 , b_out_S1_7 ; 
wire [`DW-1:0]  a_in_S4_8 , b_in_S4_8 , a_out_S1_8 , b_out_S1_8 ; 


wire [`DW-1:0] a_in_S2_1 , b_in_S2_1 , a_out_S2_1 , b_out_S2_1 ; 
wire [`DW-1:0] a_in_S2_2 , b_in_S2_2 , a_out_S2_2 , b_out_S2_2 ; 
wire [`DW-1:0] a_in_S2_3 , b_in_S2_3 , a_out_S2_3 , b_out_S2_3 ; 
wire [`DW-1:0] a_in_S2_4 , b_in_S2_4 , a_out_S2_4 , b_out_S2_4 ; 
wire [`DW-1:0] a_in_S2_5 , b_in_S2_5 , a_out_S2_5 , b_out_S2_5 ; 
wire [`DW-1:0] a_in_S2_6 , b_in_S2_6 , a_out_S2_6 , b_out_S2_6 ; 
wire [`DW-1:0] a_in_S2_7 , b_in_S2_7 , a_out_S2_7 , b_out_S2_7 ; 
wire [`DW-1:0] a_in_S2_8 , b_in_S2_8 , a_out_S2_8 , b_out_S2_8 ; 


wire [`DW-1:0] a_in_S3_1 , b_in_S3_1 , a_out_S3_1 , b_out_S3_1 ; 
wire [`DW-1:0] a_in_S3_2 , b_in_S3_2 , a_out_S3_2 , b_out_S3_2 ; 
wire [`DW-1:0] a_in_S3_3 , b_in_S3_3 , a_out_S3_3 , b_out_S3_3 ; 
wire [`DW-1:0] a_in_S3_4 , b_in_S3_4 , a_out_S3_4 , b_out_S3_4 ; 
wire [`DW-1:0] a_in_S3_5 , b_in_S3_5 , a_out_S3_5 , b_out_S3_5 ; 
wire [`DW-1:0] a_in_S3_6 , b_in_S3_6 , a_out_S3_6 , b_out_S3_6 ; 
wire [`DW-1:0] a_in_S3_7 , b_in_S3_7 , a_out_S3_7 , b_out_S3_7 ; 
wire [`DW-1:0] a_in_S3_8 , b_in_S3_8 , a_out_S3_8 , b_out_S3_8 ; 


//wire [`DW-1:0] a_in_S4_1 , b_in_S4_1 , a_out_S4_1 , b_out_S4_1 ; 
//wire [`DW-1:0] a_in_S4_2 , b_in_S4_2 , a_out_S4_2 , b_out_S4_2 ; 
//wire [`DW-1:0] a_in_S4_3 , b_in_S4_3 , a_out_S4_3 , b_out_S4_3 ; 
//wire [`DW-1:0] a_in_S4_4 , b_in_S4_4 , a_out_S4_4 , b_out_S4_4 ; 
//wire [`DW-1:0] a_in_S4_5 , b_in_S4_5 , a_out_S4_5 , b_out_S4_5 ; 
//wire [`DW-1:0] a_in_S4_6 , b_in_S4_6 , a_out_S4_6 , b_out_S4_6 ; 
//wire [`DW-1:0] a_in_S4_7 , b_in_S4_7 , a_out_S4_7 , b_out_S4_7 ; 
//wire [`DW-1:0] a_in_S4_8 , b_in_S4_8 , a_out_S4_8 , b_out_S4_8 ; 

wire [`DW-1:0] w_tw16_0 ;
wire [`DW-1:0] w_tw16_1 ;
wire [`DW-1:0] w_tw16_2 ;
wire [`DW-1:0] w_tw16_3 ;
wire [`DW-1:0] w_tw16_4 ;
wire [`DW-1:0] w_tw16_5 ;
wire [`DW-1:0] w_tw16_6 ;
wire [`DW-1:0] w_tw16_7 ;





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



//assign step_done = step1_done_r24;
//assign step_done = step1_done_r25;
//assign step_done = step1_done_r28;//normal

//assign step_done = step1_done_r24;//normal

//assign step_done_backup = step1_done_r14;//normal

//assign step_done = step1_done_r48;//normal

//assign step_done_backup = step1_done_r27;//normal


assign step_done = step1_done_r24;//normal

assign step_done_backup = step1_done_r15;//normal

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
// S1阶段  -->  S2阶段
assign a_in_S2_1  = a_out_S1_1;
assign a_in_S2_2  = a_out_S1_2;
assign a_in_S2_3  = a_out_S1_3;
assign a_in_S2_4  = a_out_S1_4;
assign a_in_S2_5  = b_out_S1_1;
assign a_in_S2_6  = b_out_S1_2;
assign a_in_S2_7  = b_out_S1_3;
assign a_in_S2_8  = b_out_S1_4;
             
assign b_in_S2_1  = a_out_S1_5;
assign b_in_S2_2  = a_out_S1_6;
assign b_in_S2_3  = a_out_S1_7;
assign b_in_S2_4  = a_out_S1_8;
assign b_in_S2_5  = b_out_S1_5;
assign b_in_S2_6  = b_out_S1_6;
assign b_in_S2_7  = b_out_S1_7;
assign b_in_S2_8  = b_out_S1_8;




//===============================================
// S3阶段  -->  S2阶段
assign a_in_S3_1  = a_out_S2_1;
assign a_in_S3_2  = a_out_S2_2;
assign a_in_S3_3  = b_out_S2_1;
assign a_in_S3_4  = b_out_S2_2;
assign a_in_S3_5  = a_out_S2_5;
assign a_in_S3_6  = a_out_S2_6;
assign a_in_S3_7  = b_out_S2_5;
assign a_in_S3_8  = b_out_S2_6;

assign b_in_S3_1  = a_out_S2_3;
assign b_in_S3_2  = a_out_S2_4;
assign b_in_S3_3  = b_out_S2_3;
assign b_in_S3_4  = b_out_S2_4;
assign b_in_S3_5  = a_out_S2_7;
assign b_in_S3_6  = a_out_S2_8;
assign b_in_S3_7  = b_out_S2_7;
assign b_in_S3_8  = b_out_S2_8;



//===============================================
// S3阶段  -->  S4阶段
assign a_in_S4_1  = a_out_S3_1;
assign a_in_S4_2  = b_out_S3_1;
assign a_in_S4_3  = a_out_S3_3;
assign a_in_S4_4  = b_out_S3_3;
assign a_in_S4_5  = a_out_S3_5;
assign a_in_S4_6  = b_out_S3_5;
assign a_in_S4_7  = a_out_S3_7;
assign a_in_S4_8  = b_out_S3_7;


assign b_in_S4_1  = a_out_S3_2;
assign b_in_S4_2  = b_out_S3_2;
assign b_in_S4_3  = a_out_S3_4;
assign b_in_S4_4  = b_out_S3_4;
assign b_in_S4_5  = a_out_S3_6;
assign b_in_S4_6  = b_out_S3_6;
assign b_in_S4_7  = a_out_S3_8;
assign b_in_S4_8  = b_out_S3_8;

assign w_tw16_0  = (NTT_mode_singal == 0 ) ? `tw16_0  : `tw16_f_0  ;
assign w_tw16_1  = (NTT_mode_singal == 0 ) ? `tw16_1  : `tw16_f_1  ;
assign w_tw16_2  = (NTT_mode_singal == 0 ) ? `tw16_2  : `tw16_f_2  ;
assign w_tw16_3  = (NTT_mode_singal == 0 ) ? `tw16_3  : `tw16_f_3  ;
assign w_tw16_4  = (NTT_mode_singal == 0 ) ? `tw16_4  : `tw16_f_4  ;
assign w_tw16_5  = (NTT_mode_singal == 0 ) ? `tw16_5  : `tw16_f_5  ;
assign w_tw16_6  = (NTT_mode_singal == 0 ) ? `tw16_6  : `tw16_f_6  ;
assign w_tw16_7  = (NTT_mode_singal == 0 ) ? `tw16_7  : `tw16_f_7  ;





// 蝶形单元的模块例�?
//==========================================
// �?1�?
DIF_BFU DIF_BFU_S1_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_1 ),.b_in(b_in_S1_1 ),.Tw_in(w_tw16_0),.a_out(a_out_S1_1 ),.b_out(b_out_S1_1 ));
DIF_BFU DIF_BFU_S1_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_2 ),.b_in(b_in_S1_2 ),.Tw_in(w_tw16_1),.a_out(a_out_S1_2 ),.b_out(b_out_S1_2 ));
DIF_BFU DIF_BFU_S1_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_3 ),.b_in(b_in_S1_3 ),.Tw_in(w_tw16_2),.a_out(a_out_S1_3 ),.b_out(b_out_S1_3 ));
DIF_BFU DIF_BFU_S1_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_4 ),.b_in(b_in_S1_4 ),.Tw_in(w_tw16_3),.a_out(a_out_S1_4 ),.b_out(b_out_S1_4 ));
DIF_BFU DIF_BFU_S1_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_5 ),.b_in(b_in_S1_5 ),.Tw_in(w_tw16_4),.a_out(a_out_S1_5 ),.b_out(b_out_S1_5 ));
DIF_BFU DIF_BFU_S1_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_6 ),.b_in(b_in_S1_6 ),.Tw_in(w_tw16_5),.a_out(a_out_S1_6 ),.b_out(b_out_S1_6 ));
DIF_BFU DIF_BFU_S1_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_7 ),.b_in(b_in_S1_7 ),.Tw_in(w_tw16_6),.a_out(a_out_S1_7 ),.b_out(b_out_S1_7 ));
DIF_BFU DIF_BFU_S1_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S1_8 ),.b_in(b_in_S1_8 ),.Tw_in(w_tw16_7),.a_out(a_out_S1_8 ),.b_out(b_out_S1_8 ));









// �?2�?
DIF_BFU DIF_BFU_S2_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_1 ),.b_in(b_in_S2_1 ),.Tw_in(w_tw16_0),.a_out(a_out_S2_1 ),.b_out(b_out_S2_1 ));
DIF_BFU DIF_BFU_S2_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_2 ),.b_in(b_in_S2_2 ),.Tw_in(w_tw16_2),.a_out(a_out_S2_2 ),.b_out(b_out_S2_2 ));
DIF_BFU DIF_BFU_S2_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_3 ),.b_in(b_in_S2_3 ),.Tw_in(w_tw16_4),.a_out(a_out_S2_3 ),.b_out(b_out_S2_3 ));
DIF_BFU DIF_BFU_S2_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_4 ),.b_in(b_in_S2_4 ),.Tw_in(w_tw16_6),.a_out(a_out_S2_4 ),.b_out(b_out_S2_4 ));
DIF_BFU DIF_BFU_S2_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_5 ),.b_in(b_in_S2_5 ),.Tw_in(w_tw16_0),.a_out(a_out_S2_5 ),.b_out(b_out_S2_5 ));
DIF_BFU DIF_BFU_S2_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_6 ),.b_in(b_in_S2_6 ),.Tw_in(w_tw16_2),.a_out(a_out_S2_6 ),.b_out(b_out_S2_6 ));
DIF_BFU DIF_BFU_S2_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_7 ),.b_in(b_in_S2_7 ),.Tw_in(w_tw16_4),.a_out(a_out_S2_7 ),.b_out(b_out_S2_7 ));
DIF_BFU DIF_BFU_S2_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S2_8 ),.b_in(b_in_S2_8 ),.Tw_in(w_tw16_6),.a_out(a_out_S2_8 ),.b_out(b_out_S2_8 ));





// �?3�?
DIF_BFU DIF_BFU_S3_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_1 ),.b_in(b_in_S3_1 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S3_1 ),.b_out(b_out_S3_1 ));
DIF_BFU DIF_BFU_S3_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_2 ),.b_in(b_in_S3_2 ),.Tw_in(w_tw16_4 ),.a_out(a_out_S3_2 ),.b_out(b_out_S3_2 ));
DIF_BFU DIF_BFU_S3_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_3 ),.b_in(b_in_S3_3 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S3_3 ),.b_out(b_out_S3_3 ));
DIF_BFU DIF_BFU_S3_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_4 ),.b_in(b_in_S3_4 ),.Tw_in(w_tw16_4),.a_out(a_out_S3_4 ),.b_out(b_out_S3_4 ));
DIF_BFU DIF_BFU_S3_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_5 ),.b_in(b_in_S3_5 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S3_5 ),.b_out(b_out_S3_5 ));
DIF_BFU DIF_BFU_S3_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_6 ),.b_in(b_in_S3_6 ),.Tw_in(w_tw16_4),.a_out(a_out_S3_6 ),.b_out(b_out_S3_6 ));
DIF_BFU DIF_BFU_S3_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_7 ),.b_in(b_in_S3_7 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S3_7 ),.b_out(b_out_S3_7 ));
DIF_BFU DIF_BFU_S3_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S3_8 ),.b_in(b_in_S3_8 ),.Tw_in(w_tw16_4),.a_out(a_out_S3_8 ),.b_out(b_out_S3_8 ));







// �?4�?
DIF_BFU DIF_BFU_S4_1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_1 ),.b_in(b_in_S4_1 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S4_1 ),.b_out(b_out_S4_1 ));
DIF_BFU DIF_BFU_S4_2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_2 ),.b_in(b_in_S4_2 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S4_2 ),.b_out(b_out_S4_2 ));
DIF_BFU DIF_BFU_S4_3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_3 ),.b_in(b_in_S4_3 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S4_3 ),.b_out(b_out_S4_3 ));
DIF_BFU DIF_BFU_S4_4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_4 ),.b_in(b_in_S4_4 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S4_4 ),.b_out(b_out_S4_4 ));
DIF_BFU DIF_BFU_S4_5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_5 ),.b_in(b_in_S4_5 ),.Tw_in(w_tw16_0 ),.a_out(a_out_S4_5 ),.b_out(b_out_S4_5 ));
DIF_BFU DIF_BFU_S4_6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_6 ),.b_in(b_in_S4_6 ),.Tw_in(w_tw16_0),.a_out(a_out_S4_6 ),.b_out(b_out_S4_6 ));
DIF_BFU DIF_BFU_S4_7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_7 ),.b_in(b_in_S4_7 ),.Tw_in(w_tw16_0),.a_out(a_out_S4_7 ),.b_out(b_out_S4_7 ));
DIF_BFU DIF_BFU_S4_8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.a_in(a_in_S4_8 ),.b_in(b_in_S4_8 ),.Tw_in(w_tw16_0),.a_out(a_out_S4_8 ),.b_out(b_out_S4_8 ));












endmodule








