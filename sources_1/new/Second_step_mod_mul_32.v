`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"



module Second_step_mod_mul_32(
input  wire clk                ,
input  wire rstn               ,
input  wire enable             ,
input wire           sel,
input  wire SC_singal        ,
input  wire [`DW-1:0] a_in_1   ,
input  wire [`DW-1:0] a_in_2   ,
input  wire [`DW-1:0] a_in_3   ,
input  wire [`DW-1:0] a_in_4   ,
input  wire [`DW-1:0] a_in_5   ,
input  wire [`DW-1:0] a_in_6   ,
input  wire [`DW-1:0] a_in_7   ,
input  wire [`DW-1:0] a_in_8   ,
input  wire [`DW-1:0] a_in_9   ,
input  wire [`DW-1:0] a_in_10   ,
input  wire [`DW-1:0] a_in_11   ,
input  wire [`DW-1:0] a_in_12   ,
input  wire [`DW-1:0] a_in_13   ,
input  wire [`DW-1:0] a_in_14   ,
input  wire [`DW-1:0] a_in_15   ,
input  wire [`DW-1:0] a_in_16   ,

input  wire [`DW-1:0] b_in_1   ,
input  wire [`DW-1:0] b_in_2   ,
input  wire [`DW-1:0] b_in_3   ,
input  wire [`DW-1:0] b_in_4   ,
input  wire [`DW-1:0] b_in_5   ,
input  wire [`DW-1:0] b_in_6   ,
input  wire [`DW-1:0] b_in_7   ,
input  wire [`DW-1:0] b_in_8   ,
input  wire [`DW-1:0] b_in_9   ,
input  wire [`DW-1:0] b_in_10   ,
input  wire [`DW-1:0] b_in_11   ,
input  wire [`DW-1:0] b_in_12   ,
input  wire [`DW-1:0] b_in_13   ,
input  wire [`DW-1:0] b_in_14   ,
input  wire [`DW-1:0] b_in_15   ,
input  wire [`DW-1:0] b_in_16   ,

input  wire [`DW-1:0] tw_w1  ,
input  wire [`DW-1:0] tw_w2  ,
input  wire [`DW-1:0] tw_w3  ,
input  wire [`DW-1:0] tw_w4  ,
input  wire [`DW-1:0] tw_w5  ,
input  wire [`DW-1:0] tw_w6  ,
input  wire [`DW-1:0] tw_w7  ,
input  wire [`DW-1:0] tw_w8  ,
input  wire [`DW-1:0] tw_w9  ,
input  wire [`DW-1:0] tw_w10  ,
input  wire [`DW-1:0] tw_w11  ,
input  wire [`DW-1:0] tw_w12  ,
input  wire [`DW-1:0] tw_w13  ,
input  wire [`DW-1:0] tw_w14  ,
input  wire [`DW-1:0] tw_w15  ,
input  wire [`DW-1:0] tw_w16  ,
input  wire [`DW-1:0] tw_w17  ,
input  wire [`DW-1:0] tw_w18  ,
input  wire [`DW-1:0] tw_w19  ,
input  wire [`DW-1:0] tw_w20  ,
input  wire [`DW-1:0] tw_w21  ,
input  wire [`DW-1:0] tw_w22  ,
input  wire [`DW-1:0] tw_w23  ,
input  wire [`DW-1:0] tw_w24  ,
input  wire [`DW-1:0] tw_w25  ,
input  wire [`DW-1:0] tw_w26  ,
input  wire [`DW-1:0] tw_w27  ,
input  wire [`DW-1:0] tw_w28  ,
input  wire [`DW-1:0] tw_w29  ,
input  wire [`DW-1:0] tw_w30  ,
input  wire [`DW-1:0] tw_w31  ,
input  wire [`DW-1:0] tw_w32  ,

output reg  [`DW-1:0] a_out_1  ,
output reg  [`DW-1:0] a_out_2  ,
output reg  [`DW-1:0] a_out_3  ,
output reg  [`DW-1:0] a_out_4  ,
output reg  [`DW-1:0] a_out_5  ,
output reg  [`DW-1:0] a_out_6  ,
output reg  [`DW-1:0] a_out_7  ,
output reg  [`DW-1:0] a_out_8  ,
output reg  [`DW-1:0] a_out_9  ,
output reg  [`DW-1:0] a_out_10  ,
output reg  [`DW-1:0] a_out_11  ,
output reg  [`DW-1:0] a_out_12  ,
output reg  [`DW-1:0] a_out_13  ,
output reg  [`DW-1:0] a_out_14  ,
output reg  [`DW-1:0] a_out_15  ,
output reg  [`DW-1:0] a_out_16  ,

output reg  [`DW-1:0] b_out_1  ,
output reg  [`DW-1:0] b_out_2  ,
output reg  [`DW-1:0] b_out_3  ,
output reg  [`DW-1:0] b_out_4  ,
output reg  [`DW-1:0] b_out_5  ,
output reg  [`DW-1:0] b_out_6  ,
output reg  [`DW-1:0] b_out_7  ,
output reg  [`DW-1:0] b_out_8  ,
output reg  [`DW-1:0] b_out_9  ,
output reg  [`DW-1:0] b_out_10  ,
output reg  [`DW-1:0] b_out_11  ,
output reg  [`DW-1:0] b_out_12  ,
output reg  [`DW-1:0] b_out_13  ,
output reg  [`DW-1:0] b_out_14  ,
output reg  [`DW-1:0] b_out_15  ,
output reg  [`DW-1:0] b_out_16  ,


output wire           step_done 

);

wire vld;
assign vld=enable;

//========================== 信号定义 ===========================


reg [`DW-1:0] a_in_1_r;
reg [`DW-1:0] a_in_2_r;
reg [`DW-1:0] a_in_3_r;
reg [`DW-1:0] a_in_4_r;
reg [`DW-1:0] a_in_5_r;
reg [`DW-1:0] a_in_6_r;
reg [`DW-1:0] a_in_7_r;
reg [`DW-1:0] a_in_8_r;
reg [`DW-1:0] a_in_9_r;
reg [`DW-1:0] a_in_10_r;
reg [`DW-1:0] a_in_11_r;
reg [`DW-1:0] a_in_12_r;
reg [`DW-1:0] a_in_13_r;
reg [`DW-1:0] a_in_14_r;
reg [`DW-1:0] a_in_15_r;
reg [`DW-1:0] a_in_16_r;


reg [`DW-1:0] b_in_1_r;
reg [`DW-1:0] b_in_2_r;
reg [`DW-1:0] b_in_3_r;
reg [`DW-1:0] b_in_4_r;
reg [`DW-1:0] b_in_5_r;
reg [`DW-1:0] b_in_6_r;
reg [`DW-1:0] b_in_7_r;
reg [`DW-1:0] b_in_8_r;
reg [`DW-1:0] b_in_9_r;
reg [`DW-1:0] b_in_10_r;
reg [`DW-1:0] b_in_11_r;
reg [`DW-1:0] b_in_12_r;
reg [`DW-1:0] b_in_13_r;
reg [`DW-1:0] b_in_14_r;
reg [`DW-1:0] b_in_15_r;
reg [`DW-1:0] b_in_16_r;


wire [`DW-1:0] a_out_1_w;
wire [`DW-1:0] a_out_2_w;
wire [`DW-1:0] a_out_3_w;
wire [`DW-1:0] a_out_4_w;
wire [`DW-1:0] a_out_5_w;
wire [`DW-1:0] a_out_6_w;
wire [`DW-1:0] a_out_7_w;
wire [`DW-1:0] a_out_8_w;
wire [`DW-1:0] a_out_9_w;
wire [`DW-1:0] a_out_10_w;
wire [`DW-1:0] a_out_11_w;
wire [`DW-1:0] a_out_12_w;
wire [`DW-1:0] a_out_13_w;
wire [`DW-1:0] a_out_14_w;
wire [`DW-1:0] a_out_15_w;
wire [`DW-1:0] a_out_16_w;


wire [`DW-1:0] b_out_1_w;
wire [`DW-1:0] b_out_2_w;
wire [`DW-1:0] b_out_3_w;
wire [`DW-1:0] b_out_4_w;
wire [`DW-1:0] b_out_5_w;
wire [`DW-1:0] b_out_6_w;
wire [`DW-1:0] b_out_7_w;
wire [`DW-1:0] b_out_8_w;
wire [`DW-1:0] b_out_9_w;
wire [`DW-1:0] b_out_10_w;
wire [`DW-1:0] b_out_11_w;
wire [`DW-1:0] b_out_12_w;
wire [`DW-1:0] b_out_13_w;
wire [`DW-1:0] b_out_14_w;
wire [`DW-1:0] b_out_15_w;
wire [`DW-1:0] b_out_16_w;




//// 32个二维数组，深度�?64
//reg [`DW-1:0] Tw_reg01 [`depth-1:0];
//reg [`DW-1:0] Tw_reg02 [`depth-1:0];
//reg [`DW-1:0] Tw_reg03 [`depth-1:0];
//reg [`DW-1:0] Tw_reg04 [`depth-1:0];
//reg [`DW-1:0] Tw_reg05 [`depth-1:0];
//reg [`DW-1:0] Tw_reg06 [`depth-1:0];
//reg [`DW-1:0] Tw_reg07 [`depth-1:0];
//reg [`DW-1:0] Tw_reg08 [`depth-1:0];
//reg [`DW-1:0] Tw_reg09 [`depth-1:0];
//reg [`DW-1:0] Tw_reg10 [`depth-1:0];
//reg [`DW-1:0] Tw_reg11 [`depth-1:0];
//reg [`DW-1:0] Tw_reg12 [`depth-1:0];
//reg [`DW-1:0] Tw_reg13 [`depth-1:0];
//reg [`DW-1:0] Tw_reg14 [`depth-1:0];
//reg [`DW-1:0] Tw_reg15 [`depth-1:0];
//reg [`DW-1:0] Tw_reg16 [`depth-1:0];
//reg [`DW-1:0] Tw_reg17 [`depth-1:0];
//reg [`DW-1:0] Tw_reg18 [`depth-1:0];
//reg [`DW-1:0] Tw_reg19 [`depth-1:0];
//reg [`DW-1:0] Tw_reg20 [`depth-1:0];
//reg [`DW-1:0] Tw_reg21 [`depth-1:0];
//reg [`DW-1:0] Tw_reg22 [`depth-1:0];
//reg [`DW-1:0] Tw_reg23 [`depth-1:0];
//reg [`DW-1:0] Tw_reg24 [`depth-1:0];
//reg [`DW-1:0] Tw_reg25 [`depth-1:0];
//reg [`DW-1:0] Tw_reg26 [`depth-1:0];
//reg [`DW-1:0] Tw_reg27 [`depth-1:0];
//reg [`DW-1:0] Tw_reg28 [`depth-1:0];
//reg [`DW-1:0] Tw_reg29 [`depth-1:0];
//reg [`DW-1:0] Tw_reg30 [`depth-1:0];
//reg [`DW-1:0] Tw_reg31 [`depth-1:0];
//reg [`DW-1:0] Tw_reg32 [`depth-1:0];




reg [`DW-1:0] Tw_w1  ;
reg [`DW-1:0] Tw_w2  ;
reg [`DW-1:0] Tw_w3  ;
reg [`DW-1:0] Tw_w4  ;
reg [`DW-1:0] Tw_w5  ;
reg [`DW-1:0] Tw_w6  ;
reg [`DW-1:0] Tw_w7  ;
reg [`DW-1:0] Tw_w8  ;
reg [`DW-1:0] Tw_w9  ;
reg [`DW-1:0] Tw_w10  ;
reg [`DW-1:0] Tw_w11  ;
reg [`DW-1:0] Tw_w12  ;
reg [`DW-1:0] Tw_w13  ;
reg [`DW-1:0] Tw_w14  ;
reg [`DW-1:0] Tw_w15  ;
reg [`DW-1:0] Tw_w16  ;
reg [`DW-1:0] Tw_w17  ;
reg [`DW-1:0] Tw_w18  ;
reg [`DW-1:0] Tw_w19  ;
reg [`DW-1:0] Tw_w20  ;
reg [`DW-1:0] Tw_w21  ;
reg [`DW-1:0] Tw_w22  ;
reg [`DW-1:0] Tw_w23  ;
reg [`DW-1:0] Tw_w24  ;
reg [`DW-1:0] Tw_w25  ;
reg [`DW-1:0] Tw_w26  ;
reg [`DW-1:0] Tw_w27  ;
reg [`DW-1:0] Tw_w28  ;
reg [`DW-1:0] Tw_w29  ;
reg [`DW-1:0] Tw_w30  ;
reg [`DW-1:0] Tw_w31  ;
reg [`DW-1:0] Tw_w32  ;


reg           turn_done ;

//reg [5:0] row_cnt;  
reg [1:0] row_cnt;  

reg enable_r1;
reg enable_r2; 
reg enable_r3;
reg enable_r4;
reg enable_r5;
reg enable_r6;
reg enable_r7;
reg enable_r8;
reg enable_r9;
reg enable_r10;
reg enable_r11;
reg enable_r12;

//assign step2_done = enable_r5;
//65536
//assign step_done = enable_r12;
//2048
//assign step_done = enable_r11;

assign step_done =  enable_r6 ;
//========================== 控制逻辑 ===========================



always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
    begin
	  enable_r1 <= 0;
	  enable_r2 <= 0; 
	  enable_r3 <= 0;
	  enable_r4 <= 0; 
	  enable_r5 <= 0;
	  enable_r6 <= 0; 	  
	  enable_r7 <= 0; 
	  enable_r8 <= 0; 
	  enable_r9 <= 0;
	  enable_r10<= 0; 	  
	  enable_r11 <= 0; 
	  enable_r12 <= 0; 
	end
  else 
    begin
	  enable_r1 <= enable;
	  enable_r2 <= enable_r1; 
	  enable_r3 <= enable_r2;
	  enable_r4 <= enable_r3; 
	  enable_r5 <= enable_r4;
	  enable_r6 <= enable_r5; 	
	  enable_r7 <= enable_r6; 
	  enable_r8 <= enable_r7; 
	 enable_r9 <= enable_r8;
	  enable_r10 <= enable_r9; 	
	  enable_r11 <= enable_r10; 
	  enable_r12 <= enable_r11; 
	end
end





// 64个clk为一�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	row_cnt <= 0;  
  else if(turn_done == 1) 
	row_cnt <= 0;	
  else if(enable_r1 == 1) 
	row_cnt <= row_cnt + 1;	
  else
    row_cnt <= row_cnt;  
end


// 经过64个clk,�?个多项式完整的经过了�?�?32点DIT-NTT，一轮结�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	turn_done <= 0;  
  else if(row_cnt == 3) 
	turn_done <= 1;	
  else 
	turn_done <= 0;	  
end




// 输入输出挡一�?
always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    a_in_1_r  <= 0;   a_out_1  <= 0;   b_in_1_r  <= 0;   b_out_1  <= 0;
    a_in_2_r  <= 0;   a_out_2  <= 0;   b_in_2_r  <= 0;   b_out_2  <= 0;
    a_in_3_r  <= 0;   a_out_3  <= 0;   b_in_3_r  <= 0;   b_out_3  <= 0;
    a_in_4_r  <= 0;   a_out_4  <= 0;   b_in_4_r  <= 0;   b_out_4  <= 0;
    a_in_5_r  <= 0;   a_out_5  <= 0;   b_in_5_r  <= 0;   b_out_5  <= 0;
    a_in_6_r  <= 0;   a_out_6  <= 0;   b_in_6_r  <= 0;   b_out_6  <= 0;
    a_in_7_r  <= 0;   a_out_7  <= 0;   b_in_7_r  <= 0;   b_out_7  <= 0;
    a_in_8_r  <= 0;   a_out_8  <= 0;   b_in_8_r  <= 0;   b_out_8  <= 0;
    a_in_9_r  <= 0;   a_out_9  <= 0;   b_in_9_r  <= 0;   b_out_9  <= 0;
    a_in_10_r <= 0;   a_out_10 <= 0;   b_in_10_r <= 0;   b_out_10 <= 0;
    a_in_11_r <= 0;   a_out_11 <= 0;   b_in_11_r <= 0;   b_out_11 <= 0;
    a_in_12_r <= 0;   a_out_12 <= 0;   b_in_12_r <= 0;   b_out_12 <= 0;
    a_in_13_r <= 0;   a_out_13 <= 0;   b_in_13_r <= 0;   b_out_13 <= 0;
    a_in_14_r <= 0;   a_out_14 <= 0;   b_in_14_r <= 0;   b_out_14 <= 0;
    a_in_15_r <= 0;   a_out_15 <= 0;   b_in_15_r <= 0;   b_out_15 <= 0;
    a_in_16_r <= 0;   a_out_16 <= 0;   b_in_16_r <= 0;   b_out_16 <= 0;
  end
  else if (vld) begin
    a_in_1_r  <= a_in_1;    a_out_1  <= a_out_1_w;    b_in_1_r  <= b_in_1;    b_out_1  <= b_out_1_w;
    a_in_2_r  <= a_in_2;    a_out_2  <= a_out_2_w;    b_in_2_r  <= b_in_2;    b_out_2  <= b_out_2_w;
    a_in_3_r  <= a_in_3;    a_out_3  <= a_out_3_w;    b_in_3_r  <= b_in_3;    b_out_3  <= b_out_3_w;
    a_in_4_r  <= a_in_4;    a_out_4  <= a_out_4_w;    b_in_4_r  <= b_in_4;    b_out_4  <= b_out_4_w;
    a_in_5_r  <= a_in_5;    a_out_5  <= a_out_5_w;    b_in_5_r  <= b_in_5;    b_out_5  <= b_out_5_w;
    a_in_6_r  <= a_in_6;    a_out_6  <= a_out_6_w;    b_in_6_r  <= b_in_6;    b_out_6  <= b_out_6_w;
    a_in_7_r  <= a_in_7;    a_out_7  <= a_out_7_w;    b_in_7_r  <= b_in_7;    b_out_7  <= b_out_7_w;
    a_in_8_r  <= a_in_8;    a_out_8  <= a_out_8_w;    b_in_8_r  <= b_in_8;    b_out_8  <= b_out_8_w;
    a_in_9_r  <= a_in_9;    a_out_9  <= a_out_9_w;    b_in_9_r  <= b_in_9;    b_out_9  <= b_out_9_w;
    a_in_10_r <= a_in_10;   a_out_10 <= a_out_10_w;   b_in_10_r <= b_in_10;   b_out_10 <= b_out_10_w;
    a_in_11_r <= a_in_11;   a_out_11 <= a_out_11_w;   b_in_11_r <= b_in_11;   b_out_11 <= b_out_11_w;
    a_in_12_r <= a_in_12;   a_out_12 <= a_out_12_w;   b_in_12_r <= b_in_12;   b_out_12 <= b_out_12_w;
    a_in_13_r <= a_in_13;   a_out_13 <= a_out_13_w;   b_in_13_r <= b_in_13;   b_out_13 <= b_out_13_w;
    a_in_14_r <= a_in_14;   a_out_14 <= a_out_14_w;   b_in_14_r <= b_in_14;   b_out_14 <= b_out_14_w;
    a_in_15_r <= a_in_15;   a_out_15 <= a_out_15_w;   b_in_15_r <= b_in_15;   b_out_15 <= b_out_15_w;
    a_in_16_r <= a_in_16;   a_out_16 <= a_out_16_w;   b_in_16_r <= b_in_16;   b_out_16 <= b_out_16_w;
  end
  // else: vld=0 �� hold value (no assignment, no toggle)
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      Tw_w1 <= 0;       Tw_w2 <= 0;       Tw_w3 <= 0;       Tw_w4 <= 0;
      Tw_w5 <= 0;       Tw_w6 <= 0;       Tw_w7 <= 0;       Tw_w8 <= 0;
      Tw_w9 <= 0;       Tw_w10 <= 0;       Tw_w11 <= 0;       Tw_w12 <= 0;
      Tw_w13 <= 0;       Tw_w14 <= 0;       Tw_w15 <= 0;       Tw_w16 <= 0;
      Tw_w17 <= 0;       Tw_w18 <= 0;       Tw_w19 <= 0;       Tw_w20 <= 0;
      Tw_w21 <= 0;       Tw_w22 <= 0;       Tw_w23 <= 0;       Tw_w24 <= 0;
      Tw_w25 <= 0;       Tw_w26 <= 0;       Tw_w27 <= 0;       Tw_w28 <= 0;
      Tw_w29 <= 0;       Tw_w30 <= 0;       Tw_w31 <= 0;       Tw_w32 <= 0;
   
    end
  else if(vld)
    begin
      Tw_w1 <= tw_w1;       Tw_w2 <= tw_w2;       Tw_w3 <= tw_w3;       Tw_w4 <= tw_w4;
      Tw_w5 <= tw_w5;       Tw_w6 <= tw_w6;       Tw_w7 <= tw_w7;       Tw_w8 <= tw_w8;
      Tw_w9 <= tw_w9;       Tw_w10 <= tw_w10;       Tw_w11 <= tw_w11;       Tw_w12 <= tw_w12;
      Tw_w13 <= tw_w13;       Tw_w14 <= tw_w14;       Tw_w15 <= tw_w15;       Tw_w16 <= tw_w16;
      Tw_w17 <= tw_w17;       Tw_w18 <= tw_w18;       Tw_w19 <= tw_w19;       Tw_w20 <= tw_w20;
      Tw_w21 <= tw_w21;       Tw_w22 <= tw_w22;       Tw_w23 <= tw_w23;       Tw_w24 <= tw_w24;
      Tw_w25 <= tw_w25;       Tw_w26 <= tw_w26;       Tw_w27 <= tw_w27;       Tw_w28 <= tw_w28;
      Tw_w29 <= tw_w29;       Tw_w30 <= tw_w30;       Tw_w31 <= tw_w31;       Tw_w32 <= tw_w32;
    
    end

end




//assign      tw_w0  = Tw_reg01[row_cnt]  ; 
//assign      tw_w1  = Tw_reg02[row_cnt]  ; 
//assign      tw_w2  = Tw_reg03[row_cnt]  ; 
//assign      tw_w3  = Tw_reg04[row_cnt]  ; 
//assign      tw_w4  = Tw_reg05[row_cnt]  ; 
//assign      tw_w5  = Tw_reg06[row_cnt]  ; 
//assign      tw_w6  = Tw_reg07[row_cnt]  ; 
//assign      tw_w7  = Tw_reg08[row_cnt]  ; 
//assign      tw_w8  = Tw_reg09[row_cnt]  ; 
//assign      tw_w9  = Tw_reg10[row_cnt]  ; 
//assign      tw_w10 = Tw_reg11[row_cnt]  ; 
//assign      tw_w11 = Tw_reg12[row_cnt]  ; 
//assign      tw_w12 = Tw_reg13[row_cnt]  ; 
//assign      tw_w13 = Tw_reg14[row_cnt]  ; 
//assign      tw_w14 = Tw_reg15[row_cnt]  ; 
//assign      tw_w15 = Tw_reg16[row_cnt]  ; 
//assign      tw_w16 = Tw_reg17[row_cnt]  ; 
//assign      tw_w17 = Tw_reg18[row_cnt]  ; 
//assign      tw_w18 = Tw_reg19[row_cnt]  ; 
//assign      tw_w19 = Tw_reg20[row_cnt]  ; 
//assign      tw_w20 = Tw_reg21[row_cnt]  ; 
//assign      tw_w21 = Tw_reg22[row_cnt]  ; 
//assign      tw_w22 = Tw_reg23[row_cnt]  ; 
//assign      tw_w23 = Tw_reg24[row_cnt]  ; 
//assign      tw_w24 = Tw_reg25[row_cnt]  ; 
//assign      tw_w25 = Tw_reg26[row_cnt]  ; 
//assign      tw_w26 = Tw_reg27[row_cnt]  ; 
//assign      tw_w27 = Tw_reg28[row_cnt]  ; 
//assign      tw_w28 = Tw_reg29[row_cnt]  ; 
//assign      tw_w29 = Tw_reg30[row_cnt]  ; 
//assign      tw_w30 = Tw_reg31[row_cnt]  ; 
//assign      tw_w31 = Tw_reg32[row_cnt]  ; 





// �?32点NTT模块的输出数据与旋转因子进行模乘
// a路径: mod_mul_c0 ~ mod_mul_c31   // b路径: mod_mul_c32 ~ mod_mul_c63
SC_mod_mul mod_mul_c0 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_1_r ),.y_mul_in(Tw_w1  ),.z_mul_out(a_out_1_w ));
SC_mod_mul mod_mul_c1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_2_r ),.y_mul_in(Tw_w2  ),.z_mul_out(a_out_2_w ));
SC_mod_mul mod_mul_c2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_3_r ),.y_mul_in(Tw_w3  ),.z_mul_out(a_out_3_w ));
SC_mod_mul mod_mul_c3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_4_r ),.y_mul_in(Tw_w4  ),.z_mul_out(a_out_4_w ));
SC_mod_mul mod_mul_c4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_5_r ),.y_mul_in(Tw_w5  ),.z_mul_out(a_out_5_w ));
SC_mod_mul mod_mul_c5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_6_r ),.y_mul_in(Tw_w6  ),.z_mul_out(a_out_6_w ));
SC_mod_mul mod_mul_c6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_7_r ),.y_mul_in(Tw_w7  ),.z_mul_out(a_out_7_w ));
SC_mod_mul mod_mul_c7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_8_r ),.y_mul_in(Tw_w8  ),.z_mul_out(a_out_8_w ));
SC_mod_mul mod_mul_c8 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_9_r ),.y_mul_in(Tw_w9  ),.z_mul_out(a_out_9_w ));
SC_mod_mul mod_mul_c9 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_10_r),.y_mul_in(Tw_w10 ),.z_mul_out(a_out_10_w));
SC_mod_mul mod_mul_c10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_11_r),.y_mul_in(Tw_w11 ),.z_mul_out(a_out_11_w));
SC_mod_mul mod_mul_c11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_12_r),.y_mul_in(Tw_w12 ),.z_mul_out(a_out_12_w));
SC_mod_mul mod_mul_c12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_13_r),.y_mul_in(Tw_w13 ),.z_mul_out(a_out_13_w));
SC_mod_mul mod_mul_c13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_14_r),.y_mul_in(Tw_w14 ),.z_mul_out(a_out_14_w));
SC_mod_mul mod_mul_c14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_15_r),.y_mul_in(Tw_w15 ),.z_mul_out(a_out_15_w));
SC_mod_mul mod_mul_c15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_16_r),.y_mul_in(Tw_w16 ),.z_mul_out(a_out_16_w));

SC_mod_mul mod_mul_c16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_1_r ),.y_mul_in(Tw_w17 ),.z_mul_out(b_out_1_w ));
SC_mod_mul mod_mul_c17(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_2_r ),.y_mul_in(Tw_w18 ),.z_mul_out(b_out_2_w ));
SC_mod_mul mod_mul_c18(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_3_r ),.y_mul_in(Tw_w19 ),.z_mul_out(b_out_3_w ));
SC_mod_mul mod_mul_c19(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_4_r ),.y_mul_in(Tw_w20 ),.z_mul_out(b_out_4_w ));
SC_mod_mul mod_mul_c20(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_5_r ),.y_mul_in(Tw_w21 ),.z_mul_out(b_out_5_w ));
SC_mod_mul mod_mul_c21(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_6_r ),.y_mul_in(Tw_w22 ),.z_mul_out(b_out_6_w ));
SC_mod_mul mod_mul_c22(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_7_r ),.y_mul_in(Tw_w23 ),.z_mul_out(b_out_7_w ));
SC_mod_mul mod_mul_c23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_8_r ),.y_mul_in(Tw_w24 ),.z_mul_out(b_out_8_w ));
SC_mod_mul mod_mul_c24(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_9_r ),.y_mul_in(Tw_w25 ),.z_mul_out(b_out_9_w ));
SC_mod_mul mod_mul_c25(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_10_r),.y_mul_in(Tw_w26 ),.z_mul_out(b_out_10_w));
SC_mod_mul mod_mul_c26(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_11_r),.y_mul_in(Tw_w27 ),.z_mul_out(b_out_11_w));
SC_mod_mul mod_mul_c27(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_12_r),.y_mul_in(Tw_w28 ),.z_mul_out(b_out_12_w));
SC_mod_mul mod_mul_c28(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_13_r),.y_mul_in(Tw_w29 ),.z_mul_out(b_out_13_w));
SC_mod_mul mod_mul_c29(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_14_r),.y_mul_in(Tw_w30 ),.z_mul_out(b_out_14_w));
SC_mod_mul mod_mul_c30(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_15_r),.y_mul_in(Tw_w31 ),.z_mul_out(b_out_15_w));
SC_mod_mul mod_mul_c31(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_16_r),.y_mul_in(Tw_w32 ),.z_mul_out(b_out_16_w));












endmodule







