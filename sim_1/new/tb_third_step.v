
`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/12
Author   : XY
Function : 验证第3步行列转置的功能

功能初步测试正确    

	
*/

module tb_third_step();


reg clk                 ;
reg rstn                ;
reg d1_en               ;  // 输入数据有效的时候才开始存
reg [`DW-1:0] d1_in_01  ;
reg [`DW-1:0] d1_in_02  ;
reg [`DW-1:0] d1_in_03  ;
reg [`DW-1:0] d1_in_04  ;
reg [`DW-1:0] d1_in_05  ;
reg [`DW-1:0] d1_in_06  ;
reg [`DW-1:0] d1_in_07  ;
reg [`DW-1:0] d1_in_08  ;
reg [`DW-1:0] d1_in_09  ;
reg [`DW-1:0] d1_in_10  ;
reg [`DW-1:0] d1_in_11  ;
reg [`DW-1:0] d1_in_12  ;
reg [`DW-1:0] d1_in_13  ;
reg [`DW-1:0] d1_in_14  ;
reg [`DW-1:0] d1_in_15  ;
reg [`DW-1:0] d1_in_16  ;
reg [`DW-1:0] d1_in_17  ;
reg [`DW-1:0] d1_in_18  ;
reg [`DW-1:0] d1_in_19  ;
reg [`DW-1:0] d1_in_20  ;
reg [`DW-1:0] d1_in_21  ;
reg [`DW-1:0] d1_in_22  ;
reg [`DW-1:0] d1_in_23  ;
reg [`DW-1:0] d1_in_24  ;
reg [`DW-1:0] d1_in_25  ;
reg [`DW-1:0] d1_in_26  ;
reg [`DW-1:0] d1_in_27  ;
reg [`DW-1:0] d1_in_28  ;
reg [`DW-1:0] d1_in_29  ;
reg [`DW-1:0] d1_in_30  ;
reg [`DW-1:0] d1_in_31  ;
reg [`DW-1:0] d1_in_32  ;
reg [`DW-1:0] d2_in_01  ;
reg [`DW-1:0] d2_in_02  ;
reg [`DW-1:0] d2_in_03  ;
reg [`DW-1:0] d2_in_04  ;
reg [`DW-1:0] d2_in_05  ;
reg [`DW-1:0] d2_in_06  ;
reg [`DW-1:0] d2_in_07  ;
reg [`DW-1:0] d2_in_08  ;
reg [`DW-1:0] d2_in_09  ;
reg [`DW-1:0] d2_in_10  ;
reg [`DW-1:0] d2_in_11  ;
reg [`DW-1:0] d2_in_12  ;
reg [`DW-1:0] d2_in_13  ;
reg [`DW-1:0] d2_in_14  ;
reg [`DW-1:0] d2_in_15  ;
reg [`DW-1:0] d2_in_16  ;
reg [`DW-1:0] d2_in_17  ;
reg [`DW-1:0] d2_in_18  ;
reg [`DW-1:0] d2_in_19  ;
reg [`DW-1:0] d2_in_20  ;
reg [`DW-1:0] d2_in_21  ;
reg [`DW-1:0] d2_in_22  ;
reg [`DW-1:0] d2_in_23  ;
reg [`DW-1:0] d2_in_24  ;
reg [`DW-1:0] d2_in_25  ;
reg [`DW-1:0] d2_in_26  ;
reg [`DW-1:0] d2_in_27  ;
reg [`DW-1:0] d2_in_28  ;
reg [`DW-1:0] d2_in_29  ;
reg [`DW-1:0] d2_in_30  ;
reg [`DW-1:0] d2_in_31  ;
reg [`DW-1:0] d2_in_32  ;


wire  [`DW-1:0] d_out_01 ; 
wire  [`DW-1:0] d_out_02 ;
wire  [`DW-1:0] d_out_03 ;
wire  [`DW-1:0] d_out_04 ;
wire  [`DW-1:0] d_out_05 ;
wire  [`DW-1:0] d_out_06 ;
wire  [`DW-1:0] d_out_07 ;
wire  [`DW-1:0] d_out_08 ;
wire  [`DW-1:0] d_out_09 ;
wire  [`DW-1:0] d_out_10 ;
wire  [`DW-1:0] d_out_11 ;
wire  [`DW-1:0] d_out_12 ;
wire  [`DW-1:0] d_out_13 ;
wire  [`DW-1:0] d_out_14 ;
wire  [`DW-1:0] d_out_15 ;
wire  [`DW-1:0] d_out_16 ;
wire  [`DW-1:0] d_out_17 ; 
wire  [`DW-1:0] d_out_18 ;
wire  [`DW-1:0] d_out_19 ;
wire  [`DW-1:0] d_out_20 ;
wire  [`DW-1:0] d_out_21 ;
wire  [`DW-1:0] d_out_22 ;
wire  [`DW-1:0] d_out_23 ;
wire  [`DW-1:0] d_out_24 ;
wire  [`DW-1:0] d_out_25 ;
wire  [`DW-1:0] d_out_26 ;
wire  [`DW-1:0] d_out_27 ;
wire  [`DW-1:0] d_out_28 ;
wire  [`DW-1:0] d_out_29 ;
wire  [`DW-1:0] d_out_30 ;
wire  [`DW-1:0] d_out_31 ;
wire  [`DW-1:0] d_out_32 ;
wire  [`DW-1:0] d_out_33 ;
wire  [`DW-1:0] d_out_34 ;
wire  [`DW-1:0] d_out_35 ;
wire  [`DW-1:0] d_out_36 ;
wire  [`DW-1:0] d_out_37 ;
wire  [`DW-1:0] d_out_38 ;
wire  [`DW-1:0] d_out_39 ;
wire  [`DW-1:0] d_out_40 ;
wire  [`DW-1:0] d_out_41 ;
wire  [`DW-1:0] d_out_42 ;
wire  [`DW-1:0] d_out_43 ;
wire  [`DW-1:0] d_out_44 ;
wire  [`DW-1:0] d_out_45 ;
wire  [`DW-1:0] d_out_46 ;
wire  [`DW-1:0] d_out_47 ;
wire  [`DW-1:0] d_out_48 ;
wire  [`DW-1:0] d_out_49 ;
wire  [`DW-1:0] d_out_50 ;
wire  [`DW-1:0] d_out_51 ;
wire  [`DW-1:0] d_out_52 ;
wire  [`DW-1:0] d_out_53 ;
wire  [`DW-1:0] d_out_54 ;
wire  [`DW-1:0] d_out_55 ;
wire  [`DW-1:0] d_out_56 ;
wire  [`DW-1:0] d_out_57 ;
wire  [`DW-1:0] d_out_58 ;
wire  [`DW-1:0] d_out_59 ;
wire  [`DW-1:0] d_out_60 ;
wire  [`DW-1:0] d_out_61 ;
wire  [`DW-1:0] d_out_62 ;
wire  [`DW-1:0] d_out_63 ;
wire  [`DW-1:0] d_out_64 ;


































//存储用于测试step2的输入数据
reg  [`DW-1:0]  step3_data_in00[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in01[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in02[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in03[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in04[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in05[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in06[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in07[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in08[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in09[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in10[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in11[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in12[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in13[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in14[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in15[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in16[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in17[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in18[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in19[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in20[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in21[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in22[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in23[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in24[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in25[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in26[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in27[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in28[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in29[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in30[`depth_64-1:0];
reg  [`DW-1:0]  step3_data_in31[`depth_64-1:0];



reg  [`DW-1:0]  step3_data_out00  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out01  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out02  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out03  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out04  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out05  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out06  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out07  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out08  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out09  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out10  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out11  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out12  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out13  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out14  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out15  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out16  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out17  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out18  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out19  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out20  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out21  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out22  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out23  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out24  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out25  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out26  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out27  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out28  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out29  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out30  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out31  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out32  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out33  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out34  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out35  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out36  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out37  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out38  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out39  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out40  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out41  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out42  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out43  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out44  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out45  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out46  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out47  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out48  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out49  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out50  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out51  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out52  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out53  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out54  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out55  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out56  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out57  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out58  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out59  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out60  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out61  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out62  [`depth_32-1:0];
reg  [`DW-1:0]  step3_data_out63  [`depth_32-1:0];








reg    step3_data_out00_error;
reg    step3_data_out01_error;
reg    step3_data_out02_error;
reg    step3_data_out03_error;
reg    step3_data_out04_error;
reg    step3_data_out05_error;
reg    step3_data_out06_error;
reg    step3_data_out07_error;
reg    step3_data_out08_error;
reg    step3_data_out09_error;
reg    step3_data_out10_error;
reg    step3_data_out11_error;
reg    step3_data_out12_error;
reg    step3_data_out13_error;
reg    step3_data_out14_error;
reg    step3_data_out15_error;
reg    step3_data_out16_error;
reg    step3_data_out17_error;
reg    step3_data_out18_error;
reg    step3_data_out19_error;
reg    step3_data_out20_error;
reg    step3_data_out21_error;
reg    step3_data_out22_error;
reg    step3_data_out23_error;
reg    step3_data_out24_error;
reg    step3_data_out25_error;
reg    step3_data_out26_error;
reg    step3_data_out27_error;
reg    step3_data_out28_error;
reg    step3_data_out29_error;
reg    step3_data_out30_error;
reg    step3_data_out31_error;
reg    step3_data_out32_error;
reg    step3_data_out33_error;
reg    step3_data_out34_error;
reg    step3_data_out35_error;
reg    step3_data_out36_error;
reg    step3_data_out37_error;
reg    step3_data_out38_error;
reg    step3_data_out39_error;
reg    step3_data_out40_error;
reg    step3_data_out41_error;
reg    step3_data_out42_error;
reg    step3_data_out43_error;
reg    step3_data_out44_error;
reg    step3_data_out45_error;
reg    step3_data_out46_error;
reg    step3_data_out47_error;
reg    step3_data_out48_error;
reg    step3_data_out49_error;
reg    step3_data_out50_error;
reg    step3_data_out51_error;
reg    step3_data_out52_error;
reg    step3_data_out53_error;
reg    step3_data_out54_error;
reg    step3_data_out55_error;
reg    step3_data_out56_error;
reg    step3_data_out57_error;
reg    step3_data_out58_error;
reg    step3_data_out59_error;
reg    step3_data_out60_error;
reg    step3_data_out61_error;
reg    step3_data_out62_error;
reg    step3_data_out63_error;



























wire  [`DW-1:0] step3_data_out00_w ;  
wire  [`DW-1:0] step3_data_out01_w ;
wire  [`DW-1:0] step3_data_out02_w ;
wire  [`DW-1:0] step3_data_out03_w ;
wire  [`DW-1:0] step3_data_out04_w ;
wire  [`DW-1:0] step3_data_out05_w ;
wire  [`DW-1:0] step3_data_out06_w ;
wire  [`DW-1:0] step3_data_out07_w ;
wire  [`DW-1:0] step3_data_out08_w ;
wire  [`DW-1:0] step3_data_out09_w ;
wire  [`DW-1:0] step3_data_out10_w ;
wire  [`DW-1:0] step3_data_out11_w ;
wire  [`DW-1:0] step3_data_out12_w ;
wire  [`DW-1:0] step3_data_out13_w ;
wire  [`DW-1:0] step3_data_out14_w ;
wire  [`DW-1:0] step3_data_out15_w ;
wire  [`DW-1:0] step3_data_out16_w ;
wire  [`DW-1:0] step3_data_out17_w ;
wire  [`DW-1:0] step3_data_out18_w ;
wire  [`DW-1:0] step3_data_out19_w ;
wire  [`DW-1:0] step3_data_out20_w ;
wire  [`DW-1:0] step3_data_out21_w ;
wire  [`DW-1:0] step3_data_out22_w ;
wire  [`DW-1:0] step3_data_out23_w ;
wire  [`DW-1:0] step3_data_out24_w ;
wire  [`DW-1:0] step3_data_out25_w ;
wire  [`DW-1:0] step3_data_out26_w ;
wire  [`DW-1:0] step3_data_out27_w ;
wire  [`DW-1:0] step3_data_out28_w ;
wire  [`DW-1:0] step3_data_out29_w ;
wire  [`DW-1:0] step3_data_out30_w ;
wire  [`DW-1:0] step3_data_out31_w ;
wire  [`DW-1:0] step3_data_out32_w ;  
wire  [`DW-1:0] step3_data_out33_w ;
wire  [`DW-1:0] step3_data_out34_w ;
wire  [`DW-1:0] step3_data_out35_w ;
wire  [`DW-1:0] step3_data_out36_w ;
wire  [`DW-1:0] step3_data_out37_w ;
wire  [`DW-1:0] step3_data_out38_w ;
wire  [`DW-1:0] step3_data_out39_w ;
wire  [`DW-1:0] step3_data_out40_w ;
wire  [`DW-1:0] step3_data_out41_w ;
wire  [`DW-1:0] step3_data_out42_w ;
wire  [`DW-1:0] step3_data_out43_w ;
wire  [`DW-1:0] step3_data_out44_w ;
wire  [`DW-1:0] step3_data_out45_w ;
wire  [`DW-1:0] step3_data_out46_w ;
wire  [`DW-1:0] step3_data_out47_w ;
wire  [`DW-1:0] step3_data_out48_w ;
wire  [`DW-1:0] step3_data_out49_w ;
wire  [`DW-1:0] step3_data_out50_w ;
wire  [`DW-1:0] step3_data_out51_w ;
wire  [`DW-1:0] step3_data_out52_w ;
wire  [`DW-1:0] step3_data_out53_w ;
wire  [`DW-1:0] step3_data_out54_w ;
wire  [`DW-1:0] step3_data_out55_w ;
wire  [`DW-1:0] step3_data_out56_w ;
wire  [`DW-1:0] step3_data_out57_w ;
wire  [`DW-1:0] step3_data_out58_w ;
wire  [`DW-1:0] step3_data_out59_w ;
wire  [`DW-1:0] step3_data_out60_w ;
wire  [`DW-1:0] step3_data_out61_w ;
wire  [`DW-1:0] step3_data_out62_w ;
wire  [`DW-1:0] step3_data_out63_w ;



































reg d2_en,d3_en;




reg [5:0] addr2,addr1;

reg [4:0]  addr3;
// reg enable_r1,enable_r2,enable_r3,enable_r4,enable_r5,enable_r6,enable_r7;

// reg enable_r1




// 把数组里面的数据输入到硬件模块里
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      d1_in_01 <= 0 ;
      d1_in_02 <= 0 ;
      d1_in_03 <= 0 ;
      d1_in_04 <= 0 ;
      d1_in_05 <= 0 ;
      d1_in_06 <= 0 ;
      d1_in_07 <= 0 ;
      d1_in_08 <= 0 ;
      d1_in_09 <= 0 ;
      d1_in_10 <= 0 ;
      d1_in_11 <= 0 ;
      d1_in_12 <= 0 ;
      d1_in_13 <= 0 ;
      d1_in_14 <= 0 ;
      d1_in_15 <= 0 ;
      d1_in_16 <= 0 ;
      d1_in_17 <= 0 ;
      d1_in_18 <= 0 ;
      d1_in_19 <= 0 ;
      d1_in_20 <= 0 ;
      d1_in_21 <= 0 ;
      d1_in_22 <= 0 ;
      d1_in_23 <= 0 ;
      d1_in_24 <= 0 ;
      d1_in_25 <= 0 ;
      d1_in_26 <= 0 ;
      d1_in_27 <= 0 ;
      d1_in_28 <= 0 ;
      d1_in_29 <= 0 ;
      d1_in_30 <= 0 ;
      d1_in_31 <= 0 ;
      d1_in_32 <= 0 ;
    end	 
  else if(d1_en == 1) 
    begin
      d1_in_01 <= step3_data_in00[addr1]  ;
      d1_in_02 <= step3_data_in01[addr1]  ;
      d1_in_03 <= step3_data_in02[addr1]  ;
      d1_in_04 <= step3_data_in03[addr1]  ;
      d1_in_05 <= step3_data_in04[addr1]  ;
      d1_in_06 <= step3_data_in05[addr1]  ;
      d1_in_07 <= step3_data_in06[addr1]  ;
      d1_in_08 <= step3_data_in07[addr1]  ;
      d1_in_09 <= step3_data_in08[addr1]  ;
      d1_in_10 <= step3_data_in09[addr1]  ;
      d1_in_11 <= step3_data_in10[addr1]  ;
      d1_in_12 <= step3_data_in11[addr1]  ;
      d1_in_13 <= step3_data_in12[addr1]  ;
      d1_in_14 <= step3_data_in13[addr1]  ;
      d1_in_15 <= step3_data_in14[addr1]  ;
      d1_in_16 <= step3_data_in15[addr1]  ;
      d1_in_17 <= step3_data_in16[addr1]  ;
      d1_in_18 <= step3_data_in17[addr1]  ;
      d1_in_19 <= step3_data_in18[addr1]  ;
      d1_in_20 <= step3_data_in19[addr1]  ;
      d1_in_21 <= step3_data_in20[addr1]  ;
      d1_in_22 <= step3_data_in21[addr1]  ;
      d1_in_23 <= step3_data_in22[addr1]  ;
      d1_in_24 <= step3_data_in23[addr1]  ;
      d1_in_25 <= step3_data_in24[addr1]  ;
      d1_in_26 <= step3_data_in25[addr1]  ;
      d1_in_27 <= step3_data_in26[addr1]  ;
      d1_in_28 <= step3_data_in27[addr1]  ;
      d1_in_29 <= step3_data_in28[addr1]  ;
      d1_in_30 <= step3_data_in29[addr1]  ;
      d1_in_31 <= step3_data_in30[addr1]  ;
      d1_in_32 <= step3_data_in31[addr1]  ;
    end	
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      d2_in_01 <= 0 ;
      d2_in_02 <= 0 ;
      d2_in_03 <= 0 ;
      d2_in_04 <= 0 ;
      d2_in_05 <= 0 ;
      d2_in_06 <= 0 ;
      d2_in_07 <= 0 ;
      d2_in_08 <= 0 ;
      d2_in_09 <= 0 ;
      d2_in_10 <= 0 ;
      d2_in_11 <= 0 ;
      d2_in_12 <= 0 ;
      d2_in_13 <= 0 ;
      d2_in_14 <= 0 ;
      d2_in_15 <= 0 ;
      d2_in_16 <= 0 ;
      d2_in_17 <= 0 ;
      d2_in_18 <= 0 ;
      d2_in_19 <= 0 ;
      d2_in_20 <= 0 ;
      d2_in_21 <= 0 ;
      d2_in_22 <= 0 ;
      d2_in_23 <= 0 ;
      d2_in_24 <= 0 ;
      d2_in_25 <= 0 ;
      d2_in_26 <= 0 ;
      d2_in_27 <= 0 ;
      d2_in_28 <= 0 ;
      d2_in_29 <= 0 ;
      d2_in_30 <= 0 ;
      d2_in_31 <= 0 ;
      d2_in_32 <= 0 ;
    end	 
  else if(d2_en == 1) 
    begin
      d2_in_01 <= step3_data_in00[addr2]  ;
      d2_in_02 <= step3_data_in01[addr2]  ;
      d2_in_03 <= step3_data_in02[addr2]  ;
      d2_in_04 <= step3_data_in03[addr2]  ;
      d2_in_05 <= step3_data_in04[addr2]  ;
      d2_in_06 <= step3_data_in05[addr2]  ;
      d2_in_07 <= step3_data_in06[addr2]  ;
      d2_in_08 <= step3_data_in07[addr2]  ;
      d2_in_09 <= step3_data_in08[addr2]  ;
      d2_in_10 <= step3_data_in09[addr2]  ;
      d2_in_11 <= step3_data_in10[addr2]  ;
      d2_in_12 <= step3_data_in11[addr2]  ;
      d2_in_13 <= step3_data_in12[addr2]  ;
      d2_in_14 <= step3_data_in13[addr2]  ;
      d2_in_15 <= step3_data_in14[addr2]  ;
      d2_in_16 <= step3_data_in15[addr2]  ;
      d2_in_17 <= step3_data_in16[addr2]  ;
      d2_in_18 <= step3_data_in17[addr2]  ;
      d2_in_19 <= step3_data_in18[addr2]  ;
      d2_in_20 <= step3_data_in19[addr2]  ;
      d2_in_21 <= step3_data_in20[addr2]  ;
      d2_in_22 <= step3_data_in21[addr2]  ;
      d2_in_23 <= step3_data_in22[addr2]  ;
      d2_in_24 <= step3_data_in23[addr2]  ;
      d2_in_25 <= step3_data_in24[addr2]  ;
      d2_in_26 <= step3_data_in25[addr2]  ;
      d2_in_27 <= step3_data_in26[addr2]  ;
      d2_in_28 <= step3_data_in27[addr2]  ;
      d2_in_29 <= step3_data_in28[addr2]  ;
      d2_in_30 <= step3_data_in29[addr2]  ;
      d2_in_31 <= step3_data_in30[addr2]  ;
      d2_in_32 <= step3_data_in31[addr2]  ;
    end	
end






























assign  step3_data_out00_w = step3_data_out00 [addr3];  
assign  step3_data_out01_w = step3_data_out01 [addr3];
assign  step3_data_out02_w = step3_data_out02 [addr3];
assign  step3_data_out03_w = step3_data_out03 [addr3];
assign  step3_data_out04_w = step3_data_out04 [addr3];
assign  step3_data_out05_w = step3_data_out05 [addr3];
assign  step3_data_out06_w = step3_data_out06 [addr3];
assign  step3_data_out07_w = step3_data_out07 [addr3];
assign  step3_data_out08_w = step3_data_out08 [addr3];
assign  step3_data_out09_w = step3_data_out09 [addr3];
assign  step3_data_out10_w = step3_data_out10 [addr3];
assign  step3_data_out11_w = step3_data_out11 [addr3];
assign  step3_data_out12_w = step3_data_out12 [addr3];
assign  step3_data_out13_w = step3_data_out13 [addr3];
assign  step3_data_out14_w = step3_data_out14 [addr3];
assign  step3_data_out15_w = step3_data_out15 [addr3];
assign  step3_data_out16_w = step3_data_out16 [addr3];
assign  step3_data_out17_w = step3_data_out17 [addr3];
assign  step3_data_out18_w = step3_data_out18 [addr3];
assign  step3_data_out19_w = step3_data_out19 [addr3];
assign  step3_data_out20_w = step3_data_out20 [addr3];
assign  step3_data_out21_w = step3_data_out21 [addr3];
assign  step3_data_out22_w = step3_data_out22 [addr3];
assign  step3_data_out23_w = step3_data_out23 [addr3];
assign  step3_data_out24_w = step3_data_out24 [addr3];
assign  step3_data_out25_w = step3_data_out25 [addr3];
assign  step3_data_out26_w = step3_data_out26 [addr3];
assign  step3_data_out27_w = step3_data_out27 [addr3];
assign  step3_data_out28_w = step3_data_out28 [addr3];
assign  step3_data_out29_w = step3_data_out29 [addr3];
assign  step3_data_out30_w = step3_data_out30 [addr3];
assign  step3_data_out31_w = step3_data_out31 [addr3];
assign  step3_data_out32_w = step3_data_out32 [addr3];  
assign  step3_data_out33_w = step3_data_out33 [addr3];
assign  step3_data_out34_w = step3_data_out34 [addr3];
assign  step3_data_out35_w = step3_data_out35 [addr3];
assign  step3_data_out36_w = step3_data_out36 [addr3];
assign  step3_data_out37_w = step3_data_out37 [addr3];
assign  step3_data_out38_w = step3_data_out38 [addr3];
assign  step3_data_out39_w = step3_data_out39 [addr3];
assign  step3_data_out40_w = step3_data_out40 [addr3];
assign  step3_data_out41_w = step3_data_out41 [addr3];
assign  step3_data_out42_w = step3_data_out42 [addr3];
assign  step3_data_out43_w = step3_data_out43 [addr3];
assign  step3_data_out44_w = step3_data_out44 [addr3];
assign  step3_data_out45_w = step3_data_out45 [addr3];
assign  step3_data_out46_w = step3_data_out46 [addr3];
assign  step3_data_out47_w = step3_data_out47 [addr3];
assign  step3_data_out48_w = step3_data_out48 [addr3];
assign  step3_data_out49_w = step3_data_out49 [addr3];
assign  step3_data_out50_w = step3_data_out50 [addr3];
assign  step3_data_out51_w = step3_data_out51 [addr3];
assign  step3_data_out52_w = step3_data_out52 [addr3];
assign  step3_data_out53_w = step3_data_out53 [addr3];
assign  step3_data_out54_w = step3_data_out54 [addr3];
assign  step3_data_out55_w = step3_data_out55 [addr3];
assign  step3_data_out56_w = step3_data_out56 [addr3];
assign  step3_data_out57_w = step3_data_out57 [addr3];
assign  step3_data_out58_w = step3_data_out58 [addr3];
assign  step3_data_out59_w = step3_data_out59 [addr3];
assign  step3_data_out60_w = step3_data_out60 [addr3];
assign  step3_data_out61_w = step3_data_out61 [addr3];
assign  step3_data_out62_w = step3_data_out62 [addr3];
assign  step3_data_out63_w = step3_data_out63 [addr3];





always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr1 <= 0 ; 
  else if(d1_en)   // 使能信号有效，数据开始往里面存
    addr1 <= addr1 + 1 ; 
  else
    addr1 <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr2 <= 0 ; 
  else if(d2_en)   // 使能信号有效，数据开始往里面存
    addr2 <= addr2 + 1 ; 
  else
    addr2 <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr3 <= 0 ; 
  else if(d3_en)   // 使能信号有效，数据开始往里面存
    addr3 <= addr3 + 1 ; 
  else
    addr3 <= 0 ; 
end







// 进行结果判断
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out00_error <= 0 ; 
  else if(step3_data_out00_w != d_out_01) 
    step3_data_out00_error <= 1 ; 
  else
    step3_data_out00_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out01_error <= 0 ; 
  else if(step3_data_out01_w != d_out_02) 
    step3_data_out01_error <= 1 ; 
  else
    step3_data_out01_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out02_error <= 0 ; 
  else if(step3_data_out02_w != d_out_03) 
    step3_data_out02_error <= 1 ; 
  else
    step3_data_out02_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out03_error <= 0 ; 
  else if(step3_data_out03_w != d_out_04) 
    step3_data_out03_error <= 1 ; 
  else
    step3_data_out03_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out04_error <= 0 ; 
  else if(step3_data_out04_w != d_out_05) 
    step3_data_out04_error <= 1 ; 
  else
    step3_data_out04_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out05_error <= 0 ; 
  else if(step3_data_out05_w != d_out_06) 
    step3_data_out05_error <= 1 ; 
  else
    step3_data_out05_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out06_error <= 0 ; 
  else if(step3_data_out06_w != d_out_07) 
    step3_data_out06_error <= 1 ; 
  else
    step3_data_out06_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out07_error <= 0 ; 
  else if(step3_data_out07_w != d_out_08) 
    step3_data_out07_error <= 1 ; 
  else
    step3_data_out07_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out08_error <= 0 ; 
  else if(step3_data_out08_w != d_out_09) 
    step3_data_out08_error <= 1 ; 
  else
    step3_data_out08_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out09_error <= 0 ; 
  else if(step3_data_out09_w != d_out_10) 
    step3_data_out09_error <= 1 ; 
  else
    step3_data_out09_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out10_error <= 0 ; 
  else if(step3_data_out10_w != d_out_11) 
    step3_data_out10_error <= 1 ; 
  else
    step3_data_out10_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out11_error <= 0 ; 
  else if(step3_data_out11_w != d_out_12) 
    step3_data_out11_error <= 1 ; 
  else
    step3_data_out11_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out12_error <= 0 ; 
  else if(step3_data_out12_w != d_out_13) 
    step3_data_out12_error <= 1 ; 
  else
    step3_data_out12_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out13_error <= 0 ; 
  else if(step3_data_out13_w != d_out_14) 
    step3_data_out13_error <= 1 ; 
  else
    step3_data_out13_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out14_error <= 0 ; 
  else if(step3_data_out14_w != d_out_15) 
    step3_data_out14_error <= 1 ; 
  else
    step3_data_out14_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out15_error <= 0 ; 
  else if(step3_data_out15_w != d_out_16) 
    step3_data_out15_error <= 1 ; 
  else
    step3_data_out15_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out16_error <= 0 ; 
  else if(step3_data_out16_w != d_out_17) 
    step3_data_out16_error <= 1 ; 
  else
    step3_data_out16_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out17_error <= 0 ; 
  else if(step3_data_out17_w != d_out_18) 
    step3_data_out17_error <= 1 ; 
  else
    step3_data_out17_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out18_error <= 0 ; 
  else if(step3_data_out18_w != d_out_19) 
    step3_data_out18_error <= 1 ; 
  else
    step3_data_out18_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out19_error <= 0 ; 
  else if(step3_data_out19_w != d_out_20) 
    step3_data_out19_error <= 1 ; 
  else
    step3_data_out19_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out20_error <= 0 ; 
  else if(step3_data_out20_w != d_out_21) 
    step3_data_out20_error <= 1 ; 
  else
    step3_data_out20_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out21_error <= 0 ; 
  else if(step3_data_out21_w != d_out_22) 
    step3_data_out21_error <= 1 ; 
  else
    step3_data_out21_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out22_error <= 0 ; 
  else if(step3_data_out22_w != d_out_23) 
    step3_data_out22_error <= 1 ; 
  else
    step3_data_out22_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out23_error <= 0 ; 
  else if(step3_data_out23_w != d_out_24) 
    step3_data_out23_error <= 1 ; 
  else
    step3_data_out23_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out24_error <= 0 ; 
  else if(step3_data_out24_w != d_out_25) 
    step3_data_out24_error <= 1 ; 
  else
    step3_data_out24_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out25_error <= 0 ; 
  else if(step3_data_out25_w != d_out_26) 
    step3_data_out25_error <= 1 ; 
  else
    step3_data_out25_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out26_error <= 0 ; 
  else if(step3_data_out26_w != d_out_27) 
    step3_data_out26_error <= 1 ; 
  else
    step3_data_out26_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out27_error <= 0 ; 
  else if(step3_data_out27_w != d_out_28) 
    step3_data_out27_error <= 1 ; 
  else
    step3_data_out27_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out28_error <= 0 ; 
  else if(step3_data_out28_w != d_out_29) 
    step3_data_out28_error <= 1 ; 
  else
    step3_data_out28_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out29_error <= 0 ; 
  else if(step3_data_out29_w != d_out_30) 
    step3_data_out29_error <= 1 ; 
  else
    step3_data_out29_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out30_error <= 0 ; 
  else if(step3_data_out30_w != d_out_31) 
    step3_data_out30_error <= 1 ; 
  else
    step3_data_out30_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out31_error <= 0 ; 
  else if(step3_data_out31_w != d_out_32) 
    step3_data_out31_error <= 1 ; 
  else
    step3_data_out31_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out32_error <= 0 ; 
  else if(step3_data_out32_w != d_out_33) 
    step3_data_out32_error <= 1 ; 
  else
    step3_data_out32_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out33_error <= 0 ; 
  else if(step3_data_out33_w != d_out_34) 
    step3_data_out33_error <= 1 ; 
  else
    step3_data_out33_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out34_error <= 0 ; 
  else if(step3_data_out34_w != d_out_35) 
    step3_data_out34_error <= 1 ; 
  else
    step3_data_out34_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out35_error <= 0 ; 
  else if(step3_data_out35_w != d_out_36) 
    step3_data_out35_error <= 1 ; 
  else
    step3_data_out35_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out36_error <= 0 ; 
  else if(step3_data_out36_w != d_out_37) 
    step3_data_out36_error <= 1 ; 
  else
    step3_data_out36_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out37_error <= 0 ; 
  else if(step3_data_out37_w != d_out_38) 
    step3_data_out37_error <= 1 ; 
  else
    step3_data_out37_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out38_error <= 0 ; 
  else if(step3_data_out38_w != d_out_39) 
    step3_data_out38_error <= 1 ; 
  else
    step3_data_out38_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out39_error <= 0 ; 
  else if(step3_data_out39_w != d_out_40) 
    step3_data_out39_error <= 1 ; 
  else
    step3_data_out39_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out40_error <= 0 ; 
  else if(step3_data_out40_w != d_out_41) 
    step3_data_out40_error <= 1 ; 
  else
    step3_data_out40_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out41_error <= 0 ; 
  else if(step3_data_out41_w != d_out_42) 
    step3_data_out41_error <= 1 ; 
  else
    step3_data_out41_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out42_error <= 0 ; 
  else if(step3_data_out42_w != d_out_43) 
    step3_data_out42_error <= 1 ; 
  else
    step3_data_out42_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out43_error <= 0 ; 
  else if(step3_data_out43_w != d_out_44) 
    step3_data_out43_error <= 1 ; 
  else
    step3_data_out43_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out44_error <= 0 ; 
  else if(step3_data_out44_w != d_out_45) 
    step3_data_out44_error <= 1 ; 
  else
    step3_data_out44_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out45_error <= 0 ; 
  else if(step3_data_out45_w != d_out_46) 
    step3_data_out45_error <= 1 ; 
  else
    step3_data_out45_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out46_error <= 0 ; 
  else if(step3_data_out46_w != d_out_47) 
    step3_data_out46_error <= 1 ; 
  else
    step3_data_out46_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out47_error <= 0 ; 
  else if(step3_data_out47_w != d_out_48) 
    step3_data_out47_error <= 1 ; 
  else
    step3_data_out47_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out48_error <= 0 ; 
  else if(step3_data_out48_w != d_out_49) 
    step3_data_out48_error <= 1 ; 
  else
    step3_data_out48_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out49_error <= 0 ; 
  else if(step3_data_out49_w != d_out_50) 
    step3_data_out49_error <= 1 ; 
  else
    step3_data_out49_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out50_error <= 0 ; 
  else if(step3_data_out50_w != d_out_51) 
    step3_data_out50_error <= 1 ; 
  else
    step3_data_out50_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out51_error <= 0 ; 
  else if(step3_data_out51_w != d_out_52) 
    step3_data_out51_error <= 1 ; 
  else
    step3_data_out51_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out52_error <= 0 ; 
  else if(step3_data_out52_w != d_out_53) 
    step3_data_out52_error <= 1 ; 
  else
    step3_data_out52_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out53_error <= 0 ; 
  else if(step3_data_out53_w != d_out_54) 
    step3_data_out53_error <= 1 ; 
  else
    step3_data_out53_error <= 0 ; 
end




always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out54_error <= 0 ; 
  else if(step3_data_out54_w != d_out_55) 
    step3_data_out54_error <= 1 ; 
  else
    step3_data_out54_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out55_error <= 0 ; 
  else if(step3_data_out55_w != d_out_56) 
    step3_data_out55_error <= 1 ; 
  else
    step3_data_out55_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out56_error <= 0 ; 
  else if(step3_data_out56_w != d_out_57) 
    step3_data_out56_error <= 1 ; 
  else
    step3_data_out56_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out57_error <= 0 ; 
  else if(step3_data_out57_w != d_out_58) 
    step3_data_out57_error <= 1 ; 
  else
    step3_data_out57_error <= 0 ; 
end

always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out58_error <= 0 ; 
  else if(step3_data_out58_w != d_out_59) 
    step3_data_out58_error <= 1 ; 
  else
    step3_data_out58_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out59_error <= 0 ; 
  else if(step3_data_out59_w != d_out_59) 
    step3_data_out59_error <= 1 ; 
  else
    step3_data_out59_error <= 0 ; 
end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out60_error <= 0 ; 
  else if(step3_data_out60_w != d_out_61) 
    step3_data_out60_error <= 1 ; 
  else
    step3_data_out60_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out61_error <= 0 ; 
  else if(step3_data_out61_w != d_out_62) 
    step3_data_out61_error <= 1 ; 
  else
    step3_data_out61_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out62_error <= 0 ; 
  else if(step3_data_out62_w != d_out_63) 
    step3_data_out62_error <= 1 ; 
  else
    step3_data_out62_error <= 0 ; 
end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    step3_data_out63_error <= 0 ; 
  else if(step3_data_out63_w != d_out_64) 
    step3_data_out63_error <= 1 ; 
  else
    step3_data_out63_error <= 0 ; 
end







// 周期为10ns
always #5 clk = ~clk;


// 启动，把txt数据读进来
initial
begin

$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in00_x.txt",step3_data_in00);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in01_x.txt",step3_data_in01);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in02_x.txt",step3_data_in02);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in03_x.txt",step3_data_in03);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in04_x.txt",step3_data_in04);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in05_x.txt",step3_data_in05);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in06_x.txt",step3_data_in06);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in07_x.txt",step3_data_in07);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in08_x.txt",step3_data_in08);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in09_x.txt",step3_data_in09);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in10_x.txt",step3_data_in10);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in11_x.txt",step3_data_in11);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in12_x.txt",step3_data_in12);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in13_x.txt",step3_data_in13);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in14_x.txt",step3_data_in14);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in15_x.txt",step3_data_in15);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in16_x.txt",step3_data_in16);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in17_x.txt",step3_data_in17);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in18_x.txt",step3_data_in18);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in19_x.txt",step3_data_in19);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in20_x.txt",step3_data_in20);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in21_x.txt",step3_data_in21);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in22_x.txt",step3_data_in22);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in23_x.txt",step3_data_in23);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in24_x.txt",step3_data_in24);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in25_x.txt",step3_data_in25);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in26_x.txt",step3_data_in26);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in27_x.txt",step3_data_in27);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in28_x.txt",step3_data_in28);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in29_x.txt",step3_data_in29);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in30_x.txt",step3_data_in30);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_in/step3_data_in31_x.txt",step3_data_in31);

$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out00_x.txt",step3_data_out00);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out01_x.txt",step3_data_out01);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out02_x.txt",step3_data_out02);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out03_x.txt",step3_data_out03);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out04_x.txt",step3_data_out04);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out05_x.txt",step3_data_out05);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out06_x.txt",step3_data_out06);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out07_x.txt",step3_data_out07);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out08_x.txt",step3_data_out08);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out09_x.txt",step3_data_out09);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out10_x.txt",step3_data_out10);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out11_x.txt",step3_data_out11);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out12_x.txt",step3_data_out12);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out13_x.txt",step3_data_out13);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out14_x.txt",step3_data_out14);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out15_x.txt",step3_data_out15);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out16_x.txt",step3_data_out16);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out17_x.txt",step3_data_out17);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out18_x.txt",step3_data_out18);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out19_x.txt",step3_data_out19);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out20_x.txt",step3_data_out20);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out21_x.txt",step3_data_out21);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out22_x.txt",step3_data_out22);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out23_x.txt",step3_data_out23);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out24_x.txt",step3_data_out24);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out25_x.txt",step3_data_out25);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out26_x.txt",step3_data_out26);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out27_x.txt",step3_data_out27);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out28_x.txt",step3_data_out28);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out29_x.txt",step3_data_out29);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out30_x.txt",step3_data_out30);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out31_x.txt",step3_data_out31);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out32_x.txt",step3_data_out32);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out33_x.txt",step3_data_out33);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out34_x.txt",step3_data_out34);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out35_x.txt",step3_data_out35);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out36_x.txt",step3_data_out36);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out37_x.txt",step3_data_out37);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out38_x.txt",step3_data_out38);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out39_x.txt",step3_data_out39);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out40_x.txt",step3_data_out40);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out41_x.txt",step3_data_out41);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out42_x.txt",step3_data_out42);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out43_x.txt",step3_data_out43);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out44_x.txt",step3_data_out44);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out45_x.txt",step3_data_out45);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out46_x.txt",step3_data_out46);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out47_x.txt",step3_data_out47);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out48_x.txt",step3_data_out48);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out49_x.txt",step3_data_out49);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out50_x.txt",step3_data_out50);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out51_x.txt",step3_data_out51);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out52_x.txt",step3_data_out52);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out53_x.txt",step3_data_out53);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out54_x.txt",step3_data_out54);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out55_x.txt",step3_data_out55);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out56_x.txt",step3_data_out56);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out57_x.txt",step3_data_out57);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out58_x.txt",step3_data_out58);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out59_x.txt",step3_data_out59);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out60_x.txt",step3_data_out60);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out61_x.txt",step3_data_out61);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out62_x.txt",step3_data_out62);
$readmemh("C:/Users/xuyan/Desktop/RNTT/02_hardware/Four_step_32_64_NTT_v5/Z0_tb_test_data/step3/data_out/step3_data_out63_x.txt",step3_data_out63);


clk       = 1'b1   ;
rstn      = 1'b0   ;
d1_en     = 1'b0   ; 
d2_en     = 1'b0   ; 
d3_en     = 1'b0   ; 
#15 
rstn      = 1'd1   ;
#5

#40
d1_en    = 1'b1   ; 

#320
d2_en    = 1'b1   ; 
#320
d3_en    = 1'b1   ; 

#640;

#640;
#640;
#640;
#640;
#640;
#640;

d1_en     = 1'b0   ; 
#640;
#640;
#640;

$finish;

end














Third_step Third_step(
.clk      (clk     ) ,
.rstn     (rstn    ) ,
.d1_en    (d1_en   ) ,  // 输入数据有效的时候才开始存
.d1_in_01 (d1_in_01) ,
.d1_in_02 (d1_in_02) ,
.d1_in_03 (d1_in_03) ,
.d1_in_04 (d1_in_04) ,
.d1_in_05 (d1_in_05) ,
.d1_in_06 (d1_in_06) ,
.d1_in_07 (d1_in_07) ,
.d1_in_08 (d1_in_08) ,
.d1_in_09 (d1_in_09) ,
.d1_in_10 (d1_in_10) ,
.d1_in_11 (d1_in_11) ,
.d1_in_12 (d1_in_12) ,
.d1_in_13 (d1_in_13) ,
.d1_in_14 (d1_in_14) ,
.d1_in_15 (d1_in_15) ,
.d1_in_16 (d1_in_16) ,
.d1_in_17 (d1_in_17) ,
.d1_in_18 (d1_in_18) ,
.d1_in_19 (d1_in_19) ,
.d1_in_20 (d1_in_20) ,
.d1_in_21 (d1_in_21) ,
.d1_in_22 (d1_in_22) ,
.d1_in_23 (d1_in_23) ,
.d1_in_24 (d1_in_24) ,
.d1_in_25 (d1_in_25) ,
.d1_in_26 (d1_in_26) ,
.d1_in_27 (d1_in_27) ,
.d1_in_28 (d1_in_28) ,
.d1_in_29 (d1_in_29) ,
.d1_in_30 (d1_in_30) ,
.d1_in_31 (d1_in_31) ,
.d1_in_32 (d1_in_32) ,
.d2_in_01 (d2_in_01) ,
.d2_in_02 (d2_in_02) ,
.d2_in_03 (d2_in_03) ,
.d2_in_04 (d2_in_04) ,
.d2_in_05 (d2_in_05) ,
.d2_in_06 (d2_in_06) ,
.d2_in_07 (d2_in_07) ,
.d2_in_08 (d2_in_08) ,
.d2_in_09 (d2_in_09) ,
.d2_in_10 (d2_in_10) ,
.d2_in_11 (d2_in_11) ,
.d2_in_12 (d2_in_12) ,
.d2_in_13 (d2_in_13) ,
.d2_in_14 (d2_in_14) ,
.d2_in_15 (d2_in_15) ,
.d2_in_16 (d2_in_16) ,
.d2_in_17 (d2_in_17) ,
.d2_in_18 (d2_in_18) ,
.d2_in_19 (d2_in_19) ,
.d2_in_20 (d2_in_20) ,
.d2_in_21 (d2_in_21) ,
.d2_in_22 (d2_in_22) ,
.d2_in_23 (d2_in_23) ,
.d2_in_24 (d2_in_24) ,
.d2_in_25 (d2_in_25) ,
.d2_in_26 (d2_in_26) ,
.d2_in_27 (d2_in_27) ,
.d2_in_28 (d2_in_28) ,
.d2_in_29 (d2_in_29) ,
.d2_in_30 (d2_in_30) ,
.d2_in_31 (d2_in_31) ,
.d2_in_32 (d2_in_32) ,
.d_out_01 (d_out_01) , 
.d_out_02 (d_out_02) ,
.d_out_03 (d_out_03) ,
.d_out_04 (d_out_04) ,
.d_out_05 (d_out_05) ,
.d_out_06 (d_out_06) ,
.d_out_07 (d_out_07) ,
.d_out_08 (d_out_08) ,
.d_out_09 (d_out_09) ,
.d_out_10 (d_out_10) ,
.d_out_11 (d_out_11) ,
.d_out_12 (d_out_12) ,
.d_out_13 (d_out_13) ,
.d_out_14 (d_out_14) ,
.d_out_15 (d_out_15) ,
.d_out_16 (d_out_16) ,
.d_out_17 (d_out_17) , 
.d_out_18 (d_out_18) ,
.d_out_19 (d_out_19) ,
.d_out_20 (d_out_20) ,
.d_out_21 (d_out_21) ,
.d_out_22 (d_out_22) ,
.d_out_23 (d_out_23) ,
.d_out_24 (d_out_24) ,
.d_out_25 (d_out_25) ,
.d_out_26 (d_out_26) ,
.d_out_27 (d_out_27) ,
.d_out_28 (d_out_28) ,
.d_out_29 (d_out_29) ,
.d_out_30 (d_out_30) ,
.d_out_31 (d_out_31) ,
.d_out_32 (d_out_32) ,
.d_out_33 (d_out_33) ,
.d_out_34 (d_out_34) ,
.d_out_35 (d_out_35) ,
.d_out_36 (d_out_36) ,
.d_out_37 (d_out_37) ,
.d_out_38 (d_out_38) ,
.d_out_39 (d_out_39) ,
.d_out_40 (d_out_40) ,
.d_out_41 (d_out_41) ,
.d_out_42 (d_out_42) ,
.d_out_43 (d_out_43) ,
.d_out_44 (d_out_44) ,
.d_out_45 (d_out_45) ,
.d_out_46 (d_out_46) ,
.d_out_47 (d_out_47) ,
.d_out_48 (d_out_48) ,
.d_out_49 (d_out_49) ,
.d_out_50 (d_out_50) ,
.d_out_51 (d_out_51) ,
.d_out_52 (d_out_52) ,
.d_out_53 (d_out_53) ,
.d_out_54 (d_out_54) ,
.d_out_55 (d_out_55) ,
.d_out_56 (d_out_56) ,
.d_out_57 (d_out_57) ,
.d_out_58 (d_out_58) ,
.d_out_59 (d_out_59) ,
.d_out_60 (d_out_60) ,
.d_out_61 (d_out_61) ,
.d_out_62 (d_out_62) ,
.d_out_63 (d_out_63) ,
.d_out_64 (d_out_64) 

);





















endmodule

