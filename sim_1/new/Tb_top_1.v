`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"


module Tb_top_1();
parameter period = 10;
reg                    clk    ;        
reg                   rstn    ;       
reg         fs_NTT_begin_1    ;
reg [2:0] mode;
reg SC_singal;   
//can delete 1
reg [`DW-1:0] data_in_poly01_00;
reg [`DW-1:0] data_in_poly01_01;
reg [`DW-1:0] data_in_poly01_02;
reg [`DW-1:0] data_in_poly01_03;
reg [`DW-1:0] data_in_poly01_04;
reg [`DW-1:0] data_in_poly01_05;
reg [`DW-1:0] data_in_poly01_06;
reg [`DW-1:0] data_in_poly01_07;
reg [`DW-1:0] data_in_poly01_08;
reg [`DW-1:0] data_in_poly01_09;
reg [`DW-1:0] data_in_poly01_10;
reg [`DW-1:0] data_in_poly01_11;
reg [`DW-1:0] data_in_poly01_12;
reg [`DW-1:0] data_in_poly01_13;
reg [`DW-1:0] data_in_poly01_14;
reg [`DW-1:0] data_in_poly01_15;
reg [`DW-1:0] data_in_poly01_16;
reg [`DW-1:0] data_in_poly01_17;
reg [`DW-1:0] data_in_poly01_18;
reg [`DW-1:0] data_in_poly01_19;
reg [`DW-1:0] data_in_poly01_20;
reg [`DW-1:0] data_in_poly01_21;
reg [`DW-1:0] data_in_poly01_22;
reg [`DW-1:0] data_in_poly01_23;
reg [`DW-1:0] data_in_poly01_24;
reg [`DW-1:0] data_in_poly01_25;
reg [`DW-1:0] data_in_poly01_26;
reg [`DW-1:0] data_in_poly01_27;
reg [`DW-1:0] data_in_poly01_28;
reg [`DW-1:0] data_in_poly01_29;
reg [`DW-1:0] data_in_poly01_30;
reg [`DW-1:0] data_in_poly01_31;
reg [`DW-1:0] data_in_poly02_00;
reg [`DW-1:0] data_in_poly02_01;
reg [`DW-1:0] data_in_poly02_02;
reg [`DW-1:0] data_in_poly02_03;
reg [`DW-1:0] data_in_poly02_04;
reg [`DW-1:0] data_in_poly02_05;
reg [`DW-1:0] data_in_poly02_06;
reg [`DW-1:0] data_in_poly02_07;
reg [`DW-1:0] data_in_poly02_08;
reg [`DW-1:0] data_in_poly02_09;
reg [`DW-1:0] data_in_poly02_10;
reg [`DW-1:0] data_in_poly02_11;
reg [`DW-1:0] data_in_poly02_12;
reg [`DW-1:0] data_in_poly02_13;
reg [`DW-1:0] data_in_poly02_14;
reg [`DW-1:0] data_in_poly02_15;
reg [`DW-1:0] data_in_poly02_16;
reg [`DW-1:0] data_in_poly02_17;
reg [`DW-1:0] data_in_poly02_18;
reg [`DW-1:0] data_in_poly02_19;
reg [`DW-1:0] data_in_poly02_20;
reg [`DW-1:0] data_in_poly02_21;
reg [`DW-1:0] data_in_poly02_22;
reg [`DW-1:0] data_in_poly02_23;
reg [`DW-1:0] data_in_poly02_24;
reg [`DW-1:0] data_in_poly02_25;
reg [`DW-1:0] data_in_poly02_26;
reg [`DW-1:0] data_in_poly02_27;
reg [`DW-1:0] data_in_poly02_28;
reg [`DW-1:0] data_in_poly02_29;
reg [`DW-1:0] data_in_poly02_30;
reg [`DW-1:0] data_in_poly02_31;






wire           data_out_vaild ;
wire [`DW-1:0] data_out_poly01_00;
wire [`DW-1:0] data_out_poly01_01;
wire [`DW-1:0] data_out_poly01_02;
wire [`DW-1:0] data_out_poly01_03;
wire [`DW-1:0] data_out_poly01_04;
wire [`DW-1:0] data_out_poly01_05;
wire [`DW-1:0] data_out_poly01_06;
wire [`DW-1:0] data_out_poly01_07;
wire [`DW-1:0] data_out_poly01_08;
wire [`DW-1:0] data_out_poly01_09;
wire [`DW-1:0] data_out_poly01_10;
wire [`DW-1:0] data_out_poly01_11;
wire [`DW-1:0] data_out_poly01_12;
wire [`DW-1:0] data_out_poly01_13;
wire [`DW-1:0] data_out_poly01_14;
wire [`DW-1:0] data_out_poly01_15;
wire [`DW-1:0] data_out_poly01_16;
wire [`DW-1:0] data_out_poly01_17;
wire [`DW-1:0] data_out_poly01_18;
wire [`DW-1:0] data_out_poly01_19;
wire [`DW-1:0] data_out_poly01_20;
wire [`DW-1:0] data_out_poly01_21;
wire [`DW-1:0] data_out_poly01_22;
wire [`DW-1:0] data_out_poly01_23;
wire [`DW-1:0] data_out_poly01_24;
wire [`DW-1:0] data_out_poly01_25;
wire [`DW-1:0] data_out_poly01_26;
wire [`DW-1:0] data_out_poly01_27;
wire [`DW-1:0] data_out_poly01_28;
wire [`DW-1:0] data_out_poly01_29;
wire [`DW-1:0] data_out_poly01_30;
wire [`DW-1:0] data_out_poly01_31;
wire [`DW-1:0] data_out_poly02_00;
wire [`DW-1:0] data_out_poly02_01;
wire [`DW-1:0] data_out_poly02_02;
wire [`DW-1:0] data_out_poly02_03;
wire [`DW-1:0] data_out_poly02_04;
wire [`DW-1:0] data_out_poly02_05;
wire [`DW-1:0] data_out_poly02_06;
wire [`DW-1:0] data_out_poly02_07;
wire [`DW-1:0] data_out_poly02_08;
wire [`DW-1:0] data_out_poly02_09;
wire [`DW-1:0] data_out_poly02_10;
wire [`DW-1:0] data_out_poly02_11;
wire [`DW-1:0] data_out_poly02_12;
wire [`DW-1:0] data_out_poly02_13;
wire [`DW-1:0] data_out_poly02_14;
wire [`DW-1:0] data_out_poly02_15;
wire [`DW-1:0] data_out_poly02_16;
wire [`DW-1:0] data_out_poly02_17;
wire [`DW-1:0] data_out_poly02_18;
wire [`DW-1:0] data_out_poly02_19;
wire [`DW-1:0] data_out_poly02_20;
wire [`DW-1:0] data_out_poly02_21;
wire [`DW-1:0] data_out_poly02_22;
wire [`DW-1:0] data_out_poly02_23;
wire [`DW-1:0] data_out_poly02_24;
wire [`DW-1:0] data_out_poly02_25;
wire [`DW-1:0] data_out_poly02_26;
wire [`DW-1:0] data_out_poly02_27;
wire [`DW-1:0] data_out_poly02_28;
wire [`DW-1:0] data_out_poly02_29;
wire [`DW-1:0] data_out_poly02_30;
wire [`DW-1:0] data_out_poly02_31;









// 自动生成的寄存器定义

// 自动生成的寄存器定义

// 自动生成的寄存器定义

// 自动生成的寄存器定义

// 自动生成的寄存器定义

// 自动生成的寄存器定义
// 自动生成的寄存器定义

reg  [`DW-1:0]  top_data_in_poly01_00[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_01[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_02[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_03[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_04[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_05[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_06[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_07[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_08[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_09[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_10[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_11[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_12[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_13[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_14[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_15[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_16[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_17[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_18[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_19[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_20[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_21[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_22[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_23[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_24[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_25[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_26[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_27[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_28[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_29[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_30[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly01_31[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_00[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_01[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_02[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_03[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_04[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_05[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_06[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_07[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_08[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_09[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_10[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_11[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_12[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_13[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_14[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_15[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_16[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_17[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_18[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_19[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_20[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_21[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_22[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_23[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_24[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_25[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_26[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_27[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_28[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_29[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_30[`depth_32-1:0];
reg  [`DW-1:0]  top_data_in_poly02_31[`depth_32-1:0];


reg  [`DW-1:0]  top_data_out_poly01_00[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_01[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_02[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_03[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_04[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_05[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_06[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_07[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_08[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_09[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_10[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_11[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_12[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_13[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_14[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_15[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_16[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_17[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_18[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_19[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_20[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_21[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_22[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_23[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_24[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_25[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_26[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_27[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_28[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_29[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_30[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly01_31[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_00[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_01[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_02[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_03[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_04[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_05[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_06[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_07[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_08[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_09[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_10[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_11[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_12[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_13[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_14[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_15[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_16[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_17[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_18[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_19[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_20[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_21[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_22[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_23[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_24[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_25[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_26[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_27[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_28[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_29[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_30[`depth_32-1:0];
reg  [`DW-1:0]  top_data_out_poly02_31[`depth_32-1:0];





wire data_out_poly01_00_error;
wire data_out_poly01_01_error;
wire data_out_poly01_02_error;
wire data_out_poly01_03_error;
wire data_out_poly01_04_error;
wire data_out_poly01_05_error;
wire data_out_poly01_06_error;
wire data_out_poly01_07_error;
wire data_out_poly01_08_error;
wire data_out_poly01_09_error;
wire data_out_poly01_10_error;
wire data_out_poly01_11_error;
wire data_out_poly01_12_error;
wire data_out_poly01_13_error;
wire data_out_poly01_14_error;
wire data_out_poly01_15_error;
wire data_out_poly01_16_error;
wire data_out_poly01_17_error;
wire data_out_poly01_18_error;
wire data_out_poly01_19_error;
wire data_out_poly01_20_error;
wire data_out_poly01_21_error;
wire data_out_poly01_22_error;
wire data_out_poly01_23_error;
wire data_out_poly01_24_error;
wire data_out_poly01_25_error;
wire data_out_poly01_26_error;
wire data_out_poly01_27_error;
wire data_out_poly01_28_error;
wire data_out_poly01_29_error;
wire data_out_poly01_30_error;
wire data_out_poly01_31_error;
wire data_out_poly02_00_error;
wire data_out_poly02_01_error;
wire data_out_poly02_02_error;
wire data_out_poly02_03_error;
wire data_out_poly02_04_error;
wire data_out_poly02_05_error;
wire data_out_poly02_06_error;
wire data_out_poly02_07_error;
wire data_out_poly02_08_error;
wire data_out_poly02_09_error;
wire data_out_poly02_10_error;
wire data_out_poly02_11_error;
wire data_out_poly02_12_error;
wire data_out_poly02_13_error;
wire data_out_poly02_14_error;
wire data_out_poly02_15_error;
wire data_out_poly02_16_error;
wire data_out_poly02_17_error;
wire data_out_poly02_18_error;
wire data_out_poly02_19_error;
wire data_out_poly02_20_error;
wire data_out_poly02_21_error;
wire data_out_poly02_22_error;
wire data_out_poly02_23_error;
wire data_out_poly02_24_error;
wire data_out_poly02_25_error;
wire data_out_poly02_26_error;
wire data_out_poly02_27_error;
wire data_out_poly02_28_error;
wire data_out_poly02_29_error;
wire data_out_poly02_30_error;
wire data_out_poly02_31_error;




wire [`DW-1:0] data_out_poly01_00_w;
wire [`DW-1:0] data_out_poly01_01_w;
wire [`DW-1:0] data_out_poly01_02_w;
wire [`DW-1:0] data_out_poly01_03_w;
wire [`DW-1:0] data_out_poly01_04_w;
wire [`DW-1:0] data_out_poly01_05_w;
wire [`DW-1:0] data_out_poly01_06_w;
wire [`DW-1:0] data_out_poly01_07_w;
wire [`DW-1:0] data_out_poly01_08_w;
wire [`DW-1:0] data_out_poly01_09_w;
wire [`DW-1:0] data_out_poly01_10_w;
wire [`DW-1:0] data_out_poly01_11_w;
wire [`DW-1:0] data_out_poly01_12_w;
wire [`DW-1:0] data_out_poly01_13_w;
wire [`DW-1:0] data_out_poly01_14_w;
wire [`DW-1:0] data_out_poly01_15_w;
wire [`DW-1:0] data_out_poly01_16_w;
wire [`DW-1:0] data_out_poly01_17_w;
wire [`DW-1:0] data_out_poly01_18_w;
wire [`DW-1:0] data_out_poly01_19_w;
wire [`DW-1:0] data_out_poly01_20_w;
wire [`DW-1:0] data_out_poly01_21_w;
wire [`DW-1:0] data_out_poly01_22_w;
wire [`DW-1:0] data_out_poly01_23_w;
wire [`DW-1:0] data_out_poly01_24_w;
wire [`DW-1:0] data_out_poly01_25_w;
wire [`DW-1:0] data_out_poly01_26_w;
wire [`DW-1:0] data_out_poly01_27_w;
wire [`DW-1:0] data_out_poly01_28_w;
wire [`DW-1:0] data_out_poly01_29_w;
wire [`DW-1:0] data_out_poly01_30_w;
wire [`DW-1:0] data_out_poly01_31_w;
wire [`DW-1:0] data_out_poly02_00_w;
wire [`DW-1:0] data_out_poly02_01_w;
wire [`DW-1:0] data_out_poly02_02_w;
wire [`DW-1:0] data_out_poly02_03_w;
wire [`DW-1:0] data_out_poly02_04_w;
wire [`DW-1:0] data_out_poly02_05_w;
wire [`DW-1:0] data_out_poly02_06_w;
wire [`DW-1:0] data_out_poly02_07_w;
wire [`DW-1:0] data_out_poly02_08_w;
wire [`DW-1:0] data_out_poly02_09_w;
wire [`DW-1:0] data_out_poly02_10_w;
wire [`DW-1:0] data_out_poly02_11_w;
wire [`DW-1:0] data_out_poly02_12_w;
wire [`DW-1:0] data_out_poly02_13_w;
wire [`DW-1:0] data_out_poly02_14_w;
wire [`DW-1:0] data_out_poly02_15_w;
wire [`DW-1:0] data_out_poly02_16_w;
wire [`DW-1:0] data_out_poly02_17_w;
wire [`DW-1:0] data_out_poly02_18_w;
wire [`DW-1:0] data_out_poly02_19_w;
wire [`DW-1:0] data_out_poly02_20_w;
wire [`DW-1:0] data_out_poly02_21_w;
wire [`DW-1:0] data_out_poly02_22_w;
wire [`DW-1:0] data_out_poly02_23_w;
wire [`DW-1:0] data_out_poly02_24_w;
wire [`DW-1:0] data_out_poly02_25_w;
wire [`DW-1:0] data_out_poly02_26_w;
wire [`DW-1:0] data_out_poly02_27_w;
wire [`DW-1:0] data_out_poly02_28_w;
wire [`DW-1:0] data_out_poly02_29_w;
wire [`DW-1:0] data_out_poly02_30_w;
wire [`DW-1:0] data_out_poly02_31_w;





//reg d2_en,d3_en;



//2^6=64   65536/64/16=64
//reg [5:0] addr2,addr1;
reg [4:0] addr1;

//2^5=32   
//reg [4:0]  addr3;

//65536/16/64=64
reg [4:0]  addr3;
// reg enable_r1,enable_r2,enable_r3,enable_r4,enable_r5,enable_r6,enable_r7;

// reg enable_r1


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr1 <= 0 ; 
  else if(fs_NTT_begin_1)   // fs_NTT_begin_1=1 first 2048 point NTT work 使能信号有效，数据开始往里面�?
    addr1 <= addr1 + 1 ; 
  else
    addr1 <= 0 ; 
end


//always@(posedge clk or negedge rstn)
//begin
//  if(!rstn)
//    addr2 <= 0 ; 
//  else if(fs_NTT_begin_2)   //// second 2048 point NTTwork  使能信号有效，数据开始往里面�?
//    addr2 <= addr2 + 1 ; 
//  else
//    addr2 <= 0 ; 
//end



always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr3 <= 0 ; 
  else if(data_out_vaild)   // 使能data_out_vaild=1 begin output信号有效，数据开始往里面�?
    addr3 <= addr3 + 1 ; 
  else
    addr3 <= 0 ; 
end









// 把数组里面的数据输入到硬件模块里
//data_in_01 <= top_data_in00[addr1]  ;
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      
   data_in_poly01_00<= 0 ;
   data_in_poly01_01<= 0 ;
   data_in_poly01_02<= 0 ;
   data_in_poly01_03<= 0 ;
   data_in_poly01_04<= 0 ;
   data_in_poly01_05<= 0 ;
   data_in_poly01_06<= 0 ;
   data_in_poly01_07<= 0 ;
   data_in_poly01_08<= 0 ;
   data_in_poly01_09<= 0 ;
   data_in_poly01_10<= 0 ;
   data_in_poly01_11<= 0 ;
   data_in_poly01_12<= 0 ;
   data_in_poly01_13<= 0 ;
   data_in_poly01_14<= 0 ;
   data_in_poly01_15<= 0 ;
   data_in_poly01_16<= 0 ;
   data_in_poly01_17<= 0 ;
   data_in_poly01_18<= 0 ;
   data_in_poly01_19<= 0 ;
   data_in_poly01_20<= 0 ;
   data_in_poly01_21<= 0 ;
   data_in_poly01_22<= 0 ;
   data_in_poly01_23<= 0 ;
   data_in_poly01_24<= 0 ;
   data_in_poly01_25<= 0 ;
   data_in_poly01_26<= 0 ;
   data_in_poly01_27<= 0 ;
   data_in_poly01_28<= 0 ;
   data_in_poly01_29<= 0 ;
   data_in_poly01_30<= 0 ;
   data_in_poly01_31<= 0 ;
   data_in_poly02_00<= 0 ;
   data_in_poly02_01<= 0 ;
   data_in_poly02_02<= 0 ;
   data_in_poly02_03<= 0 ;
   data_in_poly02_04<= 0 ;
   data_in_poly02_05<= 0 ;
   data_in_poly02_06<= 0 ;
   data_in_poly02_07<= 0 ;
   data_in_poly02_08<= 0 ;
   data_in_poly02_09<= 0 ;
   data_in_poly02_10<= 0 ;
   data_in_poly02_11<= 0 ;
   data_in_poly02_12<= 0 ;
   data_in_poly02_13<= 0 ;
   data_in_poly02_14<= 0 ;
   data_in_poly02_15<= 0 ;
   data_in_poly02_16<= 0 ;
   data_in_poly02_17<= 0 ;
   data_in_poly02_18<= 0 ;
   data_in_poly02_19<= 0 ;
   data_in_poly02_20<= 0 ;
   data_in_poly02_21<= 0 ;
   data_in_poly02_22<= 0 ;
   data_in_poly02_23<= 0 ;
   data_in_poly02_24<= 0 ;
   data_in_poly02_25<= 0 ;
   data_in_poly02_26<= 0 ;
   data_in_poly02_27<= 0 ;
   data_in_poly02_28<= 0 ;
   data_in_poly02_29<= 0 ;
   data_in_poly02_30<= 0 ;
   data_in_poly02_31<= 0 ;
  
  
   
    end	 
  else if(fs_NTT_begin_1 == 1) 
    begin

      
   data_in_poly01_00<=top_data_in_poly01_00[addr1] ;
   data_in_poly01_01<=top_data_in_poly01_01[addr1] ;
   data_in_poly01_02<=top_data_in_poly01_02[addr1] ;
   data_in_poly01_03<=top_data_in_poly01_03[addr1] ;
   data_in_poly01_04<=top_data_in_poly01_04[addr1] ;
   data_in_poly01_05<=top_data_in_poly01_05[addr1] ;
   data_in_poly01_06<=top_data_in_poly01_06[addr1] ;
   data_in_poly01_07<=top_data_in_poly01_07[addr1] ;
   data_in_poly01_08<=top_data_in_poly01_08[addr1] ;
   data_in_poly01_09<=top_data_in_poly01_09[addr1] ;
   data_in_poly01_10<=top_data_in_poly01_10[addr1] ;
   data_in_poly01_11<=top_data_in_poly01_11[addr1] ;
   data_in_poly01_12<=top_data_in_poly01_12[addr1] ;
   data_in_poly01_13<=top_data_in_poly01_13[addr1] ;
   data_in_poly01_14<=top_data_in_poly01_14[addr1] ;
   data_in_poly01_15<=top_data_in_poly01_15[addr1] ;
   data_in_poly01_16<=top_data_in_poly01_16[addr1] ;
   data_in_poly01_17<=top_data_in_poly01_17[addr1] ;
   data_in_poly01_18<=top_data_in_poly01_18[addr1] ;
   data_in_poly01_19<=top_data_in_poly01_19[addr1] ;
   data_in_poly01_20<=top_data_in_poly01_20[addr1] ;
   data_in_poly01_21<=top_data_in_poly01_21[addr1] ;
   data_in_poly01_22<=top_data_in_poly01_22[addr1] ;
   data_in_poly01_23<=top_data_in_poly01_23[addr1] ;
   data_in_poly01_24<=top_data_in_poly01_24[addr1] ;
   data_in_poly01_25<=top_data_in_poly01_25[addr1] ;
   data_in_poly01_26<=top_data_in_poly01_26[addr1] ;
   data_in_poly01_27<=top_data_in_poly01_27[addr1] ;
   data_in_poly01_28<=top_data_in_poly01_28[addr1] ;
   data_in_poly01_29<=top_data_in_poly01_29[addr1] ;
   data_in_poly01_30<=top_data_in_poly01_30[addr1] ;
   data_in_poly01_31<=top_data_in_poly01_31[addr1] ;
   data_in_poly02_00<=top_data_in_poly02_00[addr1] ;
   data_in_poly02_01<=top_data_in_poly02_01[addr1] ;
   data_in_poly02_02<=top_data_in_poly02_02[addr1] ;
   data_in_poly02_03<=top_data_in_poly02_03[addr1] ;
   data_in_poly02_04<=top_data_in_poly02_04[addr1] ;
   data_in_poly02_05<=top_data_in_poly02_05[addr1] ;
   data_in_poly02_06<=top_data_in_poly02_06[addr1] ;
   data_in_poly02_07<=top_data_in_poly02_07[addr1] ;
   data_in_poly02_08<=top_data_in_poly02_08[addr1] ;
   data_in_poly02_09<=top_data_in_poly02_09[addr1] ;
   data_in_poly02_10<=top_data_in_poly02_10[addr1] ;
   data_in_poly02_11<=top_data_in_poly02_11[addr1] ;
   data_in_poly02_12<=top_data_in_poly02_12[addr1] ;
   data_in_poly02_13<=top_data_in_poly02_13[addr1] ;
   data_in_poly02_14<=top_data_in_poly02_14[addr1] ;
   data_in_poly02_15<=top_data_in_poly02_15[addr1] ;
   data_in_poly02_16<=top_data_in_poly02_16[addr1] ;
   data_in_poly02_17<=top_data_in_poly02_17[addr1] ;
   data_in_poly02_18<=top_data_in_poly02_18[addr1] ;
   data_in_poly02_19<=top_data_in_poly02_19[addr1] ;
   data_in_poly02_20<=top_data_in_poly02_20[addr1] ;
   data_in_poly02_21<=top_data_in_poly02_21[addr1] ;
   data_in_poly02_22<=top_data_in_poly02_22[addr1] ;
   data_in_poly02_23<=top_data_in_poly02_23[addr1] ;
   data_in_poly02_24<=top_data_in_poly02_24[addr1] ;
   data_in_poly02_25<=top_data_in_poly02_25[addr1] ;
   data_in_poly02_26<=top_data_in_poly02_26[addr1] ;
   data_in_poly02_27<=top_data_in_poly02_27[addr1] ;
   data_in_poly02_28<=top_data_in_poly02_28[addr1] ;
   data_in_poly02_29<=top_data_in_poly02_29[addr1] ;
   data_in_poly02_30<=top_data_in_poly02_30[addr1] ;
   data_in_poly02_31<=top_data_in_poly02_31[addr1] ;

  
  
    end	
end


assign   data_out_poly01_00_w = top_data_out_poly01_00[addr3];
assign   data_out_poly01_01_w = top_data_out_poly01_01[addr3];
assign   data_out_poly01_02_w = top_data_out_poly01_02[addr3];
assign   data_out_poly01_03_w = top_data_out_poly01_03[addr3];
assign   data_out_poly01_04_w = top_data_out_poly01_04[addr3];
assign   data_out_poly01_05_w = top_data_out_poly01_05[addr3];
assign   data_out_poly01_06_w = top_data_out_poly01_06[addr3];
assign   data_out_poly01_07_w = top_data_out_poly01_07[addr3];
assign   data_out_poly01_08_w = top_data_out_poly01_08[addr3];
assign   data_out_poly01_09_w = top_data_out_poly01_09[addr3];
assign   data_out_poly01_10_w = top_data_out_poly01_10[addr3];
assign   data_out_poly01_11_w = top_data_out_poly01_11[addr3];
assign   data_out_poly01_12_w = top_data_out_poly01_12[addr3];
assign   data_out_poly01_13_w = top_data_out_poly01_13[addr3];
assign   data_out_poly01_14_w = top_data_out_poly01_14[addr3];
assign   data_out_poly01_15_w = top_data_out_poly01_15[addr3];
assign   data_out_poly01_16_w = top_data_out_poly01_16[addr3];
assign   data_out_poly01_17_w = top_data_out_poly01_17[addr3];
assign   data_out_poly01_18_w = top_data_out_poly01_18[addr3];
assign   data_out_poly01_19_w = top_data_out_poly01_19[addr3];
assign   data_out_poly01_20_w = top_data_out_poly01_20[addr3];
assign   data_out_poly01_21_w = top_data_out_poly01_21[addr3];
assign   data_out_poly01_22_w = top_data_out_poly01_22[addr3];
assign   data_out_poly01_23_w = top_data_out_poly01_23[addr3];
assign   data_out_poly01_24_w = top_data_out_poly01_24[addr3];
assign   data_out_poly01_25_w = top_data_out_poly01_25[addr3];
assign   data_out_poly01_26_w = top_data_out_poly01_26[addr3];
assign   data_out_poly01_27_w = top_data_out_poly01_27[addr3];
assign   data_out_poly01_28_w = top_data_out_poly01_28[addr3];
assign   data_out_poly01_29_w = top_data_out_poly01_29[addr3];
assign   data_out_poly01_30_w = top_data_out_poly01_30[addr3];
assign   data_out_poly01_31_w = top_data_out_poly01_31[addr3];
assign   data_out_poly02_00_w = top_data_out_poly02_00[addr3];
assign   data_out_poly02_01_w = top_data_out_poly02_01[addr3];
assign   data_out_poly02_02_w = top_data_out_poly02_02[addr3];
assign   data_out_poly02_03_w = top_data_out_poly02_03[addr3];
assign   data_out_poly02_04_w = top_data_out_poly02_04[addr3];
assign   data_out_poly02_05_w = top_data_out_poly02_05[addr3];
assign   data_out_poly02_06_w = top_data_out_poly02_06[addr3];
assign   data_out_poly02_07_w = top_data_out_poly02_07[addr3];
assign   data_out_poly02_08_w = top_data_out_poly02_08[addr3];
assign   data_out_poly02_09_w = top_data_out_poly02_09[addr3];
assign   data_out_poly02_10_w = top_data_out_poly02_10[addr3];
assign   data_out_poly02_11_w = top_data_out_poly02_11[addr3];
assign   data_out_poly02_12_w = top_data_out_poly02_12[addr3];
assign   data_out_poly02_13_w = top_data_out_poly02_13[addr3];
assign   data_out_poly02_14_w = top_data_out_poly02_14[addr3];
assign   data_out_poly02_15_w = top_data_out_poly02_15[addr3];
assign   data_out_poly02_16_w = top_data_out_poly02_16[addr3];
assign   data_out_poly02_17_w = top_data_out_poly02_17[addr3];
assign   data_out_poly02_18_w = top_data_out_poly02_18[addr3];
assign   data_out_poly02_19_w = top_data_out_poly02_19[addr3];
assign   data_out_poly02_20_w = top_data_out_poly02_20[addr3];
assign   data_out_poly02_21_w = top_data_out_poly02_21[addr3];
assign   data_out_poly02_22_w = top_data_out_poly02_22[addr3];
assign   data_out_poly02_23_w = top_data_out_poly02_23[addr3];
assign   data_out_poly02_24_w = top_data_out_poly02_24[addr3];
assign   data_out_poly02_25_w = top_data_out_poly02_25[addr3];
assign   data_out_poly02_26_w = top_data_out_poly02_26[addr3];
assign   data_out_poly02_27_w = top_data_out_poly02_27[addr3];
assign   data_out_poly02_28_w = top_data_out_poly02_28[addr3];
assign   data_out_poly02_29_w = top_data_out_poly02_29[addr3];
assign   data_out_poly02_30_w = top_data_out_poly02_30[addr3];
assign   data_out_poly02_31_w = top_data_out_poly02_31[addr3];




assign data_out_poly01_00_error = (data_out_vaild==1) ? ((data_out_poly01_00_w == data_out_poly01_00) ? 0 : 1) : 1;
assign data_out_poly01_01_error = (data_out_vaild==1) ? ((data_out_poly01_01_w == data_out_poly01_01) ? 0 : 1) : 1;
assign data_out_poly01_02_error = (data_out_vaild==1) ? ((data_out_poly01_02_w == data_out_poly01_02) ? 0 : 1) : 1;
assign data_out_poly01_03_error = (data_out_vaild==1) ? ((data_out_poly01_03_w == data_out_poly01_03) ? 0 : 1) : 1;
assign data_out_poly01_04_error = (data_out_vaild==1) ? ((data_out_poly01_04_w == data_out_poly01_04) ? 0 : 1) : 1;
assign data_out_poly01_05_error = (data_out_vaild==1) ? ((data_out_poly01_05_w == data_out_poly01_05) ? 0 : 1) : 1;
assign data_out_poly01_06_error = (data_out_vaild==1) ? ((data_out_poly01_06_w == data_out_poly01_06) ? 0 : 1) : 1;
assign data_out_poly01_07_error = (data_out_vaild==1) ? ((data_out_poly01_07_w == data_out_poly01_07) ? 0 : 1) : 1;
assign data_out_poly01_08_error = (data_out_vaild==1) ? ((data_out_poly01_08_w == data_out_poly01_08) ? 0 : 1) : 1;
assign data_out_poly01_09_error = (data_out_vaild==1) ? ((data_out_poly01_09_w == data_out_poly01_09) ? 0 : 1) : 1;
assign data_out_poly01_10_error = (data_out_vaild==1) ? ((data_out_poly01_10_w == data_out_poly01_10) ? 0 : 1) : 1;
assign data_out_poly01_11_error = (data_out_vaild==1) ? ((data_out_poly01_11_w == data_out_poly01_11) ? 0 : 1) : 1;
assign data_out_poly01_12_error = (data_out_vaild==1) ? ((data_out_poly01_12_w == data_out_poly01_12) ? 0 : 1) : 1;
assign data_out_poly01_13_error = (data_out_vaild==1) ? ((data_out_poly01_13_w == data_out_poly01_13) ? 0 : 1) : 1;
assign data_out_poly01_14_error = (data_out_vaild==1) ? ((data_out_poly01_14_w == data_out_poly01_14) ? 0 : 1) : 1;
assign data_out_poly01_15_error = (data_out_vaild==1) ? ((data_out_poly01_15_w == data_out_poly01_15) ? 0 : 1) : 1;
assign data_out_poly01_16_error = (data_out_vaild==1) ? ((data_out_poly01_16_w == data_out_poly01_16) ? 0 : 1) : 1;
assign data_out_poly01_17_error = (data_out_vaild==1) ? ((data_out_poly01_17_w == data_out_poly01_17) ? 0 : 1) : 1;
assign data_out_poly01_18_error = (data_out_vaild==1) ? ((data_out_poly01_18_w == data_out_poly01_18) ? 0 : 1) : 1;
assign data_out_poly01_19_error = (data_out_vaild==1) ? ((data_out_poly01_19_w == data_out_poly01_19) ? 0 : 1) : 1;
assign data_out_poly01_20_error = (data_out_vaild==1) ? ((data_out_poly01_20_w == data_out_poly01_20) ? 0 : 1) : 1;
assign data_out_poly01_21_error = (data_out_vaild==1) ? ((data_out_poly01_21_w == data_out_poly01_21) ? 0 : 1) : 1;
assign data_out_poly01_22_error = (data_out_vaild==1) ? ((data_out_poly01_22_w == data_out_poly01_22) ? 0 : 1) : 1;
assign data_out_poly01_23_error = (data_out_vaild==1) ? ((data_out_poly01_23_w == data_out_poly01_23) ? 0 : 1) : 1;
assign data_out_poly01_24_error = (data_out_vaild==1) ? ((data_out_poly01_24_w == data_out_poly01_24) ? 0 : 1) : 1;
assign data_out_poly01_25_error = (data_out_vaild==1) ? ((data_out_poly01_25_w == data_out_poly01_25) ? 0 : 1) : 1;
assign data_out_poly01_26_error = (data_out_vaild==1) ? ((data_out_poly01_26_w == data_out_poly01_26) ? 0 : 1) : 1;
assign data_out_poly01_27_error = (data_out_vaild==1) ? ((data_out_poly01_27_w == data_out_poly01_27) ? 0 : 1) : 1;
assign data_out_poly01_28_error = (data_out_vaild==1) ? ((data_out_poly01_28_w == data_out_poly01_28) ? 0 : 1) : 1;
assign data_out_poly01_29_error = (data_out_vaild==1) ? ((data_out_poly01_29_w == data_out_poly01_29) ? 0 : 1) : 1;
assign data_out_poly01_30_error = (data_out_vaild==1) ? ((data_out_poly01_30_w == data_out_poly01_30) ? 0 : 1) : 1;
assign data_out_poly01_31_error = (data_out_vaild==1) ? ((data_out_poly01_31_w == data_out_poly01_31) ? 0 : 1) : 1;
assign data_out_poly02_00_error = (data_out_vaild==1) ? ((data_out_poly02_00_w == data_out_poly02_00) ? 0 : 1) : 1;
assign data_out_poly02_01_error = (data_out_vaild==1) ? ((data_out_poly02_01_w == data_out_poly02_01) ? 0 : 1) : 1;
assign data_out_poly02_02_error = (data_out_vaild==1) ? ((data_out_poly02_02_w == data_out_poly02_02) ? 0 : 1) : 1;
assign data_out_poly02_03_error = (data_out_vaild==1) ? ((data_out_poly02_03_w == data_out_poly02_03) ? 0 : 1) : 1;
assign data_out_poly02_04_error = (data_out_vaild==1) ? ((data_out_poly02_04_w == data_out_poly02_04) ? 0 : 1) : 1;
assign data_out_poly02_05_error = (data_out_vaild==1) ? ((data_out_poly02_05_w == data_out_poly02_05) ? 0 : 1) : 1;
assign data_out_poly02_06_error = (data_out_vaild==1) ? ((data_out_poly02_06_w == data_out_poly02_06) ? 0 : 1) : 1;
assign data_out_poly02_07_error = (data_out_vaild==1) ? ((data_out_poly02_07_w == data_out_poly02_07) ? 0 : 1) : 1;
assign data_out_poly02_08_error = (data_out_vaild==1) ? ((data_out_poly02_08_w == data_out_poly02_08) ? 0 : 1) : 1;
assign data_out_poly02_09_error = (data_out_vaild==1) ? ((data_out_poly02_09_w == data_out_poly02_09) ? 0 : 1) : 1;
assign data_out_poly02_10_error = (data_out_vaild==1) ? ((data_out_poly02_10_w == data_out_poly02_10) ? 0 : 1) : 1;
assign data_out_poly02_11_error = (data_out_vaild==1) ? ((data_out_poly02_11_w == data_out_poly02_11) ? 0 : 1) : 1;
assign data_out_poly02_12_error = (data_out_vaild==1) ? ((data_out_poly02_12_w == data_out_poly02_12) ? 0 : 1) : 1;
assign data_out_poly02_13_error = (data_out_vaild==1) ? ((data_out_poly02_13_w == data_out_poly02_13) ? 0 : 1) : 1;
assign data_out_poly02_14_error = (data_out_vaild==1) ? ((data_out_poly02_14_w == data_out_poly02_14) ? 0 : 1) : 1;
assign data_out_poly02_15_error = (data_out_vaild==1) ? ((data_out_poly02_15_w == data_out_poly02_15) ? 0 : 1) : 1;
assign data_out_poly02_16_error = (data_out_vaild==1) ? ((data_out_poly02_16_w == data_out_poly02_16) ? 0 : 1) : 1;
assign data_out_poly02_17_error = (data_out_vaild==1) ? ((data_out_poly02_17_w == data_out_poly02_17) ? 0 : 1) : 1;
assign data_out_poly02_18_error = (data_out_vaild==1) ? ((data_out_poly02_18_w == data_out_poly02_18) ? 0 : 1) : 1;
assign data_out_poly02_19_error = (data_out_vaild==1) ? ((data_out_poly02_19_w == data_out_poly02_19) ? 0 : 1) : 1;
assign data_out_poly02_20_error = (data_out_vaild==1) ? ((data_out_poly02_20_w == data_out_poly02_20) ? 0 : 1) : 1;
assign data_out_poly02_21_error = (data_out_vaild==1) ? ((data_out_poly02_21_w == data_out_poly02_21) ? 0 : 1) : 1;
assign data_out_poly02_22_error = (data_out_vaild==1) ? ((data_out_poly02_22_w == data_out_poly02_22) ? 0 : 1) : 1;
assign data_out_poly02_23_error = (data_out_vaild==1) ? ((data_out_poly02_23_w == data_out_poly02_23) ? 0 : 1) : 1;
assign data_out_poly02_24_error = (data_out_vaild==1) ? ((data_out_poly02_24_w == data_out_poly02_24) ? 0 : 1) : 1;
assign data_out_poly02_25_error = (data_out_vaild==1) ? ((data_out_poly02_25_w == data_out_poly02_25) ? 0 : 1) : 1;
assign data_out_poly02_26_error = (data_out_vaild==1) ? ((data_out_poly02_26_w == data_out_poly02_26) ? 0 : 1) : 1;
assign data_out_poly02_27_error = (data_out_vaild==1) ? ((data_out_poly02_27_w == data_out_poly02_27) ? 0 : 1) : 1;
assign data_out_poly02_28_error = (data_out_vaild==1) ? ((data_out_poly02_28_w == data_out_poly02_28) ? 0 : 1) : 1;
assign data_out_poly02_29_error = (data_out_vaild==1) ? ((data_out_poly02_29_w == data_out_poly02_29) ? 0 : 1) : 1;
assign data_out_poly02_30_error = (data_out_vaild==1) ? ((data_out_poly02_30_w == data_out_poly02_30) ? 0 : 1) : 1;
assign data_out_poly02_31_error = (data_out_vaild==1) ? ((data_out_poly02_31_w == data_out_poly02_31) ? 0 : 1) : 1;



// 周期�?10ns
always #(period/2) clk = ~clk;


initial
begin

clk               =  1  ;        
rstn              =  0  ;       
fs_NTT_begin_1    =  0  ;
//fs_NTT_begin_2    =  0  ;
SC_singal<=1'b0   ;

//NTT
mode = 3'b001;

//INTT
//mode = 3'b101;


#15 
rstn      = 1'd1   ;
//enable and clock can change simultaneously
//#4
#5

fs_NTT_begin_1    = 1'b1   ; 

//#320
//fs_NTT_begin_2    = 1'b1   ; 
//660ns 64 input data cycle are completed
    // �ȴ� done
    @(posedge data_out_vaild);

    // done ֮������ 100 �� period
    #(period*100);

    $finish;
end

//initial begin
//    $fsdbDumpfile("tb1.fsdb");
//    $fsdbDumpvars(0, Tb_top_1);

//    // �ȴ� done
//    @(posedge data_out_vaild);

//    // done ������� 100 ������
//    #(period*100);

//    $fsdbDumpoff;   // ֹͣ FSDB �ɼ�����ѡ���Ƽ���
//    $finish;
//end



initial
begin
////NTT
///*

$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_00.txt", top_data_in_poly01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_01.txt", top_data_in_poly01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_02.txt", top_data_in_poly01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_03.txt", top_data_in_poly01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_04.txt", top_data_in_poly01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_05.txt", top_data_in_poly01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_06.txt", top_data_in_poly01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_07.txt", top_data_in_poly01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_08.txt", top_data_in_poly01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_09.txt", top_data_in_poly01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_10.txt", top_data_in_poly01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_11.txt", top_data_in_poly01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_12.txt", top_data_in_poly01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_13.txt", top_data_in_poly01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_14.txt", top_data_in_poly01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_15.txt", top_data_in_poly01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_16.txt", top_data_in_poly01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_17.txt", top_data_in_poly01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_18.txt", top_data_in_poly01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_19.txt", top_data_in_poly01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_20.txt", top_data_in_poly01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_21.txt", top_data_in_poly01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_22.txt", top_data_in_poly01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_23.txt", top_data_in_poly01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_24.txt", top_data_in_poly01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_25.txt", top_data_in_poly01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_26.txt", top_data_in_poly01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_27.txt", top_data_in_poly01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_28.txt", top_data_in_poly01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_29.txt", top_data_in_poly01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_30.txt", top_data_in_poly01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly01_31.txt", top_data_in_poly01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_00.txt", top_data_in_poly02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_01.txt", top_data_in_poly02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_02.txt", top_data_in_poly02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_03.txt", top_data_in_poly02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_04.txt", top_data_in_poly02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_05.txt", top_data_in_poly02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_06.txt", top_data_in_poly02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_07.txt", top_data_in_poly02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_08.txt", top_data_in_poly02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_09.txt", top_data_in_poly02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_10.txt", top_data_in_poly02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_11.txt", top_data_in_poly02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_12.txt", top_data_in_poly02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_13.txt", top_data_in_poly02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_14.txt", top_data_in_poly02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_15.txt", top_data_in_poly02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_16.txt", top_data_in_poly02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_17.txt", top_data_in_poly02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_18.txt", top_data_in_poly02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_19.txt", top_data_in_poly02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_20.txt", top_data_in_poly02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_21.txt", top_data_in_poly02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_22.txt", top_data_in_poly02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_23.txt", top_data_in_poly02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_24.txt", top_data_in_poly02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_25.txt", top_data_in_poly02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_26.txt", top_data_in_poly02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_27.txt", top_data_in_poly02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_28.txt", top_data_in_poly02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_29.txt", top_data_in_poly02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_30.txt", top_data_in_poly02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/input/input_poly02_31.txt", top_data_in_poly02_31);




$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_00.txt", top_data_out_poly01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_01.txt", top_data_out_poly01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_02.txt", top_data_out_poly01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_03.txt", top_data_out_poly01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_04.txt", top_data_out_poly01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_05.txt", top_data_out_poly01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_06.txt", top_data_out_poly01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_07.txt", top_data_out_poly01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_08.txt", top_data_out_poly01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_09.txt", top_data_out_poly01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_10.txt", top_data_out_poly01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_11.txt", top_data_out_poly01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_12.txt", top_data_out_poly01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_13.txt", top_data_out_poly01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_14.txt", top_data_out_poly01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_15.txt", top_data_out_poly01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_16.txt", top_data_out_poly01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_17.txt", top_data_out_poly01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_18.txt", top_data_out_poly01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_19.txt", top_data_out_poly01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_20.txt", top_data_out_poly01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_21.txt", top_data_out_poly01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_22.txt", top_data_out_poly01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_23.txt", top_data_out_poly01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_24.txt", top_data_out_poly01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_25.txt", top_data_out_poly01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_26.txt", top_data_out_poly01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_27.txt", top_data_out_poly01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_28.txt", top_data_out_poly01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_29.txt", top_data_out_poly01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_30.txt", top_data_out_poly01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly01_31.txt", top_data_out_poly01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_00.txt", top_data_out_poly02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_01.txt", top_data_out_poly02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_02.txt", top_data_out_poly02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_03.txt", top_data_out_poly02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_04.txt", top_data_out_poly02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_05.txt", top_data_out_poly02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_06.txt", top_data_out_poly02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_07.txt", top_data_out_poly02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_08.txt", top_data_out_poly02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_09.txt", top_data_out_poly02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_10.txt", top_data_out_poly02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_11.txt", top_data_out_poly02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_12.txt", top_data_out_poly02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_13.txt", top_data_out_poly02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_14.txt", top_data_out_poly02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_15.txt", top_data_out_poly02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_16.txt", top_data_out_poly02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_17.txt", top_data_out_poly02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_18.txt", top_data_out_poly02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_19.txt", top_data_out_poly02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_20.txt", top_data_out_poly02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_21.txt", top_data_out_poly02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_22.txt", top_data_out_poly02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_23.txt", top_data_out_poly02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_24.txt", top_data_out_poly02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_25.txt", top_data_out_poly02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_26.txt", top_data_out_poly02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_27.txt", top_data_out_poly02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_28.txt", top_data_out_poly02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_29.txt", top_data_out_poly02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_30.txt", top_data_out_poly02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/output_verify/output_verify_poly02_31.txt", top_data_out_poly02_31);



//*/


/////INTT
/*
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_00.txt", top_data_in_poly01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_01.txt", top_data_in_poly01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_02.txt", top_data_in_poly01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_03.txt", top_data_in_poly01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_04.txt", top_data_in_poly01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_05.txt", top_data_in_poly01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_06.txt", top_data_in_poly01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_07.txt", top_data_in_poly01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_08.txt", top_data_in_poly01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_09.txt", top_data_in_poly01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_10.txt", top_data_in_poly01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_11.txt", top_data_in_poly01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_12.txt", top_data_in_poly01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_13.txt", top_data_in_poly01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_14.txt", top_data_in_poly01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_15.txt", top_data_in_poly01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_16.txt", top_data_in_poly01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_17.txt", top_data_in_poly01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_18.txt", top_data_in_poly01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_19.txt", top_data_in_poly01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_20.txt", top_data_in_poly01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_21.txt", top_data_in_poly01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_22.txt", top_data_in_poly01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_23.txt", top_data_in_poly01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_24.txt", top_data_in_poly01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_25.txt", top_data_in_poly01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_26.txt", top_data_in_poly01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_27.txt", top_data_in_poly01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_28.txt", top_data_in_poly01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_29.txt", top_data_in_poly01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_30.txt", top_data_in_poly01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly01_31.txt", top_data_in_poly01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_00.txt", top_data_in_poly02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_01.txt", top_data_in_poly02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_02.txt", top_data_in_poly02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_03.txt", top_data_in_poly02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_04.txt", top_data_in_poly02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_05.txt", top_data_in_poly02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_06.txt", top_data_in_poly02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_07.txt", top_data_in_poly02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_08.txt", top_data_in_poly02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_09.txt", top_data_in_poly02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_10.txt", top_data_in_poly02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_11.txt", top_data_in_poly02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_12.txt", top_data_in_poly02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_13.txt", top_data_in_poly02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_14.txt", top_data_in_poly02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_15.txt", top_data_in_poly02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_16.txt", top_data_in_poly02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_17.txt", top_data_in_poly02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_18.txt", top_data_in_poly02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_19.txt", top_data_in_poly02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_20.txt", top_data_in_poly02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_21.txt", top_data_in_poly02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_22.txt", top_data_in_poly02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_23.txt", top_data_in_poly02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_24.txt", top_data_in_poly02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_25.txt", top_data_in_poly02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_26.txt", top_data_in_poly02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_27.txt", top_data_in_poly02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_28.txt", top_data_in_poly02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_29.txt", top_data_in_poly02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_30.txt", top_data_in_poly02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/input/input_poly02_31.txt", top_data_in_poly02_31);




$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_00.txt", top_data_out_poly01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_01.txt", top_data_out_poly01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_02.txt", top_data_out_poly01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_03.txt", top_data_out_poly01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_04.txt", top_data_out_poly01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_05.txt", top_data_out_poly01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_06.txt", top_data_out_poly01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_07.txt", top_data_out_poly01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_08.txt", top_data_out_poly01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_09.txt", top_data_out_poly01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_10.txt", top_data_out_poly01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_11.txt", top_data_out_poly01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_12.txt", top_data_out_poly01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_13.txt", top_data_out_poly01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_14.txt", top_data_out_poly01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_15.txt", top_data_out_poly01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_16.txt", top_data_out_poly01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_17.txt", top_data_out_poly01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_18.txt", top_data_out_poly01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_19.txt", top_data_out_poly01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_20.txt", top_data_out_poly01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_21.txt", top_data_out_poly01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_22.txt", top_data_out_poly01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_23.txt", top_data_out_poly01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_24.txt", top_data_out_poly01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_25.txt", top_data_out_poly01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_26.txt", top_data_out_poly01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_27.txt", top_data_out_poly01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_28.txt", top_data_out_poly01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_29.txt", top_data_out_poly01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_30.txt", top_data_out_poly01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly01_31.txt", top_data_out_poly01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_00.txt", top_data_out_poly02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_01.txt", top_data_out_poly02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_02.txt", top_data_out_poly02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_03.txt", top_data_out_poly02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_04.txt", top_data_out_poly02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_05.txt", top_data_out_poly02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_06.txt", top_data_out_poly02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_07.txt", top_data_out_poly02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_08.txt", top_data_out_poly02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_09.txt", top_data_out_poly02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_10.txt", top_data_out_poly02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_11.txt", top_data_out_poly02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_12.txt", top_data_out_poly02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_13.txt", top_data_out_poly02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_14.txt", top_data_out_poly02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_15.txt", top_data_out_poly02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_16.txt", top_data_out_poly02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_17.txt", top_data_out_poly02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_18.txt", top_data_out_poly02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_19.txt", top_data_out_poly02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_20.txt", top_data_out_poly02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_21.txt", top_data_out_poly02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_22.txt", top_data_out_poly02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_23.txt", top_data_out_poly02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_24.txt", top_data_out_poly02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_25.txt", top_data_out_poly02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_26.txt", top_data_out_poly02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_27.txt", top_data_out_poly02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_28.txt", top_data_out_poly02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_29.txt", top_data_out_poly02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_30.txt", top_data_out_poly02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/output_verify/output_verify_poly02_31.txt", top_data_out_poly02_31);



*/

end

initial begin
/////NTT
///*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x30_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x30_d32.ram
    );
//    */
////INTT
/*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x30_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/2D_NTT_32_32/DATA_WIDTH_30/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x30_d32.ram
    );
    */
end

time t_start;
time t_done;
integer  cycle_cnt;

initial begin
    fork
        begin
            @(posedge fs_NTT_begin_1);
            t_start = $time;
        end

        begin
            @(posedge data_out_vaild);
            t_done = $time;
        end
    join

    cycle_cnt = (t_done - t_start) / period;

    $display("DUT work time   = %0t ns", t_done - t_start);
    $display("DUT work cycles = %0d cycles", cycle_cnt);
end



Config_4D_NTT Config_4D_NTT(

.clk            (clk            ),
.rstn           (rstn           ),
.fs_NTT_begin_1 (fs_NTT_begin_1 ),
//.fs_NTT_begin_2 (fs_NTT_begin_2 ),
.mode(mode),
.SC_singal(SC_singal),
.data_in_para01_00 (data_in_poly01_00),
.data_in_para01_01 (data_in_poly01_01),
.data_in_para01_02 (data_in_poly01_02),
.data_in_para01_03 (data_in_poly01_03),
.data_in_para01_04 (data_in_poly01_04),
.data_in_para01_05 (data_in_poly01_05),
.data_in_para01_06 (data_in_poly01_06),
.data_in_para01_07 (data_in_poly01_07),
.data_in_para01_08 (data_in_poly01_08),
.data_in_para01_09 (data_in_poly01_09),
.data_in_para01_10 (data_in_poly01_10),
.data_in_para01_11 (data_in_poly01_11),
.data_in_para01_12 (data_in_poly01_12),
.data_in_para01_13 (data_in_poly01_13),
.data_in_para01_14 (data_in_poly01_14),
.data_in_para01_15 (data_in_poly01_15),
.data_in_para01_16 (data_in_poly01_16),
.data_in_para01_17 (data_in_poly01_17),
.data_in_para01_18 (data_in_poly01_18),
.data_in_para01_19 (data_in_poly01_19),
.data_in_para01_20 (data_in_poly01_20),
.data_in_para01_21 (data_in_poly01_21),
.data_in_para01_22 (data_in_poly01_22),
.data_in_para01_23 (data_in_poly01_23),
.data_in_para01_24 (data_in_poly01_24),
.data_in_para01_25 (data_in_poly01_25),
.data_in_para01_26 (data_in_poly01_26),
.data_in_para01_27 (data_in_poly01_27),
.data_in_para01_28 (data_in_poly01_28),
.data_in_para01_29 (data_in_poly01_29),
.data_in_para01_30 (data_in_poly01_30),
.data_in_para01_31 (data_in_poly01_31),
.data_in_para02_00 (data_in_poly02_00),
.data_in_para02_01 (data_in_poly02_01),
.data_in_para02_02 (data_in_poly02_02),
.data_in_para02_03 (data_in_poly02_03),
.data_in_para02_04 (data_in_poly02_04),
.data_in_para02_05 (data_in_poly02_05),
.data_in_para02_06 (data_in_poly02_06),
.data_in_para02_07 (data_in_poly02_07),
.data_in_para02_08 (data_in_poly02_08),
.data_in_para02_09 (data_in_poly02_09),
.data_in_para02_10 (data_in_poly02_10),
.data_in_para02_11 (data_in_poly02_11),
.data_in_para02_12 (data_in_poly02_12),
.data_in_para02_13 (data_in_poly02_13),
.data_in_para02_14 (data_in_poly02_14),
.data_in_para02_15 (data_in_poly02_15),
.data_in_para02_16 (data_in_poly02_16),
.data_in_para02_17 (data_in_poly02_17),
.data_in_para02_18 (data_in_poly02_18),
.data_in_para02_19 (data_in_poly02_19),
.data_in_para02_20 (data_in_poly02_20),
.data_in_para02_21 (data_in_poly02_21),
.data_in_para02_22 (data_in_poly02_22),
.data_in_para02_23 (data_in_poly02_23),
.data_in_para02_24 (data_in_poly02_24),
.data_in_para02_25 (data_in_poly02_25),
.data_in_para02_26 (data_in_poly02_26),
.data_in_para02_27 (data_in_poly02_27),
.data_in_para02_28 (data_in_poly02_28),
.data_in_para02_29 (data_in_poly02_29),
.data_in_para02_30 (data_in_poly02_30),
.data_in_para02_31 (data_in_poly02_31),


.data_out_000 (data_out_poly01_00 ),
.data_out_001 (data_out_poly01_01 ),
.data_out_002 (data_out_poly01_02 ),
.data_out_003 (data_out_poly01_03 ),
.data_out_004 (data_out_poly01_04 ),
.data_out_005 (data_out_poly01_05 ),
.data_out_006 (data_out_poly01_06 ),
.data_out_007 (data_out_poly01_07 ),
.data_out_008 (data_out_poly01_08 ),
.data_out_009 (data_out_poly01_09 ),
.data_out_010 (data_out_poly01_10 ),
.data_out_011 (data_out_poly01_11 ),
.data_out_012 (data_out_poly01_12 ),
.data_out_013 (data_out_poly01_13 ),
.data_out_014 (data_out_poly01_14 ),
.data_out_015 (data_out_poly01_15 ),
.data_out_016 (data_out_poly01_16 ),
.data_out_017 (data_out_poly01_17 ),
.data_out_018 (data_out_poly01_18 ),
.data_out_019 (data_out_poly01_19 ),
.data_out_020 (data_out_poly01_20 ),
.data_out_021 (data_out_poly01_21 ),
.data_out_022 (data_out_poly01_22 ),
.data_out_023 (data_out_poly01_23 ),
.data_out_024 (data_out_poly01_24 ),
.data_out_025 (data_out_poly01_25 ),
.data_out_026 (data_out_poly01_26 ),
.data_out_027 (data_out_poly01_27 ),
.data_out_028 (data_out_poly01_28 ),
.data_out_029 (data_out_poly01_29 ),
.data_out_030 (data_out_poly01_30 ),
.data_out_031 (data_out_poly01_31 ),
.data_out_032 (data_out_poly02_00 ),
.data_out_033 (data_out_poly02_01 ),
.data_out_034 (data_out_poly02_02 ),
.data_out_035 (data_out_poly02_03 ),
.data_out_036 (data_out_poly02_04 ),
.data_out_037 (data_out_poly02_05 ),
.data_out_038 (data_out_poly02_06 ),
.data_out_039 (data_out_poly02_07 ),
.data_out_040 (data_out_poly02_08 ),
.data_out_041 (data_out_poly02_09 ),
.data_out_042 (data_out_poly02_10 ),
.data_out_043 (data_out_poly02_11 ),
.data_out_044 (data_out_poly02_12 ),
.data_out_045 (data_out_poly02_13 ),
.data_out_046 (data_out_poly02_14 ),
.data_out_047 (data_out_poly02_15 ),
.data_out_048 (data_out_poly02_16 ),
.data_out_049 (data_out_poly02_17 ),
.data_out_050 (data_out_poly02_18 ),
.data_out_051 (data_out_poly02_19 ),
.data_out_052 (data_out_poly02_20 ),
.data_out_053 (data_out_poly02_21 ),
.data_out_054 (data_out_poly02_22 ),
.data_out_055 (data_out_poly02_23 ),
.data_out_056 (data_out_poly02_24 ),
.data_out_057 (data_out_poly02_25 ),
.data_out_058 (data_out_poly02_26 ),
.data_out_059 (data_out_poly02_27 ),
.data_out_060 (data_out_poly02_28 ),
.data_out_061 (data_out_poly02_29 ),
.data_out_062 (data_out_poly02_30 ),
.data_out_063 (data_out_poly02_31 ),


.data_out_vaild (data_out_vaild )
);





endmodule