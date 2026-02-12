`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"


module Second_step(
input  wire clk                ,
input  wire rstn               ,
input  wire enable             ,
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
input  wire [`DW-1:0] a_in_17   ,
input  wire [`DW-1:0] a_in_18   ,
input  wire [`DW-1:0] a_in_19   ,
input  wire [`DW-1:0] a_in_20   ,
input  wire [`DW-1:0] a_in_21   ,
input  wire [`DW-1:0] a_in_22   ,
input  wire [`DW-1:0] a_in_23   ,
input  wire [`DW-1:0] a_in_24   ,
input  wire [`DW-1:0] a_in_25   ,
input  wire [`DW-1:0] a_in_26   ,
input  wire [`DW-1:0] a_in_27   ,
input  wire [`DW-1:0] a_in_28   ,
input  wire [`DW-1:0] a_in_29   ,
input  wire [`DW-1:0] a_in_30   ,
input  wire [`DW-1:0] a_in_31   ,
input  wire [`DW-1:0] a_in_32   ,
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
input  wire [`DW-1:0] b_in_17   ,
input  wire [`DW-1:0] b_in_18   ,
input  wire [`DW-1:0] b_in_19   ,
input  wire [`DW-1:0] b_in_20   ,
input  wire [`DW-1:0] b_in_21   ,
input  wire [`DW-1:0] b_in_22   ,
input  wire [`DW-1:0] b_in_23   ,
input  wire [`DW-1:0] b_in_24   ,
input  wire [`DW-1:0] b_in_25   ,
input  wire [`DW-1:0] b_in_26   ,
input  wire [`DW-1:0] b_in_27   ,
input  wire [`DW-1:0] b_in_28   ,
input  wire [`DW-1:0] b_in_29   ,
input  wire [`DW-1:0] b_in_30   ,
input  wire [`DW-1:0] b_in_31   ,
input  wire [`DW-1:0] b_in_32   ,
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
input  wire [`DW-1:0] tw_w33  ,
input  wire [`DW-1:0] tw_w34  ,
input  wire [`DW-1:0] tw_w35  ,
input  wire [`DW-1:0] tw_w36  ,
input  wire [`DW-1:0] tw_w37  ,
input  wire [`DW-1:0] tw_w38  ,
input  wire [`DW-1:0] tw_w39  ,
input  wire [`DW-1:0] tw_w40  ,
input  wire [`DW-1:0] tw_w41  ,
input  wire [`DW-1:0] tw_w42  ,
input  wire [`DW-1:0] tw_w43  ,
input  wire [`DW-1:0] tw_w44  ,
input  wire [`DW-1:0] tw_w45  ,
input  wire [`DW-1:0] tw_w46  ,
input  wire [`DW-1:0] tw_w47  ,
input  wire [`DW-1:0] tw_w48  ,
input  wire [`DW-1:0] tw_w49  ,
input  wire [`DW-1:0] tw_w50  ,
input  wire [`DW-1:0] tw_w51  ,
input  wire [`DW-1:0] tw_w52  ,
input  wire [`DW-1:0] tw_w53  ,
input  wire [`DW-1:0] tw_w54  ,
input  wire [`DW-1:0] tw_w55  ,
input  wire [`DW-1:0] tw_w56  ,
input  wire [`DW-1:0] tw_w57  ,
input  wire [`DW-1:0] tw_w58  ,
input  wire [`DW-1:0] tw_w59  ,
input  wire [`DW-1:0] tw_w60  ,
input  wire [`DW-1:0] tw_w61  ,
input  wire [`DW-1:0] tw_w62  ,
input  wire [`DW-1:0] tw_w63  ,
input  wire [`DW-1:0] tw_w64  ,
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
output reg  [`DW-1:0] a_out_17  ,
output reg  [`DW-1:0] a_out_18  ,
output reg  [`DW-1:0] a_out_19  ,
output reg  [`DW-1:0] a_out_20  ,
output reg  [`DW-1:0] a_out_21  ,
output reg  [`DW-1:0] a_out_22  ,
output reg  [`DW-1:0] a_out_23  ,
output reg  [`DW-1:0] a_out_24  ,
output reg  [`DW-1:0] a_out_25  ,
output reg  [`DW-1:0] a_out_26  ,
output reg  [`DW-1:0] a_out_27  ,
output reg  [`DW-1:0] a_out_28  ,
output reg  [`DW-1:0] a_out_29  ,
output reg  [`DW-1:0] a_out_30  ,
output reg  [`DW-1:0] a_out_31  ,
output reg  [`DW-1:0] a_out_32  ,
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
output reg  [`DW-1:0] b_out_17  ,
output reg  [`DW-1:0] b_out_18  ,
output reg  [`DW-1:0] b_out_19  ,
output reg  [`DW-1:0] b_out_20  ,
output reg  [`DW-1:0] b_out_21  ,
output reg  [`DW-1:0] b_out_22  ,
output reg  [`DW-1:0] b_out_23  ,
output reg  [`DW-1:0] b_out_24  ,
output reg  [`DW-1:0] b_out_25  ,
output reg  [`DW-1:0] b_out_26  ,
output reg  [`DW-1:0] b_out_27  ,
output reg  [`DW-1:0] b_out_28  ,
output reg  [`DW-1:0] b_out_29  ,
output reg  [`DW-1:0] b_out_30  ,
output reg  [`DW-1:0] b_out_31  ,
output reg  [`DW-1:0] b_out_32  ,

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
reg [`DW-1:0] a_in_17_r;
reg [`DW-1:0] a_in_18_r;
reg [`DW-1:0] a_in_19_r;
reg [`DW-1:0] a_in_20_r;
reg [`DW-1:0] a_in_21_r;
reg [`DW-1:0] a_in_22_r;
reg [`DW-1:0] a_in_23_r;
reg [`DW-1:0] a_in_24_r;
reg [`DW-1:0] a_in_25_r;
reg [`DW-1:0] a_in_26_r;
reg [`DW-1:0] a_in_27_r;
reg [`DW-1:0] a_in_28_r;
reg [`DW-1:0] a_in_29_r;
reg [`DW-1:0] a_in_30_r;
reg [`DW-1:0] a_in_31_r;
reg [`DW-1:0] a_in_32_r;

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
reg [`DW-1:0] b_in_17_r;
reg [`DW-1:0] b_in_18_r;
reg [`DW-1:0] b_in_19_r;
reg [`DW-1:0] b_in_20_r;
reg [`DW-1:0] b_in_21_r;
reg [`DW-1:0] b_in_22_r;
reg [`DW-1:0] b_in_23_r;
reg [`DW-1:0] b_in_24_r;
reg [`DW-1:0] b_in_25_r;
reg [`DW-1:0] b_in_26_r;
reg [`DW-1:0] b_in_27_r;
reg [`DW-1:0] b_in_28_r;
reg [`DW-1:0] b_in_29_r;
reg [`DW-1:0] b_in_30_r;
reg [`DW-1:0] b_in_31_r;
reg [`DW-1:0] b_in_32_r;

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
wire [`DW-1:0] a_out_17_w;
wire [`DW-1:0] a_out_18_w;
wire [`DW-1:0] a_out_19_w;
wire [`DW-1:0] a_out_20_w;
wire [`DW-1:0] a_out_21_w;
wire [`DW-1:0] a_out_22_w;
wire [`DW-1:0] a_out_23_w;
wire [`DW-1:0] a_out_24_w;
wire [`DW-1:0] a_out_25_w;
wire [`DW-1:0] a_out_26_w;
wire [`DW-1:0] a_out_27_w;
wire [`DW-1:0] a_out_28_w;
wire [`DW-1:0] a_out_29_w;
wire [`DW-1:0] a_out_30_w;
wire [`DW-1:0] a_out_31_w;
wire [`DW-1:0] a_out_32_w;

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
wire [`DW-1:0] b_out_17_w;
wire [`DW-1:0] b_out_18_w;
wire [`DW-1:0] b_out_19_w;
wire [`DW-1:0] b_out_20_w;
wire [`DW-1:0] b_out_21_w;
wire [`DW-1:0] b_out_22_w;
wire [`DW-1:0] b_out_23_w;
wire [`DW-1:0] b_out_24_w;
wire [`DW-1:0] b_out_25_w;
wire [`DW-1:0] b_out_26_w;
wire [`DW-1:0] b_out_27_w;
wire [`DW-1:0] b_out_28_w;
wire [`DW-1:0] b_out_29_w;
wire [`DW-1:0] b_out_30_w;
wire [`DW-1:0] b_out_31_w;
wire [`DW-1:0] b_out_32_w;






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
reg [`DW-1:0] Tw_w33  ;
reg [`DW-1:0] Tw_w34  ;
reg [`DW-1:0] Tw_w35  ;
reg [`DW-1:0] Tw_w36  ;
reg [`DW-1:0] Tw_w37  ;
reg [`DW-1:0] Tw_w38  ;
reg [`DW-1:0] Tw_w39  ;
reg [`DW-1:0] Tw_w40  ;
reg [`DW-1:0] Tw_w41  ;
reg [`DW-1:0] Tw_w42  ;
reg [`DW-1:0] Tw_w43  ;
reg [`DW-1:0] Tw_w44  ;
reg [`DW-1:0] Tw_w45  ;
reg [`DW-1:0] Tw_w46  ;
reg [`DW-1:0] Tw_w47  ;
reg [`DW-1:0] Tw_w48  ;
reg [`DW-1:0] Tw_w49  ;
reg [`DW-1:0] Tw_w50  ;
reg [`DW-1:0] Tw_w51  ;
reg [`DW-1:0] Tw_w52  ;
reg [`DW-1:0] Tw_w53  ;
reg [`DW-1:0] Tw_w54  ;
reg [`DW-1:0] Tw_w55  ;
reg [`DW-1:0] Tw_w56  ;
reg [`DW-1:0] Tw_w57  ;
reg [`DW-1:0] Tw_w58  ;
reg [`DW-1:0] Tw_w59  ;
reg [`DW-1:0] Tw_w60  ;
reg [`DW-1:0] Tw_w61  ;
reg [`DW-1:0] Tw_w62  ;
reg [`DW-1:0] Tw_w63  ;
reg [`DW-1:0] Tw_w64  ;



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
//assign step_done = enable_r12;
assign step_done = enable_r6;
//========================== 控制逻辑 ===========================

reg           turn_done ;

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
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
    begin
      a_in_1_r <= 0;   a_out_1 <= 0;   b_in_1_r <= 0;   b_out_1 <= 0;
      a_in_2_r <= 0;   a_out_2 <= 0;   b_in_2_r <= 0;   b_out_2 <= 0;
      a_in_3_r <= 0;   a_out_3 <= 0;   b_in_3_r <= 0;   b_out_3 <= 0;
      a_in_4_r <= 0;   a_out_4 <= 0;   b_in_4_r <= 0;   b_out_4 <= 0;
      a_in_5_r <= 0;   a_out_5 <= 0;   b_in_5_r <= 0;   b_out_5 <= 0;
      a_in_6_r <= 0;   a_out_6 <= 0;   b_in_6_r <= 0;   b_out_6 <= 0;
      a_in_7_r <= 0;   a_out_7 <= 0;   b_in_7_r <= 0;   b_out_7 <= 0;
      a_in_8_r <= 0;   a_out_8 <= 0;   b_in_8_r <= 0;   b_out_8 <= 0;
      a_in_9_r <= 0;   a_out_9 <= 0;   b_in_9_r <= 0;   b_out_9 <= 0;
      a_in_10_r <= 0;  a_out_10 <= 0;  b_in_10_r <= 0;  b_out_10 <= 0;
      a_in_11_r <= 0;  a_out_11 <= 0;  b_in_11_r <= 0;  b_out_11 <= 0;
      a_in_12_r <= 0;  a_out_12 <= 0;  b_in_12_r <= 0;  b_out_12 <= 0;
      a_in_13_r <= 0;  a_out_13 <= 0;  b_in_13_r <= 0;  b_out_13 <= 0;
      a_in_14_r <= 0;  a_out_14 <= 0;  b_in_14_r <= 0;  b_out_14 <= 0;
      a_in_15_r <= 0;  a_out_15 <= 0;  b_in_15_r <= 0;  b_out_15 <= 0;
      a_in_16_r <= 0;  a_out_16 <= 0;  b_in_16_r <= 0;  b_out_16 <= 0;
      a_in_17_r <= 0;  a_out_17 <= 0;  b_in_17_r <= 0;  b_out_17 <= 0;
      a_in_18_r <= 0;  a_out_18 <= 0;  b_in_18_r <= 0;  b_out_18 <= 0;
      a_in_19_r <= 0;  a_out_19 <= 0;  b_in_19_r <= 0;  b_out_19 <= 0;
      a_in_20_r <= 0;  a_out_20 <= 0;  b_in_20_r <= 0;  b_out_20 <= 0;
      a_in_21_r <= 0;  a_out_21 <= 0;  b_in_21_r <= 0;  b_out_21 <= 0;
      a_in_22_r <= 0;  a_out_22 <= 0;  b_in_22_r <= 0;  b_out_22 <= 0;
      a_in_23_r <= 0;  a_out_23 <= 0;  b_in_23_r <= 0;  b_out_23 <= 0;
      a_in_24_r <= 0;  a_out_24 <= 0;  b_in_24_r <= 0;  b_out_24 <= 0;
      a_in_25_r <= 0;  a_out_25 <= 0;  b_in_25_r <= 0;  b_out_25 <= 0;
      a_in_26_r <= 0;  a_out_26 <= 0;  b_in_26_r <= 0;  b_out_26 <= 0;
      a_in_27_r <= 0;  a_out_27 <= 0;  b_in_27_r <= 0;  b_out_27 <= 0;
      a_in_28_r <= 0;  a_out_28 <= 0;  b_in_28_r <= 0;  b_out_28 <= 0;
      a_in_29_r <= 0;  a_out_29 <= 0;  b_in_29_r <= 0;  b_out_29 <= 0;
      a_in_30_r <= 0;  a_out_30 <= 0;  b_in_30_r <= 0;  b_out_30 <= 0;
      a_in_31_r <= 0;  a_out_31 <= 0;  b_in_31_r <= 0;  b_out_31 <= 0;
      a_in_32_r <= 0;  a_out_32 <= 0;  b_in_32_r <= 0;  b_out_32 <= 0;
    end
  else if(vld)
    begin
      a_in_1_r <= a_in_1;   a_out_1 <= a_out_1_w;   b_in_1_r <= b_in_1;   b_out_1 <= b_out_1_w;
      a_in_2_r <= a_in_2;   a_out_2 <= a_out_2_w;   b_in_2_r <= b_in_2;   b_out_2 <= b_out_2_w;
      a_in_3_r <= a_in_3;   a_out_3 <= a_out_3_w;   b_in_3_r <= b_in_3;   b_out_3 <= b_out_3_w;
      a_in_4_r <= a_in_4;   a_out_4 <= a_out_4_w;   b_in_4_r <= b_in_4;   b_out_4 <= b_out_4_w;
      a_in_5_r <= a_in_5;   a_out_5 <= a_out_5_w;   b_in_5_r <= b_in_5;   b_out_5 <= b_out_5_w;
      a_in_6_r <= a_in_6;   a_out_6 <= a_out_6_w;   b_in_6_r <= b_in_6;   b_out_6 <= b_out_6_w;
      a_in_7_r <= a_in_7;   a_out_7 <= a_out_7_w;   b_in_7_r <= b_in_7;   b_out_7 <= b_out_7_w;
      a_in_8_r <= a_in_8;   a_out_8 <= a_out_8_w;   b_in_8_r <= b_in_8;   b_out_8 <= b_out_8_w;
      a_in_9_r <= a_in_9;   a_out_9 <= a_out_9_w;   b_in_9_r <= b_in_9;   b_out_9 <= b_out_9_w;
      a_in_10_r <= a_in_10; a_out_10 <= a_out_10_w; b_in_10_r <= b_in_10; b_out_10 <= b_out_10_w;
      a_in_11_r <= a_in_11; a_out_11 <= a_out_11_w; b_in_11_r <= b_in_11; b_out_11 <= b_out_11_w;
      a_in_12_r <= a_in_12; a_out_12 <= a_out_12_w; b_in_12_r <= b_in_12; b_out_12 <= b_out_12_w;
      a_in_13_r <= a_in_13; a_out_13 <= a_out_13_w; b_in_13_r <= b_in_13; b_out_13 <= b_out_13_w;
      a_in_14_r <= a_in_14; a_out_14 <= a_out_14_w; b_in_14_r <= b_in_14; b_out_14 <= b_out_14_w;
      a_in_15_r <= a_in_15; a_out_15 <= a_out_15_w; b_in_15_r <= b_in_15; b_out_15 <= b_out_15_w;
      a_in_16_r <= a_in_16; a_out_16 <= a_out_16_w; b_in_16_r <= b_in_16; b_out_16 <= b_out_16_w;
      a_in_17_r <= a_in_17; a_out_17 <= a_out_17_w; b_in_17_r <= b_in_17; b_out_17 <= b_out_17_w;
      a_in_18_r <= a_in_18; a_out_18 <= a_out_18_w; b_in_18_r <= b_in_18; b_out_18 <= b_out_18_w;
      a_in_19_r <= a_in_19; a_out_19 <= a_out_19_w; b_in_19_r <= b_in_19; b_out_19 <= b_out_19_w;
      a_in_20_r <= a_in_20; a_out_20 <= a_out_20_w; b_in_20_r <= b_in_20; b_out_20 <= b_out_20_w;
      a_in_21_r <= a_in_21; a_out_21 <= a_out_21_w; b_in_21_r <= b_in_21; b_out_21 <= b_out_21_w;
      a_in_22_r <= a_in_22; a_out_22 <= a_out_22_w; b_in_22_r <= b_in_22; b_out_22 <= b_out_22_w;
      a_in_23_r <= a_in_23; a_out_23 <= a_out_23_w; b_in_23_r <= b_in_23; b_out_23 <= b_out_23_w;
      a_in_24_r <= a_in_24; a_out_24 <= a_out_24_w; b_in_24_r <= b_in_24; b_out_24 <= b_out_24_w;
      a_in_25_r <= a_in_25; a_out_25 <= a_out_25_w; b_in_25_r <= b_in_25; b_out_25 <= b_out_25_w;
      a_in_26_r <= a_in_26; a_out_26 <= a_out_26_w; b_in_26_r <= b_in_26; b_out_26 <= b_out_26_w;
      a_in_27_r <= a_in_27; a_out_27 <= a_out_27_w; b_in_27_r <= b_in_27; b_out_27 <= b_out_27_w;
      a_in_28_r <= a_in_28; a_out_28 <= a_out_28_w; b_in_28_r <= b_in_28; b_out_28 <= b_out_28_w;
      a_in_29_r <= a_in_29; a_out_29 <= a_out_29_w; b_in_29_r <= b_in_29; b_out_29 <= b_out_29_w;
      a_in_30_r <= a_in_30; a_out_30 <= a_out_30_w; b_in_30_r <= b_in_30; b_out_30 <= b_out_30_w;
      a_in_31_r <= a_in_31; a_out_31 <= a_out_31_w; b_in_31_r <= b_in_31; b_out_31 <= b_out_31_w;
      a_in_32_r <= a_in_32; a_out_32 <= a_out_32_w; b_in_32_r <= b_in_32; b_out_32 <= b_out_32_w;
    end 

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
      Tw_w33 <= 0;       Tw_w34 <= 0;       Tw_w35 <= 0;       Tw_w36 <= 0;
      Tw_w37 <= 0;       Tw_w38 <= 0;       Tw_w39 <= 0;       Tw_w40 <= 0;
      Tw_w41 <= 0;       Tw_w42 <= 0;       Tw_w43 <= 0;       Tw_w44 <= 0;
      Tw_w45 <= 0;       Tw_w46 <= 0;       Tw_w47 <= 0;       Tw_w48 <= 0;
      Tw_w49 <= 0;       Tw_w50 <= 0;       Tw_w51 <= 0;       Tw_w52 <= 0;
      Tw_w53 <= 0;       Tw_w54 <= 0;       Tw_w55 <= 0;       Tw_w56 <= 0;
      Tw_w57 <= 0;       Tw_w58 <= 0;       Tw_w59 <= 0;       Tw_w60 <= 0;
      Tw_w61 <= 0;       Tw_w62 <= 0;       Tw_w63 <= 0;       Tw_w64 <= 0;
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
      Tw_w33 <= tw_w33;       Tw_w34 <= tw_w34;       Tw_w35 <= tw_w35;       Tw_w36 <= tw_w36;
      Tw_w37 <= tw_w37;       Tw_w38 <= tw_w38;       Tw_w39 <= tw_w39;       Tw_w40 <= tw_w40;
      Tw_w41 <= tw_w41;       Tw_w42 <= tw_w42;       Tw_w43 <= tw_w43;       Tw_w44 <= tw_w44;
      Tw_w45 <= tw_w45;       Tw_w46 <= tw_w46;       Tw_w47 <= tw_w47;       Tw_w48 <= tw_w48;
      Tw_w49 <= tw_w49;       Tw_w50 <= tw_w50;       Tw_w51 <= tw_w51;       Tw_w52 <= tw_w52;
      Tw_w53 <= tw_w53;       Tw_w54 <= tw_w54;       Tw_w55 <= tw_w55;       Tw_w56 <= tw_w56;
      Tw_w57 <= tw_w57;       Tw_w58 <= tw_w58;       Tw_w59 <= tw_w59;       Tw_w60 <= tw_w60;
      Tw_w61 <= tw_w61;       Tw_w62 <= tw_w62;       Tw_w63 <= tw_w63;       Tw_w64 <= tw_w64;
    end

end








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
SC_mod_mul mod_mul_c16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_17_r),.y_mul_in(Tw_w17 ),.z_mul_out(a_out_17_w));
SC_mod_mul mod_mul_c17(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_18_r),.y_mul_in(Tw_w18 ),.z_mul_out(a_out_18_w));
SC_mod_mul mod_mul_c18(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_19_r),.y_mul_in(Tw_w19 ),.z_mul_out(a_out_19_w));
SC_mod_mul mod_mul_c19(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_20_r),.y_mul_in(Tw_w20 ),.z_mul_out(a_out_20_w));
SC_mod_mul mod_mul_c20(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_21_r),.y_mul_in(Tw_w21 ),.z_mul_out(a_out_21_w));
SC_mod_mul mod_mul_c21(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_22_r),.y_mul_in(Tw_w22 ),.z_mul_out(a_out_22_w));
SC_mod_mul mod_mul_c22(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_23_r),.y_mul_in(Tw_w23 ),.z_mul_out(a_out_23_w));
SC_mod_mul mod_mul_c23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_24_r),.y_mul_in(Tw_w24 ),.z_mul_out(a_out_24_w));
SC_mod_mul mod_mul_c24(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_25_r),.y_mul_in(Tw_w25 ),.z_mul_out(a_out_25_w));
SC_mod_mul mod_mul_c25(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_26_r),.y_mul_in(Tw_w26 ),.z_mul_out(a_out_26_w));
SC_mod_mul mod_mul_c26(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_27_r),.y_mul_in(Tw_w27 ),.z_mul_out(a_out_27_w));
SC_mod_mul mod_mul_c27(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_28_r),.y_mul_in(Tw_w28 ),.z_mul_out(a_out_28_w));
SC_mod_mul mod_mul_c28(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_29_r),.y_mul_in(Tw_w29 ),.z_mul_out(a_out_29_w));
SC_mod_mul mod_mul_c29(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_30_r),.y_mul_in(Tw_w30 ),.z_mul_out(a_out_30_w));
SC_mod_mul mod_mul_c30(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_31_r),.y_mul_in(Tw_w31 ),.z_mul_out(a_out_31_w));
SC_mod_mul mod_mul_c31(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_32_r),.y_mul_in(Tw_w32 ),.z_mul_out(a_out_32_w));
SC_mod_mul mod_mul_c32(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_1_r ),.y_mul_in(Tw_w33 ),.z_mul_out(b_out_1_w ));
SC_mod_mul mod_mul_c33(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_2_r ),.y_mul_in(Tw_w34 ),.z_mul_out(b_out_2_w ));
SC_mod_mul mod_mul_c34(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_3_r ),.y_mul_in(Tw_w35 ),.z_mul_out(b_out_3_w ));
SC_mod_mul mod_mul_c35(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_4_r ),.y_mul_in(Tw_w36 ),.z_mul_out(b_out_4_w ));
SC_mod_mul mod_mul_c36(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_5_r ),.y_mul_in(Tw_w37 ),.z_mul_out(b_out_5_w ));
SC_mod_mul mod_mul_c37(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_6_r ),.y_mul_in(Tw_w38 ),.z_mul_out(b_out_6_w ));
SC_mod_mul mod_mul_c38(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_7_r ),.y_mul_in(Tw_w39 ),.z_mul_out(b_out_7_w ));
SC_mod_mul mod_mul_c39(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_8_r ),.y_mul_in(Tw_w40 ),.z_mul_out(b_out_8_w ));
SC_mod_mul mod_mul_c40(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_9_r ),.y_mul_in(Tw_w41 ),.z_mul_out(b_out_9_w ));
SC_mod_mul mod_mul_c41(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_10_r),.y_mul_in(Tw_w42 ),.z_mul_out(b_out_10_w));
SC_mod_mul mod_mul_c42(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_11_r),.y_mul_in(Tw_w43 ),.z_mul_out(b_out_11_w));
SC_mod_mul mod_mul_c43(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_12_r),.y_mul_in(Tw_w44 ),.z_mul_out(b_out_12_w));
SC_mod_mul mod_mul_c44(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_13_r),.y_mul_in(Tw_w45 ),.z_mul_out(b_out_13_w));
SC_mod_mul mod_mul_c45(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_14_r),.y_mul_in(Tw_w46 ),.z_mul_out(b_out_14_w));
SC_mod_mul mod_mul_c46(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_15_r),.y_mul_in(Tw_w47 ),.z_mul_out(b_out_15_w));
SC_mod_mul mod_mul_c47(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_16_r),.y_mul_in(Tw_w48 ),.z_mul_out(b_out_16_w));
SC_mod_mul mod_mul_c48(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_17_r),.y_mul_in(Tw_w49 ),.z_mul_out(b_out_17_w));
SC_mod_mul mod_mul_c49(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_18_r),.y_mul_in(Tw_w50 ),.z_mul_out(b_out_18_w));
SC_mod_mul mod_mul_c50(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_19_r),.y_mul_in(Tw_w51 ),.z_mul_out(b_out_19_w));
SC_mod_mul mod_mul_c51(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_20_r),.y_mul_in(Tw_w52 ),.z_mul_out(b_out_20_w));
SC_mod_mul mod_mul_c52(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_21_r),.y_mul_in(Tw_w53 ),.z_mul_out(b_out_21_w));
SC_mod_mul mod_mul_c53(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_22_r),.y_mul_in(Tw_w54 ),.z_mul_out(b_out_22_w));
SC_mod_mul mod_mul_c54(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_23_r),.y_mul_in(Tw_w55 ),.z_mul_out(b_out_23_w));
SC_mod_mul mod_mul_c55(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_24_r),.y_mul_in(Tw_w56 ),.z_mul_out(b_out_24_w));
SC_mod_mul mod_mul_c56(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_25_r),.y_mul_in(Tw_w57 ),.z_mul_out(b_out_25_w));
SC_mod_mul mod_mul_c57(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_26_r),.y_mul_in(Tw_w58 ),.z_mul_out(b_out_26_w));
SC_mod_mul mod_mul_c58(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_27_r),.y_mul_in(Tw_w59 ),.z_mul_out(b_out_27_w));
SC_mod_mul mod_mul_c59(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_28_r),.y_mul_in(Tw_w60 ),.z_mul_out(b_out_28_w));
SC_mod_mul mod_mul_c60(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_29_r),.y_mul_in(Tw_w61 ),.z_mul_out(b_out_29_w));
SC_mod_mul mod_mul_c61(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_30_r),.y_mul_in(Tw_w62 ),.z_mul_out(b_out_30_w));
SC_mod_mul mod_mul_c62(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_31_r),.y_mul_in(Tw_w63 ),.z_mul_out(b_out_31_w));
SC_mod_mul mod_mul_c63(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_32_r),.y_mul_in(Tw_w64 ),.z_mul_out(b_out_32_w));






endmodule






