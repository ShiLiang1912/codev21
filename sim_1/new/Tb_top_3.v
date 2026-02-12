`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"



module Tb_top_3();
parameter period = 10;

reg                    clk    ;        
reg                   rstn    ;
reg SC_singal;       
reg         fs_NTT_begin_1    ;
//reg         fs_NTT_begin_2    ;
reg [2:0] mode;
//can delete 1
reg [`DW-1:0] data_in_para01_00;
reg [`DW-1:0] data_in_para01_01;
reg [`DW-1:0] data_in_para01_02;
reg [`DW-1:0] data_in_para01_03;
reg [`DW-1:0] data_in_para01_04;
reg [`DW-1:0] data_in_para01_05;
reg [`DW-1:0] data_in_para01_06;
reg [`DW-1:0] data_in_para01_07;
reg [`DW-1:0] data_in_para01_08;
reg [`DW-1:0] data_in_para01_09;
reg [`DW-1:0] data_in_para01_10;
reg [`DW-1:0] data_in_para01_11;
reg [`DW-1:0] data_in_para01_12;
reg [`DW-1:0] data_in_para01_13;
reg [`DW-1:0] data_in_para01_14;
reg [`DW-1:0] data_in_para01_15;
reg [`DW-1:0] data_in_para01_16;
reg [`DW-1:0] data_in_para01_17;
reg [`DW-1:0] data_in_para01_18;
reg [`DW-1:0] data_in_para01_19;
reg [`DW-1:0] data_in_para01_20;
reg [`DW-1:0] data_in_para01_21;
reg [`DW-1:0] data_in_para01_22;
reg [`DW-1:0] data_in_para01_23;
reg [`DW-1:0] data_in_para01_24;
reg [`DW-1:0] data_in_para01_25;
reg [`DW-1:0] data_in_para01_26;
reg [`DW-1:0] data_in_para01_27;
reg [`DW-1:0] data_in_para01_28;
reg [`DW-1:0] data_in_para01_29;
reg [`DW-1:0] data_in_para01_30;
reg [`DW-1:0] data_in_para01_31;
reg [`DW-1:0] data_in_para02_00;
reg [`DW-1:0] data_in_para02_01;
reg [`DW-1:0] data_in_para02_02;
reg [`DW-1:0] data_in_para02_03;
reg [`DW-1:0] data_in_para02_04;
reg [`DW-1:0] data_in_para02_05;
reg [`DW-1:0] data_in_para02_06;
reg [`DW-1:0] data_in_para02_07;
reg [`DW-1:0] data_in_para02_08;
reg [`DW-1:0] data_in_para02_09;
reg [`DW-1:0] data_in_para02_10;
reg [`DW-1:0] data_in_para02_11;
reg [`DW-1:0] data_in_para02_12;
reg [`DW-1:0] data_in_para02_13;
reg [`DW-1:0] data_in_para02_14;
reg [`DW-1:0] data_in_para02_15;
reg [`DW-1:0] data_in_para02_16;
reg [`DW-1:0] data_in_para02_17;
reg [`DW-1:0] data_in_para02_18;
reg [`DW-1:0] data_in_para02_19;
reg [`DW-1:0] data_in_para02_20;
reg [`DW-1:0] data_in_para02_21;
reg [`DW-1:0] data_in_para02_22;
reg [`DW-1:0] data_in_para02_23;
reg [`DW-1:0] data_in_para02_24;
reg [`DW-1:0] data_in_para02_25;
reg [`DW-1:0] data_in_para02_26;
reg [`DW-1:0] data_in_para02_27;
reg [`DW-1:0] data_in_para02_28;
reg [`DW-1:0] data_in_para02_29;
reg [`DW-1:0] data_in_para02_30;
reg [`DW-1:0] data_in_para02_31;





wire           data_out_vaild ;
wire [`DW-1:0] data_out_para001_0;
wire [`DW-1:0] data_out_para001_1;
wire [`DW-1:0] data_out_para002_0;
wire [`DW-1:0] data_out_para002_1;
wire [`DW-1:0] data_out_para003_0;
wire [`DW-1:0] data_out_para003_1;
wire [`DW-1:0] data_out_para004_0;
wire [`DW-1:0] data_out_para004_1;
wire [`DW-1:0] data_out_para005_0;
wire [`DW-1:0] data_out_para005_1;
wire [`DW-1:0] data_out_para006_0;
wire [`DW-1:0] data_out_para006_1;
wire [`DW-1:0] data_out_para007_0;
wire [`DW-1:0] data_out_para007_1;
wire [`DW-1:0] data_out_para008_0;
wire [`DW-1:0] data_out_para008_1;
wire [`DW-1:0] data_out_para009_0;
wire [`DW-1:0] data_out_para009_1;
wire [`DW-1:0] data_out_para010_0;
wire [`DW-1:0] data_out_para010_1;
wire [`DW-1:0] data_out_para011_0;
wire [`DW-1:0] data_out_para011_1;
wire [`DW-1:0] data_out_para012_0;
wire [`DW-1:0] data_out_para012_1;
wire [`DW-1:0] data_out_para013_0;
wire [`DW-1:0] data_out_para013_1;
wire [`DW-1:0] data_out_para014_0;
wire [`DW-1:0] data_out_para014_1;
wire [`DW-1:0] data_out_para015_0;
wire [`DW-1:0] data_out_para015_1;
wire [`DW-1:0] data_out_para016_0;
wire [`DW-1:0] data_out_para016_1;
wire [`DW-1:0] data_out_para017_0;
wire [`DW-1:0] data_out_para017_1;
wire [`DW-1:0] data_out_para018_0;
wire [`DW-1:0] data_out_para018_1;
wire [`DW-1:0] data_out_para019_0;
wire [`DW-1:0] data_out_para019_1;
wire [`DW-1:0] data_out_para020_0;
wire [`DW-1:0] data_out_para020_1;
wire [`DW-1:0] data_out_para021_0;
wire [`DW-1:0] data_out_para021_1;
wire [`DW-1:0] data_out_para022_0;
wire [`DW-1:0] data_out_para022_1;
wire [`DW-1:0] data_out_para023_0;
wire [`DW-1:0] data_out_para023_1;
wire [`DW-1:0] data_out_para024_0;
wire [`DW-1:0] data_out_para024_1;
wire [`DW-1:0] data_out_para025_0;
wire [`DW-1:0] data_out_para025_1;
wire [`DW-1:0] data_out_para026_0;
wire [`DW-1:0] data_out_para026_1;
wire [`DW-1:0] data_out_para027_0;
wire [`DW-1:0] data_out_para027_1;
wire [`DW-1:0] data_out_para028_0;
wire [`DW-1:0] data_out_para028_1;
wire [`DW-1:0] data_out_para029_0;
wire [`DW-1:0] data_out_para029_1;
wire [`DW-1:0] data_out_para030_0;
wire [`DW-1:0] data_out_para030_1;
wire [`DW-1:0] data_out_para031_0;
wire [`DW-1:0] data_out_para031_1;
wire [`DW-1:0] data_out_para032_0;
wire [`DW-1:0] data_out_para032_1;
wire [`DW-1:0] data_out_para033_0;
wire [`DW-1:0] data_out_para033_1;
wire [`DW-1:0] data_out_para034_0;
wire [`DW-1:0] data_out_para034_1;
wire [`DW-1:0] data_out_para035_0;
wire [`DW-1:0] data_out_para035_1;
wire [`DW-1:0] data_out_para036_0;
wire [`DW-1:0] data_out_para036_1;
wire [`DW-1:0] data_out_para037_0;
wire [`DW-1:0] data_out_para037_1;
wire [`DW-1:0] data_out_para038_0;
wire [`DW-1:0] data_out_para038_1;
wire [`DW-1:0] data_out_para039_0;
wire [`DW-1:0] data_out_para039_1;
wire [`DW-1:0] data_out_para040_0;
wire [`DW-1:0] data_out_para040_1;
wire [`DW-1:0] data_out_para041_0;
wire [`DW-1:0] data_out_para041_1;
wire [`DW-1:0] data_out_para042_0;
wire [`DW-1:0] data_out_para042_1;
wire [`DW-1:0] data_out_para043_0;
wire [`DW-1:0] data_out_para043_1;
wire [`DW-1:0] data_out_para044_0;
wire [`DW-1:0] data_out_para044_1;
wire [`DW-1:0] data_out_para045_0;
wire [`DW-1:0] data_out_para045_1;
wire [`DW-1:0] data_out_para046_0;
wire [`DW-1:0] data_out_para046_1;
wire [`DW-1:0] data_out_para047_0;
wire [`DW-1:0] data_out_para047_1;
wire [`DW-1:0] data_out_para048_0;
wire [`DW-1:0] data_out_para048_1;
wire [`DW-1:0] data_out_para049_0;
wire [`DW-1:0] data_out_para049_1;
wire [`DW-1:0] data_out_para050_0;
wire [`DW-1:0] data_out_para050_1;
wire [`DW-1:0] data_out_para051_0;
wire [`DW-1:0] data_out_para051_1;
wire [`DW-1:0] data_out_para052_0;
wire [`DW-1:0] data_out_para052_1;
wire [`DW-1:0] data_out_para053_0;
wire [`DW-1:0] data_out_para053_1;
wire [`DW-1:0] data_out_para054_0;
wire [`DW-1:0] data_out_para054_1;
wire [`DW-1:0] data_out_para055_0;
wire [`DW-1:0] data_out_para055_1;
wire [`DW-1:0] data_out_para056_0;
wire [`DW-1:0] data_out_para056_1;
wire [`DW-1:0] data_out_para057_0;
wire [`DW-1:0] data_out_para057_1;
wire [`DW-1:0] data_out_para058_0;
wire [`DW-1:0] data_out_para058_1;
wire [`DW-1:0] data_out_para059_0;
wire [`DW-1:0] data_out_para059_1;
wire [`DW-1:0] data_out_para060_0;
wire [`DW-1:0] data_out_para060_1;
wire [`DW-1:0] data_out_para061_0;
wire [`DW-1:0] data_out_para061_1;
wire [`DW-1:0] data_out_para062_0;
wire [`DW-1:0] data_out_para062_1;
wire [`DW-1:0] data_out_para063_0;
wire [`DW-1:0] data_out_para063_1;
wire [`DW-1:0] data_out_para064_0;
wire [`DW-1:0] data_out_para064_1;






reg  [`DW-1:0]  top_data_in_para01_00[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_01[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_02[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_03[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_04[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_05[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_06[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_07[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_08[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_09[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_10[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_11[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_12[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_13[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_14[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_15[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_16[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_17[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_18[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_19[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_20[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_21[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_22[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_23[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_24[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_25[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_26[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_27[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_28[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_29[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_30[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para01_31[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_00[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_01[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_02[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_03[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_04[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_05[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_06[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_07[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_08[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_09[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_10[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_11[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_12[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_13[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_14[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_15[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_16[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_17[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_18[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_19[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_20[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_21[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_22[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_23[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_24[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_25[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_26[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_27[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_28[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_29[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_30[`depth_1024-1:0];
reg  [`DW-1:0]  top_data_in_para02_31[`depth_1024-1:0];


reg  [`DW-1:0]  top_data_out_para001_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para001_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para002_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para002_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para003_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para003_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para004_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para004_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para005_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para005_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para006_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para006_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para007_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para007_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para008_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para008_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para009_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para009_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para010_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para010_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para011_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para011_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para012_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para012_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para013_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para013_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para014_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para014_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para015_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para015_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para016_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para016_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para017_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para017_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para018_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para018_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para019_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para019_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para020_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para020_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para021_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para021_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para022_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para022_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para023_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para023_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para024_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para024_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para025_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para025_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para026_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para026_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para027_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para027_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para028_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para028_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para029_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para029_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para030_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para030_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para031_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para031_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para032_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para032_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para033_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para033_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para034_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para034_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para035_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para035_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para036_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para036_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para037_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para037_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para038_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para038_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para039_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para039_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para040_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para040_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para041_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para041_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para042_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para042_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para043_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para043_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para044_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para044_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para045_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para045_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para046_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para046_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para047_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para047_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para048_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para048_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para049_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para049_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para050_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para050_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para051_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para051_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para052_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para052_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para053_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para053_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para054_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para054_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para055_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para055_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para056_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para056_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para057_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para057_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para058_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para058_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para059_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para059_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para060_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para060_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para061_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para061_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para062_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para062_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para063_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para063_1[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para064_0[`depth_512-1:0];
reg  [`DW-1:0]  top_data_out_para064_1[`depth_512-1:0];






wire data_out_para001_0_error;
wire data_out_para001_1_error;
wire data_out_para002_0_error;
wire data_out_para002_1_error;
wire data_out_para003_0_error;
wire data_out_para003_1_error;
wire data_out_para004_0_error;
wire data_out_para004_1_error;
wire data_out_para005_0_error;
wire data_out_para005_1_error;
wire data_out_para006_0_error;
wire data_out_para006_1_error;
wire data_out_para007_0_error;
wire data_out_para007_1_error;
wire data_out_para008_0_error;
wire data_out_para008_1_error;
wire data_out_para009_0_error;
wire data_out_para009_1_error;
wire data_out_para010_0_error;
wire data_out_para010_1_error;
wire data_out_para011_0_error;
wire data_out_para011_1_error;
wire data_out_para012_0_error;
wire data_out_para012_1_error;
wire data_out_para013_0_error;
wire data_out_para013_1_error;
wire data_out_para014_0_error;
wire data_out_para014_1_error;
wire data_out_para015_0_error;
wire data_out_para015_1_error;
wire data_out_para016_0_error;
wire data_out_para016_1_error;
wire data_out_para017_0_error;
wire data_out_para017_1_error;
wire data_out_para018_0_error;
wire data_out_para018_1_error;
wire data_out_para019_0_error;
wire data_out_para019_1_error;
wire data_out_para020_0_error;
wire data_out_para020_1_error;
wire data_out_para021_0_error;
wire data_out_para021_1_error;
wire data_out_para022_0_error;
wire data_out_para022_1_error;
wire data_out_para023_0_error;
wire data_out_para023_1_error;
wire data_out_para024_0_error;
wire data_out_para024_1_error;
wire data_out_para025_0_error;
wire data_out_para025_1_error;
wire data_out_para026_0_error;
wire data_out_para026_1_error;
wire data_out_para027_0_error;
wire data_out_para027_1_error;
wire data_out_para028_0_error;
wire data_out_para028_1_error;
wire data_out_para029_0_error;
wire data_out_para029_1_error;
wire data_out_para030_0_error;
wire data_out_para030_1_error;
wire data_out_para031_0_error;
wire data_out_para031_1_error;
wire data_out_para032_0_error;
wire data_out_para032_1_error;
wire data_out_para033_0_error;
wire data_out_para033_1_error;
wire data_out_para034_0_error;
wire data_out_para034_1_error;
wire data_out_para035_0_error;
wire data_out_para035_1_error;
wire data_out_para036_0_error;
wire data_out_para036_1_error;
wire data_out_para037_0_error;
wire data_out_para037_1_error;
wire data_out_para038_0_error;
wire data_out_para038_1_error;
wire data_out_para039_0_error;
wire data_out_para039_1_error;
wire data_out_para040_0_error;
wire data_out_para040_1_error;
wire data_out_para041_0_error;
wire data_out_para041_1_error;
wire data_out_para042_0_error;
wire data_out_para042_1_error;
wire data_out_para043_0_error;
wire data_out_para043_1_error;
wire data_out_para044_0_error;
wire data_out_para044_1_error;
wire data_out_para045_0_error;
wire data_out_para045_1_error;
wire data_out_para046_0_error;
wire data_out_para046_1_error;
wire data_out_para047_0_error;
wire data_out_para047_1_error;
wire data_out_para048_0_error;
wire data_out_para048_1_error;
wire data_out_para049_0_error;
wire data_out_para049_1_error;
wire data_out_para050_0_error;
wire data_out_para050_1_error;
wire data_out_para051_0_error;
wire data_out_para051_1_error;
wire data_out_para052_0_error;
wire data_out_para052_1_error;
wire data_out_para053_0_error;
wire data_out_para053_1_error;
wire data_out_para054_0_error;
wire data_out_para054_1_error;
wire data_out_para055_0_error;
wire data_out_para055_1_error;
wire data_out_para056_0_error;
wire data_out_para056_1_error;
wire data_out_para057_0_error;
wire data_out_para057_1_error;
wire data_out_para058_0_error;
wire data_out_para058_1_error;
wire data_out_para059_0_error;
wire data_out_para059_1_error;
wire data_out_para060_0_error;
wire data_out_para060_1_error;
wire data_out_para061_0_error;
wire data_out_para061_1_error;
wire data_out_para062_0_error;
wire data_out_para062_1_error;
wire data_out_para063_0_error;
wire data_out_para063_1_error;
wire data_out_para064_0_error;
wire data_out_para064_1_error;






wire [`DW-1:0] data_out_para001_0_w;
wire [`DW-1:0] data_out_para001_1_w;
wire [`DW-1:0] data_out_para002_0_w;
wire [`DW-1:0] data_out_para002_1_w;
wire [`DW-1:0] data_out_para003_0_w;
wire [`DW-1:0] data_out_para003_1_w;
wire [`DW-1:0] data_out_para004_0_w;
wire [`DW-1:0] data_out_para004_1_w;
wire [`DW-1:0] data_out_para005_0_w;
wire [`DW-1:0] data_out_para005_1_w;
wire [`DW-1:0] data_out_para006_0_w;
wire [`DW-1:0] data_out_para006_1_w;
wire [`DW-1:0] data_out_para007_0_w;
wire [`DW-1:0] data_out_para007_1_w;
wire [`DW-1:0] data_out_para008_0_w;
wire [`DW-1:0] data_out_para008_1_w;
wire [`DW-1:0] data_out_para009_0_w;
wire [`DW-1:0] data_out_para009_1_w;
wire [`DW-1:0] data_out_para010_0_w;
wire [`DW-1:0] data_out_para010_1_w;
wire [`DW-1:0] data_out_para011_0_w;
wire [`DW-1:0] data_out_para011_1_w;
wire [`DW-1:0] data_out_para012_0_w;
wire [`DW-1:0] data_out_para012_1_w;
wire [`DW-1:0] data_out_para013_0_w;
wire [`DW-1:0] data_out_para013_1_w;
wire [`DW-1:0] data_out_para014_0_w;
wire [`DW-1:0] data_out_para014_1_w;
wire [`DW-1:0] data_out_para015_0_w;
wire [`DW-1:0] data_out_para015_1_w;
wire [`DW-1:0] data_out_para016_0_w;
wire [`DW-1:0] data_out_para016_1_w;
wire [`DW-1:0] data_out_para017_0_w;
wire [`DW-1:0] data_out_para017_1_w;
wire [`DW-1:0] data_out_para018_0_w;
wire [`DW-1:0] data_out_para018_1_w;
wire [`DW-1:0] data_out_para019_0_w;
wire [`DW-1:0] data_out_para019_1_w;
wire [`DW-1:0] data_out_para020_0_w;
wire [`DW-1:0] data_out_para020_1_w;
wire [`DW-1:0] data_out_para021_0_w;
wire [`DW-1:0] data_out_para021_1_w;
wire [`DW-1:0] data_out_para022_0_w;
wire [`DW-1:0] data_out_para022_1_w;
wire [`DW-1:0] data_out_para023_0_w;
wire [`DW-1:0] data_out_para023_1_w;
wire [`DW-1:0] data_out_para024_0_w;
wire [`DW-1:0] data_out_para024_1_w;
wire [`DW-1:0] data_out_para025_0_w;
wire [`DW-1:0] data_out_para025_1_w;
wire [`DW-1:0] data_out_para026_0_w;
wire [`DW-1:0] data_out_para026_1_w;
wire [`DW-1:0] data_out_para027_0_w;
wire [`DW-1:0] data_out_para027_1_w;
wire [`DW-1:0] data_out_para028_0_w;
wire [`DW-1:0] data_out_para028_1_w;
wire [`DW-1:0] data_out_para029_0_w;
wire [`DW-1:0] data_out_para029_1_w;
wire [`DW-1:0] data_out_para030_0_w;
wire [`DW-1:0] data_out_para030_1_w;
wire [`DW-1:0] data_out_para031_0_w;
wire [`DW-1:0] data_out_para031_1_w;
wire [`DW-1:0] data_out_para032_0_w;
wire [`DW-1:0] data_out_para032_1_w;
wire [`DW-1:0] data_out_para033_0_w;
wire [`DW-1:0] data_out_para033_1_w;
wire [`DW-1:0] data_out_para034_0_w;
wire [`DW-1:0] data_out_para034_1_w;
wire [`DW-1:0] data_out_para035_0_w;
wire [`DW-1:0] data_out_para035_1_w;
wire [`DW-1:0] data_out_para036_0_w;
wire [`DW-1:0] data_out_para036_1_w;
wire [`DW-1:0] data_out_para037_0_w;
wire [`DW-1:0] data_out_para037_1_w;
wire [`DW-1:0] data_out_para038_0_w;
wire [`DW-1:0] data_out_para038_1_w;
wire [`DW-1:0] data_out_para039_0_w;
wire [`DW-1:0] data_out_para039_1_w;
wire [`DW-1:0] data_out_para040_0_w;
wire [`DW-1:0] data_out_para040_1_w;
wire [`DW-1:0] data_out_para041_0_w;
wire [`DW-1:0] data_out_para041_1_w;
wire [`DW-1:0] data_out_para042_0_w;
wire [`DW-1:0] data_out_para042_1_w;
wire [`DW-1:0] data_out_para043_0_w;
wire [`DW-1:0] data_out_para043_1_w;
wire [`DW-1:0] data_out_para044_0_w;
wire [`DW-1:0] data_out_para044_1_w;
wire [`DW-1:0] data_out_para045_0_w;
wire [`DW-1:0] data_out_para045_1_w;
wire [`DW-1:0] data_out_para046_0_w;
wire [`DW-1:0] data_out_para046_1_w;
wire [`DW-1:0] data_out_para047_0_w;
wire [`DW-1:0] data_out_para047_1_w;
wire [`DW-1:0] data_out_para048_0_w;
wire [`DW-1:0] data_out_para048_1_w;
wire [`DW-1:0] data_out_para049_0_w;
wire [`DW-1:0] data_out_para049_1_w;
wire [`DW-1:0] data_out_para050_0_w;
wire [`DW-1:0] data_out_para050_1_w;
wire [`DW-1:0] data_out_para051_0_w;
wire [`DW-1:0] data_out_para051_1_w;
wire [`DW-1:0] data_out_para052_0_w;
wire [`DW-1:0] data_out_para052_1_w;
wire [`DW-1:0] data_out_para053_0_w;
wire [`DW-1:0] data_out_para053_1_w;
wire [`DW-1:0] data_out_para054_0_w;
wire [`DW-1:0] data_out_para054_1_w;
wire [`DW-1:0] data_out_para055_0_w;
wire [`DW-1:0] data_out_para055_1_w;
wire [`DW-1:0] data_out_para056_0_w;
wire [`DW-1:0] data_out_para056_1_w;
wire [`DW-1:0] data_out_para057_0_w;
wire [`DW-1:0] data_out_para057_1_w;
wire [`DW-1:0] data_out_para058_0_w;
wire [`DW-1:0] data_out_para058_1_w;
wire [`DW-1:0] data_out_para059_0_w;
wire [`DW-1:0] data_out_para059_1_w;
wire [`DW-1:0] data_out_para060_0_w;
wire [`DW-1:0] data_out_para060_1_w;
wire [`DW-1:0] data_out_para061_0_w;
wire [`DW-1:0] data_out_para061_1_w;
wire [`DW-1:0] data_out_para062_0_w;
wire [`DW-1:0] data_out_para062_1_w;
wire [`DW-1:0] data_out_para063_0_w;
wire [`DW-1:0] data_out_para063_1_w;
wire [`DW-1:0] data_out_para064_0_w;
wire [`DW-1:0] data_out_para064_1_w;










//reg [5:0] addr2,addr1;
reg [9:0] addr1;

//2^5=32   
//reg [4:0]  addr3;

//65536/16/64=64
reg [8:0]  addr3;
// reg enable_r1,enable_r2,enable_r3,enable_r4,enable_r5,enable_r6,enable_r7;

// reg enable_r1


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr1 <= 0 ; 
  else if(fs_NTT_begin_1)   // fs_NTT_begin_1=1 first 2048 point NTT work ä½¿èƒ½ä¿¡å·æœ‰æ•ˆï¼Œæ•°æ®å¼€å§‹å¾€é‡Œé¢å­?
    addr1 <= addr1 + 1 ; 
  else
    addr1 <= 0 ; 
end





always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    addr3 <= 0 ; 
  else if(data_out_vaild)   // ä½¿èƒ½data_out_vaild=1 begin outputä¿¡å·æœ‰æ•ˆï¼Œæ•°æ®å¼€å§‹å¾€é‡Œé¢å­?
    addr3 <= addr3 + 1 ; 
  else
    addr3 <= 0 ; 
end









// æŠŠæ•°ç»„é‡Œé¢çš„æ•°æ®è¾“å…¥åˆ°ç¡¬ä»¶æ¨¡å—é‡Œ
//data_in_01 <= top_data_in00[addr1]  ;
always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin

      
   data_in_para01_00<= 0 ;
   data_in_para01_01<= 0 ;
   data_in_para01_02<= 0 ;
   data_in_para01_03<= 0 ;
   data_in_para01_04<= 0 ;
   data_in_para01_05<= 0 ;
   data_in_para01_06<= 0 ;
   data_in_para01_07<= 0 ;
   data_in_para01_08<= 0 ;
   data_in_para01_09<= 0 ;
   data_in_para01_10<= 0 ;
   data_in_para01_11<= 0 ;
   data_in_para01_12<= 0 ;
   data_in_para01_13<= 0 ;
   data_in_para01_14<= 0 ;
   data_in_para01_15<= 0 ;
   data_in_para01_16<= 0 ;
   data_in_para01_17<= 0 ;
   data_in_para01_18<= 0 ;
   data_in_para01_19<= 0 ;
   data_in_para01_20<= 0 ;
   data_in_para01_21<= 0 ;
   data_in_para01_22<= 0 ;
   data_in_para01_23<= 0 ;
   data_in_para01_24<= 0 ;
   data_in_para01_25<= 0 ;
   data_in_para01_26<= 0 ;
   data_in_para01_27<= 0 ;
   data_in_para01_28<= 0 ;
   data_in_para01_29<= 0 ;
   data_in_para01_30<= 0 ;
   data_in_para01_31<= 0 ;
   data_in_para02_00<= 0 ;
   data_in_para02_01<= 0 ;
   data_in_para02_02<= 0 ;
   data_in_para02_03<= 0 ;
   data_in_para02_04<= 0 ;
   data_in_para02_05<= 0 ;
   data_in_para02_06<= 0 ;
   data_in_para02_07<= 0 ;
   data_in_para02_08<= 0 ;
   data_in_para02_09<= 0 ;
   data_in_para02_10<= 0 ;
   data_in_para02_11<= 0 ;
   data_in_para02_12<= 0 ;
   data_in_para02_13<= 0 ;
   data_in_para02_14<= 0 ;
   data_in_para02_15<= 0 ;
   data_in_para02_16<= 0 ;
   data_in_para02_17<= 0 ;
   data_in_para02_18<= 0 ;
   data_in_para02_19<= 0 ;
   data_in_para02_20<= 0 ;
   data_in_para02_21<= 0 ;
   data_in_para02_22<= 0 ;
   data_in_para02_23<= 0 ;
   data_in_para02_24<= 0 ;
   data_in_para02_25<= 0 ;
   data_in_para02_26<= 0 ;
   data_in_para02_27<= 0 ;
   data_in_para02_28<= 0 ;
   data_in_para02_29<= 0 ;
   data_in_para02_30<= 0 ;
   data_in_para02_31<= 0 ;

  
   
    end	 
  else if(fs_NTT_begin_1 == 1) 
    begin

      
      
   data_in_para01_00<=top_data_in_para01_00[addr1] ;
   data_in_para01_01<=top_data_in_para01_01[addr1] ;
   data_in_para01_02<=top_data_in_para01_02[addr1] ;
   data_in_para01_03<=top_data_in_para01_03[addr1] ;
   data_in_para01_04<=top_data_in_para01_04[addr1] ;
   data_in_para01_05<=top_data_in_para01_05[addr1] ;
   data_in_para01_06<=top_data_in_para01_06[addr1] ;
   data_in_para01_07<=top_data_in_para01_07[addr1] ;
   data_in_para01_08<=top_data_in_para01_08[addr1] ;
   data_in_para01_09<=top_data_in_para01_09[addr1] ;
   data_in_para01_10<=top_data_in_para01_10[addr1] ;
   data_in_para01_11<=top_data_in_para01_11[addr1] ;
   data_in_para01_12<=top_data_in_para01_12[addr1] ;
   data_in_para01_13<=top_data_in_para01_13[addr1] ;
   data_in_para01_14<=top_data_in_para01_14[addr1] ;
   data_in_para01_15<=top_data_in_para01_15[addr1] ;
   data_in_para01_16<=top_data_in_para01_16[addr1] ;
   data_in_para01_17<=top_data_in_para01_17[addr1] ;
   data_in_para01_18<=top_data_in_para01_18[addr1] ;
   data_in_para01_19<=top_data_in_para01_19[addr1] ;
   data_in_para01_20<=top_data_in_para01_20[addr1] ;
   data_in_para01_21<=top_data_in_para01_21[addr1] ;
   data_in_para01_22<=top_data_in_para01_22[addr1] ;
   data_in_para01_23<=top_data_in_para01_23[addr1] ;
   data_in_para01_24<=top_data_in_para01_24[addr1] ;
   data_in_para01_25<=top_data_in_para01_25[addr1] ;
   data_in_para01_26<=top_data_in_para01_26[addr1] ;
   data_in_para01_27<=top_data_in_para01_27[addr1] ;
   data_in_para01_28<=top_data_in_para01_28[addr1] ;
   data_in_para01_29<=top_data_in_para01_29[addr1] ;
   data_in_para01_30<=top_data_in_para01_30[addr1] ;
   data_in_para01_31<=top_data_in_para01_31[addr1] ;
   data_in_para02_00<=top_data_in_para02_00[addr1] ;
   data_in_para02_01<=top_data_in_para02_01[addr1] ;
   data_in_para02_02<=top_data_in_para02_02[addr1] ;
   data_in_para02_03<=top_data_in_para02_03[addr1] ;
   data_in_para02_04<=top_data_in_para02_04[addr1] ;
   data_in_para02_05<=top_data_in_para02_05[addr1] ;
   data_in_para02_06<=top_data_in_para02_06[addr1] ;
   data_in_para02_07<=top_data_in_para02_07[addr1] ;
   data_in_para02_08<=top_data_in_para02_08[addr1] ;
   data_in_para02_09<=top_data_in_para02_09[addr1] ;
   data_in_para02_10<=top_data_in_para02_10[addr1] ;
   data_in_para02_11<=top_data_in_para02_11[addr1] ;
   data_in_para02_12<=top_data_in_para02_12[addr1] ;
   data_in_para02_13<=top_data_in_para02_13[addr1] ;
   data_in_para02_14<=top_data_in_para02_14[addr1] ;
   data_in_para02_15<=top_data_in_para02_15[addr1] ;
   data_in_para02_16<=top_data_in_para02_16[addr1] ;
   data_in_para02_17<=top_data_in_para02_17[addr1] ;
   data_in_para02_18<=top_data_in_para02_18[addr1] ;
   data_in_para02_19<=top_data_in_para02_19[addr1] ;
   data_in_para02_20<=top_data_in_para02_20[addr1] ;
   data_in_para02_21<=top_data_in_para02_21[addr1] ;
   data_in_para02_22<=top_data_in_para02_22[addr1] ;
   data_in_para02_23<=top_data_in_para02_23[addr1] ;
   data_in_para02_24<=top_data_in_para02_24[addr1] ;
   data_in_para02_25<=top_data_in_para02_25[addr1] ;
   data_in_para02_26<=top_data_in_para02_26[addr1] ;
   data_in_para02_27<=top_data_in_para02_27[addr1] ;
   data_in_para02_28<=top_data_in_para02_28[addr1] ;
   data_in_para02_29<=top_data_in_para02_29[addr1] ;
   data_in_para02_30<=top_data_in_para02_30[addr1] ;
   data_in_para02_31<=top_data_in_para02_31[addr1] ;

  
  
    end	
end





assign   data_out_para001_0_w = top_data_out_para001_0[addr3];
assign   data_out_para001_1_w = top_data_out_para001_1[addr3];
assign   data_out_para002_0_w = top_data_out_para002_0[addr3];
assign   data_out_para002_1_w = top_data_out_para002_1[addr3];
assign   data_out_para003_0_w = top_data_out_para003_0[addr3];
assign   data_out_para003_1_w = top_data_out_para003_1[addr3];
assign   data_out_para004_0_w = top_data_out_para004_0[addr3];
assign   data_out_para004_1_w = top_data_out_para004_1[addr3];
assign   data_out_para005_0_w = top_data_out_para005_0[addr3];
assign   data_out_para005_1_w = top_data_out_para005_1[addr3];
assign   data_out_para006_0_w = top_data_out_para006_0[addr3];
assign   data_out_para006_1_w = top_data_out_para006_1[addr3];
assign   data_out_para007_0_w = top_data_out_para007_0[addr3];
assign   data_out_para007_1_w = top_data_out_para007_1[addr3];
assign   data_out_para008_0_w = top_data_out_para008_0[addr3];
assign   data_out_para008_1_w = top_data_out_para008_1[addr3];
assign   data_out_para009_0_w = top_data_out_para009_0[addr3];
assign   data_out_para009_1_w = top_data_out_para009_1[addr3];
assign   data_out_para010_0_w = top_data_out_para010_0[addr3];
assign   data_out_para010_1_w = top_data_out_para010_1[addr3];
assign   data_out_para011_0_w = top_data_out_para011_0[addr3];
assign   data_out_para011_1_w = top_data_out_para011_1[addr3];
assign   data_out_para012_0_w = top_data_out_para012_0[addr3];
assign   data_out_para012_1_w = top_data_out_para012_1[addr3];
assign   data_out_para013_0_w = top_data_out_para013_0[addr3];
assign   data_out_para013_1_w = top_data_out_para013_1[addr3];
assign   data_out_para014_0_w = top_data_out_para014_0[addr3];
assign   data_out_para014_1_w = top_data_out_para014_1[addr3];
assign   data_out_para015_0_w = top_data_out_para015_0[addr3];
assign   data_out_para015_1_w = top_data_out_para015_1[addr3];
assign   data_out_para016_0_w = top_data_out_para016_0[addr3];
assign   data_out_para016_1_w = top_data_out_para016_1[addr3];
assign   data_out_para017_0_w = top_data_out_para017_0[addr3];
assign   data_out_para017_1_w = top_data_out_para017_1[addr3];
assign   data_out_para018_0_w = top_data_out_para018_0[addr3];
assign   data_out_para018_1_w = top_data_out_para018_1[addr3];
assign   data_out_para019_0_w = top_data_out_para019_0[addr3];
assign   data_out_para019_1_w = top_data_out_para019_1[addr3];
assign   data_out_para020_0_w = top_data_out_para020_0[addr3];
assign   data_out_para020_1_w = top_data_out_para020_1[addr3];
assign   data_out_para021_0_w = top_data_out_para021_0[addr3];
assign   data_out_para021_1_w = top_data_out_para021_1[addr3];
assign   data_out_para022_0_w = top_data_out_para022_0[addr3];
assign   data_out_para022_1_w = top_data_out_para022_1[addr3];
assign   data_out_para023_0_w = top_data_out_para023_0[addr3];
assign   data_out_para023_1_w = top_data_out_para023_1[addr3];
assign   data_out_para024_0_w = top_data_out_para024_0[addr3];
assign   data_out_para024_1_w = top_data_out_para024_1[addr3];
assign   data_out_para025_0_w = top_data_out_para025_0[addr3];
assign   data_out_para025_1_w = top_data_out_para025_1[addr3];
assign   data_out_para026_0_w = top_data_out_para026_0[addr3];
assign   data_out_para026_1_w = top_data_out_para026_1[addr3];
assign   data_out_para027_0_w = top_data_out_para027_0[addr3];
assign   data_out_para027_1_w = top_data_out_para027_1[addr3];
assign   data_out_para028_0_w = top_data_out_para028_0[addr3];
assign   data_out_para028_1_w = top_data_out_para028_1[addr3];
assign   data_out_para029_0_w = top_data_out_para029_0[addr3];
assign   data_out_para029_1_w = top_data_out_para029_1[addr3];
assign   data_out_para030_0_w = top_data_out_para030_0[addr3];
assign   data_out_para030_1_w = top_data_out_para030_1[addr3];
assign   data_out_para031_0_w = top_data_out_para031_0[addr3];
assign   data_out_para031_1_w = top_data_out_para031_1[addr3];
assign   data_out_para032_0_w = top_data_out_para032_0[addr3];
assign   data_out_para032_1_w = top_data_out_para032_1[addr3];
assign   data_out_para033_0_w = top_data_out_para033_0[addr3];
assign   data_out_para033_1_w = top_data_out_para033_1[addr3];
assign   data_out_para034_0_w = top_data_out_para034_0[addr3];
assign   data_out_para034_1_w = top_data_out_para034_1[addr3];
assign   data_out_para035_0_w = top_data_out_para035_0[addr3];
assign   data_out_para035_1_w = top_data_out_para035_1[addr3];
assign   data_out_para036_0_w = top_data_out_para036_0[addr3];
assign   data_out_para036_1_w = top_data_out_para036_1[addr3];
assign   data_out_para037_0_w = top_data_out_para037_0[addr3];
assign   data_out_para037_1_w = top_data_out_para037_1[addr3];
assign   data_out_para038_0_w = top_data_out_para038_0[addr3];
assign   data_out_para038_1_w = top_data_out_para038_1[addr3];
assign   data_out_para039_0_w = top_data_out_para039_0[addr3];
assign   data_out_para039_1_w = top_data_out_para039_1[addr3];
assign   data_out_para040_0_w = top_data_out_para040_0[addr3];
assign   data_out_para040_1_w = top_data_out_para040_1[addr3];
assign   data_out_para041_0_w = top_data_out_para041_0[addr3];
assign   data_out_para041_1_w = top_data_out_para041_1[addr3];
assign   data_out_para042_0_w = top_data_out_para042_0[addr3];
assign   data_out_para042_1_w = top_data_out_para042_1[addr3];
assign   data_out_para043_0_w = top_data_out_para043_0[addr3];
assign   data_out_para043_1_w = top_data_out_para043_1[addr3];
assign   data_out_para044_0_w = top_data_out_para044_0[addr3];
assign   data_out_para044_1_w = top_data_out_para044_1[addr3];
assign   data_out_para045_0_w = top_data_out_para045_0[addr3];
assign   data_out_para045_1_w = top_data_out_para045_1[addr3];
assign   data_out_para046_0_w = top_data_out_para046_0[addr3];
assign   data_out_para046_1_w = top_data_out_para046_1[addr3];
assign   data_out_para047_0_w = top_data_out_para047_0[addr3];
assign   data_out_para047_1_w = top_data_out_para047_1[addr3];
assign   data_out_para048_0_w = top_data_out_para048_0[addr3];
assign   data_out_para048_1_w = top_data_out_para048_1[addr3];
assign   data_out_para049_0_w = top_data_out_para049_0[addr3];
assign   data_out_para049_1_w = top_data_out_para049_1[addr3];
assign   data_out_para050_0_w = top_data_out_para050_0[addr3];
assign   data_out_para050_1_w = top_data_out_para050_1[addr3];
assign   data_out_para051_0_w = top_data_out_para051_0[addr3];
assign   data_out_para051_1_w = top_data_out_para051_1[addr3];
assign   data_out_para052_0_w = top_data_out_para052_0[addr3];
assign   data_out_para052_1_w = top_data_out_para052_1[addr3];
assign   data_out_para053_0_w = top_data_out_para053_0[addr3];
assign   data_out_para053_1_w = top_data_out_para053_1[addr3];
assign   data_out_para054_0_w = top_data_out_para054_0[addr3];
assign   data_out_para054_1_w = top_data_out_para054_1[addr3];
assign   data_out_para055_0_w = top_data_out_para055_0[addr3];
assign   data_out_para055_1_w = top_data_out_para055_1[addr3];
assign   data_out_para056_0_w = top_data_out_para056_0[addr3];
assign   data_out_para056_1_w = top_data_out_para056_1[addr3];
assign   data_out_para057_0_w = top_data_out_para057_0[addr3];
assign   data_out_para057_1_w = top_data_out_para057_1[addr3];
assign   data_out_para058_0_w = top_data_out_para058_0[addr3];
assign   data_out_para058_1_w = top_data_out_para058_1[addr3];
assign   data_out_para059_0_w = top_data_out_para059_0[addr3];
assign   data_out_para059_1_w = top_data_out_para059_1[addr3];
assign   data_out_para060_0_w = top_data_out_para060_0[addr3];
assign   data_out_para060_1_w = top_data_out_para060_1[addr3];
assign   data_out_para061_0_w = top_data_out_para061_0[addr3];
assign   data_out_para061_1_w = top_data_out_para061_1[addr3];
assign   data_out_para062_0_w = top_data_out_para062_0[addr3];
assign   data_out_para062_1_w = top_data_out_para062_1[addr3];
assign   data_out_para063_0_w = top_data_out_para063_0[addr3];
assign   data_out_para063_1_w = top_data_out_para063_1[addr3];
assign   data_out_para064_0_w = top_data_out_para064_0[addr3];
assign   data_out_para064_1_w = top_data_out_para064_1[addr3];





assign data_out_para001_0_error = (data_out_vaild==1) ? ((data_out_para001_0_w == data_out_para001_0) ? 0 : 1) : 1;
assign data_out_para001_1_error = (data_out_vaild==1) ? ((data_out_para001_1_w == data_out_para001_1) ? 0 : 1) : 1;
assign data_out_para002_0_error = (data_out_vaild==1) ? ((data_out_para002_0_w == data_out_para002_0) ? 0 : 1) : 1;
assign data_out_para002_1_error = (data_out_vaild==1) ? ((data_out_para002_1_w == data_out_para002_1) ? 0 : 1) : 1;
assign data_out_para003_0_error = (data_out_vaild==1) ? ((data_out_para003_0_w == data_out_para003_0) ? 0 : 1) : 1;
assign data_out_para003_1_error = (data_out_vaild==1) ? ((data_out_para003_1_w == data_out_para003_1) ? 0 : 1) : 1;
assign data_out_para004_0_error = (data_out_vaild==1) ? ((data_out_para004_0_w == data_out_para004_0) ? 0 : 1) : 1;
assign data_out_para004_1_error = (data_out_vaild==1) ? ((data_out_para004_1_w == data_out_para004_1) ? 0 : 1) : 1;
assign data_out_para005_0_error = (data_out_vaild==1) ? ((data_out_para005_0_w == data_out_para005_0) ? 0 : 1) : 1;
assign data_out_para005_1_error = (data_out_vaild==1) ? ((data_out_para005_1_w == data_out_para005_1) ? 0 : 1) : 1;
assign data_out_para006_0_error = (data_out_vaild==1) ? ((data_out_para006_0_w == data_out_para006_0) ? 0 : 1) : 1;
assign data_out_para006_1_error = (data_out_vaild==1) ? ((data_out_para006_1_w == data_out_para006_1) ? 0 : 1) : 1;
assign data_out_para007_0_error = (data_out_vaild==1) ? ((data_out_para007_0_w == data_out_para007_0) ? 0 : 1) : 1;
assign data_out_para007_1_error = (data_out_vaild==1) ? ((data_out_para007_1_w == data_out_para007_1) ? 0 : 1) : 1;
assign data_out_para008_0_error = (data_out_vaild==1) ? ((data_out_para008_0_w == data_out_para008_0) ? 0 : 1) : 1;
assign data_out_para008_1_error = (data_out_vaild==1) ? ((data_out_para008_1_w == data_out_para008_1) ? 0 : 1) : 1;
assign data_out_para009_0_error = (data_out_vaild==1) ? ((data_out_para009_0_w == data_out_para009_0) ? 0 : 1) : 1;
assign data_out_para009_1_error = (data_out_vaild==1) ? ((data_out_para009_1_w == data_out_para009_1) ? 0 : 1) : 1;
assign data_out_para010_0_error = (data_out_vaild==1) ? ((data_out_para010_0_w == data_out_para010_0) ? 0 : 1) : 1;
assign data_out_para010_1_error = (data_out_vaild==1) ? ((data_out_para010_1_w == data_out_para010_1) ? 0 : 1) : 1;
assign data_out_para011_0_error = (data_out_vaild==1) ? ((data_out_para011_0_w == data_out_para011_0) ? 0 : 1) : 1;
assign data_out_para011_1_error = (data_out_vaild==1) ? ((data_out_para011_1_w == data_out_para011_1) ? 0 : 1) : 1;
assign data_out_para012_0_error = (data_out_vaild==1) ? ((data_out_para012_0_w == data_out_para012_0) ? 0 : 1) : 1;
assign data_out_para012_1_error = (data_out_vaild==1) ? ((data_out_para012_1_w == data_out_para012_1) ? 0 : 1) : 1;
assign data_out_para013_0_error = (data_out_vaild==1) ? ((data_out_para013_0_w == data_out_para013_0) ? 0 : 1) : 1;
assign data_out_para013_1_error = (data_out_vaild==1) ? ((data_out_para013_1_w == data_out_para013_1) ? 0 : 1) : 1;
assign data_out_para014_0_error = (data_out_vaild==1) ? ((data_out_para014_0_w == data_out_para014_0) ? 0 : 1) : 1;
assign data_out_para014_1_error = (data_out_vaild==1) ? ((data_out_para014_1_w == data_out_para014_1) ? 0 : 1) : 1;
assign data_out_para015_0_error = (data_out_vaild==1) ? ((data_out_para015_0_w == data_out_para015_0) ? 0 : 1) : 1;
assign data_out_para015_1_error = (data_out_vaild==1) ? ((data_out_para015_1_w == data_out_para015_1) ? 0 : 1) : 1;
assign data_out_para016_0_error = (data_out_vaild==1) ? ((data_out_para016_0_w == data_out_para016_0) ? 0 : 1) : 1;
assign data_out_para016_1_error = (data_out_vaild==1) ? ((data_out_para016_1_w == data_out_para016_1) ? 0 : 1) : 1;
assign data_out_para017_0_error = (data_out_vaild==1) ? ((data_out_para017_0_w == data_out_para017_0) ? 0 : 1) : 1;
assign data_out_para017_1_error = (data_out_vaild==1) ? ((data_out_para017_1_w == data_out_para017_1) ? 0 : 1) : 1;
assign data_out_para018_0_error = (data_out_vaild==1) ? ((data_out_para018_0_w == data_out_para018_0) ? 0 : 1) : 1;
assign data_out_para018_1_error = (data_out_vaild==1) ? ((data_out_para018_1_w == data_out_para018_1) ? 0 : 1) : 1;
assign data_out_para019_0_error = (data_out_vaild==1) ? ((data_out_para019_0_w == data_out_para019_0) ? 0 : 1) : 1;
assign data_out_para019_1_error = (data_out_vaild==1) ? ((data_out_para019_1_w == data_out_para019_1) ? 0 : 1) : 1;
assign data_out_para020_0_error = (data_out_vaild==1) ? ((data_out_para020_0_w == data_out_para020_0) ? 0 : 1) : 1;
assign data_out_para020_1_error = (data_out_vaild==1) ? ((data_out_para020_1_w == data_out_para020_1) ? 0 : 1) : 1;
assign data_out_para021_0_error = (data_out_vaild==1) ? ((data_out_para021_0_w == data_out_para021_0) ? 0 : 1) : 1;
assign data_out_para021_1_error = (data_out_vaild==1) ? ((data_out_para021_1_w == data_out_para021_1) ? 0 : 1) : 1;
assign data_out_para022_0_error = (data_out_vaild==1) ? ((data_out_para022_0_w == data_out_para022_0) ? 0 : 1) : 1;
assign data_out_para022_1_error = (data_out_vaild==1) ? ((data_out_para022_1_w == data_out_para022_1) ? 0 : 1) : 1;
assign data_out_para023_0_error = (data_out_vaild==1) ? ((data_out_para023_0_w == data_out_para023_0) ? 0 : 1) : 1;
assign data_out_para023_1_error = (data_out_vaild==1) ? ((data_out_para023_1_w == data_out_para023_1) ? 0 : 1) : 1;
assign data_out_para024_0_error = (data_out_vaild==1) ? ((data_out_para024_0_w == data_out_para024_0) ? 0 : 1) : 1;
assign data_out_para024_1_error = (data_out_vaild==1) ? ((data_out_para024_1_w == data_out_para024_1) ? 0 : 1) : 1;
assign data_out_para025_0_error = (data_out_vaild==1) ? ((data_out_para025_0_w == data_out_para025_0) ? 0 : 1) : 1;
assign data_out_para025_1_error = (data_out_vaild==1) ? ((data_out_para025_1_w == data_out_para025_1) ? 0 : 1) : 1;
assign data_out_para026_0_error = (data_out_vaild==1) ? ((data_out_para026_0_w == data_out_para026_0) ? 0 : 1) : 1;
assign data_out_para026_1_error = (data_out_vaild==1) ? ((data_out_para026_1_w == data_out_para026_1) ? 0 : 1) : 1;
assign data_out_para027_0_error = (data_out_vaild==1) ? ((data_out_para027_0_w == data_out_para027_0) ? 0 : 1) : 1;
assign data_out_para027_1_error = (data_out_vaild==1) ? ((data_out_para027_1_w == data_out_para027_1) ? 0 : 1) : 1;
assign data_out_para028_0_error = (data_out_vaild==1) ? ((data_out_para028_0_w == data_out_para028_0) ? 0 : 1) : 1;
assign data_out_para028_1_error = (data_out_vaild==1) ? ((data_out_para028_1_w == data_out_para028_1) ? 0 : 1) : 1;
assign data_out_para029_0_error = (data_out_vaild==1) ? ((data_out_para029_0_w == data_out_para029_0) ? 0 : 1) : 1;
assign data_out_para029_1_error = (data_out_vaild==1) ? ((data_out_para029_1_w == data_out_para029_1) ? 0 : 1) : 1;
assign data_out_para030_0_error = (data_out_vaild==1) ? ((data_out_para030_0_w == data_out_para030_0) ? 0 : 1) : 1;
assign data_out_para030_1_error = (data_out_vaild==1) ? ((data_out_para030_1_w == data_out_para030_1) ? 0 : 1) : 1;
assign data_out_para031_0_error = (data_out_vaild==1) ? ((data_out_para031_0_w == data_out_para031_0) ? 0 : 1) : 1;
assign data_out_para031_1_error = (data_out_vaild==1) ? ((data_out_para031_1_w == data_out_para031_1) ? 0 : 1) : 1;
assign data_out_para032_0_error = (data_out_vaild==1) ? ((data_out_para032_0_w == data_out_para032_0) ? 0 : 1) : 1;
assign data_out_para032_1_error = (data_out_vaild==1) ? ((data_out_para032_1_w == data_out_para032_1) ? 0 : 1) : 1;
assign data_out_para033_0_error = (data_out_vaild==1) ? ((data_out_para033_0_w == data_out_para033_0) ? 0 : 1) : 1;
assign data_out_para033_1_error = (data_out_vaild==1) ? ((data_out_para033_1_w == data_out_para033_1) ? 0 : 1) : 1;
assign data_out_para034_0_error = (data_out_vaild==1) ? ((data_out_para034_0_w == data_out_para034_0) ? 0 : 1) : 1;
assign data_out_para034_1_error = (data_out_vaild==1) ? ((data_out_para034_1_w == data_out_para034_1) ? 0 : 1) : 1;
assign data_out_para035_0_error = (data_out_vaild==1) ? ((data_out_para035_0_w == data_out_para035_0) ? 0 : 1) : 1;
assign data_out_para035_1_error = (data_out_vaild==1) ? ((data_out_para035_1_w == data_out_para035_1) ? 0 : 1) : 1;
assign data_out_para036_0_error = (data_out_vaild==1) ? ((data_out_para036_0_w == data_out_para036_0) ? 0 : 1) : 1;
assign data_out_para036_1_error = (data_out_vaild==1) ? ((data_out_para036_1_w == data_out_para036_1) ? 0 : 1) : 1;
assign data_out_para037_0_error = (data_out_vaild==1) ? ((data_out_para037_0_w == data_out_para037_0) ? 0 : 1) : 1;
assign data_out_para037_1_error = (data_out_vaild==1) ? ((data_out_para037_1_w == data_out_para037_1) ? 0 : 1) : 1;
assign data_out_para038_0_error = (data_out_vaild==1) ? ((data_out_para038_0_w == data_out_para038_0) ? 0 : 1) : 1;
assign data_out_para038_1_error = (data_out_vaild==1) ? ((data_out_para038_1_w == data_out_para038_1) ? 0 : 1) : 1;
assign data_out_para039_0_error = (data_out_vaild==1) ? ((data_out_para039_0_w == data_out_para039_0) ? 0 : 1) : 1;
assign data_out_para039_1_error = (data_out_vaild==1) ? ((data_out_para039_1_w == data_out_para039_1) ? 0 : 1) : 1;
assign data_out_para040_0_error = (data_out_vaild==1) ? ((data_out_para040_0_w == data_out_para040_0) ? 0 : 1) : 1;
assign data_out_para040_1_error = (data_out_vaild==1) ? ((data_out_para040_1_w == data_out_para040_1) ? 0 : 1) : 1;
assign data_out_para041_0_error = (data_out_vaild==1) ? ((data_out_para041_0_w == data_out_para041_0) ? 0 : 1) : 1;
assign data_out_para041_1_error = (data_out_vaild==1) ? ((data_out_para041_1_w == data_out_para041_1) ? 0 : 1) : 1;
assign data_out_para042_0_error = (data_out_vaild==1) ? ((data_out_para042_0_w == data_out_para042_0) ? 0 : 1) : 1;
assign data_out_para042_1_error = (data_out_vaild==1) ? ((data_out_para042_1_w == data_out_para042_1) ? 0 : 1) : 1;
assign data_out_para043_0_error = (data_out_vaild==1) ? ((data_out_para043_0_w == data_out_para043_0) ? 0 : 1) : 1;
assign data_out_para043_1_error = (data_out_vaild==1) ? ((data_out_para043_1_w == data_out_para043_1) ? 0 : 1) : 1;
assign data_out_para044_0_error = (data_out_vaild==1) ? ((data_out_para044_0_w == data_out_para044_0) ? 0 : 1) : 1;
assign data_out_para044_1_error = (data_out_vaild==1) ? ((data_out_para044_1_w == data_out_para044_1) ? 0 : 1) : 1;
assign data_out_para045_0_error = (data_out_vaild==1) ? ((data_out_para045_0_w == data_out_para045_0) ? 0 : 1) : 1;
assign data_out_para045_1_error = (data_out_vaild==1) ? ((data_out_para045_1_w == data_out_para045_1) ? 0 : 1) : 1;
assign data_out_para046_0_error = (data_out_vaild==1) ? ((data_out_para046_0_w == data_out_para046_0) ? 0 : 1) : 1;
assign data_out_para046_1_error = (data_out_vaild==1) ? ((data_out_para046_1_w == data_out_para046_1) ? 0 : 1) : 1;
assign data_out_para047_0_error = (data_out_vaild==1) ? ((data_out_para047_0_w == data_out_para047_0) ? 0 : 1) : 1;
assign data_out_para047_1_error = (data_out_vaild==1) ? ((data_out_para047_1_w == data_out_para047_1) ? 0 : 1) : 1;
assign data_out_para048_0_error = (data_out_vaild==1) ? ((data_out_para048_0_w == data_out_para048_0) ? 0 : 1) : 1;
assign data_out_para048_1_error = (data_out_vaild==1) ? ((data_out_para048_1_w == data_out_para048_1) ? 0 : 1) : 1;
assign data_out_para049_0_error = (data_out_vaild==1) ? ((data_out_para049_0_w == data_out_para049_0) ? 0 : 1) : 1;
assign data_out_para049_1_error = (data_out_vaild==1) ? ((data_out_para049_1_w == data_out_para049_1) ? 0 : 1) : 1;
assign data_out_para050_0_error = (data_out_vaild==1) ? ((data_out_para050_0_w == data_out_para050_0) ? 0 : 1) : 1;
assign data_out_para050_1_error = (data_out_vaild==1) ? ((data_out_para050_1_w == data_out_para050_1) ? 0 : 1) : 1;
assign data_out_para051_0_error = (data_out_vaild==1) ? ((data_out_para051_0_w == data_out_para051_0) ? 0 : 1) : 1;
assign data_out_para051_1_error = (data_out_vaild==1) ? ((data_out_para051_1_w == data_out_para051_1) ? 0 : 1) : 1;
assign data_out_para052_0_error = (data_out_vaild==1) ? ((data_out_para052_0_w == data_out_para052_0) ? 0 : 1) : 1;
assign data_out_para052_1_error = (data_out_vaild==1) ? ((data_out_para052_1_w == data_out_para052_1) ? 0 : 1) : 1;
assign data_out_para053_0_error = (data_out_vaild==1) ? ((data_out_para053_0_w == data_out_para053_0) ? 0 : 1) : 1;
assign data_out_para053_1_error = (data_out_vaild==1) ? ((data_out_para053_1_w == data_out_para053_1) ? 0 : 1) : 1;
assign data_out_para054_0_error = (data_out_vaild==1) ? ((data_out_para054_0_w == data_out_para054_0) ? 0 : 1) : 1;
assign data_out_para054_1_error = (data_out_vaild==1) ? ((data_out_para054_1_w == data_out_para054_1) ? 0 : 1) : 1;
assign data_out_para055_0_error = (data_out_vaild==1) ? ((data_out_para055_0_w == data_out_para055_0) ? 0 : 1) : 1;
assign data_out_para055_1_error = (data_out_vaild==1) ? ((data_out_para055_1_w == data_out_para055_1) ? 0 : 1) : 1;
assign data_out_para056_0_error = (data_out_vaild==1) ? ((data_out_para056_0_w == data_out_para056_0) ? 0 : 1) : 1;
assign data_out_para056_1_error = (data_out_vaild==1) ? ((data_out_para056_1_w == data_out_para056_1) ? 0 : 1) : 1;
assign data_out_para057_0_error = (data_out_vaild==1) ? ((data_out_para057_0_w == data_out_para057_0) ? 0 : 1) : 1;
assign data_out_para057_1_error = (data_out_vaild==1) ? ((data_out_para057_1_w == data_out_para057_1) ? 0 : 1) : 1;
assign data_out_para058_0_error = (data_out_vaild==1) ? ((data_out_para058_0_w == data_out_para058_0) ? 0 : 1) : 1;
assign data_out_para058_1_error = (data_out_vaild==1) ? ((data_out_para058_1_w == data_out_para058_1) ? 0 : 1) : 1;
assign data_out_para059_0_error = (data_out_vaild==1) ? ((data_out_para059_0_w == data_out_para059_0) ? 0 : 1) : 1;
assign data_out_para059_1_error = (data_out_vaild==1) ? ((data_out_para059_1_w == data_out_para059_1) ? 0 : 1) : 1;
assign data_out_para060_0_error = (data_out_vaild==1) ? ((data_out_para060_0_w == data_out_para060_0) ? 0 : 1) : 1;
assign data_out_para060_1_error = (data_out_vaild==1) ? ((data_out_para060_1_w == data_out_para060_1) ? 0 : 1) : 1;
assign data_out_para061_0_error = (data_out_vaild==1) ? ((data_out_para061_0_w == data_out_para061_0) ? 0 : 1) : 1;
assign data_out_para061_1_error = (data_out_vaild==1) ? ((data_out_para061_1_w == data_out_para061_1) ? 0 : 1) : 1;
assign data_out_para062_0_error = (data_out_vaild==1) ? ((data_out_para062_0_w == data_out_para062_0) ? 0 : 1) : 1;
assign data_out_para062_1_error = (data_out_vaild==1) ? ((data_out_para062_1_w == data_out_para062_1) ? 0 : 1) : 1;
assign data_out_para063_0_error = (data_out_vaild==1) ? ((data_out_para063_0_w == data_out_para063_0) ? 0 : 1) : 1;
assign data_out_para063_1_error = (data_out_vaild==1) ? ((data_out_para063_1_w == data_out_para063_1) ? 0 : 1) : 1;
assign data_out_para064_0_error = (data_out_vaild==1) ? ((data_out_para064_0_w == data_out_para064_0) ? 0 : 1) : 1;
assign data_out_para064_1_error = (data_out_vaild==1) ? ((data_out_para064_1_w == data_out_para064_1) ? 0 : 1) : 1;




// å‘¨æœŸä¸?10ns
always #(period/2) clk = ~clk;


initial begin
    clk               = 1'b1;
    rstn              = 1'b0;
    fs_NTT_begin_1    = 1'b0;
    SC_singal<=1'b0   ;
    
    // NTT
    mode = 3'b011;
    // INTT
//     mode = 3'b111;

    #15;
    rstn = 1'b1;

    #5;
    fs_NTT_begin_1 = 1'b1;

    // µÈ´ı done
    @(posedge data_out_vaild);

    // done Ö®ºóÔÙÅÜ 100 ¸ö period
    #(period*100);

    $finish;
end



//initial begin
//    $fsdbDumpfile("tb3.fsdb");
//    $fsdbDumpvars(0, Tb_top_3);

//    // µÈ´ı done
//    @(posedge data_out_vaild);

//    // done ºó¼ÌĞø²É 100 ¸öÖÜÆÚ
//    #(period*100);

//    $fsdbDumpoff;   // Í£Ö¹ FSDB ²É¼¯£¨¿ÉÑ¡µ«ÍÆ¼ö£©
//    $finish;
//end





initial
begin
////NTT


///*
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_00.txt", top_data_in_para01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_01.txt", top_data_in_para01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_02.txt", top_data_in_para01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_03.txt", top_data_in_para01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_04.txt", top_data_in_para01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_05.txt", top_data_in_para01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_06.txt", top_data_in_para01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_07.txt", top_data_in_para01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_08.txt", top_data_in_para01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_09.txt", top_data_in_para01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_10.txt", top_data_in_para01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_11.txt", top_data_in_para01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_12.txt", top_data_in_para01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_13.txt", top_data_in_para01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_14.txt", top_data_in_para01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_15.txt", top_data_in_para01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_16.txt", top_data_in_para01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_17.txt", top_data_in_para01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_18.txt", top_data_in_para01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_19.txt", top_data_in_para01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_20.txt", top_data_in_para01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_21.txt", top_data_in_para01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_22.txt", top_data_in_para01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_23.txt", top_data_in_para01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_24.txt", top_data_in_para01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_25.txt", top_data_in_para01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_26.txt", top_data_in_para01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_27.txt", top_data_in_para01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_28.txt", top_data_in_para01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_29.txt", top_data_in_para01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_30.txt", top_data_in_para01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para01_31.txt", top_data_in_para01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_00.txt", top_data_in_para02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_01.txt", top_data_in_para02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_02.txt", top_data_in_para02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_03.txt", top_data_in_para02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_04.txt", top_data_in_para02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_05.txt", top_data_in_para02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_06.txt", top_data_in_para02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_07.txt", top_data_in_para02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_08.txt", top_data_in_para02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_09.txt", top_data_in_para02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_10.txt", top_data_in_para02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_11.txt", top_data_in_para02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_12.txt", top_data_in_para02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_13.txt", top_data_in_para02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_14.txt", top_data_in_para02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_15.txt", top_data_in_para02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_16.txt", top_data_in_para02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_17.txt", top_data_in_para02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_18.txt", top_data_in_para02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_19.txt", top_data_in_para02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_20.txt", top_data_in_para02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_21.txt", top_data_in_para02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_22.txt", top_data_in_para02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_23.txt", top_data_in_para02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_24.txt", top_data_in_para02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_25.txt", top_data_in_para02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_26.txt", top_data_in_para02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_27.txt", top_data_in_para02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_28.txt", top_data_in_para02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_29.txt", top_data_in_para02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_30.txt", top_data_in_para02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/input/input_para02_31.txt", top_data_in_para02_31);



$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para001_0.txt", top_data_out_para001_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para001_1.txt", top_data_out_para001_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para002_0.txt", top_data_out_para002_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para002_1.txt", top_data_out_para002_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para003_0.txt", top_data_out_para003_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para003_1.txt", top_data_out_para003_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para004_0.txt", top_data_out_para004_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para004_1.txt", top_data_out_para004_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para005_0.txt", top_data_out_para005_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para005_1.txt", top_data_out_para005_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para006_0.txt", top_data_out_para006_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para006_1.txt", top_data_out_para006_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para007_0.txt", top_data_out_para007_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para007_1.txt", top_data_out_para007_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para008_0.txt", top_data_out_para008_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para008_1.txt", top_data_out_para008_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para009_0.txt", top_data_out_para009_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para009_1.txt", top_data_out_para009_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para010_0.txt", top_data_out_para010_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para010_1.txt", top_data_out_para010_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para011_0.txt", top_data_out_para011_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para011_1.txt", top_data_out_para011_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para012_0.txt", top_data_out_para012_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para012_1.txt", top_data_out_para012_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para013_0.txt", top_data_out_para013_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para013_1.txt", top_data_out_para013_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para014_0.txt", top_data_out_para014_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para014_1.txt", top_data_out_para014_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para015_0.txt", top_data_out_para015_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para015_1.txt", top_data_out_para015_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para016_0.txt", top_data_out_para016_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para016_1.txt", top_data_out_para016_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para017_0.txt", top_data_out_para017_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para017_1.txt", top_data_out_para017_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para018_0.txt", top_data_out_para018_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para018_1.txt", top_data_out_para018_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para019_0.txt", top_data_out_para019_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para019_1.txt", top_data_out_para019_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para020_0.txt", top_data_out_para020_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para020_1.txt", top_data_out_para020_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para021_0.txt", top_data_out_para021_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para021_1.txt", top_data_out_para021_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para022_0.txt", top_data_out_para022_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para022_1.txt", top_data_out_para022_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para023_0.txt", top_data_out_para023_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para023_1.txt", top_data_out_para023_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para024_0.txt", top_data_out_para024_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para024_1.txt", top_data_out_para024_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para025_0.txt", top_data_out_para025_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para025_1.txt", top_data_out_para025_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para026_0.txt", top_data_out_para026_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para026_1.txt", top_data_out_para026_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para027_0.txt", top_data_out_para027_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para027_1.txt", top_data_out_para027_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para028_0.txt", top_data_out_para028_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para028_1.txt", top_data_out_para028_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para029_0.txt", top_data_out_para029_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para029_1.txt", top_data_out_para029_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para030_0.txt", top_data_out_para030_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para030_1.txt", top_data_out_para030_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para031_0.txt", top_data_out_para031_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para031_1.txt", top_data_out_para031_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para032_0.txt", top_data_out_para032_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para032_1.txt", top_data_out_para032_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para033_0.txt", top_data_out_para033_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para033_1.txt", top_data_out_para033_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para034_0.txt", top_data_out_para034_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para034_1.txt", top_data_out_para034_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para035_0.txt", top_data_out_para035_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para035_1.txt", top_data_out_para035_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para036_0.txt", top_data_out_para036_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para036_1.txt", top_data_out_para036_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para037_0.txt", top_data_out_para037_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para037_1.txt", top_data_out_para037_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para038_0.txt", top_data_out_para038_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para038_1.txt", top_data_out_para038_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para039_0.txt", top_data_out_para039_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para039_1.txt", top_data_out_para039_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para040_0.txt", top_data_out_para040_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para040_1.txt", top_data_out_para040_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para041_0.txt", top_data_out_para041_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para041_1.txt", top_data_out_para041_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para042_0.txt", top_data_out_para042_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para042_1.txt", top_data_out_para042_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para043_0.txt", top_data_out_para043_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para043_1.txt", top_data_out_para043_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para044_0.txt", top_data_out_para044_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para044_1.txt", top_data_out_para044_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para045_0.txt", top_data_out_para045_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para045_1.txt", top_data_out_para045_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para046_0.txt", top_data_out_para046_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para046_1.txt", top_data_out_para046_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para047_0.txt", top_data_out_para047_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para047_1.txt", top_data_out_para047_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para048_0.txt", top_data_out_para048_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para048_1.txt", top_data_out_para048_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para049_0.txt", top_data_out_para049_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para049_1.txt", top_data_out_para049_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para050_0.txt", top_data_out_para050_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para050_1.txt", top_data_out_para050_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para051_0.txt", top_data_out_para051_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para051_1.txt", top_data_out_para051_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para052_0.txt", top_data_out_para052_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para052_1.txt", top_data_out_para052_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para053_0.txt", top_data_out_para053_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para053_1.txt", top_data_out_para053_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para054_0.txt", top_data_out_para054_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para054_1.txt", top_data_out_para054_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para055_0.txt", top_data_out_para055_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para055_1.txt", top_data_out_para055_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para056_0.txt", top_data_out_para056_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para056_1.txt", top_data_out_para056_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para057_0.txt", top_data_out_para057_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para057_1.txt", top_data_out_para057_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para058_0.txt", top_data_out_para058_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para058_1.txt", top_data_out_para058_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para059_0.txt", top_data_out_para059_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para059_1.txt", top_data_out_para059_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para060_0.txt", top_data_out_para060_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para060_1.txt", top_data_out_para060_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para061_0.txt", top_data_out_para061_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para061_1.txt", top_data_out_para061_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para062_0.txt", top_data_out_para062_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para062_1.txt", top_data_out_para062_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para063_0.txt", top_data_out_para063_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para063_1.txt", top_data_out_para063_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para064_0.txt", top_data_out_para064_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/output_verify/output_verify_para064_1.txt", top_data_out_para064_1);




//*/


////INTT
/*
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_00.txt", top_data_in_para01_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_01.txt", top_data_in_para01_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_02.txt", top_data_in_para01_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_03.txt", top_data_in_para01_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_04.txt", top_data_in_para01_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_05.txt", top_data_in_para01_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_06.txt", top_data_in_para01_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_07.txt", top_data_in_para01_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_08.txt", top_data_in_para01_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_09.txt", top_data_in_para01_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_10.txt", top_data_in_para01_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_11.txt", top_data_in_para01_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_12.txt", top_data_in_para01_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_13.txt", top_data_in_para01_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_14.txt", top_data_in_para01_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_15.txt", top_data_in_para01_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_16.txt", top_data_in_para01_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_17.txt", top_data_in_para01_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_18.txt", top_data_in_para01_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_19.txt", top_data_in_para01_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_20.txt", top_data_in_para01_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_21.txt", top_data_in_para01_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_22.txt", top_data_in_para01_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_23.txt", top_data_in_para01_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_24.txt", top_data_in_para01_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_25.txt", top_data_in_para01_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_26.txt", top_data_in_para01_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_27.txt", top_data_in_para01_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_28.txt", top_data_in_para01_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_29.txt", top_data_in_para01_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_30.txt", top_data_in_para01_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para01_31.txt", top_data_in_para01_31);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_00.txt", top_data_in_para02_00);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_01.txt", top_data_in_para02_01);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_02.txt", top_data_in_para02_02);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_03.txt", top_data_in_para02_03);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_04.txt", top_data_in_para02_04);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_05.txt", top_data_in_para02_05);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_06.txt", top_data_in_para02_06);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_07.txt", top_data_in_para02_07);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_08.txt", top_data_in_para02_08);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_09.txt", top_data_in_para02_09);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_10.txt", top_data_in_para02_10);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_11.txt", top_data_in_para02_11);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_12.txt", top_data_in_para02_12);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_13.txt", top_data_in_para02_13);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_14.txt", top_data_in_para02_14);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_15.txt", top_data_in_para02_15);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_16.txt", top_data_in_para02_16);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_17.txt", top_data_in_para02_17);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_18.txt", top_data_in_para02_18);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_19.txt", top_data_in_para02_19);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_20.txt", top_data_in_para02_20);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_21.txt", top_data_in_para02_21);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_22.txt", top_data_in_para02_22);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_23.txt", top_data_in_para02_23);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_24.txt", top_data_in_para02_24);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_25.txt", top_data_in_para02_25);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_26.txt", top_data_in_para02_26);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_27.txt", top_data_in_para02_27);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_28.txt", top_data_in_para02_28);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_29.txt", top_data_in_para02_29);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_30.txt", top_data_in_para02_30);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/input/input_para02_31.txt", top_data_in_para02_31);


$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para001_0.txt", top_data_out_para001_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para001_1.txt", top_data_out_para001_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para002_0.txt", top_data_out_para002_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para002_1.txt", top_data_out_para002_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para003_0.txt", top_data_out_para003_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para003_1.txt", top_data_out_para003_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para004_0.txt", top_data_out_para004_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para004_1.txt", top_data_out_para004_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para005_0.txt", top_data_out_para005_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para005_1.txt", top_data_out_para005_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para006_0.txt", top_data_out_para006_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para006_1.txt", top_data_out_para006_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para007_0.txt", top_data_out_para007_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para007_1.txt", top_data_out_para007_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para008_0.txt", top_data_out_para008_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para008_1.txt", top_data_out_para008_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para009_0.txt", top_data_out_para009_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para009_1.txt", top_data_out_para009_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para010_0.txt", top_data_out_para010_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para010_1.txt", top_data_out_para010_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para011_0.txt", top_data_out_para011_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para011_1.txt", top_data_out_para011_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para012_0.txt", top_data_out_para012_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para012_1.txt", top_data_out_para012_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para013_0.txt", top_data_out_para013_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para013_1.txt", top_data_out_para013_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para014_0.txt", top_data_out_para014_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para014_1.txt", top_data_out_para014_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para015_0.txt", top_data_out_para015_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para015_1.txt", top_data_out_para015_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para016_0.txt", top_data_out_para016_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para016_1.txt", top_data_out_para016_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para017_0.txt", top_data_out_para017_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para017_1.txt", top_data_out_para017_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para018_0.txt", top_data_out_para018_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para018_1.txt", top_data_out_para018_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para019_0.txt", top_data_out_para019_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para019_1.txt", top_data_out_para019_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para020_0.txt", top_data_out_para020_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para020_1.txt", top_data_out_para020_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para021_0.txt", top_data_out_para021_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para021_1.txt", top_data_out_para021_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para022_0.txt", top_data_out_para022_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para022_1.txt", top_data_out_para022_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para023_0.txt", top_data_out_para023_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para023_1.txt", top_data_out_para023_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para024_0.txt", top_data_out_para024_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para024_1.txt", top_data_out_para024_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para025_0.txt", top_data_out_para025_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para025_1.txt", top_data_out_para025_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para026_0.txt", top_data_out_para026_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para026_1.txt", top_data_out_para026_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para027_0.txt", top_data_out_para027_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para027_1.txt", top_data_out_para027_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para028_0.txt", top_data_out_para028_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para028_1.txt", top_data_out_para028_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para029_0.txt", top_data_out_para029_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para029_1.txt", top_data_out_para029_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para030_0.txt", top_data_out_para030_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para030_1.txt", top_data_out_para030_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para031_0.txt", top_data_out_para031_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para031_1.txt", top_data_out_para031_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para032_0.txt", top_data_out_para032_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para032_1.txt", top_data_out_para032_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para033_0.txt", top_data_out_para033_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para033_1.txt", top_data_out_para033_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para034_0.txt", top_data_out_para034_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para034_1.txt", top_data_out_para034_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para035_0.txt", top_data_out_para035_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para035_1.txt", top_data_out_para035_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para036_0.txt", top_data_out_para036_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para036_1.txt", top_data_out_para036_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para037_0.txt", top_data_out_para037_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para037_1.txt", top_data_out_para037_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para038_0.txt", top_data_out_para038_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para038_1.txt", top_data_out_para038_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para039_0.txt", top_data_out_para039_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para039_1.txt", top_data_out_para039_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para040_0.txt", top_data_out_para040_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para040_1.txt", top_data_out_para040_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para041_0.txt", top_data_out_para041_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para041_1.txt", top_data_out_para041_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para042_0.txt", top_data_out_para042_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para042_1.txt", top_data_out_para042_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para043_0.txt", top_data_out_para043_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para043_1.txt", top_data_out_para043_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para044_0.txt", top_data_out_para044_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para044_1.txt", top_data_out_para044_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para045_0.txt", top_data_out_para045_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para045_1.txt", top_data_out_para045_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para046_0.txt", top_data_out_para046_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para046_1.txt", top_data_out_para046_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para047_0.txt", top_data_out_para047_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para047_1.txt", top_data_out_para047_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para048_0.txt", top_data_out_para048_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para048_1.txt", top_data_out_para048_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para049_0.txt", top_data_out_para049_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para049_1.txt", top_data_out_para049_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para050_0.txt", top_data_out_para050_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para050_1.txt", top_data_out_para050_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para051_0.txt", top_data_out_para051_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para051_1.txt", top_data_out_para051_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para052_0.txt", top_data_out_para052_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para052_1.txt", top_data_out_para052_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para053_0.txt", top_data_out_para053_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para053_1.txt", top_data_out_para053_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para054_0.txt", top_data_out_para054_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para054_1.txt", top_data_out_para054_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para055_0.txt", top_data_out_para055_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para055_1.txt", top_data_out_para055_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para056_0.txt", top_data_out_para056_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para056_1.txt", top_data_out_para056_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para057_0.txt", top_data_out_para057_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para057_1.txt", top_data_out_para057_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para058_0.txt", top_data_out_para058_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para058_1.txt", top_data_out_para058_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para059_0.txt", top_data_out_para059_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para059_1.txt", top_data_out_para059_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para060_0.txt", top_data_out_para060_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para060_1.txt", top_data_out_para060_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para061_0.txt", top_data_out_para061_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para061_1.txt", top_data_out_para061_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para062_0.txt", top_data_out_para062_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para062_1.txt", top_data_out_para062_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para063_0.txt", top_data_out_para063_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para063_1.txt", top_data_out_para063_1);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para064_0.txt", top_data_out_para064_0);
$readmemb("F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/output_verify/output_verify_para064_1.txt", top_data_out_para064_1);



*/


end




//////DATA_WIDTH_36
initial begin

//NTT
///*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x36_d64.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_x.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_y.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_y_w64x36_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_z_w16x36_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_z_w16x36_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_z_w16x36_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_z_w16x36_d1.ram
    );
    
    
    
//    */
    
    
//INTT
/*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x36_d64.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_x.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_y.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_y_w64x36_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_z_w16x36_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_z_w16x36_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_z_w16x36_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_x_w36_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_y_w36_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_36/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_z_w16x36_d1.ram
    );

*/
end

///////DATA_WIDTH_45
//initial begin
////NTT
//NTT
/*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x45_d64.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_x.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_y.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_y_w64x45_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_z_w16x45_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_z_w16x45_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_z_w16x45_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/NTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_z_w16x45_d1.ram
    );
    
    
    
    */
    
    
//INTT
/*
    $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para01.stage1_ram_tw_y_w5x45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage1_twiddle_factor/stage1_twiddle_01.txt",
        Config_4D_NTT.Stage1_ModMul.stage1_twiddle_modmul_para02.stage1_ram_tw_y_w5x45_d64.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_x.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage2_twiddle_factor_x_y/stage2_rom_tw_y.txt",
        Config_4D_NTT.Stage2_ModMul.stage2_twiddle_modmul_para01.stage2_ram_tw_y_w64x45_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para01.stage3_ram_tw_z_w16x45_d1.ram
    );
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para02.stage3_ram_tw_z_w16x45_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para03.stage3_ram_tw_z_w16x45_d1.ram
    );
    
    
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_x.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_x_w45_d32.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_y.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_y_w45_d64.ram
    );
        $readmemb(
        "F:/Users/28162/Desktop/SL/test_data/4D_NTT_32_64_16_2/DATA_WIDTH_45/INTT/twiddle_factor_txt/stage3_twiddle_factor_x_y_z/stage3_rom_tw_z.txt",
        Config_4D_NTT.Stage3_ModMul.stage3_twiddle_modmul_para04.stage3_ram_tw_z_w16x45_d1.ram
    );
//    */
//end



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
.data_in_para01_00 (data_in_para01_00),
.data_in_para01_01 (data_in_para01_01),
.data_in_para01_02 (data_in_para01_02),
.data_in_para01_03 (data_in_para01_03),
.data_in_para01_04 (data_in_para01_04),
.data_in_para01_05 (data_in_para01_05),
.data_in_para01_06 (data_in_para01_06),
.data_in_para01_07 (data_in_para01_07),
.data_in_para01_08 (data_in_para01_08),
.data_in_para01_09 (data_in_para01_09),
.data_in_para01_10 (data_in_para01_10),
.data_in_para01_11 (data_in_para01_11),
.data_in_para01_12 (data_in_para01_12),
.data_in_para01_13 (data_in_para01_13),
.data_in_para01_14 (data_in_para01_14),
.data_in_para01_15 (data_in_para01_15),
.data_in_para01_16 (data_in_para01_16),
.data_in_para01_17 (data_in_para01_17),
.data_in_para01_18 (data_in_para01_18),
.data_in_para01_19 (data_in_para01_19),
.data_in_para01_20 (data_in_para01_20),
.data_in_para01_21 (data_in_para01_21),
.data_in_para01_22 (data_in_para01_22),
.data_in_para01_23 (data_in_para01_23),
.data_in_para01_24 (data_in_para01_24),
.data_in_para01_25 (data_in_para01_25),
.data_in_para01_26 (data_in_para01_26),
.data_in_para01_27 (data_in_para01_27),
.data_in_para01_28 (data_in_para01_28),
.data_in_para01_29 (data_in_para01_29),
.data_in_para01_30 (data_in_para01_30),
.data_in_para01_31 (data_in_para01_31),
.data_in_para02_00 (data_in_para02_00),
.data_in_para02_01 (data_in_para02_01),
.data_in_para02_02 (data_in_para02_02),
.data_in_para02_03 (data_in_para02_03),
.data_in_para02_04 (data_in_para02_04),
.data_in_para02_05 (data_in_para02_05),
.data_in_para02_06 (data_in_para02_06),
.data_in_para02_07 (data_in_para02_07),
.data_in_para02_08 (data_in_para02_08),
.data_in_para02_09 (data_in_para02_09),
.data_in_para02_10 (data_in_para02_10),
.data_in_para02_11 (data_in_para02_11),
.data_in_para02_12 (data_in_para02_12),
.data_in_para02_13 (data_in_para02_13),
.data_in_para02_14 (data_in_para02_14),
.data_in_para02_15 (data_in_para02_15),
.data_in_para02_16 (data_in_para02_16),
.data_in_para02_17 (data_in_para02_17),
.data_in_para02_18 (data_in_para02_18),
.data_in_para02_19 (data_in_para02_19),
.data_in_para02_20 (data_in_para02_20),
.data_in_para02_21 (data_in_para02_21),
.data_in_para02_22 (data_in_para02_22),
.data_in_para02_23 (data_in_para02_23),
.data_in_para02_24 (data_in_para02_24),
.data_in_para02_25 (data_in_para02_25),
.data_in_para02_26 (data_in_para02_26),
.data_in_para02_27 (data_in_para02_27),
.data_in_para02_28 (data_in_para02_28),
.data_in_para02_29 (data_in_para02_29),
.data_in_para02_30 (data_in_para02_30),
.data_in_para02_31 (data_in_para02_31),


.data_out_000 (data_out_para001_0 ),
.data_out_001 (data_out_para001_1 ),
.data_out_002 (data_out_para002_0 ),
.data_out_003 (data_out_para002_1 ),
.data_out_004 (data_out_para003_0 ),
.data_out_005 (data_out_para003_1 ),
.data_out_006 (data_out_para004_0 ),
.data_out_007 (data_out_para004_1 ),
.data_out_008 (data_out_para005_0 ),
.data_out_009 (data_out_para005_1 ),
.data_out_010 (data_out_para006_0 ),
.data_out_011 (data_out_para006_1 ),
.data_out_012 (data_out_para007_0 ),
.data_out_013 (data_out_para007_1 ),
.data_out_014 (data_out_para008_0 ),
.data_out_015 (data_out_para008_1 ),
.data_out_016 (data_out_para009_0 ),
.data_out_017 (data_out_para009_1 ),
.data_out_018 (data_out_para010_0 ),
.data_out_019 (data_out_para010_1 ),
.data_out_020 (data_out_para011_0 ),
.data_out_021 (data_out_para011_1 ),
.data_out_022 (data_out_para012_0 ),
.data_out_023 (data_out_para012_1 ),
.data_out_024 (data_out_para013_0 ),
.data_out_025 (data_out_para013_1 ),
.data_out_026 (data_out_para014_0 ),
.data_out_027 (data_out_para014_1 ),
.data_out_028 (data_out_para015_0 ),
.data_out_029 (data_out_para015_1 ),
.data_out_030 (data_out_para016_0 ),
.data_out_031 (data_out_para016_1 ),
.data_out_032 (data_out_para017_0 ),
.data_out_033 (data_out_para017_1 ),
.data_out_034 (data_out_para018_0 ),
.data_out_035 (data_out_para018_1 ),
.data_out_036 (data_out_para019_0 ),
.data_out_037 (data_out_para019_1 ),
.data_out_038 (data_out_para020_0 ),
.data_out_039 (data_out_para020_1 ),
.data_out_040 (data_out_para021_0 ),
.data_out_041 (data_out_para021_1 ),
.data_out_042 (data_out_para022_0 ),
.data_out_043 (data_out_para022_1 ),
.data_out_044 (data_out_para023_0 ),
.data_out_045 (data_out_para023_1 ),
.data_out_046 (data_out_para024_0 ),
.data_out_047 (data_out_para024_1 ),
.data_out_048 (data_out_para025_0 ),
.data_out_049 (data_out_para025_1 ),
.data_out_050 (data_out_para026_0 ),
.data_out_051 (data_out_para026_1 ),
.data_out_052 (data_out_para027_0 ),
.data_out_053 (data_out_para027_1 ),
.data_out_054 (data_out_para028_0 ),
.data_out_055 (data_out_para028_1 ),
.data_out_056 (data_out_para029_0 ),
.data_out_057 (data_out_para029_1 ),
.data_out_058 (data_out_para030_0 ),
.data_out_059 (data_out_para030_1 ),
.data_out_060 (data_out_para031_0 ),
.data_out_061 (data_out_para031_1 ),
.data_out_062 (data_out_para032_0 ),
.data_out_063 (data_out_para032_1 ),
.data_out_064 (data_out_para033_0 ),
.data_out_065 (data_out_para033_1 ),
.data_out_066 (data_out_para034_0 ),
.data_out_067 (data_out_para034_1 ),
.data_out_068 (data_out_para035_0 ),
.data_out_069 (data_out_para035_1 ),
.data_out_070 (data_out_para036_0 ),
.data_out_071 (data_out_para036_1 ),
.data_out_072 (data_out_para037_0 ),
.data_out_073 (data_out_para037_1 ),
.data_out_074 (data_out_para038_0 ),
.data_out_075 (data_out_para038_1 ),
.data_out_076 (data_out_para039_0 ),
.data_out_077 (data_out_para039_1 ),
.data_out_078 (data_out_para040_0 ),
.data_out_079 (data_out_para040_1 ),
.data_out_080 (data_out_para041_0 ),
.data_out_081 (data_out_para041_1 ),
.data_out_082 (data_out_para042_0 ),
.data_out_083 (data_out_para042_1 ),
.data_out_084 (data_out_para043_0 ),
.data_out_085 (data_out_para043_1 ),
.data_out_086 (data_out_para044_0 ),
.data_out_087 (data_out_para044_1 ),
.data_out_088 (data_out_para045_0 ),
.data_out_089 (data_out_para045_1 ),
.data_out_090 (data_out_para046_0 ),
.data_out_091 (data_out_para046_1 ),
.data_out_092 (data_out_para047_0 ),
.data_out_093 (data_out_para047_1 ),
.data_out_094 (data_out_para048_0 ),
.data_out_095 (data_out_para048_1 ),
.data_out_096 (data_out_para049_0 ),
.data_out_097 (data_out_para049_1 ),
.data_out_098 (data_out_para050_0 ),
.data_out_099 (data_out_para050_1 ),
.data_out_100 (data_out_para051_0 ),
.data_out_101 (data_out_para051_1 ),
.data_out_102 (data_out_para052_0 ),
.data_out_103 (data_out_para052_1 ),
.data_out_104 (data_out_para053_0 ),
.data_out_105 (data_out_para053_1 ),
.data_out_106 (data_out_para054_0 ),
.data_out_107 (data_out_para054_1 ),
.data_out_108 (data_out_para055_0 ),
.data_out_109 (data_out_para055_1 ),
.data_out_110 (data_out_para056_0 ),
.data_out_111 (data_out_para056_1 ),
.data_out_112 (data_out_para057_0 ),
.data_out_113 (data_out_para057_1 ),
.data_out_114 (data_out_para058_0 ),
.data_out_115 (data_out_para058_1 ),
.data_out_116 (data_out_para059_0 ),
.data_out_117 (data_out_para059_1 ),
.data_out_118 (data_out_para060_0 ),
.data_out_119 (data_out_para060_1 ),
.data_out_120 (data_out_para061_0 ),
.data_out_121 (data_out_para061_1 ),
.data_out_122 (data_out_para062_0 ),
.data_out_123 (data_out_para062_1 ),
.data_out_124 (data_out_para063_0 ),
.data_out_125 (data_out_para063_1 ),
.data_out_126 (data_out_para064_0 ),
.data_out_127 (data_out_para064_1 ),

.data_out_vaild (data_out_vaild )
);







endmodule