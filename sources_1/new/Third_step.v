//`timescale 1ns / 1ps
//`include "Four_step_NTT_parameter.vh"




module Third_step(
input  wire clk                 ,
input  wire rstn                ,
input  wire d1_en               ,
input  wire [1:0] sel               ,
input  wire [`DW-1:0] d1_in_01  ,
input  wire [`DW-1:0] d1_in_02  ,
input  wire [`DW-1:0] d1_in_03  ,
input  wire [`DW-1:0] d1_in_04  ,
input  wire [`DW-1:0] d1_in_05  ,
input  wire [`DW-1:0] d1_in_06  ,
input  wire [`DW-1:0] d1_in_07  ,
input  wire [`DW-1:0] d1_in_08  ,
input  wire [`DW-1:0] d1_in_09  ,
input  wire [`DW-1:0] d1_in_10  ,
input  wire [`DW-1:0] d1_in_11  ,
input  wire [`DW-1:0] d1_in_12  ,
input  wire [`DW-1:0] d1_in_13  ,
input  wire [`DW-1:0] d1_in_14  ,
input  wire [`DW-1:0] d1_in_15  ,
input  wire [`DW-1:0] d1_in_16  ,
input  wire [`DW-1:0] d1_in_17  ,
input  wire [`DW-1:0] d1_in_18  ,
input  wire [`DW-1:0] d1_in_19  ,
input  wire [`DW-1:0] d1_in_20  ,
input  wire [`DW-1:0] d1_in_21  ,
input  wire [`DW-1:0] d1_in_22  ,
input  wire [`DW-1:0] d1_in_23  ,
input  wire [`DW-1:0] d1_in_24  ,
input  wire [`DW-1:0] d1_in_25  ,
input  wire [`DW-1:0] d1_in_26  ,
input  wire [`DW-1:0] d1_in_27  ,
input  wire [`DW-1:0] d1_in_28  ,
input  wire [`DW-1:0] d1_in_29  ,
input  wire [`DW-1:0] d1_in_30  ,
input  wire [`DW-1:0] d1_in_31  ,
input  wire [`DW-1:0] d1_in_32  ,

input  wire [`DW-1:0] d2_in_01  ,
input  wire [`DW-1:0] d2_in_02  ,
input  wire [`DW-1:0] d2_in_03  ,
input  wire [`DW-1:0] d2_in_04  ,
input  wire [`DW-1:0] d2_in_05  ,
input  wire [`DW-1:0] d2_in_06  ,
input  wire [`DW-1:0] d2_in_07  ,
input  wire [`DW-1:0] d2_in_08  ,
input  wire [`DW-1:0] d2_in_09  ,
input  wire [`DW-1:0] d2_in_10  ,
input  wire [`DW-1:0] d2_in_11  ,
input  wire [`DW-1:0] d2_in_12  ,
input  wire [`DW-1:0] d2_in_13  ,
input  wire [`DW-1:0] d2_in_14  ,
input  wire [`DW-1:0] d2_in_15  ,
input  wire [`DW-1:0] d2_in_16  ,
input  wire [`DW-1:0] d2_in_17  ,
input  wire [`DW-1:0] d2_in_18  ,
input  wire [`DW-1:0] d2_in_19  ,
input  wire [`DW-1:0] d2_in_20  ,
input  wire [`DW-1:0] d2_in_21  ,
input  wire [`DW-1:0] d2_in_22  ,
input  wire [`DW-1:0] d2_in_23  ,
input  wire [`DW-1:0] d2_in_24  ,
input  wire [`DW-1:0] d2_in_25  ,
input  wire [`DW-1:0] d2_in_26  ,
input  wire [`DW-1:0] d2_in_27  ,
input  wire [`DW-1:0] d2_in_28  ,
input  wire [`DW-1:0] d2_in_29  ,
input  wire [`DW-1:0] d2_in_30  ,
input  wire [`DW-1:0] d2_in_31  ,
input  wire [`DW-1:0] d2_in_32  ,


output reg  [`DW-1:0] d_out_01 , 
output reg  [`DW-1:0] d_out_02 ,
output reg  [`DW-1:0] d_out_03 ,
output reg  [`DW-1:0] d_out_04 ,
output reg  [`DW-1:0] d_out_05 ,
output reg  [`DW-1:0] d_out_06 ,
output reg  [`DW-1:0] d_out_07 ,
output reg  [`DW-1:0] d_out_08 ,
output reg  [`DW-1:0] d_out_09 ,
output reg  [`DW-1:0] d_out_10 ,
output reg  [`DW-1:0] d_out_11 ,
output reg  [`DW-1:0] d_out_12 ,
output reg  [`DW-1:0] d_out_13 ,
output reg  [`DW-1:0] d_out_14 ,
output reg  [`DW-1:0] d_out_15 ,
output reg  [`DW-1:0] d_out_16 ,
output reg  [`DW-1:0] d_out_17 , 
output reg  [`DW-1:0] d_out_18 ,
output reg  [`DW-1:0] d_out_19 ,
output reg  [`DW-1:0] d_out_20 ,
output reg  [`DW-1:0] d_out_21 ,
output reg  [`DW-1:0] d_out_22 ,
output reg  [`DW-1:0] d_out_23 ,
output reg  [`DW-1:0] d_out_24 ,
output reg  [`DW-1:0] d_out_25 ,
output reg  [`DW-1:0] d_out_26 ,
output reg  [`DW-1:0] d_out_27 ,
output reg  [`DW-1:0] d_out_28 ,
output reg  [`DW-1:0] d_out_29 ,
output reg  [`DW-1:0] d_out_30 ,
output reg  [`DW-1:0] d_out_31 ,
output reg  [`DW-1:0] d_out_32 ,
output reg  [`DW-1:0] d_out_33 ,
output reg  [`DW-1:0] d_out_34 ,
output reg  [`DW-1:0] d_out_35 ,
output reg  [`DW-1:0] d_out_36 ,
output reg  [`DW-1:0] d_out_37 ,
output reg  [`DW-1:0] d_out_38 ,
output reg  [`DW-1:0] d_out_39 ,
output reg  [`DW-1:0] d_out_40 ,
output reg  [`DW-1:0] d_out_41 ,
output reg  [`DW-1:0] d_out_42 ,
output reg  [`DW-1:0] d_out_43 ,
output reg  [`DW-1:0] d_out_44 ,
output reg  [`DW-1:0] d_out_45 ,
output reg  [`DW-1:0] d_out_46 ,
output reg  [`DW-1:0] d_out_47 ,
output reg  [`DW-1:0] d_out_48 ,
output reg  [`DW-1:0] d_out_49 ,
output reg  [`DW-1:0] d_out_50 ,
output reg  [`DW-1:0] d_out_51 ,
output reg  [`DW-1:0] d_out_52 ,
output reg  [`DW-1:0] d_out_53 ,
output reg  [`DW-1:0] d_out_54 ,
output reg  [`DW-1:0] d_out_55 ,
output reg  [`DW-1:0] d_out_56 ,
output reg  [`DW-1:0] d_out_57 ,
output reg  [`DW-1:0] d_out_58 ,
output reg  [`DW-1:0] d_out_59 ,
output reg  [`DW-1:0] d_out_60 ,
output reg  [`DW-1:0] d_out_61 ,
output reg  [`DW-1:0] d_out_62 ,
output reg  [`DW-1:0] d_out_63 ,
output reg  [`DW-1:0] d_out_64 ,
output wire         step3_done 
);



reg [6:0] step3_done_cnt_1 ;
reg step3_done_r1,step3_done_r2;

reg [7:0] step3_done_cnt_2 ;


always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	step3_done_cnt_1 <= 0;  
  else if(step3_done_cnt_1 >= 32) 
	step3_done_cnt_1 <= step3_done_cnt_1;
  else if(d1_en) 
	step3_done_cnt_1 <= step3_done_cnt_1 + 1;	
  else
    step3_done_cnt_1 <= step3_done_cnt_1;  
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	step3_done_cnt_2 <= 0;  
  else if(step3_done_cnt_2 >= 64) 
	step3_done_cnt_2 <= step3_done_cnt_2;
  else if(d1_en) 
	step3_done_cnt_2 <= step3_done_cnt_2 + 1;	
  else
    step3_done_cnt_2 <= step3_done_cnt_2;  
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin  
	  step3_done_r1 <= 0;   
    end		
  else if(step3_done_cnt_1 >= 32) 
    begin
      step3_done_r1 <= 1; 
    end	
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin  
	  step3_done_r2 <= 0;   
    end		
  else if(step3_done_cnt_2 >= 64) 
    begin
      step3_done_r2 <= 1; 
    end	
end

assign  step3_done = (sel[0])  ? step3_done_r1:step3_done_r2;



// 创建3个二维数组，用来存储数据
reg [`DW-1:0] buffer1 [`depth_32-1:0] [`depth_64-1:0];
reg [`DW-1:0] buffer2 [`depth_32-1:0] [`depth_64-1:0];
reg [`DW-1:0] buffer3 [`depth_32-1:0] [`depth_64-1:0];


reg d2_en;

reg [6:0] en_cnt;
reg [7:0] data_cnt;


// 在d1停了之后，必须要延迟64clk，直到把第二个多项式也完整的读出�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	d2_en <= 0;  
  else if(en_cnt == 64) 
	d2_en <= ~d2_en;		
  else
    d2_en <= d2_en;  
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	en_cnt <= 0;  
  else if(d1_en & d2_en) // 停止计数的条件应该是en1和en2同时为高电平
	en_cnt <= 0;	
  else if(d1_en | d2_en) // 计数的条件应该是en1的上升沿
	en_cnt <= en_cnt + 1;	
  else
    en_cnt <= en_cnt;  
end



// 让他计数，然后只取高位作为case的判断条�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	data_cnt <= 0;  
  else if(data_cnt == 8'b10111111) 
	data_cnt <= 0;	
  else if(d1_en | d2_en) 
	data_cnt <= data_cnt + 1;	
  else
    data_cnt <= data_cnt;  
end



// �?3bit用来作为case的判断条件，后面5bit刚好作为循环条件

//reg [5:0] addr1;  // �?大�?? 64
//reg [4:0] addr2;  // �?大�?? 32

//reg  cnt_case_1;
//reg [2:0] cnt_case_2;

wire [5:0] addr1;  // �?大�?? 64
wire [4:0] addr2;  // �?大�?? 32

wire  cnt_case_1;
wire [2:0] cnt_case_2;

//always@(posedge clk or negedge rstn)
//begin
//  if(!rstn) 
//    begin
//	  addr1     <= 0;  
//	  cnt_case_1  <= 0;  
//	  addr2 <= 0;  
//	end
//  else 
//    begin
//	  addr1 <= data_cnt[5:0];
//	   cnt_case_1 <= data_cnt[5]	;
//      cnt_case_2 <= data_cnt[7:5];
//	    addr2 <= data_cnt[4:0]; 
//	end
//end

assign addr1 = data_cnt[5:0];
assign  addr2 = data_cnt[4:0]; 
assign cnt_case_1 = data_cnt[5]	;
assign cnt_case_2 = data_cnt[7:5];



always@(posedge clk )
begin
if(!(&sel[1:0]) )begin
    if(sel[0])begin
    case (cnt_case_1)
          1'd0:
            begin
              buffer1 [0 ]  [addr1]  <= d1_in_01;   
              buffer1 [1 ]  [addr1]  <= d1_in_02;   
              buffer1 [2 ]  [addr1]  <= d1_in_03;   
              buffer1 [3 ]  [addr1]  <= d1_in_04;   
              buffer1 [4 ]  [addr1]  <= d1_in_05;   
              buffer1 [5 ]  [addr1]  <= d1_in_06;   
              buffer1 [6 ]  [addr1]  <= d1_in_07;   
              buffer1 [7 ]  [addr1]  <= d1_in_08;   
              buffer1 [8 ]  [addr1]  <= d1_in_09;   
              buffer1 [9 ]  [addr1]  <= d1_in_10;   
              buffer1 [10]  [addr1]  <= d1_in_11;   
              buffer1 [11]  [addr1]  <= d1_in_12;   
              buffer1 [12]  [addr1]  <= d1_in_13;   
              buffer1 [13]  [addr1]  <= d1_in_14;   
              buffer1 [14]  [addr1]  <= d1_in_15;   
              buffer1 [15]  [addr1]  <= d1_in_16;   
              buffer1 [16]  [addr1]  <= d1_in_17;   
              buffer1 [17]  [addr1]  <= d1_in_18;   
              buffer1 [18]  [addr1]  <= d1_in_19;   
              buffer1 [19]  [addr1]  <= d1_in_20;   
              buffer1 [20]  [addr1]  <= d1_in_21;   
              buffer1 [21]  [addr1]  <= d1_in_22;   
              buffer1 [22]  [addr1]  <= d1_in_23;   
              buffer1 [23]  [addr1]  <= d1_in_24;   
              buffer1 [24]  [addr1]  <= d1_in_25;   
              buffer1 [25]  [addr1]  <= d1_in_26;   
              buffer1 [26]  [addr1]  <= d1_in_27;   
              buffer1 [27]  [addr1]  <= d1_in_28;   
              buffer1 [28]  [addr1]  <= d1_in_29;   
              buffer1 [29]  [addr1]  <= d1_in_30;   
              buffer1 [30]  [addr1]  <= d1_in_31;   
              buffer1 [31]  [addr1]  <= d1_in_32;  
               
              buffer2 [0 ]  [addr1]  <= d2_in_01;   
              buffer2 [1 ]  [addr1]  <= d2_in_02;   
              buffer2 [2 ]  [addr1]  <= d2_in_03;   
              buffer2 [3 ]  [addr1]  <= d2_in_04;   
              buffer2 [4 ]  [addr1]  <= d2_in_05;   
              buffer2 [5 ]  [addr1]  <= d2_in_06;   
              buffer2 [6 ]  [addr1]  <= d2_in_07;   
              buffer2 [7 ]  [addr1]  <= d2_in_08;   
              buffer2 [8 ]  [addr1]  <= d2_in_09;   
              buffer2 [9 ]  [addr1]  <= d2_in_10;   
              buffer2 [10]  [addr1]  <= d2_in_11;   
              buffer2 [11]  [addr1]  <= d2_in_12;   
              buffer2 [12]  [addr1]  <= d2_in_13;   
              buffer2 [13]  [addr1]  <= d2_in_14;   
              buffer2 [14]  [addr1]  <= d2_in_15;   
              buffer2 [15]  [addr1]  <= d2_in_16;   
              buffer2 [16]  [addr1]  <= d2_in_17;   
              buffer2 [17]  [addr1]  <= d2_in_18;   
              buffer2 [18]  [addr1]  <= d2_in_19;   
              buffer2 [19]  [addr1]  <= d2_in_20;   
              buffer2 [20]  [addr1]  <= d2_in_21;   
              buffer2 [21]  [addr1]  <= d2_in_22;   
              buffer2 [22]  [addr1]  <= d2_in_23;   
              buffer2 [23]  [addr1]  <= d2_in_24;   
              buffer2 [24]  [addr1]  <= d2_in_25;   
              buffer2 [25]  [addr1]  <= d2_in_26;   
              buffer2 [26]  [addr1]  <= d2_in_27;   
              buffer2 [27]  [addr1]  <= d2_in_28;   
              buffer2 [28]  [addr1]  <= d2_in_29;   
              buffer2 [29]  [addr1]  <= d2_in_30;   
              buffer2 [30]  [addr1]  <= d2_in_31;   
              buffer2 [31]  [addr1]  <= d2_in_32;   
              
              
            d_out_01 <=  buffer1 [addr2]  [32] ;
            d_out_02 <=  buffer1 [addr2]  [33] ;
            d_out_03 <=  buffer1 [addr2]  [34] ;
            d_out_04 <=  buffer1 [addr2]  [35] ;
            d_out_05 <=  buffer1 [addr2]  [36] ;
            d_out_06 <=  buffer1 [addr2]  [37] ;
            d_out_07 <=  buffer1 [addr2]  [38] ;
            d_out_08 <=  buffer1 [addr2]  [39] ;
            d_out_09 <=  buffer1 [addr2]  [40] ;
            d_out_10 <=  buffer1 [addr2]  [41] ;
            d_out_11 <=  buffer1 [addr2]  [42] ;
            d_out_12 <=  buffer1 [addr2]  [43] ;
            d_out_13 <=  buffer1 [addr2]  [44] ;
            d_out_14 <=  buffer1 [addr2]  [45] ;
            d_out_15 <=  buffer1 [addr2]  [46] ;
            d_out_16 <=  buffer1 [addr2]  [47] ;
            d_out_17 <=  buffer1 [addr2]  [48] ;
            d_out_18 <=  buffer1 [addr2]  [49] ;
            d_out_19 <=  buffer1 [addr2]  [50] ;
            d_out_20 <=  buffer1 [addr2]  [51] ;
            d_out_21 <=  buffer1 [addr2]  [52] ;
            d_out_22 <=  buffer1 [addr2]  [53] ;
            d_out_23 <=  buffer1 [addr2]  [54] ;
            d_out_24 <=  buffer1 [addr2]  [55] ;
            d_out_25 <=  buffer1 [addr2]  [56] ;
            d_out_26 <=  buffer1 [addr2]  [57] ;
            d_out_27 <=  buffer1 [addr2]  [58] ;
            d_out_28 <=  buffer1 [addr2]  [59] ;
            d_out_29 <=  buffer1 [addr2]  [60] ;
            d_out_30 <=  buffer1 [addr2]  [61] ;
            d_out_31 <=  buffer1 [addr2]  [62] ;
            d_out_32 <=  buffer1 [addr2]  [63] ;
               
            d_out_33 <=  buffer2 [addr2]  [32] ;
            d_out_34 <=  buffer2 [addr2]  [33] ;
            d_out_35 <=  buffer2 [addr2]  [34] ;
            d_out_36 <=  buffer2 [addr2]  [35] ;
            d_out_37 <=  buffer2 [addr2]  [36] ;
            d_out_38 <=  buffer2 [addr2]  [37] ;
            d_out_39 <=  buffer2 [addr2]  [38] ;
            d_out_40 <=  buffer2 [addr2]  [39] ;
            d_out_41 <=  buffer2 [addr2]  [40] ;
            d_out_42 <=  buffer2 [addr2]  [41] ;
            d_out_43 <=  buffer2 [addr2]  [42] ;
            d_out_44 <=  buffer2 [addr2]  [43] ;
            d_out_45 <=  buffer2 [addr2]  [44] ;
            d_out_46 <=  buffer2 [addr2]  [45] ;
            d_out_47 <=  buffer2 [addr2]  [46] ;
            d_out_48 <=  buffer2 [addr2]  [47] ;
            d_out_49 <=  buffer2 [addr2]  [48] ;
            d_out_50 <=  buffer2 [addr2]  [49] ;
            d_out_51 <=  buffer2 [addr2]  [50] ;
            d_out_52 <=  buffer2 [addr2]  [51] ;
            d_out_53 <=  buffer2 [addr2]  [52] ;
            d_out_54 <=  buffer2 [addr2]  [53] ;
            d_out_55 <=  buffer2 [addr2]  [54] ;
            d_out_56 <=  buffer2 [addr2]  [55] ;
            d_out_57 <=  buffer2 [addr2]  [56] ;
            d_out_58 <=  buffer2 [addr2]  [57] ;
            d_out_59 <=  buffer2 [addr2]  [58] ;
            d_out_60 <=  buffer2 [addr2]  [59] ;
            d_out_61 <=  buffer2 [addr2]  [60] ;
            d_out_62 <=  buffer2 [addr2]  [61] ;
            d_out_63 <=  buffer2 [addr2]  [62] ;
            d_out_64 <=  buffer2 [addr2]  [63] ;
              
           
            end                                                               
          1'd1:                                                               
            begin                                                             
              buffer1 [0 ]  [addr1]  <= d1_in_01;   
              buffer1 [1 ]  [addr1]  <= d1_in_02;   
              buffer1 [2 ]  [addr1]  <= d1_in_03;   
              buffer1 [3 ]  [addr1]  <= d1_in_04;   
              buffer1 [4 ]  [addr1]  <= d1_in_05;   
              buffer1 [5 ]  [addr1]  <= d1_in_06;   
              buffer1 [6 ]  [addr1]  <= d1_in_07;   
              buffer1 [7 ]  [addr1]  <= d1_in_08;   
              buffer1 [8 ]  [addr1]  <= d1_in_09;   
              buffer1 [9 ]  [addr1]  <= d1_in_10;   
              buffer1 [10]  [addr1]  <= d1_in_11;   
              buffer1 [11]  [addr1]  <= d1_in_12;   
              buffer1 [12]  [addr1]  <= d1_in_13;   
              buffer1 [13]  [addr1]  <= d1_in_14;   
              buffer1 [14]  [addr1]  <= d1_in_15;   
              buffer1 [15]  [addr1]  <= d1_in_16;   
              buffer1 [16]  [addr1]  <= d1_in_17;   
              buffer1 [17]  [addr1]  <= d1_in_18;   
              buffer1 [18]  [addr1]  <= d1_in_19;   
              buffer1 [19]  [addr1]  <= d1_in_20;   
              buffer1 [20]  [addr1]  <= d1_in_21;   
              buffer1 [21]  [addr1]  <= d1_in_22;   
              buffer1 [22]  [addr1]  <= d1_in_23;   
              buffer1 [23]  [addr1]  <= d1_in_24;   
              buffer1 [24]  [addr1]  <= d1_in_25;   
              buffer1 [25]  [addr1]  <= d1_in_26;   
              buffer1 [26]  [addr1]  <= d1_in_27;   
              buffer1 [27]  [addr1]  <= d1_in_28;   
              buffer1 [28]  [addr1]  <= d1_in_29;   
              buffer1 [29]  [addr1]  <= d1_in_30;   
              buffer1 [30]  [addr1]  <= d1_in_31;   
              buffer1 [31]  [addr1]  <= d1_in_32;  
               
              buffer2 [0 ]  [addr1]  <= d2_in_01;   
              buffer2 [1 ]  [addr1]  <= d2_in_02;   
              buffer2 [2 ]  [addr1]  <= d2_in_03;   
              buffer2 [3 ]  [addr1]  <= d2_in_04;   
              buffer2 [4 ]  [addr1]  <= d2_in_05;   
              buffer2 [5 ]  [addr1]  <= d2_in_06;   
              buffer2 [6 ]  [addr1]  <= d2_in_07;   
              buffer2 [7 ]  [addr1]  <= d2_in_08;   
              buffer2 [8 ]  [addr1]  <= d2_in_09;   
              buffer2 [9 ]  [addr1]  <= d2_in_10;   
              buffer2 [10]  [addr1]  <= d2_in_11;   
              buffer2 [11]  [addr1]  <= d2_in_12;   
              buffer2 [12]  [addr1]  <= d2_in_13;   
              buffer2 [13]  [addr1]  <= d2_in_14;   
              buffer2 [14]  [addr1]  <= d2_in_15;   
              buffer2 [15]  [addr1]  <= d2_in_16;   
              buffer2 [16]  [addr1]  <= d2_in_17;   
              buffer2 [17]  [addr1]  <= d2_in_18;   
              buffer2 [18]  [addr1]  <= d2_in_19;   
              buffer2 [19]  [addr1]  <= d2_in_20;   
              buffer2 [20]  [addr1]  <= d2_in_21;   
              buffer2 [21]  [addr1]  <= d2_in_22;   
              buffer2 [22]  [addr1]  <= d2_in_23;   
              buffer2 [23]  [addr1]  <= d2_in_24;   
              buffer2 [24]  [addr1]  <= d2_in_25;   
              buffer2 [25]  [addr1]  <= d2_in_26;   
              buffer2 [26]  [addr1]  <= d2_in_27;   
              buffer2 [27]  [addr1]  <= d2_in_28;   
              buffer2 [28]  [addr1]  <= d2_in_29;   
              buffer2 [29]  [addr1]  <= d2_in_30;   
              buffer2 [30]  [addr1]  <= d2_in_31;   
              buffer2 [31]  [addr1]  <= d2_in_32;   
              
              
            d_out_01 <=  buffer1 [addr2]  [0 ] ;
            d_out_02 <=  buffer1 [addr2]  [1 ] ;
            d_out_03 <=  buffer1 [addr2]  [2 ] ;
            d_out_04 <=  buffer1 [addr2]  [3 ] ;
            d_out_05 <=  buffer1 [addr2]  [4 ] ;
            d_out_06 <=  buffer1 [addr2]  [5 ] ;
            d_out_07 <=  buffer1 [addr2]  [6 ] ;
            d_out_08 <=  buffer1 [addr2]  [7 ] ;
            d_out_09 <=  buffer1 [addr2]  [8 ] ;
            d_out_10 <=  buffer1 [addr2]  [9 ] ;
            d_out_11 <=  buffer1 [addr2]  [10] ;
            d_out_12 <=  buffer1 [addr2]  [11] ;
            d_out_13 <=  buffer1 [addr2]  [12] ;
            d_out_14 <=  buffer1 [addr2]  [13] ;
            d_out_15 <=  buffer1 [addr2]  [14] ;
            d_out_16 <=  buffer1 [addr2]  [15] ;
            d_out_17 <=  buffer1 [addr2]  [16] ;
            d_out_18 <=  buffer1 [addr2]  [17] ;
            d_out_19 <=  buffer1 [addr2]  [18] ;
            d_out_20 <=  buffer1 [addr2]  [19] ;
            d_out_21 <=  buffer1 [addr2]  [20] ;
            d_out_22 <=  buffer1 [addr2]  [21] ;
            d_out_23 <=  buffer1 [addr2]  [22] ;
            d_out_24 <=  buffer1 [addr2]  [23] ;
            d_out_25 <=  buffer1 [addr2]  [24] ;
            d_out_26 <=  buffer1 [addr2]  [25] ;
            d_out_27 <=  buffer1 [addr2]  [26] ;
            d_out_28 <=  buffer1 [addr2]  [27] ;
            d_out_29 <=  buffer1 [addr2]  [28] ;
            d_out_30 <=  buffer1 [addr2]  [29] ;
            d_out_31 <=  buffer1 [addr2]  [30] ;
            d_out_32 <=  buffer1 [addr2]  [31] ;
               
            d_out_33 <=  buffer2 [addr2]  [0 ] ;
            d_out_34 <=  buffer2 [addr2]  [1 ] ;
            d_out_35 <=  buffer2 [addr2]  [2 ] ;
            d_out_36 <=  buffer2 [addr2]  [3 ] ;
            d_out_37 <=  buffer2 [addr2]  [4 ] ;
            d_out_38 <=  buffer2 [addr2]  [5 ] ;
            d_out_39 <=  buffer2 [addr2]  [6 ] ;
            d_out_40 <=  buffer2 [addr2]  [7 ] ;
            d_out_41 <=  buffer2 [addr2]  [8 ] ;
            d_out_42 <=  buffer2 [addr2]  [9 ] ;
            d_out_43 <=  buffer2 [addr2]  [10] ;
            d_out_44 <=  buffer2 [addr2]  [11] ;
            d_out_45 <=  buffer2 [addr2]  [12] ;
            d_out_46 <=  buffer2 [addr2]  [13] ;
            d_out_47 <=  buffer2 [addr2]  [14] ;
            d_out_48 <=  buffer2 [addr2]  [15] ;
            d_out_49 <=  buffer2 [addr2]  [16] ;
            d_out_50 <=  buffer2 [addr2]  [17] ;
            d_out_51 <=  buffer2 [addr2]  [18] ;
            d_out_52 <=  buffer2 [addr2]  [19] ;
            d_out_53 <=  buffer2 [addr2]  [20] ;
            d_out_54 <=  buffer2 [addr2]  [21] ;
            d_out_55 <=  buffer2 [addr2]  [22] ;
            d_out_56 <=  buffer2 [addr2]  [23] ;
            d_out_57 <=  buffer2 [addr2]  [24] ;
            d_out_58 <=  buffer2 [addr2]  [25] ;
            d_out_59 <=  buffer2 [addr2]  [26] ;
            d_out_60 <=  buffer2 [addr2]  [27] ;
            d_out_61 <=  buffer2 [addr2]  [28] ;
            d_out_62 <=  buffer2 [addr2]  [29] ;
            d_out_63 <=  buffer2 [addr2]  [30] ;
            d_out_64 <=  buffer2 [addr2]  [31] ;
            end 
            default  :             
            begin               
              buffer1 [0 ]  [addr1]  <= 0;   d_out_01 <=  0 ;
              buffer1 [1 ]  [addr1]  <= 0;   d_out_02 <=  0 ;
              buffer1 [2 ]  [addr1]  <= 0;   d_out_03 <=  0 ;
              buffer1 [3 ]  [addr1]  <= 0;   d_out_04 <=  0 ;
              buffer1 [4 ]  [addr1]  <= 0;   d_out_05 <=  0 ;
              buffer1 [5 ]  [addr1]  <= 0;   d_out_06 <=  0 ;
              buffer1 [6 ]  [addr1]  <= 0;   d_out_07 <=  0 ;
              buffer1 [7 ]  [addr1]  <= 0;   d_out_08 <=  0 ;
              buffer1 [8 ]  [addr1]  <= 0;   d_out_09 <=  0 ;
              buffer1 [9 ]  [addr1]  <= 0;   d_out_10 <=  0 ;
              buffer1 [10]  [addr1]  <= 0;   d_out_11 <=  0 ;
              buffer1 [11]  [addr1]  <= 0;   d_out_12 <=  0 ;
              buffer1 [12]  [addr1]  <= 0;   d_out_13 <=  0 ;
              buffer1 [13]  [addr1]  <= 0;   d_out_14 <=  0 ;
              buffer1 [14]  [addr1]  <= 0;   d_out_15 <=  0 ;
              buffer1 [15]  [addr1]  <= 0;   d_out_16 <=  0 ;
              buffer1 [16]  [addr1]  <= 0;   d_out_17 <=  0 ;
              buffer1 [17]  [addr1]  <= 0;   d_out_18 <=  0 ;
              buffer1 [18]  [addr1]  <= 0;   d_out_19 <=  0 ;
              buffer1 [19]  [addr1]  <= 0;   d_out_20 <=  0 ;
              buffer1 [20]  [addr1]  <= 0;   d_out_21 <=  0 ;
              buffer1 [21]  [addr1]  <= 0;   d_out_22 <=  0 ;
              buffer1 [22]  [addr1]  <= 0;   d_out_23 <=  0 ;
              buffer1 [23]  [addr1]  <= 0;   d_out_24 <=  0 ;
              buffer1 [24]  [addr1]  <= 0;   d_out_25 <=  0 ;
              buffer1 [25]  [addr1]  <= 0;   d_out_26 <=  0 ;
              buffer1 [26]  [addr1]  <= 0;   d_out_27 <=  0 ;
              buffer1 [27]  [addr1]  <= 0;   d_out_28 <=  0 ;
              buffer1 [28]  [addr1]  <= 0;   d_out_29 <=  0 ;
              buffer1 [29]  [addr1]  <= 0;   d_out_30 <=  0 ;
              buffer1 [30]  [addr1]  <= 0;   d_out_31 <=  0 ;
              buffer1 [31]  [addr1]  <= 0;   d_out_32 <=  0 ;
              buffer2 [0 ]  [addr1]  <= 0;   d_out_33 <=  0 ;
              buffer2 [1 ]  [addr1]  <= 0;   d_out_34 <=  0 ;
              buffer2 [2 ]  [addr1]  <= 0;   d_out_35 <=  0 ;
              buffer2 [3 ]  [addr1]  <= 0;   d_out_36 <=  0 ;
              buffer2 [4 ]  [addr1]  <= 0;   d_out_37 <=  0 ;
              buffer2 [5 ]  [addr1]  <= 0;   d_out_38 <=  0 ;
              buffer2 [6 ]  [addr1]  <= 0;   d_out_39 <=  0 ;
              buffer2 [7 ]  [addr1]  <= 0;   d_out_40 <=  0 ;
              buffer2 [8 ]  [addr1]  <= 0;   d_out_41 <=  0 ;
              buffer2 [9 ]  [addr1]  <= 0;   d_out_42 <=  0 ;
              buffer2 [10]  [addr1]  <= 0;   d_out_43 <=  0 ;
              buffer2 [11]  [addr1]  <= 0;   d_out_44 <=  0 ;
              buffer2 [12]  [addr1]  <= 0;   d_out_45 <=  0 ;
              buffer2 [13]  [addr1]  <= 0;   d_out_46 <=  0 ;
              buffer2 [14]  [addr1]  <= 0;   d_out_47 <=  0 ;
              buffer2 [15]  [addr1]  <= 0;   d_out_48 <=  0 ;
              buffer2 [16]  [addr1]  <= 0;   d_out_49 <=  0 ;
              buffer2 [17]  [addr1]  <= 0;   d_out_50 <=  0 ;
              buffer2 [18]  [addr1]  <= 0;   d_out_51 <=  0 ;
              buffer2 [19]  [addr1]  <= 0;   d_out_52 <=  0 ;
              buffer2 [20]  [addr1]  <= 0;   d_out_53 <=  0 ;
              buffer2 [21]  [addr1]  <= 0;   d_out_54 <=  0 ;
              buffer2 [22]  [addr1]  <= 0;   d_out_55 <=  0 ;
              buffer2 [23]  [addr1]  <= 0;   d_out_56 <=  0 ;
              buffer2 [24]  [addr1]  <= 0;   d_out_57 <=  0 ;
              buffer2 [25]  [addr1]  <= 0;   d_out_58 <=  0 ;
              buffer2 [26]  [addr1]  <= 0;   d_out_59 <=  0 ;
              buffer2 [27]  [addr1]  <= 0;   d_out_60 <=  0 ;
              buffer2 [28]  [addr1]  <= 0;   d_out_61 <=  0 ;
              buffer2 [29]  [addr1]  <= 0;   d_out_62 <=  0 ;
              buffer2 [30]  [addr1]  <= 0;   d_out_63 <=  0 ;
              buffer2 [31]  [addr1]  <= 0;   d_out_64 <=  0 ;
              buffer3 [0 ]  [addr1]  <= 0; 
              buffer3 [1 ]  [addr1]  <= 0; 
              buffer3 [2 ]  [addr1]  <= 0; 
              buffer3 [3 ]  [addr1]  <= 0; 
              buffer3 [4 ]  [addr1]  <= 0; 
              buffer3 [5 ]  [addr1]  <= 0; 
              buffer3 [6 ]  [addr1]  <= 0; 
              buffer3 [7 ]  [addr1]  <= 0; 
              buffer3 [8 ]  [addr1]  <= 0; 
              buffer3 [9 ]  [addr1]  <= 0; 
              buffer3 [10]  [addr1]  <= 0; 
              buffer3 [11]  [addr1]  <= 0; 
              buffer3 [12]  [addr1]  <= 0; 
              buffer3 [13]  [addr1]  <= 0; 
              buffer3 [14]  [addr1]  <= 0; 
              buffer3 [15]  [addr1]  <= 0; 
              buffer3 [16]  [addr1]  <= 0; 
              buffer3 [17]  [addr1]  <= 0; 
              buffer3 [18]  [addr1]  <= 0; 
              buffer3 [19]  [addr1]  <= 0; 
              buffer3 [20]  [addr1]  <= 0; 
              buffer3 [21]  [addr1]  <= 0; 
              buffer3 [22]  [addr1]  <= 0; 
              buffer3 [23]  [addr1]  <= 0; 
              buffer3 [24]  [addr1]  <= 0; 
              buffer3 [25]  [addr1]  <= 0; 
              buffer3 [26]  [addr1]  <= 0; 
              buffer3 [27]  [addr1]  <= 0; 
              buffer3 [28]  [addr1]  <= 0; 
              buffer3 [29]  [addr1]  <= 0; 
              buffer3 [30]  [addr1]  <= 0; 
              buffer3 [31]  [addr1]  <= 0; 
            end 
          endcase   
    end
      else if(d1_en | d2_en) // 只要有一个有效就要接�?�?
        begin
          case (cnt_case_2)
          3'd0:
            begin
              buffer1 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer2 [addr2]  [0 ] ;
              buffer1 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer2 [addr2]  [1 ] ;
              buffer1 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer2 [addr2]  [2 ] ;
              buffer1 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer2 [addr2]  [3 ] ;
              buffer1 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer2 [addr2]  [4 ] ;
              buffer1 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer2 [addr2]  [5 ] ;
              buffer1 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer2 [addr2]  [6 ] ;
              buffer1 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer2 [addr2]  [7 ] ;
              buffer1 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer2 [addr2]  [8 ] ;
              buffer1 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer2 [addr2]  [9 ] ;
              buffer1 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer2 [addr2]  [10] ;
              buffer1 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer2 [addr2]  [11] ;
              buffer1 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer2 [addr2]  [12] ;
              buffer1 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer2 [addr2]  [13] ;
              buffer1 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer2 [addr2]  [14] ;
              buffer1 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer2 [addr2]  [15] ;
              buffer1 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer2 [addr2]  [16] ;
              buffer1 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer2 [addr2]  [17] ;
              buffer1 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer2 [addr2]  [18] ;
              buffer1 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer2 [addr2]  [19] ;
              buffer1 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer2 [addr2]  [20] ;
              buffer1 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer2 [addr2]  [21] ;
              buffer1 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer2 [addr2]  [22] ;
              buffer1 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer2 [addr2]  [23] ;
              buffer1 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer2 [addr2]  [24] ;
              buffer1 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer2 [addr2]  [25] ;
              buffer1 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer2 [addr2]  [26] ;
              buffer1 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer2 [addr2]  [27] ;
              buffer1 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer2 [addr2]  [28] ;
              buffer1 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer2 [addr2]  [29] ;
              buffer1 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer2 [addr2]  [30] ;
              buffer1 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer2 [addr2]  [31] ;
              buffer3 [0 ]  [addr1+32]  <= d2_in_01;   d_out_33 <=  buffer2 [addr2]  [32] ;
              buffer3 [1 ]  [addr1+32]  <= d2_in_02;   d_out_34 <=  buffer2 [addr2]  [33] ;
              buffer3 [2 ]  [addr1+32]  <= d2_in_03;   d_out_35 <=  buffer2 [addr2]  [34] ;
              buffer3 [3 ]  [addr1+32]  <= d2_in_04;   d_out_36 <=  buffer2 [addr2]  [35] ;
              buffer3 [4 ]  [addr1+32]  <= d2_in_05;   d_out_37 <=  buffer2 [addr2]  [36] ;
              buffer3 [5 ]  [addr1+32]  <= d2_in_06;   d_out_38 <=  buffer2 [addr2]  [37] ;
              buffer3 [6 ]  [addr1+32]  <= d2_in_07;   d_out_39 <=  buffer2 [addr2]  [38] ;
              buffer3 [7 ]  [addr1+32]  <= d2_in_08;   d_out_40 <=  buffer2 [addr2]  [39] ;
              buffer3 [8 ]  [addr1+32]  <= d2_in_09;   d_out_41 <=  buffer2 [addr2]  [40] ;
              buffer3 [9 ]  [addr1+32]  <= d2_in_10;   d_out_42 <=  buffer2 [addr2]  [41] ;
              buffer3 [10]  [addr1+32]  <= d2_in_11;   d_out_43 <=  buffer2 [addr2]  [42] ;
              buffer3 [11]  [addr1+32]  <= d2_in_12;   d_out_44 <=  buffer2 [addr2]  [43] ;
              buffer3 [12]  [addr1+32]  <= d2_in_13;   d_out_45 <=  buffer2 [addr2]  [44] ;
              buffer3 [13]  [addr1+32]  <= d2_in_14;   d_out_46 <=  buffer2 [addr2]  [45] ;
              buffer3 [14]  [addr1+32]  <= d2_in_15;   d_out_47 <=  buffer2 [addr2]  [46] ;
              buffer3 [15]  [addr1+32]  <= d2_in_16;   d_out_48 <=  buffer2 [addr2]  [47] ;
              buffer3 [16]  [addr1+32]  <= d2_in_17;   d_out_49 <=  buffer2 [addr2]  [48] ;
              buffer3 [17]  [addr1+32]  <= d2_in_18;   d_out_50 <=  buffer2 [addr2]  [49] ;
              buffer3 [18]  [addr1+32]  <= d2_in_19;   d_out_51 <=  buffer2 [addr2]  [50] ;
              buffer3 [19]  [addr1+32]  <= d2_in_20;   d_out_52 <=  buffer2 [addr2]  [51] ;
              buffer3 [20]  [addr1+32]  <= d2_in_21;   d_out_53 <=  buffer2 [addr2]  [52] ;
              buffer3 [21]  [addr1+32]  <= d2_in_22;   d_out_54 <=  buffer2 [addr2]  [53] ;
              buffer3 [22]  [addr1+32]  <= d2_in_23;   d_out_55 <=  buffer2 [addr2]  [54] ;
              buffer3 [23]  [addr1+32]  <= d2_in_24;   d_out_56 <=  buffer2 [addr2]  [55] ;
              buffer3 [24]  [addr1+32]  <= d2_in_25;   d_out_57 <=  buffer2 [addr2]  [56] ;
              buffer3 [25]  [addr1+32]  <= d2_in_26;   d_out_58 <=  buffer2 [addr2]  [57] ;
              buffer3 [26]  [addr1+32]  <= d2_in_27;   d_out_59 <=  buffer2 [addr2]  [58] ;
              buffer3 [27]  [addr1+32]  <= d2_in_28;   d_out_60 <=  buffer2 [addr2]  [59] ;
              buffer3 [28]  [addr1+32]  <= d2_in_29;   d_out_61 <=  buffer2 [addr2]  [60] ;
              buffer3 [29]  [addr1+32]  <= d2_in_30;   d_out_62 <=  buffer2 [addr2]  [61] ;
              buffer3 [30]  [addr1+32]  <= d2_in_31;   d_out_63 <=  buffer2 [addr2]  [62] ;
              buffer3 [31]  [addr1+32]  <= d2_in_32;   d_out_64 <=  buffer2 [addr2]  [63] ;
            end                                                               
          3'd1:                                                               
            begin                                                             
              buffer1 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer3 [addr2]  [0 ] ;
              buffer1 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer3 [addr2]  [1 ] ;
              buffer1 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer3 [addr2]  [2 ] ;
              buffer1 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer3 [addr2]  [3 ] ;
              buffer1 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer3 [addr2]  [4 ] ;
              buffer1 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer3 [addr2]  [5 ] ;
              buffer1 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer3 [addr2]  [6 ] ;
              buffer1 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer3 [addr2]  [7 ] ;
              buffer1 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer3 [addr2]  [8 ] ;
              buffer1 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer3 [addr2]  [9 ] ;
              buffer1 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer3 [addr2]  [10] ;
              buffer1 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer3 [addr2]  [11] ;
              buffer1 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer3 [addr2]  [12] ;
              buffer1 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer3 [addr2]  [13] ;
              buffer1 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer3 [addr2]  [14] ;
              buffer1 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer3 [addr2]  [15] ;
              buffer1 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer3 [addr2]  [16] ;
              buffer1 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer3 [addr2]  [17] ;
              buffer1 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer3 [addr2]  [18] ;
              buffer1 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer3 [addr2]  [19] ;
              buffer1 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer3 [addr2]  [20] ;
              buffer1 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer3 [addr2]  [21] ;
              buffer1 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer3 [addr2]  [22] ;
              buffer1 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer3 [addr2]  [23] ;
              buffer1 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer3 [addr2]  [24] ;
              buffer1 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer3 [addr2]  [25] ;
              buffer1 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer3 [addr2]  [26] ;
              buffer1 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer3 [addr2]  [27] ;
              buffer1 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer3 [addr2]  [28] ;
              buffer1 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer3 [addr2]  [29] ;
              buffer1 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer3 [addr2]  [30] ;
              buffer1 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer3 [addr2]  [31] ;
              buffer2 [0 ]  [addr1-32]  <= d2_in_01;   d_out_33 <=  buffer3 [addr2]  [32] ;
              buffer2 [1 ]  [addr1-32]  <= d2_in_02;   d_out_34 <=  buffer3 [addr2]  [33] ;
              buffer2 [2 ]  [addr1-32]  <= d2_in_03;   d_out_35 <=  buffer3 [addr2]  [34] ;
              buffer2 [3 ]  [addr1-32]  <= d2_in_04;   d_out_36 <=  buffer3 [addr2]  [35] ;
              buffer2 [4 ]  [addr1-32]  <= d2_in_05;   d_out_37 <=  buffer3 [addr2]  [36] ;
              buffer2 [5 ]  [addr1-32]  <= d2_in_06;   d_out_38 <=  buffer3 [addr2]  [37] ;
              buffer2 [6 ]  [addr1-32]  <= d2_in_07;   d_out_39 <=  buffer3 [addr2]  [38] ;
              buffer2 [7 ]  [addr1-32]  <= d2_in_08;   d_out_40 <=  buffer3 [addr2]  [39] ;
              buffer2 [8 ]  [addr1-32]  <= d2_in_09;   d_out_41 <=  buffer3 [addr2]  [40] ;
              buffer2 [9 ]  [addr1-32]  <= d2_in_10;   d_out_42 <=  buffer3 [addr2]  [41] ;
              buffer2 [10]  [addr1-32]  <= d2_in_11;   d_out_43 <=  buffer3 [addr2]  [42] ;
              buffer2 [11]  [addr1-32]  <= d2_in_12;   d_out_44 <=  buffer3 [addr2]  [43] ;
              buffer2 [12]  [addr1-32]  <= d2_in_13;   d_out_45 <=  buffer3 [addr2]  [44] ;
              buffer2 [13]  [addr1-32]  <= d2_in_14;   d_out_46 <=  buffer3 [addr2]  [45] ;
              buffer2 [14]  [addr1-32]  <= d2_in_15;   d_out_47 <=  buffer3 [addr2]  [46] ;
              buffer2 [15]  [addr1-32]  <= d2_in_16;   d_out_48 <=  buffer3 [addr2]  [47] ;
              buffer2 [16]  [addr1-32]  <= d2_in_17;   d_out_49 <=  buffer3 [addr2]  [48] ;
              buffer2 [17]  [addr1-32]  <= d2_in_18;   d_out_50 <=  buffer3 [addr2]  [49] ;
              buffer2 [18]  [addr1-32]  <= d2_in_19;   d_out_51 <=  buffer3 [addr2]  [50] ;
              buffer2 [19]  [addr1-32]  <= d2_in_20;   d_out_52 <=  buffer3 [addr2]  [51] ;
              buffer2 [20]  [addr1-32]  <= d2_in_21;   d_out_53 <=  buffer3 [addr2]  [52] ;
              buffer2 [21]  [addr1-32]  <= d2_in_22;   d_out_54 <=  buffer3 [addr2]  [53] ;
              buffer2 [22]  [addr1-32]  <= d2_in_23;   d_out_55 <=  buffer3 [addr2]  [54] ;
              buffer2 [23]  [addr1-32]  <= d2_in_24;   d_out_56 <=  buffer3 [addr2]  [55] ;
              buffer2 [24]  [addr1-32]  <= d2_in_25;   d_out_57 <=  buffer3 [addr2]  [56] ;
              buffer2 [25]  [addr1-32]  <= d2_in_26;   d_out_58 <=  buffer3 [addr2]  [57] ;
              buffer2 [26]  [addr1-32]  <= d2_in_27;   d_out_59 <=  buffer3 [addr2]  [58] ;
              buffer2 [27]  [addr1-32]  <= d2_in_28;   d_out_60 <=  buffer3 [addr2]  [59] ;
              buffer2 [28]  [addr1-32]  <= d2_in_29;   d_out_61 <=  buffer3 [addr2]  [60] ;
              buffer2 [29]  [addr1-32]  <= d2_in_30;   d_out_62 <=  buffer3 [addr2]  [61] ;
              buffer2 [30]  [addr1-32]  <= d2_in_31;   d_out_63 <=  buffer3 [addr2]  [62] ;
              buffer2 [31]  [addr1-32]  <= d2_in_32;   d_out_64 <=  buffer3 [addr2]  [63] ;
            end                                                               
          3'd2:                                                              
            begin                                                             
              buffer3 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer1 [addr2]  [0 ] ;
              buffer3 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer1 [addr2]  [1 ] ;
              buffer3 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer1 [addr2]  [2 ] ;
              buffer3 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer1 [addr2]  [3 ] ;
              buffer3 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer1 [addr2]  [4 ] ;
              buffer3 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer1 [addr2]  [5 ] ;
              buffer3 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer1 [addr2]  [6 ] ;
              buffer3 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer1 [addr2]  [7 ] ;
              buffer3 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer1 [addr2]  [8 ] ;
              buffer3 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer1 [addr2]  [9 ] ;
              buffer3 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer1 [addr2]  [10] ;
              buffer3 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer1 [addr2]  [11] ;
              buffer3 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer1 [addr2]  [12] ;
              buffer3 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer1 [addr2]  [13] ;
              buffer3 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer1 [addr2]  [14] ;
              buffer3 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer1 [addr2]  [15] ;
              buffer3 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer1 [addr2]  [16] ;
              buffer3 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer1 [addr2]  [17] ;
              buffer3 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer1 [addr2]  [18] ;
              buffer3 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer1 [addr2]  [19] ;
              buffer3 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer1 [addr2]  [20] ;
              buffer3 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer1 [addr2]  [21] ;
              buffer3 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer1 [addr2]  [22] ;
              buffer3 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer1 [addr2]  [23] ;
              buffer3 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer1 [addr2]  [24] ;
              buffer3 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer1 [addr2]  [25] ;
              buffer3 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer1 [addr2]  [26] ;
              buffer3 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer1 [addr2]  [27] ;
              buffer3 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer1 [addr2]  [28] ;
              buffer3 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer1 [addr2]  [29] ;
              buffer3 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer1 [addr2]  [30] ;
              buffer3 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer1 [addr2]  [31] ;
              buffer2 [0 ]  [addr1+32]  <= d2_in_01;   d_out_33 <=  buffer1 [addr2]  [32] ;
              buffer2 [1 ]  [addr1+32]  <= d2_in_02;   d_out_34 <=  buffer1 [addr2]  [33] ;
              buffer2 [2 ]  [addr1+32]  <= d2_in_03;   d_out_35 <=  buffer1 [addr2]  [34] ;
              buffer2 [3 ]  [addr1+32]  <= d2_in_04;   d_out_36 <=  buffer1 [addr2]  [35] ;
              buffer2 [4 ]  [addr1+32]  <= d2_in_05;   d_out_37 <=  buffer1 [addr2]  [36] ;
              buffer2 [5 ]  [addr1+32]  <= d2_in_06;   d_out_38 <=  buffer1 [addr2]  [37] ;
              buffer2 [6 ]  [addr1+32]  <= d2_in_07;   d_out_39 <=  buffer1 [addr2]  [38] ;
              buffer2 [7 ]  [addr1+32]  <= d2_in_08;   d_out_40 <=  buffer1 [addr2]  [39] ;
              buffer2 [8 ]  [addr1+32]  <= d2_in_09;   d_out_41 <=  buffer1 [addr2]  [40] ;
              buffer2 [9 ]  [addr1+32]  <= d2_in_10;   d_out_42 <=  buffer1 [addr2]  [41] ;
              buffer2 [10]  [addr1+32]  <= d2_in_11;   d_out_43 <=  buffer1 [addr2]  [42] ;
              buffer2 [11]  [addr1+32]  <= d2_in_12;   d_out_44 <=  buffer1 [addr2]  [43] ;
              buffer2 [12]  [addr1+32]  <= d2_in_13;   d_out_45 <=  buffer1 [addr2]  [44] ;
              buffer2 [13]  [addr1+32]  <= d2_in_14;   d_out_46 <=  buffer1 [addr2]  [45] ;
              buffer2 [14]  [addr1+32]  <= d2_in_15;   d_out_47 <=  buffer1 [addr2]  [46] ;
              buffer2 [15]  [addr1+32]  <= d2_in_16;   d_out_48 <=  buffer1 [addr2]  [47] ;
              buffer2 [16]  [addr1+32]  <= d2_in_17;   d_out_49 <=  buffer1 [addr2]  [48] ;
              buffer2 [17]  [addr1+32]  <= d2_in_18;   d_out_50 <=  buffer1 [addr2]  [49] ;
              buffer2 [18]  [addr1+32]  <= d2_in_19;   d_out_51 <=  buffer1 [addr2]  [50] ;
              buffer2 [19]  [addr1+32]  <= d2_in_20;   d_out_52 <=  buffer1 [addr2]  [51] ;
              buffer2 [20]  [addr1+32]  <= d2_in_21;   d_out_53 <=  buffer1 [addr2]  [52] ;
              buffer2 [21]  [addr1+32]  <= d2_in_22;   d_out_54 <=  buffer1 [addr2]  [53] ;
              buffer2 [22]  [addr1+32]  <= d2_in_23;   d_out_55 <=  buffer1 [addr2]  [54] ;
              buffer2 [23]  [addr1+32]  <= d2_in_24;   d_out_56 <=  buffer1 [addr2]  [55] ;
              buffer2 [24]  [addr1+32]  <= d2_in_25;   d_out_57 <=  buffer1 [addr2]  [56] ;
              buffer2 [25]  [addr1+32]  <= d2_in_26;   d_out_58 <=  buffer1 [addr2]  [57] ;
              buffer2 [26]  [addr1+32]  <= d2_in_27;   d_out_59 <=  buffer1 [addr2]  [58] ;
              buffer2 [27]  [addr1+32]  <= d2_in_28;   d_out_60 <=  buffer1 [addr2]  [59] ;
              buffer2 [28]  [addr1+32]  <= d2_in_29;   d_out_61 <=  buffer1 [addr2]  [60] ;
              buffer2 [29]  [addr1+32]  <= d2_in_30;   d_out_62 <=  buffer1 [addr2]  [61] ;
              buffer2 [30]  [addr1+32]  <= d2_in_31;   d_out_63 <=  buffer1 [addr2]  [62] ;
              buffer2 [31]  [addr1+32]  <= d2_in_32;   d_out_64 <=  buffer1 [addr2]  [63] ;
            end                                                               
          3'd3:                                                               
            begin                                                             
              buffer3 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer2 [addr2]  [0 ] ;
              buffer3 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer2 [addr2]  [1 ] ;
              buffer3 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer2 [addr2]  [2 ] ;
              buffer3 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer2 [addr2]  [3 ] ;
              buffer3 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer2 [addr2]  [4 ] ;
              buffer3 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer2 [addr2]  [5 ] ;
              buffer3 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer2 [addr2]  [6 ] ;
              buffer3 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer2 [addr2]  [7 ] ;
              buffer3 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer2 [addr2]  [8 ] ;
              buffer3 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer2 [addr2]  [9 ] ;
              buffer3 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer2 [addr2]  [10] ;
              buffer3 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer2 [addr2]  [11] ;
              buffer3 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer2 [addr2]  [12] ;
              buffer3 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer2 [addr2]  [13] ;
              buffer3 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer2 [addr2]  [14] ;
              buffer3 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer2 [addr2]  [15] ;
              buffer3 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer2 [addr2]  [16] ;
              buffer3 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer2 [addr2]  [17] ;
              buffer3 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer2 [addr2]  [18] ;
              buffer3 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer2 [addr2]  [19] ;
              buffer3 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer2 [addr2]  [20] ;
              buffer3 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer2 [addr2]  [21] ;
              buffer3 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer2 [addr2]  [22] ;
              buffer3 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer2 [addr2]  [23] ;
              buffer3 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer2 [addr2]  [24] ;
              buffer3 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer2 [addr2]  [25] ;
              buffer3 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer2 [addr2]  [26] ;
              buffer3 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer2 [addr2]  [27] ;
              buffer3 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer2 [addr2]  [28] ;
              buffer3 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer2 [addr2]  [29] ;
              buffer3 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer2 [addr2]  [30] ;
              buffer3 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer2 [addr2]  [31] ;
              buffer1 [0 ]  [addr1-32]  <= d2_in_01;   d_out_33 <=  buffer2 [addr2]  [32] ;
              buffer1 [1 ]  [addr1-32]  <= d2_in_02;   d_out_34 <=  buffer2 [addr2]  [33] ;
              buffer1 [2 ]  [addr1-32]  <= d2_in_03;   d_out_35 <=  buffer2 [addr2]  [34] ;
              buffer1 [3 ]  [addr1-32]  <= d2_in_04;   d_out_36 <=  buffer2 [addr2]  [35] ;
              buffer1 [4 ]  [addr1-32]  <= d2_in_05;   d_out_37 <=  buffer2 [addr2]  [36] ;
              buffer1 [5 ]  [addr1-32]  <= d2_in_06;   d_out_38 <=  buffer2 [addr2]  [37] ;
              buffer1 [6 ]  [addr1-32]  <= d2_in_07;   d_out_39 <=  buffer2 [addr2]  [38] ;
              buffer1 [7 ]  [addr1-32]  <= d2_in_08;   d_out_40 <=  buffer2 [addr2]  [39] ;
              buffer1 [8 ]  [addr1-32]  <= d2_in_09;   d_out_41 <=  buffer2 [addr2]  [40] ;
              buffer1 [9 ]  [addr1-32]  <= d2_in_10;   d_out_42 <=  buffer2 [addr2]  [41] ;
              buffer1 [10]  [addr1-32]  <= d2_in_11;   d_out_43 <=  buffer2 [addr2]  [42] ;
              buffer1 [11]  [addr1-32]  <= d2_in_12;   d_out_44 <=  buffer2 [addr2]  [43] ;
              buffer1 [12]  [addr1-32]  <= d2_in_13;   d_out_45 <=  buffer2 [addr2]  [44] ;
              buffer1 [13]  [addr1-32]  <= d2_in_14;   d_out_46 <=  buffer2 [addr2]  [45] ;
              buffer1 [14]  [addr1-32]  <= d2_in_15;   d_out_47 <=  buffer2 [addr2]  [46] ;
              buffer1 [15]  [addr1-32]  <= d2_in_16;   d_out_48 <=  buffer2 [addr2]  [47] ;
              buffer1 [16]  [addr1-32]  <= d2_in_17;   d_out_49 <=  buffer2 [addr2]  [48] ;
              buffer1 [17]  [addr1-32]  <= d2_in_18;   d_out_50 <=  buffer2 [addr2]  [49] ;
              buffer1 [18]  [addr1-32]  <= d2_in_19;   d_out_51 <=  buffer2 [addr2]  [50] ;
              buffer1 [19]  [addr1-32]  <= d2_in_20;   d_out_52 <=  buffer2 [addr2]  [51] ;
              buffer1 [20]  [addr1-32]  <= d2_in_21;   d_out_53 <=  buffer2 [addr2]  [52] ;
              buffer1 [21]  [addr1-32]  <= d2_in_22;   d_out_54 <=  buffer2 [addr2]  [53] ;
              buffer1 [22]  [addr1-32]  <= d2_in_23;   d_out_55 <=  buffer2 [addr2]  [54] ;
              buffer1 [23]  [addr1-32]  <= d2_in_24;   d_out_56 <=  buffer2 [addr2]  [55] ;
              buffer1 [24]  [addr1-32]  <= d2_in_25;   d_out_57 <=  buffer2 [addr2]  [56] ;
              buffer1 [25]  [addr1-32]  <= d2_in_26;   d_out_58 <=  buffer2 [addr2]  [57] ;
              buffer1 [26]  [addr1-32]  <= d2_in_27;   d_out_59 <=  buffer2 [addr2]  [58] ;
              buffer1 [27]  [addr1-32]  <= d2_in_28;   d_out_60 <=  buffer2 [addr2]  [59] ;
              buffer1 [28]  [addr1-32]  <= d2_in_29;   d_out_61 <=  buffer2 [addr2]  [60] ;
              buffer1 [29]  [addr1-32]  <= d2_in_30;   d_out_62 <=  buffer2 [addr2]  [61] ;
              buffer1 [30]  [addr1-32]  <= d2_in_31;   d_out_63 <=  buffer2 [addr2]  [62] ;
              buffer1 [31]  [addr1-32]  <= d2_in_32;   d_out_64 <=  buffer2 [addr2]  [63] ;
            end                                                               
          3'd4:                                                               
            begin                                                             
              buffer2 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer3 [addr2]  [0 ] ;
              buffer2 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer3 [addr2]  [1 ] ;
              buffer2 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer3 [addr2]  [2 ] ;
              buffer2 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer3 [addr2]  [3 ] ;
              buffer2 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer3 [addr2]  [4 ] ;
              buffer2 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer3 [addr2]  [5 ] ;
              buffer2 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer3 [addr2]  [6 ] ;
              buffer2 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer3 [addr2]  [7 ] ;
              buffer2 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer3 [addr2]  [8 ] ;
              buffer2 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer3 [addr2]  [9 ] ;
              buffer2 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer3 [addr2]  [10] ;
              buffer2 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer3 [addr2]  [11] ;
              buffer2 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer3 [addr2]  [12] ;
              buffer2 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer3 [addr2]  [13] ;
              buffer2 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer3 [addr2]  [14] ;
              buffer2 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer3 [addr2]  [15] ;
              buffer2 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer3 [addr2]  [16] ;
              buffer2 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer3 [addr2]  [17] ;
              buffer2 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer3 [addr2]  [18] ;
              buffer2 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer3 [addr2]  [19] ;
              buffer2 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer3 [addr2]  [20] ;
              buffer2 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer3 [addr2]  [21] ;
              buffer2 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer3 [addr2]  [22] ;
              buffer2 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer3 [addr2]  [23] ;
              buffer2 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer3 [addr2]  [24] ;
              buffer2 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer3 [addr2]  [25] ;
              buffer2 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer3 [addr2]  [26] ;
              buffer2 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer3 [addr2]  [27] ;
              buffer2 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer3 [addr2]  [28] ;
              buffer2 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer3 [addr2]  [29] ;
              buffer2 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer3 [addr2]  [30] ;
              buffer2 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer3 [addr2]  [31] ;
              buffer1 [0 ]  [addr1+32]  <= d2_in_01;   d_out_33 <=  buffer3 [addr2]  [32] ;
              buffer1 [1 ]  [addr1+32]  <= d2_in_02;   d_out_34 <=  buffer3 [addr2]  [33] ;
              buffer1 [2 ]  [addr1+32]  <= d2_in_03;   d_out_35 <=  buffer3 [addr2]  [34] ;
              buffer1 [3 ]  [addr1+32]  <= d2_in_04;   d_out_36 <=  buffer3 [addr2]  [35] ;
              buffer1 [4 ]  [addr1+32]  <= d2_in_05;   d_out_37 <=  buffer3 [addr2]  [36] ;
              buffer1 [5 ]  [addr1+32]  <= d2_in_06;   d_out_38 <=  buffer3 [addr2]  [37] ;
              buffer1 [6 ]  [addr1+32]  <= d2_in_07;   d_out_39 <=  buffer3 [addr2]  [38] ;
              buffer1 [7 ]  [addr1+32]  <= d2_in_08;   d_out_40 <=  buffer3 [addr2]  [39] ;
              buffer1 [8 ]  [addr1+32]  <= d2_in_09;   d_out_41 <=  buffer3 [addr2]  [40] ;
              buffer1 [9 ]  [addr1+32]  <= d2_in_10;   d_out_42 <=  buffer3 [addr2]  [41] ;
              buffer1 [10]  [addr1+32]  <= d2_in_11;   d_out_43 <=  buffer3 [addr2]  [42] ;
              buffer1 [11]  [addr1+32]  <= d2_in_12;   d_out_44 <=  buffer3 [addr2]  [43] ;
              buffer1 [12]  [addr1+32]  <= d2_in_13;   d_out_45 <=  buffer3 [addr2]  [44] ;
              buffer1 [13]  [addr1+32]  <= d2_in_14;   d_out_46 <=  buffer3 [addr2]  [45] ;
              buffer1 [14]  [addr1+32]  <= d2_in_15;   d_out_47 <=  buffer3 [addr2]  [46] ;
              buffer1 [15]  [addr1+32]  <= d2_in_16;   d_out_48 <=  buffer3 [addr2]  [47] ;
              buffer1 [16]  [addr1+32]  <= d2_in_17;   d_out_49 <=  buffer3 [addr2]  [48] ;
              buffer1 [17]  [addr1+32]  <= d2_in_18;   d_out_50 <=  buffer3 [addr2]  [49] ;
              buffer1 [18]  [addr1+32]  <= d2_in_19;   d_out_51 <=  buffer3 [addr2]  [50] ;
              buffer1 [19]  [addr1+32]  <= d2_in_20;   d_out_52 <=  buffer3 [addr2]  [51] ;
              buffer1 [20]  [addr1+32]  <= d2_in_21;   d_out_53 <=  buffer3 [addr2]  [52] ;
              buffer1 [21]  [addr1+32]  <= d2_in_22;   d_out_54 <=  buffer3 [addr2]  [53] ;
              buffer1 [22]  [addr1+32]  <= d2_in_23;   d_out_55 <=  buffer3 [addr2]  [54] ;
              buffer1 [23]  [addr1+32]  <= d2_in_24;   d_out_56 <=  buffer3 [addr2]  [55] ;
              buffer1 [24]  [addr1+32]  <= d2_in_25;   d_out_57 <=  buffer3 [addr2]  [56] ;
              buffer1 [25]  [addr1+32]  <= d2_in_26;   d_out_58 <=  buffer3 [addr2]  [57] ;
              buffer1 [26]  [addr1+32]  <= d2_in_27;   d_out_59 <=  buffer3 [addr2]  [58] ;
              buffer1 [27]  [addr1+32]  <= d2_in_28;   d_out_60 <=  buffer3 [addr2]  [59] ;
              buffer1 [28]  [addr1+32]  <= d2_in_29;   d_out_61 <=  buffer3 [addr2]  [60] ;
              buffer1 [29]  [addr1+32]  <= d2_in_30;   d_out_62 <=  buffer3 [addr2]  [61] ;
              buffer1 [30]  [addr1+32]  <= d2_in_31;   d_out_63 <=  buffer3 [addr2]  [62] ;
              buffer1 [31]  [addr1+32]  <= d2_in_32;   d_out_64 <=  buffer3 [addr2]  [63] ;
            end                                                               
          3'd5:                                                               
            begin                                                             
              buffer2 [0 ]  [addr1]  <= d1_in_01;   d_out_01 <=  buffer1 [addr2]  [0 ] ;
              buffer2 [1 ]  [addr1]  <= d1_in_02;   d_out_02 <=  buffer1 [addr2]  [1 ] ;
              buffer2 [2 ]  [addr1]  <= d1_in_03;   d_out_03 <=  buffer1 [addr2]  [2 ] ;
              buffer2 [3 ]  [addr1]  <= d1_in_04;   d_out_04 <=  buffer1 [addr2]  [3 ] ;
              buffer2 [4 ]  [addr1]  <= d1_in_05;   d_out_05 <=  buffer1 [addr2]  [4 ] ;
              buffer2 [5 ]  [addr1]  <= d1_in_06;   d_out_06 <=  buffer1 [addr2]  [5 ] ;
              buffer2 [6 ]  [addr1]  <= d1_in_07;   d_out_07 <=  buffer1 [addr2]  [6 ] ;
              buffer2 [7 ]  [addr1]  <= d1_in_08;   d_out_08 <=  buffer1 [addr2]  [7 ] ;
              buffer2 [8 ]  [addr1]  <= d1_in_09;   d_out_09 <=  buffer1 [addr2]  [8 ] ;
              buffer2 [9 ]  [addr1]  <= d1_in_10;   d_out_10 <=  buffer1 [addr2]  [9 ] ;
              buffer2 [10]  [addr1]  <= d1_in_11;   d_out_11 <=  buffer1 [addr2]  [10] ;
              buffer2 [11]  [addr1]  <= d1_in_12;   d_out_12 <=  buffer1 [addr2]  [11] ;
              buffer2 [12]  [addr1]  <= d1_in_13;   d_out_13 <=  buffer1 [addr2]  [12] ;
              buffer2 [13]  [addr1]  <= d1_in_14;   d_out_14 <=  buffer1 [addr2]  [13] ;
              buffer2 [14]  [addr1]  <= d1_in_15;   d_out_15 <=  buffer1 [addr2]  [14] ;
              buffer2 [15]  [addr1]  <= d1_in_16;   d_out_16 <=  buffer1 [addr2]  [15] ;
              buffer2 [16]  [addr1]  <= d1_in_17;   d_out_17 <=  buffer1 [addr2]  [16] ;
              buffer2 [17]  [addr1]  <= d1_in_18;   d_out_18 <=  buffer1 [addr2]  [17] ;
              buffer2 [18]  [addr1]  <= d1_in_19;   d_out_19 <=  buffer1 [addr2]  [18] ;
              buffer2 [19]  [addr1]  <= d1_in_20;   d_out_20 <=  buffer1 [addr2]  [19] ;
              buffer2 [20]  [addr1]  <= d1_in_21;   d_out_21 <=  buffer1 [addr2]  [20] ;
              buffer2 [21]  [addr1]  <= d1_in_22;   d_out_22 <=  buffer1 [addr2]  [21] ;
              buffer2 [22]  [addr1]  <= d1_in_23;   d_out_23 <=  buffer1 [addr2]  [22] ;
              buffer2 [23]  [addr1]  <= d1_in_24;   d_out_24 <=  buffer1 [addr2]  [23] ;
              buffer2 [24]  [addr1]  <= d1_in_25;   d_out_25 <=  buffer1 [addr2]  [24] ;
              buffer2 [25]  [addr1]  <= d1_in_26;   d_out_26 <=  buffer1 [addr2]  [25] ;
              buffer2 [26]  [addr1]  <= d1_in_27;   d_out_27 <=  buffer1 [addr2]  [26] ;
              buffer2 [27]  [addr1]  <= d1_in_28;   d_out_28 <=  buffer1 [addr2]  [27] ;
              buffer2 [28]  [addr1]  <= d1_in_29;   d_out_29 <=  buffer1 [addr2]  [28] ;
              buffer2 [29]  [addr1]  <= d1_in_30;   d_out_30 <=  buffer1 [addr2]  [29] ;
              buffer2 [30]  [addr1]  <= d1_in_31;   d_out_31 <=  buffer1 [addr2]  [30] ;
              buffer2 [31]  [addr1]  <= d1_in_32;   d_out_32 <=  buffer1 [addr2]  [31] ;
              buffer3 [0 ]  [addr1-32]  <= d2_in_01;   d_out_33 <=  buffer1 [addr2]  [32] ;
              buffer3 [1 ]  [addr1-32]  <= d2_in_02;   d_out_34 <=  buffer1 [addr2]  [33] ;
              buffer3 [2 ]  [addr1-32]  <= d2_in_03;   d_out_35 <=  buffer1 [addr2]  [34] ;
              buffer3 [3 ]  [addr1-32]  <= d2_in_04;   d_out_36 <=  buffer1 [addr2]  [35] ;
              buffer3 [4 ]  [addr1-32]  <= d2_in_05;   d_out_37 <=  buffer1 [addr2]  [36] ;
              buffer3 [5 ]  [addr1-32]  <= d2_in_06;   d_out_38 <=  buffer1 [addr2]  [37] ;
              buffer3 [6 ]  [addr1-32]  <= d2_in_07;   d_out_39 <=  buffer1 [addr2]  [38] ;
              buffer3 [7 ]  [addr1-32]  <= d2_in_08;   d_out_40 <=  buffer1 [addr2]  [39] ;
              buffer3 [8 ]  [addr1-32]  <= d2_in_09;   d_out_41 <=  buffer1 [addr2]  [40] ;
              buffer3 [9 ]  [addr1-32]  <= d2_in_10;   d_out_42 <=  buffer1 [addr2]  [41] ;
              buffer3 [10]  [addr1-32]  <= d2_in_11;   d_out_43 <=  buffer1 [addr2]  [42] ;
              buffer3 [11]  [addr1-32]  <= d2_in_12;   d_out_44 <=  buffer1 [addr2]  [43] ;
              buffer3 [12]  [addr1-32]  <= d2_in_13;   d_out_45 <=  buffer1 [addr2]  [44] ;
              buffer3 [13]  [addr1-32]  <= d2_in_14;   d_out_46 <=  buffer1 [addr2]  [45] ;
              buffer3 [14]  [addr1-32]  <= d2_in_15;   d_out_47 <=  buffer1 [addr2]  [46] ;
              buffer3 [15]  [addr1-32]  <= d2_in_16;   d_out_48 <=  buffer1 [addr2]  [47] ;
              buffer3 [16]  [addr1-32]  <= d2_in_17;   d_out_49 <=  buffer1 [addr2]  [48] ;
              buffer3 [17]  [addr1-32]  <= d2_in_18;   d_out_50 <=  buffer1 [addr2]  [49] ;
              buffer3 [18]  [addr1-32]  <= d2_in_19;   d_out_51 <=  buffer1 [addr2]  [50] ;
              buffer3 [19]  [addr1-32]  <= d2_in_20;   d_out_52 <=  buffer1 [addr2]  [51] ;
              buffer3 [20]  [addr1-32]  <= d2_in_21;   d_out_53 <=  buffer1 [addr2]  [52] ;
              buffer3 [21]  [addr1-32]  <= d2_in_22;   d_out_54 <=  buffer1 [addr2]  [53] ;
              buffer3 [22]  [addr1-32]  <= d2_in_23;   d_out_55 <=  buffer1 [addr2]  [54] ;
              buffer3 [23]  [addr1-32]  <= d2_in_24;   d_out_56 <=  buffer1 [addr2]  [55] ;
              buffer3 [24]  [addr1-32]  <= d2_in_25;   d_out_57 <=  buffer1 [addr2]  [56] ;
              buffer3 [25]  [addr1-32]  <= d2_in_26;   d_out_58 <=  buffer1 [addr2]  [57] ;
              buffer3 [26]  [addr1-32]  <= d2_in_27;   d_out_59 <=  buffer1 [addr2]  [58] ;
              buffer3 [27]  [addr1-32]  <= d2_in_28;   d_out_60 <=  buffer1 [addr2]  [59] ;
              buffer3 [28]  [addr1-32]  <= d2_in_29;   d_out_61 <=  buffer1 [addr2]  [60] ;
              buffer3 [29]  [addr1-32]  <= d2_in_30;   d_out_62 <=  buffer1 [addr2]  [61] ;
              buffer3 [30]  [addr1-32]  <= d2_in_31;   d_out_63 <=  buffer1 [addr2]  [62] ;
              buffer3 [31]  [addr1-32]  <= d2_in_32;   d_out_64 <=  buffer1 [addr2]  [63] ;
            end                  
          default  :             
            begin               
              buffer1 [0 ]  [addr1]  <= 0;   d_out_01 <=  0 ;
              buffer1 [1 ]  [addr1]  <= 0;   d_out_02 <=  0 ;
              buffer1 [2 ]  [addr1]  <= 0;   d_out_03 <=  0 ;
              buffer1 [3 ]  [addr1]  <= 0;   d_out_04 <=  0 ;
              buffer1 [4 ]  [addr1]  <= 0;   d_out_05 <=  0 ;
              buffer1 [5 ]  [addr1]  <= 0;   d_out_06 <=  0 ;
              buffer1 [6 ]  [addr1]  <= 0;   d_out_07 <=  0 ;
              buffer1 [7 ]  [addr1]  <= 0;   d_out_08 <=  0 ;
              buffer1 [8 ]  [addr1]  <= 0;   d_out_09 <=  0 ;
              buffer1 [9 ]  [addr1]  <= 0;   d_out_10 <=  0 ;
              buffer1 [10]  [addr1]  <= 0;   d_out_11 <=  0 ;
              buffer1 [11]  [addr1]  <= 0;   d_out_12 <=  0 ;
              buffer1 [12]  [addr1]  <= 0;   d_out_13 <=  0 ;
              buffer1 [13]  [addr1]  <= 0;   d_out_14 <=  0 ;
              buffer1 [14]  [addr1]  <= 0;   d_out_15 <=  0 ;
              buffer1 [15]  [addr1]  <= 0;   d_out_16 <=  0 ;
              buffer1 [16]  [addr1]  <= 0;   d_out_17 <=  0 ;
              buffer1 [17]  [addr1]  <= 0;   d_out_18 <=  0 ;
              buffer1 [18]  [addr1]  <= 0;   d_out_19 <=  0 ;
              buffer1 [19]  [addr1]  <= 0;   d_out_20 <=  0 ;
              buffer1 [20]  [addr1]  <= 0;   d_out_21 <=  0 ;
              buffer1 [21]  [addr1]  <= 0;   d_out_22 <=  0 ;
              buffer1 [22]  [addr1]  <= 0;   d_out_23 <=  0 ;
              buffer1 [23]  [addr1]  <= 0;   d_out_24 <=  0 ;
              buffer1 [24]  [addr1]  <= 0;   d_out_25 <=  0 ;
              buffer1 [25]  [addr1]  <= 0;   d_out_26 <=  0 ;
              buffer1 [26]  [addr1]  <= 0;   d_out_27 <=  0 ;
              buffer1 [27]  [addr1]  <= 0;   d_out_28 <=  0 ;
              buffer1 [28]  [addr1]  <= 0;   d_out_29 <=  0 ;
              buffer1 [29]  [addr1]  <= 0;   d_out_30 <=  0 ;
              buffer1 [30]  [addr1]  <= 0;   d_out_31 <=  0 ;
              buffer1 [31]  [addr1]  <= 0;   d_out_32 <=  0 ;
              buffer2 [0 ]  [addr1]  <= 0;   d_out_33 <=  0 ;
              buffer2 [1 ]  [addr1]  <= 0;   d_out_34 <=  0 ;
              buffer2 [2 ]  [addr1]  <= 0;   d_out_35 <=  0 ;
              buffer2 [3 ]  [addr1]  <= 0;   d_out_36 <=  0 ;
              buffer2 [4 ]  [addr1]  <= 0;   d_out_37 <=  0 ;
              buffer2 [5 ]  [addr1]  <= 0;   d_out_38 <=  0 ;
              buffer2 [6 ]  [addr1]  <= 0;   d_out_39 <=  0 ;
              buffer2 [7 ]  [addr1]  <= 0;   d_out_40 <=  0 ;
              buffer2 [8 ]  [addr1]  <= 0;   d_out_41 <=  0 ;
              buffer2 [9 ]  [addr1]  <= 0;   d_out_42 <=  0 ;
              buffer2 [10]  [addr1]  <= 0;   d_out_43 <=  0 ;
              buffer2 [11]  [addr1]  <= 0;   d_out_44 <=  0 ;
              buffer2 [12]  [addr1]  <= 0;   d_out_45 <=  0 ;
              buffer2 [13]  [addr1]  <= 0;   d_out_46 <=  0 ;
              buffer2 [14]  [addr1]  <= 0;   d_out_47 <=  0 ;
              buffer2 [15]  [addr1]  <= 0;   d_out_48 <=  0 ;
              buffer2 [16]  [addr1]  <= 0;   d_out_49 <=  0 ;
              buffer2 [17]  [addr1]  <= 0;   d_out_50 <=  0 ;
              buffer2 [18]  [addr1]  <= 0;   d_out_51 <=  0 ;
              buffer2 [19]  [addr1]  <= 0;   d_out_52 <=  0 ;
              buffer2 [20]  [addr1]  <= 0;   d_out_53 <=  0 ;
              buffer2 [21]  [addr1]  <= 0;   d_out_54 <=  0 ;
              buffer2 [22]  [addr1]  <= 0;   d_out_55 <=  0 ;
              buffer2 [23]  [addr1]  <= 0;   d_out_56 <=  0 ;
              buffer2 [24]  [addr1]  <= 0;   d_out_57 <=  0 ;
              buffer2 [25]  [addr1]  <= 0;   d_out_58 <=  0 ;
              buffer2 [26]  [addr1]  <= 0;   d_out_59 <=  0 ;
              buffer2 [27]  [addr1]  <= 0;   d_out_60 <=  0 ;
              buffer2 [28]  [addr1]  <= 0;   d_out_61 <=  0 ;
              buffer2 [29]  [addr1]  <= 0;   d_out_62 <=  0 ;
              buffer2 [30]  [addr1]  <= 0;   d_out_63 <=  0 ;
              buffer2 [31]  [addr1]  <= 0;   d_out_64 <=  0 ;
              buffer3 [0 ]  [addr1]  <= 0; 
              buffer3 [1 ]  [addr1]  <= 0; 
              buffer3 [2 ]  [addr1]  <= 0; 
              buffer3 [3 ]  [addr1]  <= 0; 
              buffer3 [4 ]  [addr1]  <= 0; 
              buffer3 [5 ]  [addr1]  <= 0; 
              buffer3 [6 ]  [addr1]  <= 0; 
              buffer3 [7 ]  [addr1]  <= 0; 
              buffer3 [8 ]  [addr1]  <= 0; 
              buffer3 [9 ]  [addr1]  <= 0; 
              buffer3 [10]  [addr1]  <= 0; 
              buffer3 [11]  [addr1]  <= 0; 
              buffer3 [12]  [addr1]  <= 0; 
              buffer3 [13]  [addr1]  <= 0; 
              buffer3 [14]  [addr1]  <= 0; 
              buffer3 [15]  [addr1]  <= 0; 
              buffer3 [16]  [addr1]  <= 0; 
              buffer3 [17]  [addr1]  <= 0; 
              buffer3 [18]  [addr1]  <= 0; 
              buffer3 [19]  [addr1]  <= 0; 
              buffer3 [20]  [addr1]  <= 0; 
              buffer3 [21]  [addr1]  <= 0; 
              buffer3 [22]  [addr1]  <= 0; 
              buffer3 [23]  [addr1]  <= 0; 
              buffer3 [24]  [addr1]  <= 0; 
              buffer3 [25]  [addr1]  <= 0; 
              buffer3 [26]  [addr1]  <= 0; 
              buffer3 [27]  [addr1]  <= 0; 
              buffer3 [28]  [addr1]  <= 0; 
              buffer3 [29]  [addr1]  <= 0; 
              buffer3 [30]  [addr1]  <= 0; 
              buffer3 [31]  [addr1]  <= 0; 
            end 
          endcase
        end
    else begin
    		  buffer1 [0 ]  [addr1]  <= 0;   d_out_01 <=  0 ;
          buffer1 [1 ]  [addr1]  <= 0;   d_out_02 <=  0 ;
          buffer1 [2 ]  [addr1]  <= 0;   d_out_03 <=  0 ;
          buffer1 [3 ]  [addr1]  <= 0;   d_out_04 <=  0 ;
          buffer1 [4 ]  [addr1]  <= 0;   d_out_05 <=  0 ;
          buffer1 [5 ]  [addr1]  <= 0;   d_out_06 <=  0 ;
          buffer1 [6 ]  [addr1]  <= 0;   d_out_07 <=  0 ;
          buffer1 [7 ]  [addr1]  <= 0;   d_out_08 <=  0 ;
          buffer1 [8 ]  [addr1]  <= 0;   d_out_09 <=  0 ;
          buffer1 [9 ]  [addr1]  <= 0;   d_out_10 <=  0 ;
          buffer1 [10]  [addr1]  <= 0;   d_out_11 <=  0 ;
          buffer1 [11]  [addr1]  <= 0;   d_out_12 <=  0 ;
          buffer1 [12]  [addr1]  <= 0;   d_out_13 <=  0 ;
          buffer1 [13]  [addr1]  <= 0;   d_out_14 <=  0 ;
          buffer1 [14]  [addr1]  <= 0;   d_out_15 <=  0 ;
          buffer1 [15]  [addr1]  <= 0;   d_out_16 <=  0 ;
          buffer1 [16]  [addr1]  <= 0;   d_out_17 <=  0 ;
          buffer1 [17]  [addr1]  <= 0;   d_out_18 <=  0 ;
          buffer1 [18]  [addr1]  <= 0;   d_out_19 <=  0 ;
          buffer1 [19]  [addr1]  <= 0;   d_out_20 <=  0 ;
          buffer1 [20]  [addr1]  <= 0;   d_out_21 <=  0 ;
          buffer1 [21]  [addr1]  <= 0;   d_out_22 <=  0 ;
          buffer1 [22]  [addr1]  <= 0;   d_out_23 <=  0 ;
          buffer1 [23]  [addr1]  <= 0;   d_out_24 <=  0 ;
          buffer1 [24]  [addr1]  <= 0;   d_out_25 <=  0 ;
          buffer1 [25]  [addr1]  <= 0;   d_out_26 <=  0 ;
          buffer1 [26]  [addr1]  <= 0;   d_out_27 <=  0 ;
          buffer1 [27]  [addr1]  <= 0;   d_out_28 <=  0 ;
          buffer1 [28]  [addr1]  <= 0;   d_out_29 <=  0 ;
          buffer1 [29]  [addr1]  <= 0;   d_out_30 <=  0 ;
          buffer1 [30]  [addr1]  <= 0;   d_out_31 <=  0 ;
          buffer1 [31]  [addr1]  <= 0;   d_out_32 <=  0 ;
          buffer2 [0 ]  [addr1]  <= 0;   d_out_33 <=  0 ;
          buffer2 [1 ]  [addr1]  <= 0;   d_out_34 <=  0 ;
          buffer2 [2 ]  [addr1]  <= 0;   d_out_35 <=  0 ;
          buffer2 [3 ]  [addr1]  <= 0;   d_out_36 <=  0 ;
          buffer2 [4 ]  [addr1]  <= 0;   d_out_37 <=  0 ;
          buffer2 [5 ]  [addr1]  <= 0;   d_out_38 <=  0 ;
          buffer2 [6 ]  [addr1]  <= 0;   d_out_39 <=  0 ;
          buffer2 [7 ]  [addr1]  <= 0;   d_out_40 <=  0 ;
          buffer2 [8 ]  [addr1]  <= 0;   d_out_41 <=  0 ;
          buffer2 [9 ]  [addr1]  <= 0;   d_out_42 <=  0 ;
          buffer2 [10]  [addr1]  <= 0;   d_out_43 <=  0 ;
          buffer2 [11]  [addr1]  <= 0;   d_out_44 <=  0 ;
          buffer2 [12]  [addr1]  <= 0;   d_out_45 <=  0 ;
          buffer2 [13]  [addr1]  <= 0;   d_out_46 <=  0 ;
          buffer2 [14]  [addr1]  <= 0;   d_out_47 <=  0 ;
          buffer2 [15]  [addr1]  <= 0;   d_out_48 <=  0 ;
          buffer2 [16]  [addr1]  <= 0;   d_out_49 <=  0 ;
          buffer2 [17]  [addr1]  <= 0;   d_out_50 <=  0 ;
          buffer2 [18]  [addr1]  <= 0;   d_out_51 <=  0 ;
          buffer2 [19]  [addr1]  <= 0;   d_out_52 <=  0 ;
          buffer2 [20]  [addr1]  <= 0;   d_out_53 <=  0 ;
          buffer2 [21]  [addr1]  <= 0;   d_out_54 <=  0 ;
          buffer2 [22]  [addr1]  <= 0;   d_out_55 <=  0 ;
          buffer2 [23]  [addr1]  <= 0;   d_out_56 <=  0 ;
          buffer2 [24]  [addr1]  <= 0;   d_out_57 <=  0 ;
          buffer2 [25]  [addr1]  <= 0;   d_out_58 <=  0 ;
          buffer2 [26]  [addr1]  <= 0;   d_out_59 <=  0 ;
          buffer2 [27]  [addr1]  <= 0;   d_out_60 <=  0 ;
          buffer2 [28]  [addr1]  <= 0;   d_out_61 <=  0 ;
          buffer2 [29]  [addr1]  <= 0;   d_out_62 <=  0 ;
          buffer2 [30]  [addr1]  <= 0;   d_out_63 <=  0 ;
          buffer2 [31]  [addr1]  <= 0;   d_out_64 <=  0 ;
          buffer3 [0 ]  [addr1]  <= 0; 
          buffer3 [1 ]  [addr1]  <= 0; 
          buffer3 [2 ]  [addr1]  <= 0; 
          buffer3 [3 ]  [addr1]  <= 0; 
          buffer3 [4 ]  [addr1]  <= 0; 
          buffer3 [5 ]  [addr1]  <= 0; 
          buffer3 [6 ]  [addr1]  <= 0; 
          buffer3 [7 ]  [addr1]  <= 0; 
          buffer3 [8 ]  [addr1]  <= 0; 
          buffer3 [9 ]  [addr1]  <= 0; 
          buffer3 [10]  [addr1]  <= 0; 
          buffer3 [11]  [addr1]  <= 0; 
          buffer3 [12]  [addr1]  <= 0; 
          buffer3 [13]  [addr1]  <= 0; 
          buffer3 [14]  [addr1]  <= 0; 
          buffer3 [15]  [addr1]  <= 0; 
          buffer3 [16]  [addr1]  <= 0; 
          buffer3 [17]  [addr1]  <= 0; 
          buffer3 [18]  [addr1]  <= 0; 
          buffer3 [19]  [addr1]  <= 0; 
          buffer3 [20]  [addr1]  <= 0; 
          buffer3 [21]  [addr1]  <= 0; 
          buffer3 [22]  [addr1]  <= 0; 
          buffer3 [23]  [addr1]  <= 0; 
          buffer3 [24]  [addr1]  <= 0; 
          buffer3 [25]  [addr1]  <= 0; 
          buffer3 [26]  [addr1]  <= 0; 
          buffer3 [27]  [addr1]  <= 0; 
          buffer3 [28]  [addr1]  <= 0; 
          buffer3 [29]  [addr1]  <= 0; 
          buffer3 [30]  [addr1]  <= 0; 
          buffer3 [31]  [addr1]  <= 0; 
	    end 
	    end
end



endmodule


