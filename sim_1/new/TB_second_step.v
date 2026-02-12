`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/12
Author   : XY
Function : 验证第2步的功能

功能初步测试正确    

	
*/

module TB_second_step();


reg clk               ;
reg rstn              ;
reg enable            ;
reg [`DW-1:0] a_in_1  ;
reg [`DW-1:0] a_in_2  ;
reg [`DW-1:0] a_in_3  ;
reg [`DW-1:0] a_in_4  ;
reg [`DW-1:0] a_in_5  ;
reg [`DW-1:0] a_in_6  ;
reg [`DW-1:0] a_in_7  ;
reg [`DW-1:0] a_in_8  ;
reg [`DW-1:0] a_in_9  ;
reg [`DW-1:0] a_in_10 ;
reg [`DW-1:0] a_in_11 ;
reg [`DW-1:0] a_in_12 ;
reg [`DW-1:0] a_in_13 ;
reg [`DW-1:0] a_in_14 ;
reg [`DW-1:0] a_in_15 ;
reg [`DW-1:0] a_in_16 ;
reg [`DW-1:0] b_in_1  ;
reg [`DW-1:0] b_in_2  ;
reg [`DW-1:0] b_in_3  ;
reg [`DW-1:0] b_in_4  ;
reg [`DW-1:0] b_in_5  ;
reg [`DW-1:0] b_in_6  ;
reg [`DW-1:0] b_in_7  ;
reg [`DW-1:0] b_in_8  ;
reg [`DW-1:0] b_in_9  ;
reg [`DW-1:0] b_in_10 ;
reg [`DW-1:0] b_in_11 ;
reg [`DW-1:0] b_in_12 ;
reg [`DW-1:0] b_in_13 ;
reg [`DW-1:0] b_in_14 ;
reg [`DW-1:0] b_in_15 ;
reg [`DW-1:0] b_in_16 ;



wire  [`DW-1:0] a_out_1  ;  
wire  [`DW-1:0] a_out_2  ;
wire  [`DW-1:0] a_out_3  ;
wire  [`DW-1:0] a_out_4  ;
wire  [`DW-1:0] a_out_5  ;
wire  [`DW-1:0] a_out_6  ;
wire  [`DW-1:0] a_out_7  ;
wire  [`DW-1:0] a_out_8  ;
wire  [`DW-1:0] a_out_9  ;
wire  [`DW-1:0] a_out_10 ;
wire  [`DW-1:0] a_out_11 ;
wire  [`DW-1:0] a_out_12 ;
wire  [`DW-1:0] a_out_13 ;
wire  [`DW-1:0] a_out_14 ;
wire  [`DW-1:0] a_out_15 ;
wire  [`DW-1:0] a_out_16 ;
wire  [`DW-1:0] b_out_1  ;
wire  [`DW-1:0] b_out_2  ;
wire  [`DW-1:0] b_out_3  ;
wire  [`DW-1:0] b_out_4  ;
wire  [`DW-1:0] b_out_5  ;
wire  [`DW-1:0] b_out_6  ;
wire  [`DW-1:0] b_out_7  ;
wire  [`DW-1:0] b_out_8  ;
wire  [`DW-1:0] b_out_9  ;
wire  [`DW-1:0] b_out_10 ;
wire  [`DW-1:0] b_out_11 ;
wire  [`DW-1:0] b_out_12 ;
wire  [`DW-1:0] b_out_13 ;
wire  [`DW-1:0] b_out_14 ;
wire  [`DW-1:0] b_out_15 ;
wire  [`DW-1:0] b_out_16 ;
wire           turn_done ;






//存储用于测试step2的输入数据
reg  [`DW-1:0]  step1_data_out00[`depth-1:0];
reg  [`DW-1:0]  step1_data_out01[`depth-1:0];
reg  [`DW-1:0]  step1_data_out02[`depth-1:0];
reg  [`DW-1:0]  step1_data_out03[`depth-1:0];
reg  [`DW-1:0]  step1_data_out04[`depth-1:0];
reg  [`DW-1:0]  step1_data_out05[`depth-1:0];
reg  [`DW-1:0]  step1_data_out06[`depth-1:0];
reg  [`DW-1:0]  step1_data_out07[`depth-1:0];
reg  [`DW-1:0]  step1_data_out08[`depth-1:0];
reg  [`DW-1:0]  step1_data_out09[`depth-1:0];
reg  [`DW-1:0]  step1_data_out10[`depth-1:0];
reg  [`DW-1:0]  step1_data_out11[`depth-1:0];
reg  [`DW-1:0]  step1_data_out12[`depth-1:0];
reg  [`DW-1:0]  step1_data_out13[`depth-1:0];
reg  [`DW-1:0]  step1_data_out14[`depth-1:0];
reg  [`DW-1:0]  step1_data_out15[`depth-1:0];
reg  [`DW-1:0]  step1_data_out16[`depth-1:0];
reg  [`DW-1:0]  step1_data_out17[`depth-1:0];
reg  [`DW-1:0]  step1_data_out18[`depth-1:0];
reg  [`DW-1:0]  step1_data_out19[`depth-1:0];
reg  [`DW-1:0]  step1_data_out20[`depth-1:0];
reg  [`DW-1:0]  step1_data_out21[`depth-1:0];
reg  [`DW-1:0]  step1_data_out22[`depth-1:0];
reg  [`DW-1:0]  step1_data_out23[`depth-1:0];
reg  [`DW-1:0]  step1_data_out24[`depth-1:0];
reg  [`DW-1:0]  step1_data_out25[`depth-1:0];
reg  [`DW-1:0]  step1_data_out26[`depth-1:0];
reg  [`DW-1:0]  step1_data_out27[`depth-1:0];
reg  [`DW-1:0]  step1_data_out28[`depth-1:0];
reg  [`DW-1:0]  step1_data_out29[`depth-1:0];
reg  [`DW-1:0]  step1_data_out30[`depth-1:0];
reg  [`DW-1:0]  step1_data_out31[`depth-1:0];

//存储用于测试step2的输出数据，用于验证结果的正确性
reg  [`DW-1:0]  step2_data_out00[`depth-1:0];
reg  [`DW-1:0]  step2_data_out01[`depth-1:0];
reg  [`DW-1:0]  step2_data_out02[`depth-1:0];
reg  [`DW-1:0]  step2_data_out03[`depth-1:0];
reg  [`DW-1:0]  step2_data_out04[`depth-1:0];
reg  [`DW-1:0]  step2_data_out05[`depth-1:0];
reg  [`DW-1:0]  step2_data_out06[`depth-1:0];
reg  [`DW-1:0]  step2_data_out07[`depth-1:0];
reg  [`DW-1:0]  step2_data_out08[`depth-1:0];
reg  [`DW-1:0]  step2_data_out09[`depth-1:0];
reg  [`DW-1:0]  step2_data_out10[`depth-1:0];
reg  [`DW-1:0]  step2_data_out11[`depth-1:0];
reg  [`DW-1:0]  step2_data_out12[`depth-1:0];
reg  [`DW-1:0]  step2_data_out13[`depth-1:0];
reg  [`DW-1:0]  step2_data_out14[`depth-1:0];
reg  [`DW-1:0]  step2_data_out15[`depth-1:0];
reg  [`DW-1:0]  step2_data_out16[`depth-1:0];
reg  [`DW-1:0]  step2_data_out17[`depth-1:0];
reg  [`DW-1:0]  step2_data_out18[`depth-1:0];
reg  [`DW-1:0]  step2_data_out19[`depth-1:0];
reg  [`DW-1:0]  step2_data_out20[`depth-1:0];
reg  [`DW-1:0]  step2_data_out21[`depth-1:0];
reg  [`DW-1:0]  step2_data_out22[`depth-1:0];
reg  [`DW-1:0]  step2_data_out23[`depth-1:0];
reg  [`DW-1:0]  step2_data_out24[`depth-1:0];
reg  [`DW-1:0]  step2_data_out25[`depth-1:0];
reg  [`DW-1:0]  step2_data_out26[`depth-1:0];
reg  [`DW-1:0]  step2_data_out27[`depth-1:0];
reg  [`DW-1:0]  step2_data_out28[`depth-1:0];
reg  [`DW-1:0]  step2_data_out29[`depth-1:0];
reg  [`DW-1:0]  step2_data_out30[`depth-1:0];
reg  [`DW-1:0]  step2_data_out31[`depth-1:0];





reg    step2_data_out00_error;
reg    step2_data_out01_error;
reg    step2_data_out02_error;
reg    step2_data_out03_error;
reg    step2_data_out04_error;
reg    step2_data_out05_error;
reg    step2_data_out06_error;
reg    step2_data_out07_error;
reg    step2_data_out08_error;
reg    step2_data_out09_error;
reg    step2_data_out10_error;
reg    step2_data_out11_error;
reg    step2_data_out12_error;
reg    step2_data_out13_error;
reg    step2_data_out14_error;
reg    step2_data_out15_error;
reg    step2_data_out16_error;
reg    step2_data_out17_error;
reg    step2_data_out18_error;
reg    step2_data_out19_error;
reg    step2_data_out20_error;
reg    step2_data_out21_error;
reg    step2_data_out22_error;
reg    step2_data_out23_error;
reg    step2_data_out24_error;
reg    step2_data_out25_error;
reg    step2_data_out26_error;
reg    step2_data_out27_error;
reg    step2_data_out28_error;
reg    step2_data_out29_error;
reg    step2_data_out30_error;
reg    step2_data_out31_error;





wire  [`DW-1:0] step2_data_out00_w ;  
wire  [`DW-1:0] step2_data_out01_w ;
wire  [`DW-1:0] step2_data_out02_w ;
wire  [`DW-1:0] step2_data_out03_w ;
wire  [`DW-1:0] step2_data_out04_w ;
wire  [`DW-1:0] step2_data_out05_w ;
wire  [`DW-1:0] step2_data_out06_w ;
wire  [`DW-1:0] step2_data_out07_w ;
wire  [`DW-1:0] step2_data_out08_w ;
wire  [`DW-1:0] step2_data_out09_w ;
wire  [`DW-1:0] step2_data_out10_w ;
wire  [`DW-1:0] step2_data_out11_w ;
wire  [`DW-1:0] step2_data_out12_w ;
wire  [`DW-1:0] step2_data_out13_w ;
wire  [`DW-1:0] step2_data_out14_w ;
wire  [`DW-1:0] step2_data_out15_w ;
wire  [`DW-1:0] step2_data_out16_w ;
wire  [`DW-1:0] step2_data_out17_w ;
wire  [`DW-1:0] step2_data_out18_w ;
wire  [`DW-1:0] step2_data_out19_w ;
wire  [`DW-1:0] step2_data_out20_w ;
wire  [`DW-1:0] step2_data_out21_w ;
wire  [`DW-1:0] step2_data_out22_w ;
wire  [`DW-1:0] step2_data_out23_w ;
wire  [`DW-1:0] step2_data_out24_w ;
wire  [`DW-1:0] step2_data_out25_w ;
wire  [`DW-1:0] step2_data_out26_w ;
wire  [`DW-1:0] step2_data_out27_w ;
wire  [`DW-1:0] step2_data_out28_w ;
wire  [`DW-1:0] step2_data_out29_w ;
wire  [`DW-1:0] step2_data_out30_w ;
wire  [`DW-1:0] step2_data_out31_w ;




















reg [5:0] addr1,addr2;

reg enable_r1,enable_r2,enable_r3,enable_r4,enable_r5,enable_r6,enable_r7;




// 把数组里面的数据输入到硬件模块里
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      a_in_1  <= 0 ;
      a_in_2  <= 0 ;
      a_in_3  <= 0 ;
      a_in_4  <= 0 ;
      a_in_5  <= 0 ;
      a_in_6  <= 0 ;
      a_in_7  <= 0 ;
      a_in_8  <= 0 ;
      a_in_9  <= 0 ;
      a_in_10 <= 0 ;
      a_in_11 <= 0 ;
      a_in_12 <= 0 ;
      a_in_13 <= 0 ;
      a_in_14 <= 0 ;
      a_in_15 <= 0 ;
      a_in_16 <= 0 ;
      b_in_1  <= 0 ;
      b_in_2  <= 0 ;
      b_in_3  <= 0 ;
      b_in_4  <= 0 ;
      b_in_5  <= 0 ;
      b_in_6  <= 0 ;
      b_in_7  <= 0 ;
      b_in_8  <= 0 ;
      b_in_9  <= 0 ;
      b_in_10 <= 0 ;
      b_in_11 <= 0 ;
      b_in_12 <= 0 ;
      b_in_13 <= 0 ;
      b_in_14 <= 0 ;
      b_in_15 <= 0 ;
      b_in_16 <= 0 ;
    end	 
  else if(enable == 1) 
    begin
      a_in_1  <= step1_data_out00[addr1]  ;
      a_in_2  <= step1_data_out01[addr1]  ;
      a_in_3  <= step1_data_out02[addr1]  ;
      a_in_4  <= step1_data_out03[addr1]  ;
      a_in_5  <= step1_data_out04[addr1]  ;
      a_in_6  <= step1_data_out05[addr1]  ;
      a_in_7  <= step1_data_out06[addr1]  ;
      a_in_8  <= step1_data_out07[addr1]  ;
      a_in_9  <= step1_data_out08[addr1]  ;
      a_in_10 <= step1_data_out09[addr1]  ;
      a_in_11 <= step1_data_out10[addr1]  ;
      a_in_12 <= step1_data_out11[addr1]  ;
      a_in_13 <= step1_data_out12[addr1]  ;
      a_in_14 <= step1_data_out13[addr1]  ;
      a_in_15 <= step1_data_out14[addr1]  ;
      a_in_16 <= step1_data_out15[addr1]  ;
      b_in_1  <= step1_data_out16[addr1]  ;
      b_in_2  <= step1_data_out17[addr1]  ;
      b_in_3  <= step1_data_out18[addr1]  ;
      b_in_4  <= step1_data_out19[addr1]  ;
      b_in_5  <= step1_data_out20[addr1]  ;
      b_in_6  <= step1_data_out21[addr1]  ;
      b_in_7  <= step1_data_out22[addr1]  ;
      b_in_8  <= step1_data_out23[addr1]  ;
      b_in_9  <= step1_data_out24[addr1]  ;
      b_in_10 <= step1_data_out25[addr1]  ;
      b_in_11 <= step1_data_out26[addr1]  ;
      b_in_12 <= step1_data_out27[addr1]  ;
      b_in_13 <= step1_data_out28[addr1]  ;
      b_in_14 <= step1_data_out29[addr1]  ;
      b_in_15 <= step1_data_out30[addr1]  ;
      b_in_16 <= step1_data_out31[addr1]  ;
    end	
end





// 把正确的结果数据读出来，与硬件模块的计算结果进行对比
assign step2_data_out00_w   =   step2_data_out00[addr2]; 
assign step2_data_out01_w   =   step2_data_out01[addr2]; 
assign step2_data_out02_w   =   step2_data_out02[addr2]; 
assign step2_data_out03_w   =   step2_data_out03[addr2]; 
assign step2_data_out04_w   =   step2_data_out04[addr2]; 
assign step2_data_out05_w   =   step2_data_out05[addr2]; 
assign step2_data_out06_w   =   step2_data_out06[addr2]; 
assign step2_data_out07_w   =   step2_data_out07[addr2]; 
assign step2_data_out08_w   =   step2_data_out08[addr2]; 
assign step2_data_out09_w   =   step2_data_out09[addr2]; 
assign step2_data_out10_w   =   step2_data_out10[addr2]; 
assign step2_data_out11_w   =   step2_data_out11[addr2]; 
assign step2_data_out12_w   =   step2_data_out12[addr2]; 
assign step2_data_out13_w   =   step2_data_out13[addr2]; 
assign step2_data_out14_w   =   step2_data_out14[addr2]; 
assign step2_data_out15_w   =   step2_data_out15[addr2]; 
assign step2_data_out16_w   =   step2_data_out16[addr2]; 
assign step2_data_out17_w   =   step2_data_out17[addr2]; 
assign step2_data_out18_w   =   step2_data_out18[addr2]; 
assign step2_data_out19_w   =   step2_data_out19[addr2]; 
assign step2_data_out20_w   =   step2_data_out20[addr2]; 
assign step2_data_out21_w   =   step2_data_out21[addr2]; 
assign step2_data_out22_w   =   step2_data_out22[addr2]; 
assign step2_data_out23_w   =   step2_data_out23[addr2]; 
assign step2_data_out24_w   =   step2_data_out24[addr2]; 
assign step2_data_out25_w   =   step2_data_out25[addr2]; 
assign step2_data_out26_w   =   step2_data_out26[addr2]; 
assign step2_data_out27_w   =   step2_data_out27[addr2]; 
assign step2_data_out28_w   =   step2_data_out28[addr2]; 
assign step2_data_out29_w   =   step2_data_out29[addr2]; 
assign step2_data_out30_w   =   step2_data_out30[addr2]; 
assign step2_data_out31_w   =   step2_data_out31[addr2]; 


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      enable_r1 <= 0 ; 
      enable_r2 <= 0 ; 
      enable_r3 <= 0 ; 
      enable_r4 <= 0 ; 
      enable_r5 <= 0 ; 
      enable_r6 <= 0 ; 	 	
      enable_r7 <= 0 ; 	 	  
    end	  
  else 
    begin
      enable_r1 <= enable ; 
      enable_r2 <= enable_r1 ; 
      enable_r3 <= enable_r2 ; 
      enable_r4 <= enable_r3 ; 
      enable_r5 <= enable_r4 ; 
      enable_r6 <= enable_r5 ; 
      enable_r7 <= enable_r6 ; 	  
    end	  
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr1 <= 0 ; 
  else if(enable)   // 使能信号有效，数据开始往里面存
    addr1 <= addr1 + 1 ; 
  else
    addr1 <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr2 <= 0 ; 
  else if(enable_r7)   // 使能信号有效，数据开始往里面存
    addr2 <= addr2 + 1 ; 
  else
    addr2 <= 0 ; 
end








// 进行结果判断
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out00_error <= 0 ; 
  else if(step2_data_out00_w != a_out_1) 
    step2_data_out00_error <= 1 ; 
  else
    step2_data_out00_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out01_error <= 0 ; 
  else if(step2_data_out01_w != a_out_2) 
    step2_data_out01_error <= 1 ; 
  else
    step2_data_out01_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out02_error <= 0 ; 
  else if(step2_data_out02_w != a_out_3) 
    step2_data_out02_error <= 1 ; 
  else
    step2_data_out02_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out03_error <= 0 ; 
  else if(step2_data_out03_w != a_out_4) 
    step2_data_out03_error <= 1 ; 
  else
    step2_data_out03_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out04_error <= 0 ; 
  else if(step2_data_out04_w != a_out_5) 
    step2_data_out04_error <= 1 ; 
  else
    step2_data_out04_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out05_error <= 0 ; 
  else if(step2_data_out05_w != a_out_6) 
    step2_data_out05_error <= 1 ; 
  else
    step2_data_out05_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out06_error <= 0 ; 
  else if(step2_data_out06_w != a_out_7) 
    step2_data_out06_error <= 1 ; 
  else
    step2_data_out06_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out07_error <= 0 ; 
  else if(step2_data_out07_w != a_out_8) 
    step2_data_out07_error <= 1 ; 
  else
    step2_data_out07_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out08_error <= 0 ; 
  else if(step2_data_out08_w != a_out_9) 
    step2_data_out08_error <= 1 ; 
  else
    step2_data_out08_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out09_error <= 0 ; 
  else if(step2_data_out09_w != a_out_10) 
    step2_data_out09_error <= 1 ; 
  else
    step2_data_out09_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out10_error <= 0 ; 
  else if(step2_data_out10_w != a_out_11) 
    step2_data_out10_error <= 1 ; 
  else
    step2_data_out10_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out11_error <= 0 ; 
  else if(step2_data_out11_w != a_out_12) 
    step2_data_out11_error <= 1 ; 
  else
    step2_data_out11_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out12_error <= 0 ; 
  else if(step2_data_out12_w != a_out_13) 
    step2_data_out12_error <= 1 ; 
  else
    step2_data_out12_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out13_error <= 0 ; 
  else if(step2_data_out13_w != a_out_14) 
    step2_data_out13_error <= 1 ; 
  else
    step2_data_out13_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out14_error <= 0 ; 
  else if(step2_data_out14_w != a_out_15) 
    step2_data_out14_error <= 1 ; 
  else
    step2_data_out14_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out15_error <= 0 ; 
  else if(step2_data_out15_w != a_out_16) 
    step2_data_out15_error <= 1 ; 
  else
    step2_data_out15_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out16_error <= 0 ; 
  else if(step2_data_out16_w != b_out_1) 
    step2_data_out16_error <= 1 ; 
  else
    step2_data_out16_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out17_error <= 0 ; 
  else if(step2_data_out17_w != b_out_2) 
    step2_data_out17_error <= 1 ; 
  else
    step2_data_out17_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out18_error <= 0 ; 
  else if(step2_data_out18_w != b_out_3) 
    step2_data_out18_error <= 1 ; 
  else
    step2_data_out18_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out19_error <= 0 ; 
  else if(step2_data_out19_w != b_out_4) 
    step2_data_out19_error <= 1 ; 
  else
    step2_data_out19_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out20_error <= 0 ; 
  else if(step2_data_out20_w != b_out_5) 
    step2_data_out20_error <= 1 ; 
  else
    step2_data_out20_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out21_error <= 0 ; 
  else if(step2_data_out21_w != b_out_6) 
    step2_data_out21_error <= 1 ; 
  else
    step2_data_out21_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out22_error <= 0 ; 
  else if(step2_data_out22_w != b_out_7) 
    step2_data_out22_error <= 1 ; 
  else
    step2_data_out22_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out23_error <= 0 ; 
  else if(step2_data_out23_w != b_out_8) 
    step2_data_out23_error <= 1 ; 
  else
    step2_data_out23_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out24_error <= 0 ; 
  else if(step2_data_out24_w != b_out_9) 
    step2_data_out24_error <= 1 ; 
  else
    step2_data_out24_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out25_error <= 0 ; 
  else if(step2_data_out25_w != b_out_10) 
    step2_data_out25_error <= 1 ; 
  else
    step2_data_out25_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out26_error <= 0 ; 
  else if(step2_data_out26_w != b_out_11) 
    step2_data_out26_error <= 1 ; 
  else
    step2_data_out26_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out27_error <= 0 ; 
  else if(step2_data_out27_w != b_out_12) 
    step2_data_out27_error <= 1 ; 
  else
    step2_data_out27_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out28_error <= 0 ; 
  else if(step2_data_out28_w != b_out_13) 
    step2_data_out28_error <= 1 ; 
  else
    step2_data_out28_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out29_error <= 0 ; 
  else if(step2_data_out29_w != b_out_14) 
    step2_data_out29_error <= 1 ; 
  else
    step2_data_out29_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out30_error <= 0 ; 
  else if(step2_data_out30_w != b_out_15) 
    step2_data_out30_error <= 1 ; 
  else
    step2_data_out30_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step2_data_out31_error <= 0 ; 
  else if(step2_data_out31_w != b_out_16) 
    step2_data_out31_error <= 1 ; 
  else
    step2_data_out31_error <= 0 ; 
end











// 周期为10ns
always #5 clk = ~clk;


// 启动，把txt数据读进来
initial
begin

$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out00_x.txt",step1_data_out00);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out01_x.txt",step1_data_out01);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out02_x.txt",step1_data_out02);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out03_x.txt",step1_data_out03);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out04_x.txt",step1_data_out04);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out05_x.txt",step1_data_out05);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out06_x.txt",step1_data_out06);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out07_x.txt",step1_data_out07);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out08_x.txt",step1_data_out08);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out09_x.txt",step1_data_out09);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out10_x.txt",step1_data_out10);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out11_x.txt",step1_data_out11);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out12_x.txt",step1_data_out12);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out13_x.txt",step1_data_out13);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out14_x.txt",step1_data_out14);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out15_x.txt",step1_data_out15);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out16_x.txt",step1_data_out16);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out17_x.txt",step1_data_out17);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out18_x.txt",step1_data_out18);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out19_x.txt",step1_data_out19);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out20_x.txt",step1_data_out20);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out21_x.txt",step1_data_out21);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out22_x.txt",step1_data_out22);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out23_x.txt",step1_data_out23);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out24_x.txt",step1_data_out24);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out25_x.txt",step1_data_out25);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out26_x.txt",step1_data_out26);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out27_x.txt",step1_data_out27);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out28_x.txt",step1_data_out28);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out29_x.txt",step1_data_out29);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out30_x.txt",step1_data_out30);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step1_x/step1_data_out31_x.txt",step1_data_out31);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out00_x.txt",step2_data_out00);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out01_x.txt",step2_data_out01);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out02_x.txt",step2_data_out02);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out03_x.txt",step2_data_out03);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out04_x.txt",step2_data_out04);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out05_x.txt",step2_data_out05);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out06_x.txt",step2_data_out06);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out07_x.txt",step2_data_out07);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out08_x.txt",step2_data_out08);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out09_x.txt",step2_data_out09);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out10_x.txt",step2_data_out10);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out11_x.txt",step2_data_out11);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out12_x.txt",step2_data_out12);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out13_x.txt",step2_data_out13);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out14_x.txt",step2_data_out14);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out15_x.txt",step2_data_out15);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out16_x.txt",step2_data_out16);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out17_x.txt",step2_data_out17);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out18_x.txt",step2_data_out18);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out19_x.txt",step2_data_out19);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out20_x.txt",step2_data_out20);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out21_x.txt",step2_data_out21);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out22_x.txt",step2_data_out22);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out23_x.txt",step2_data_out23);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out24_x.txt",step2_data_out24);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out25_x.txt",step2_data_out25);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out26_x.txt",step2_data_out26);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out27_x.txt",step2_data_out27);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out28_x.txt",step2_data_out28);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out29_x.txt",step2_data_out29);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out30_x.txt",step2_data_out30);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v4/Z0_tb_test_data/step2_x/step2_data_out31_x.txt",step2_data_out31);



clk       = 1'b1   ;
rstn      = 1'b0   ;
enable    = 1'b0   ; 
#15 
rstn      = 1'd1   ;
#5

#40
enable    = 1'b1   ; 

#40;
// $finish;

end






















Second_step Second_step(
.clk     (clk     ),
.rstn    (rstn    ),
.enable  (enable  ),
.a_in_1  (a_in_1  ), 
.a_in_2  (a_in_2  ),
.a_in_3  (a_in_3  ),
.a_in_4  (a_in_4  ),
.a_in_5  (a_in_5  ),
.a_in_6  (a_in_6  ),
.a_in_7  (a_in_7  ),
.a_in_8  (a_in_8  ),
.a_in_9  (a_in_9  ),
.a_in_10 (a_in_10 ),
.a_in_11 (a_in_11 ),
.a_in_12 (a_in_12 ),
.a_in_13 (a_in_13 ),
.a_in_14 (a_in_14 ),
.a_in_15 (a_in_15 ),
.a_in_16 (a_in_16 ),
.b_in_1  (b_in_1  ), 
.b_in_2  (b_in_2  ),
.b_in_3  (b_in_3  ),
.b_in_4  (b_in_4  ),
.b_in_5  (b_in_5  ),
.b_in_6  (b_in_6  ),
.b_in_7  (b_in_7  ),
.b_in_8  (b_in_8  ),
.b_in_9  (b_in_9  ),
.b_in_10 (b_in_10 ),
.b_in_11 (b_in_11 ),
.b_in_12 (b_in_12 ),
.b_in_13 (b_in_13 ),
.b_in_14 (b_in_14 ),
.b_in_15 (b_in_15 ),
.b_in_16 (b_in_16 ),
.a_out_1 (a_out_1 ),
.a_out_2 (a_out_2 ),
.a_out_3 (a_out_3 ),
.a_out_4 (a_out_4 ),
.a_out_5 (a_out_5 ),
.a_out_6 (a_out_6 ),
.a_out_7 (a_out_7 ),
.a_out_8 (a_out_8 ),
.a_out_9 (a_out_9 ),
.a_out_10(a_out_10),
.a_out_11(a_out_11),
.a_out_12(a_out_12),
.a_out_13(a_out_13),
.a_out_14(a_out_14),
.a_out_15(a_out_15),
.a_out_16(a_out_16),
.b_out_1 (b_out_1 ), 
.b_out_2 (b_out_2 ),
.b_out_3 (b_out_3 ),
.b_out_4 (b_out_4 ),
.b_out_5 (b_out_5 ),
.b_out_6 (b_out_6 ),
.b_out_7 (b_out_7 ),
.b_out_8 (b_out_8 ),
.b_out_9 (b_out_9 ),
.b_out_10(b_out_10),
.b_out_11(b_out_11),
.b_out_12(b_out_12),
.b_out_13(b_out_13),
.b_out_14(b_out_14),
.b_out_15(b_out_15),
.b_out_16(b_out_16),
.turn_done(turn_done)
);






















endmodule