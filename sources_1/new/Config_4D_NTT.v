`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"
/*

Date     : 2025/08/09
Author   : SL
Function : 
 完成�??�??32*64*16*2* = 65536点的Four_step_NTT

*/


  
module Config_4D_NTT(

input  wire          clk             ,
input  wire          rstn            ,
input  wire          fs_NTT_begin_1    , 
input  wire [2:0]          mode, 
input  wire SC_singal,     
input  wire [`DW-1:0] data_in_para01_00,
input  wire [`DW-1:0] data_in_para01_01,
input  wire [`DW-1:0] data_in_para01_02,
input  wire [`DW-1:0] data_in_para01_03,
input  wire [`DW-1:0] data_in_para01_04,
input  wire [`DW-1:0] data_in_para01_05,
input  wire [`DW-1:0] data_in_para01_06,
input  wire [`DW-1:0] data_in_para01_07,
input  wire [`DW-1:0] data_in_para01_08,
input  wire [`DW-1:0] data_in_para01_09,
input  wire [`DW-1:0] data_in_para01_10,
input  wire [`DW-1:0] data_in_para01_11,
input  wire [`DW-1:0] data_in_para01_12,
input  wire [`DW-1:0] data_in_para01_13,
input  wire [`DW-1:0] data_in_para01_14,
input  wire [`DW-1:0] data_in_para01_15,
input  wire [`DW-1:0] data_in_para01_16,
input  wire [`DW-1:0] data_in_para01_17,
input  wire [`DW-1:0] data_in_para01_18,
input  wire [`DW-1:0] data_in_para01_19,
input  wire [`DW-1:0] data_in_para01_20,
input  wire [`DW-1:0] data_in_para01_21,
input  wire [`DW-1:0] data_in_para01_22,
input  wire [`DW-1:0] data_in_para01_23,
input  wire [`DW-1:0] data_in_para01_24,
input  wire [`DW-1:0] data_in_para01_25,
input  wire [`DW-1:0] data_in_para01_26,
input  wire [`DW-1:0] data_in_para01_27,
input  wire [`DW-1:0] data_in_para01_28,
input  wire [`DW-1:0] data_in_para01_29,
input  wire [`DW-1:0] data_in_para01_30,
input  wire [`DW-1:0] data_in_para01_31,
input  wire [`DW-1:0] data_in_para02_00,
input  wire [`DW-1:0] data_in_para02_01,
input  wire [`DW-1:0] data_in_para02_02,
input  wire [`DW-1:0] data_in_para02_03,
input  wire [`DW-1:0] data_in_para02_04,
input  wire [`DW-1:0] data_in_para02_05,
input  wire [`DW-1:0] data_in_para02_06,
input  wire [`DW-1:0] data_in_para02_07,
input  wire [`DW-1:0] data_in_para02_08,
input  wire [`DW-1:0] data_in_para02_09,
input  wire [`DW-1:0] data_in_para02_10,
input  wire [`DW-1:0] data_in_para02_11,
input  wire [`DW-1:0] data_in_para02_12,
input  wire [`DW-1:0] data_in_para02_13,
input  wire [`DW-1:0] data_in_para02_14,
input  wire [`DW-1:0] data_in_para02_15,
input  wire [`DW-1:0] data_in_para02_16,
input  wire [`DW-1:0] data_in_para02_17,
input  wire [`DW-1:0] data_in_para02_18,
input  wire [`DW-1:0] data_in_para02_19,
input  wire [`DW-1:0] data_in_para02_20,
input  wire [`DW-1:0] data_in_para02_21,
input  wire [`DW-1:0] data_in_para02_22,
input  wire [`DW-1:0] data_in_para02_23,
input  wire [`DW-1:0] data_in_para02_24,
input  wire [`DW-1:0] data_in_para02_25,
input  wire [`DW-1:0] data_in_para02_26,
input  wire [`DW-1:0] data_in_para02_27,
input  wire [`DW-1:0] data_in_para02_28,
input  wire [`DW-1:0] data_in_para02_29,
input  wire [`DW-1:0] data_in_para02_30,
input  wire [`DW-1:0] data_in_para02_31,



output wire [`DW-1:0] data_out_000,
output wire [`DW-1:0] data_out_001,
output wire [`DW-1:0] data_out_002,
output wire [`DW-1:0] data_out_003,
output wire [`DW-1:0] data_out_004,
output wire [`DW-1:0] data_out_005,
output wire [`DW-1:0] data_out_006,
output wire [`DW-1:0] data_out_007,
output wire [`DW-1:0] data_out_008,
output wire [`DW-1:0] data_out_009,
output wire [`DW-1:0] data_out_010,
output wire [`DW-1:0] data_out_011,
output wire [`DW-1:0] data_out_012,
output wire [`DW-1:0] data_out_013,
output wire [`DW-1:0] data_out_014,
output wire [`DW-1:0] data_out_015,
output wire [`DW-1:0] data_out_016,
output wire [`DW-1:0] data_out_017,
output wire [`DW-1:0] data_out_018,
output wire [`DW-1:0] data_out_019,
output wire [`DW-1:0] data_out_020,
output wire [`DW-1:0] data_out_021,
output wire [`DW-1:0] data_out_022,
output wire [`DW-1:0] data_out_023,
output wire [`DW-1:0] data_out_024,
output wire [`DW-1:0] data_out_025,
output wire [`DW-1:0] data_out_026,
output wire [`DW-1:0] data_out_027,
output wire [`DW-1:0] data_out_028,
output wire [`DW-1:0] data_out_029,
output wire [`DW-1:0] data_out_030,
output wire [`DW-1:0] data_out_031,
output wire [`DW-1:0] data_out_032,
output wire [`DW-1:0] data_out_033,
output wire [`DW-1:0] data_out_034,
output wire [`DW-1:0] data_out_035,
output wire [`DW-1:0] data_out_036,
output wire [`DW-1:0] data_out_037,
output wire [`DW-1:0] data_out_038,
output wire [`DW-1:0] data_out_039,
output wire [`DW-1:0] data_out_040,
output wire [`DW-1:0] data_out_041,
output wire [`DW-1:0] data_out_042,
output wire [`DW-1:0] data_out_043,
output wire [`DW-1:0] data_out_044,
output wire [`DW-1:0] data_out_045,
output wire [`DW-1:0] data_out_046,
output wire [`DW-1:0] data_out_047,
output wire [`DW-1:0] data_out_048,
output wire [`DW-1:0] data_out_049,
output wire [`DW-1:0] data_out_050,
output wire [`DW-1:0] data_out_051,
output wire [`DW-1:0] data_out_052,
output wire [`DW-1:0] data_out_053,
output wire [`DW-1:0] data_out_054,
output wire [`DW-1:0] data_out_055,
output wire [`DW-1:0] data_out_056,
output wire [`DW-1:0] data_out_057,
output wire [`DW-1:0] data_out_058,
output wire [`DW-1:0] data_out_059,
output wire [`DW-1:0] data_out_060,
output wire [`DW-1:0] data_out_061,
output wire [`DW-1:0] data_out_062,
output wire [`DW-1:0] data_out_063,
output wire [`DW-1:0] data_out_064,
output wire [`DW-1:0] data_out_065,
output wire [`DW-1:0] data_out_066,
output wire [`DW-1:0] data_out_067,
output wire [`DW-1:0] data_out_068,
output wire [`DW-1:0] data_out_069,
output wire [`DW-1:0] data_out_070,
output wire [`DW-1:0] data_out_071,
output wire [`DW-1:0] data_out_072,
output wire [`DW-1:0] data_out_073,
output wire [`DW-1:0] data_out_074,
output wire [`DW-1:0] data_out_075,
output wire [`DW-1:0] data_out_076,
output wire [`DW-1:0] data_out_077,
output wire [`DW-1:0] data_out_078,
output wire [`DW-1:0] data_out_079,
output wire [`DW-1:0] data_out_080,
output wire [`DW-1:0] data_out_081,
output wire [`DW-1:0] data_out_082,
output wire [`DW-1:0] data_out_083,
output wire [`DW-1:0] data_out_084,
output wire [`DW-1:0] data_out_085,
output wire [`DW-1:0] data_out_086,
output wire [`DW-1:0] data_out_087,
output wire [`DW-1:0] data_out_088,
output wire [`DW-1:0] data_out_089,
output wire [`DW-1:0] data_out_090,
output wire [`DW-1:0] data_out_091,
output wire [`DW-1:0] data_out_092,
output wire [`DW-1:0] data_out_093,
output wire [`DW-1:0] data_out_094,
output wire [`DW-1:0] data_out_095,
output wire [`DW-1:0] data_out_096,
output wire [`DW-1:0] data_out_097,
output wire [`DW-1:0] data_out_098,
output wire [`DW-1:0] data_out_099,
output wire [`DW-1:0] data_out_100,
output wire [`DW-1:0] data_out_101,
output wire [`DW-1:0] data_out_102,
output wire [`DW-1:0] data_out_103,
output wire [`DW-1:0] data_out_104,
output wire [`DW-1:0] data_out_105,
output wire [`DW-1:0] data_out_106,
output wire [`DW-1:0] data_out_107,
output wire [`DW-1:0] data_out_108,
output wire [`DW-1:0] data_out_109,
output wire [`DW-1:0] data_out_110,
output wire [`DW-1:0] data_out_111,
output wire [`DW-1:0] data_out_112,
output wire [`DW-1:0] data_out_113,
output wire [`DW-1:0] data_out_114,
output wire [`DW-1:0] data_out_115,
output wire [`DW-1:0] data_out_116,
output wire [`DW-1:0] data_out_117,
output wire [`DW-1:0] data_out_118,
output wire [`DW-1:0] data_out_119,
output wire [`DW-1:0] data_out_120,
output wire [`DW-1:0] data_out_121,
output wire [`DW-1:0] data_out_122,
output wire [`DW-1:0] data_out_123,
output wire [`DW-1:0] data_out_124,
output wire [`DW-1:0] data_out_125,
output wire [`DW-1:0] data_out_126,
output wire [`DW-1:0] data_out_127,




output wire           data_out_vaild
);

    
    
    //step 2 input  +step 2 output        mod mul
    
//========================= 信号定义 ==================================
//step 1 input
//data1_in daoxudedao a1_in_S1_1 b1_in_S1
    //step1 input output
wire [`DW-1:0] a_step1_in_para01_00  ;
wire [`DW-1:0] a_step1_in_para01_01  ;
wire [`DW-1:0] a_step1_in_para01_02  ;
wire [`DW-1:0] a_step1_in_para01_03  ;
wire [`DW-1:0] a_step1_in_para01_04  ;
wire [`DW-1:0] a_step1_in_para01_05  ;
wire [`DW-1:0] a_step1_in_para01_06  ;
wire [`DW-1:0] a_step1_in_para01_07  ;
wire [`DW-1:0] a_step1_in_para01_08  ;
wire [`DW-1:0] a_step1_in_para01_09  ;
wire [`DW-1:0] a_step1_in_para01_10  ;
wire [`DW-1:0] a_step1_in_para01_11  ;
wire [`DW-1:0] a_step1_in_para01_12  ;
wire [`DW-1:0] a_step1_in_para01_13  ;
wire [`DW-1:0] a_step1_in_para01_14  ;
wire [`DW-1:0] a_step1_in_para01_15  ;
wire [`DW-1:0] a_step1_in_para02_00  ;
wire [`DW-1:0] a_step1_in_para02_01  ;
wire [`DW-1:0] a_step1_in_para02_02  ;
wire [`DW-1:0] a_step1_in_para02_03  ;
wire [`DW-1:0] a_step1_in_para02_04  ;
wire [`DW-1:0] a_step1_in_para02_05  ;
wire [`DW-1:0] a_step1_in_para02_06  ;
wire [`DW-1:0] a_step1_in_para02_07  ;
wire [`DW-1:0] a_step1_in_para02_08  ;
wire [`DW-1:0] a_step1_in_para02_09  ;
wire [`DW-1:0] a_step1_in_para02_10  ;
wire [`DW-1:0] a_step1_in_para02_11  ;
wire [`DW-1:0] a_step1_in_para02_12  ;
wire [`DW-1:0] a_step1_in_para02_13  ;
wire [`DW-1:0] a_step1_in_para02_14  ;
wire [`DW-1:0] a_step1_in_para02_15  ;



wire [`DW-1:0] b_step1_in_para01_00   ;
wire [`DW-1:0] b_step1_in_para01_01   ;
wire [`DW-1:0] b_step1_in_para01_02   ;
wire [`DW-1:0] b_step1_in_para01_03   ;
wire [`DW-1:0] b_step1_in_para01_04   ;
wire [`DW-1:0] b_step1_in_para01_05   ;
wire [`DW-1:0] b_step1_in_para01_06   ;
wire [`DW-1:0] b_step1_in_para01_07   ;
wire [`DW-1:0] b_step1_in_para01_08   ;
wire [`DW-1:0] b_step1_in_para01_09   ;
wire [`DW-1:0] b_step1_in_para01_10   ;
wire [`DW-1:0] b_step1_in_para01_11   ;
wire [`DW-1:0] b_step1_in_para01_12   ;
wire [`DW-1:0] b_step1_in_para01_13   ;
wire [`DW-1:0] b_step1_in_para01_14   ;
wire [`DW-1:0] b_step1_in_para01_15   ;
wire [`DW-1:0] b_step1_in_para02_00   ;
wire [`DW-1:0] b_step1_in_para02_01   ;
wire [`DW-1:0] b_step1_in_para02_02   ;
wire [`DW-1:0] b_step1_in_para02_03   ;
wire [`DW-1:0] b_step1_in_para02_04   ;
wire [`DW-1:0] b_step1_in_para02_05   ;
wire [`DW-1:0] b_step1_in_para02_06   ;
wire [`DW-1:0] b_step1_in_para02_07   ;
wire [`DW-1:0] b_step1_in_para02_08   ;
wire [`DW-1:0] b_step1_in_para02_09   ;
wire [`DW-1:0] b_step1_in_para02_10   ;
wire [`DW-1:0] b_step1_in_para02_11   ;
wire [`DW-1:0] b_step1_in_para02_12   ;
wire [`DW-1:0] b_step1_in_para02_13   ;
wire [`DW-1:0] b_step1_in_para02_14   ;
wire [`DW-1:0] b_step1_in_para02_15   ;


wire [`DW-1:0] a_step1_out_para01_00  ;
wire [`DW-1:0] a_step1_out_para01_01  ;
wire [`DW-1:0] a_step1_out_para01_02  ;
wire [`DW-1:0] a_step1_out_para01_03  ;
wire [`DW-1:0] a_step1_out_para01_04  ;
wire [`DW-1:0] a_step1_out_para01_05  ;
wire [`DW-1:0] a_step1_out_para01_06  ;
wire [`DW-1:0] a_step1_out_para01_07  ;
wire [`DW-1:0] a_step1_out_para01_08  ;
wire [`DW-1:0] a_step1_out_para01_09  ;
wire [`DW-1:0] a_step1_out_para01_10  ;
wire [`DW-1:0] a_step1_out_para01_11  ;
wire [`DW-1:0] a_step1_out_para01_12  ;
wire [`DW-1:0] a_step1_out_para01_13  ;
wire [`DW-1:0] a_step1_out_para01_14  ;
wire [`DW-1:0] a_step1_out_para01_15  ;
wire [`DW-1:0] a_step1_out_para02_00  ;
wire [`DW-1:0] a_step1_out_para02_01  ;
wire [`DW-1:0] a_step1_out_para02_02  ;
wire [`DW-1:0] a_step1_out_para02_03  ;
wire [`DW-1:0] a_step1_out_para02_04  ;
wire [`DW-1:0] a_step1_out_para02_05  ;
wire [`DW-1:0] a_step1_out_para02_06  ;
wire [`DW-1:0] a_step1_out_para02_07  ;
wire [`DW-1:0] a_step1_out_para02_08  ;
wire [`DW-1:0] a_step1_out_para02_09  ;
wire [`DW-1:0] a_step1_out_para02_10  ;
wire [`DW-1:0] a_step1_out_para02_11  ;
wire [`DW-1:0] a_step1_out_para02_12  ;
wire [`DW-1:0] a_step1_out_para02_13  ;
wire [`DW-1:0] a_step1_out_para02_14  ;
wire [`DW-1:0] a_step1_out_para02_15  ;

wire [`DW-1:0] b_step1_out_para01_00   ;
wire [`DW-1:0] b_step1_out_para01_01   ;
wire [`DW-1:0] b_step1_out_para01_02   ;
wire [`DW-1:0] b_step1_out_para01_03   ;
wire [`DW-1:0] b_step1_out_para01_04   ;
wire [`DW-1:0] b_step1_out_para01_05   ;
wire [`DW-1:0] b_step1_out_para01_06   ;
wire [`DW-1:0] b_step1_out_para01_07   ;
wire [`DW-1:0] b_step1_out_para01_08   ;
wire [`DW-1:0] b_step1_out_para01_09   ;
wire [`DW-1:0] b_step1_out_para01_10   ;
wire [`DW-1:0] b_step1_out_para01_11   ;
wire [`DW-1:0] b_step1_out_para01_12   ;
wire [`DW-1:0] b_step1_out_para01_13   ;
wire [`DW-1:0] b_step1_out_para01_14   ;
wire [`DW-1:0] b_step1_out_para01_15   ;
wire [`DW-1:0] b_step1_out_para02_00   ;
wire [`DW-1:0] b_step1_out_para02_01   ;
wire [`DW-1:0] b_step1_out_para02_02   ;
wire [`DW-1:0] b_step1_out_para02_03   ;
wire [`DW-1:0] b_step1_out_para02_04   ;
wire [`DW-1:0] b_step1_out_para02_05   ;
wire [`DW-1:0] b_step1_out_para02_06   ;
wire [`DW-1:0] b_step1_out_para02_07   ;
wire [`DW-1:0] b_step1_out_para02_08   ;
wire [`DW-1:0] b_step1_out_para02_09   ;
wire [`DW-1:0] b_step1_out_para02_10   ;
wire [`DW-1:0] b_step1_out_para02_11   ;
wire [`DW-1:0] b_step1_out_para02_12   ;
wire [`DW-1:0] b_step1_out_para02_13   ;
wire [`DW-1:0] b_step1_out_para02_14   ;
wire [`DW-1:0] b_step1_out_para02_15   ;

   

wire [`DW-1:0] a_step2_in_para01_00  ;
wire [`DW-1:0] a_step2_in_para01_01  ;
wire [`DW-1:0] a_step2_in_para01_02  ;
wire [`DW-1:0] a_step2_in_para01_03  ;
wire [`DW-1:0] a_step2_in_para01_04  ;
wire [`DW-1:0] a_step2_in_para01_05  ;
wire [`DW-1:0] a_step2_in_para01_06  ;
wire [`DW-1:0] a_step2_in_para01_07  ;
wire [`DW-1:0] a_step2_in_para01_08  ;
wire [`DW-1:0] a_step2_in_para01_09  ;
wire [`DW-1:0] a_step2_in_para01_10  ;
wire [`DW-1:0] a_step2_in_para01_11  ;
wire [`DW-1:0] a_step2_in_para01_12  ;
wire [`DW-1:0] a_step2_in_para01_13  ;
wire [`DW-1:0] a_step2_in_para01_14  ;
wire [`DW-1:0] a_step2_in_para01_15  ;
wire [`DW-1:0] a_step2_in_para02_00  ;
wire [`DW-1:0] a_step2_in_para02_01  ;
wire [`DW-1:0] a_step2_in_para02_02  ;
wire [`DW-1:0] a_step2_in_para02_03  ;
wire [`DW-1:0] a_step2_in_para02_04  ;
wire [`DW-1:0] a_step2_in_para02_05  ;
wire [`DW-1:0] a_step2_in_para02_06  ;
wire [`DW-1:0] a_step2_in_para02_07  ;
wire [`DW-1:0] a_step2_in_para02_08  ;
wire [`DW-1:0] a_step2_in_para02_09  ;
wire [`DW-1:0] a_step2_in_para02_10  ;
wire [`DW-1:0] a_step2_in_para02_11  ;
wire [`DW-1:0] a_step2_in_para02_12  ;
wire [`DW-1:0] a_step2_in_para02_13  ;
wire [`DW-1:0] a_step2_in_para02_14  ;
wire [`DW-1:0] a_step2_in_para02_15  ;

wire [`DW-1:0] b_step2_in_para01_00   ;
wire [`DW-1:0] b_step2_in_para01_01   ;
wire [`DW-1:0] b_step2_in_para01_02   ;
wire [`DW-1:0] b_step2_in_para01_03   ;
wire [`DW-1:0] b_step2_in_para01_04   ;
wire [`DW-1:0] b_step2_in_para01_05   ;
wire [`DW-1:0] b_step2_in_para01_06   ;
wire [`DW-1:0] b_step2_in_para01_07   ;
wire [`DW-1:0] b_step2_in_para01_08   ;
wire [`DW-1:0] b_step2_in_para01_09   ;
wire [`DW-1:0] b_step2_in_para01_10   ;
wire [`DW-1:0] b_step2_in_para01_11   ;
wire [`DW-1:0] b_step2_in_para01_12   ;
wire [`DW-1:0] b_step2_in_para01_13   ;
wire [`DW-1:0] b_step2_in_para01_14   ;
wire [`DW-1:0] b_step2_in_para01_15   ;
wire [`DW-1:0] b_step2_in_para02_00   ;
wire [`DW-1:0] b_step2_in_para02_01   ;
wire [`DW-1:0] b_step2_in_para02_02   ;
wire [`DW-1:0] b_step2_in_para02_03   ;
wire [`DW-1:0] b_step2_in_para02_04   ;
wire [`DW-1:0] b_step2_in_para02_05   ;
wire [`DW-1:0] b_step2_in_para02_06   ;
wire [`DW-1:0] b_step2_in_para02_07   ;
wire [`DW-1:0] b_step2_in_para02_08   ;
wire [`DW-1:0] b_step2_in_para02_09   ;
wire [`DW-1:0] b_step2_in_para02_10   ;
wire [`DW-1:0] b_step2_in_para02_11   ;
wire [`DW-1:0] b_step2_in_para02_12   ;
wire [`DW-1:0] b_step2_in_para02_13   ;
wire [`DW-1:0] b_step2_in_para02_14   ;
wire [`DW-1:0] b_step2_in_para02_15   ;

wire [`DW-1:0] a_step2_out_para01_00  ;
wire [`DW-1:0] a_step2_out_para01_01  ;
wire [`DW-1:0] a_step2_out_para01_02  ;
wire [`DW-1:0] a_step2_out_para01_03  ;
wire [`DW-1:0] a_step2_out_para01_04  ;
wire [`DW-1:0] a_step2_out_para01_05  ;
wire [`DW-1:0] a_step2_out_para01_06  ;
wire [`DW-1:0] a_step2_out_para01_07  ;
wire [`DW-1:0] a_step2_out_para01_08  ;
wire [`DW-1:0] a_step2_out_para01_09  ;
wire [`DW-1:0] a_step2_out_para01_10  ;
wire [`DW-1:0] a_step2_out_para01_11  ;
wire [`DW-1:0] a_step2_out_para01_12  ;
wire [`DW-1:0] a_step2_out_para01_13  ;
wire [`DW-1:0] a_step2_out_para01_14  ;
wire [`DW-1:0] a_step2_out_para01_15  ;
wire [`DW-1:0] a_step2_out_para02_00  ;
wire [`DW-1:0] a_step2_out_para02_01  ;
wire [`DW-1:0] a_step2_out_para02_02  ;
wire [`DW-1:0] a_step2_out_para02_03  ;
wire [`DW-1:0] a_step2_out_para02_04  ;
wire [`DW-1:0] a_step2_out_para02_05  ;
wire [`DW-1:0] a_step2_out_para02_06  ;
wire [`DW-1:0] a_step2_out_para02_07  ;
wire [`DW-1:0] a_step2_out_para02_08  ;
wire [`DW-1:0] a_step2_out_para02_09  ;
wire [`DW-1:0] a_step2_out_para02_10  ;
wire [`DW-1:0] a_step2_out_para02_11  ;
wire [`DW-1:0] a_step2_out_para02_12  ;
wire [`DW-1:0] a_step2_out_para02_13  ;
wire [`DW-1:0] a_step2_out_para02_14  ;
wire [`DW-1:0] a_step2_out_para02_15  ;

wire [`DW-1:0] b_step2_out_para01_00   ;
wire [`DW-1:0] b_step2_out_para01_01   ;
wire [`DW-1:0] b_step2_out_para01_02   ;
wire [`DW-1:0] b_step2_out_para01_03   ;
wire [`DW-1:0] b_step2_out_para01_04   ;
wire [`DW-1:0] b_step2_out_para01_05   ;
wire [`DW-1:0] b_step2_out_para01_06   ;
wire [`DW-1:0] b_step2_out_para01_07   ;
wire [`DW-1:0] b_step2_out_para01_08   ;
wire [`DW-1:0] b_step2_out_para01_09   ;
wire [`DW-1:0] b_step2_out_para01_10   ;
wire [`DW-1:0] b_step2_out_para01_11   ;
wire [`DW-1:0] b_step2_out_para01_12   ;
wire [`DW-1:0] b_step2_out_para01_13   ;
wire [`DW-1:0] b_step2_out_para01_14   ;
wire [`DW-1:0] b_step2_out_para01_15   ;
wire [`DW-1:0] b_step2_out_para02_00   ;
wire [`DW-1:0] b_step2_out_para02_01   ;
wire [`DW-1:0] b_step2_out_para02_02   ;
wire [`DW-1:0] b_step2_out_para02_03   ;
wire [`DW-1:0] b_step2_out_para02_04   ;
wire [`DW-1:0] b_step2_out_para02_05   ;
wire [`DW-1:0] b_step2_out_para02_06   ;
wire [`DW-1:0] b_step2_out_para02_07   ;
wire [`DW-1:0] b_step2_out_para02_08   ;
wire [`DW-1:0] b_step2_out_para02_09   ;
wire [`DW-1:0] b_step2_out_para02_10   ;
wire [`DW-1:0] b_step2_out_para02_11   ;
wire [`DW-1:0] b_step2_out_para02_12   ;
wire [`DW-1:0] b_step2_out_para02_13   ;
wire [`DW-1:0] b_step2_out_para02_14   ;
wire [`DW-1:0] b_step2_out_para02_15   ;



   
wire [`DW-1:0] data_step3_in_para01_00  ;
wire [`DW-1:0] data_step3_in_para01_01  ;
wire [`DW-1:0] data_step3_in_para01_02  ;
wire [`DW-1:0] data_step3_in_para01_03  ;
wire [`DW-1:0] data_step3_in_para01_04  ;
wire [`DW-1:0] data_step3_in_para01_05  ;
wire [`DW-1:0] data_step3_in_para01_06  ;
wire [`DW-1:0] data_step3_in_para01_07  ;
wire [`DW-1:0] data_step3_in_para01_08  ;
wire [`DW-1:0] data_step3_in_para01_09  ;
wire [`DW-1:0] data_step3_in_para01_10  ;
wire [`DW-1:0] data_step3_in_para01_11  ;
wire [`DW-1:0] data_step3_in_para01_12  ;
wire [`DW-1:0] data_step3_in_para01_13  ;
wire [`DW-1:0] data_step3_in_para01_14  ;
wire [`DW-1:0] data_step3_in_para01_15  ;
wire [`DW-1:0] data_step3_in_para01_16  ;
wire [`DW-1:0] data_step3_in_para01_17  ;
wire [`DW-1:0] data_step3_in_para01_18  ;
wire [`DW-1:0] data_step3_in_para01_19  ;
wire [`DW-1:0] data_step3_in_para01_20  ;
wire [`DW-1:0] data_step3_in_para01_21  ;
wire [`DW-1:0] data_step3_in_para01_22  ;
wire [`DW-1:0] data_step3_in_para01_23  ;
wire [`DW-1:0] data_step3_in_para01_24  ;
wire [`DW-1:0] data_step3_in_para01_25  ;
wire [`DW-1:0] data_step3_in_para01_26  ;
wire [`DW-1:0] data_step3_in_para01_27  ;
wire [`DW-1:0] data_step3_in_para01_28  ;
wire [`DW-1:0] data_step3_in_para01_29  ;
wire [`DW-1:0] data_step3_in_para01_30  ;
wire [`DW-1:0] data_step3_in_para01_31  ;
wire [`DW-1:0] data_step3_in_para02_00  ;
wire [`DW-1:0] data_step3_in_para02_01  ;
wire [`DW-1:0] data_step3_in_para02_02  ;
wire [`DW-1:0] data_step3_in_para02_03  ;
wire [`DW-1:0] data_step3_in_para02_04  ;
wire [`DW-1:0] data_step3_in_para02_05  ;
wire [`DW-1:0] data_step3_in_para02_06  ;
wire [`DW-1:0] data_step3_in_para02_07  ;
wire [`DW-1:0] data_step3_in_para02_08  ;
wire [`DW-1:0] data_step3_in_para02_09  ;
wire [`DW-1:0] data_step3_in_para02_10  ;
wire [`DW-1:0] data_step3_in_para02_11  ;
wire [`DW-1:0] data_step3_in_para02_12  ;
wire [`DW-1:0] data_step3_in_para02_13  ;
wire [`DW-1:0] data_step3_in_para02_14  ;
wire [`DW-1:0] data_step3_in_para02_15  ;
wire [`DW-1:0] data_step3_in_para02_16  ;
wire [`DW-1:0] data_step3_in_para02_17  ;
wire [`DW-1:0] data_step3_in_para02_18  ;
wire [`DW-1:0] data_step3_in_para02_19  ;
wire [`DW-1:0] data_step3_in_para02_20  ;
wire [`DW-1:0] data_step3_in_para02_21  ;
wire [`DW-1:0] data_step3_in_para02_22  ;
wire [`DW-1:0] data_step3_in_para02_23  ;
wire [`DW-1:0] data_step3_in_para02_24  ;
wire [`DW-1:0] data_step3_in_para02_25  ;
wire [`DW-1:0] data_step3_in_para02_26  ;
wire [`DW-1:0] data_step3_in_para02_27  ;
wire [`DW-1:0] data_step3_in_para02_28  ;
wire [`DW-1:0] data_step3_in_para02_29  ;
wire [`DW-1:0] data_step3_in_para02_30  ;
wire [`DW-1:0] data_step3_in_para02_31  ;

wire [`DW-1:0] data_step3_out_para01_00  ;
wire [`DW-1:0] data_step3_out_para01_01  ;
wire [`DW-1:0] data_step3_out_para01_02  ;
wire [`DW-1:0] data_step3_out_para01_03  ;
wire [`DW-1:0] data_step3_out_para01_04  ;
wire [`DW-1:0] data_step3_out_para01_05  ;
wire [`DW-1:0] data_step3_out_para01_06  ;
wire [`DW-1:0] data_step3_out_para01_07  ;
wire [`DW-1:0] data_step3_out_para01_08  ;
wire [`DW-1:0] data_step3_out_para01_09  ;
wire [`DW-1:0] data_step3_out_para01_10  ;
wire [`DW-1:0] data_step3_out_para01_11  ;
wire [`DW-1:0] data_step3_out_para01_12  ;
wire [`DW-1:0] data_step3_out_para01_13  ;
wire [`DW-1:0] data_step3_out_para01_14  ;
wire [`DW-1:0] data_step3_out_para01_15  ;
wire [`DW-1:0] data_step3_out_para01_16  ;
wire [`DW-1:0] data_step3_out_para01_17  ;
wire [`DW-1:0] data_step3_out_para01_18  ;
wire [`DW-1:0] data_step3_out_para01_19  ;
wire [`DW-1:0] data_step3_out_para01_20  ;
wire [`DW-1:0] data_step3_out_para01_21  ;
wire [`DW-1:0] data_step3_out_para01_22  ;
wire [`DW-1:0] data_step3_out_para01_23  ;
wire [`DW-1:0] data_step3_out_para01_24  ;
wire [`DW-1:0] data_step3_out_para01_25  ;
wire [`DW-1:0] data_step3_out_para01_26  ;
wire [`DW-1:0] data_step3_out_para01_27  ;
wire [`DW-1:0] data_step3_out_para01_28  ;
wire [`DW-1:0] data_step3_out_para01_29  ;
wire [`DW-1:0] data_step3_out_para01_30  ;
wire [`DW-1:0] data_step3_out_para01_31  ;
wire [`DW-1:0] data_step3_out_para01_32  ;
wire [`DW-1:0] data_step3_out_para01_33  ;
wire [`DW-1:0] data_step3_out_para01_34  ;
wire [`DW-1:0] data_step3_out_para01_35  ;
wire [`DW-1:0] data_step3_out_para01_36  ;
wire [`DW-1:0] data_step3_out_para01_37  ;
wire [`DW-1:0] data_step3_out_para01_38  ;
wire [`DW-1:0] data_step3_out_para01_39  ;
wire [`DW-1:0] data_step3_out_para01_40  ;
wire [`DW-1:0] data_step3_out_para01_41  ;
wire [`DW-1:0] data_step3_out_para01_42  ;
wire [`DW-1:0] data_step3_out_para01_43  ;
wire [`DW-1:0] data_step3_out_para01_44  ;
wire [`DW-1:0] data_step3_out_para01_45  ;
wire [`DW-1:0] data_step3_out_para01_46  ;
wire [`DW-1:0] data_step3_out_para01_47  ;
wire [`DW-1:0] data_step3_out_para01_48  ;
wire [`DW-1:0] data_step3_out_para01_49  ;
wire [`DW-1:0] data_step3_out_para01_50  ;
wire [`DW-1:0] data_step3_out_para01_51  ;
wire [`DW-1:0] data_step3_out_para01_52  ;
wire [`DW-1:0] data_step3_out_para01_53  ;
wire [`DW-1:0] data_step3_out_para01_54  ;
wire [`DW-1:0] data_step3_out_para01_55  ;
wire [`DW-1:0] data_step3_out_para01_56  ;
wire [`DW-1:0] data_step3_out_para01_57  ;
wire [`DW-1:0] data_step3_out_para01_58  ;
wire [`DW-1:0] data_step3_out_para01_59  ;
wire [`DW-1:0] data_step3_out_para01_60  ;
wire [`DW-1:0] data_step3_out_para01_61  ;
wire [`DW-1:0] data_step3_out_para01_62  ;
wire [`DW-1:0] data_step3_out_para01_63  ;



  //step 4 input +step 4 output



wire [`DW-1:0] a_step4_in_para01_00  ;
wire [`DW-1:0] a_step4_in_para01_01  ;
wire [`DW-1:0] a_step4_in_para01_02  ;
wire [`DW-1:0] a_step4_in_para01_03  ;
wire [`DW-1:0] a_step4_in_para01_04  ;
wire [`DW-1:0] a_step4_in_para01_05  ;
wire [`DW-1:0] a_step4_in_para01_06  ;
wire [`DW-1:0] a_step4_in_para01_07  ;
wire [`DW-1:0] a_step4_in_para01_08  ;
wire [`DW-1:0] a_step4_in_para01_09  ;
wire [`DW-1:0] a_step4_in_para01_10  ;
wire [`DW-1:0] a_step4_in_para01_11  ;
wire [`DW-1:0] a_step4_in_para01_12  ;
wire [`DW-1:0] a_step4_in_para01_13  ;
wire [`DW-1:0] a_step4_in_para01_14  ;
wire [`DW-1:0] a_step4_in_para01_15  ;
wire [`DW-1:0] a_step4_in_para01_16  ;
wire [`DW-1:0] a_step4_in_para01_17  ;
wire [`DW-1:0] a_step4_in_para01_18  ;
wire [`DW-1:0] a_step4_in_para01_19  ;
wire [`DW-1:0] a_step4_in_para01_20  ;
wire [`DW-1:0] a_step4_in_para01_21  ;
wire [`DW-1:0] a_step4_in_para01_22  ;
wire [`DW-1:0] a_step4_in_para01_23  ;
wire [`DW-1:0] a_step4_in_para01_24  ;
wire [`DW-1:0] a_step4_in_para01_25  ;
wire [`DW-1:0] a_step4_in_para01_26  ;
wire [`DW-1:0] a_step4_in_para01_27  ;
wire [`DW-1:0] a_step4_in_para01_28  ;
wire [`DW-1:0] a_step4_in_para01_29  ;
wire [`DW-1:0] a_step4_in_para01_30  ;
wire [`DW-1:0] a_step4_in_para01_31  ;





wire [`DW-1:0] b_step4_in_para01_00   ;
wire [`DW-1:0] b_step4_in_para01_01   ;
wire [`DW-1:0] b_step4_in_para01_02   ;
wire [`DW-1:0] b_step4_in_para01_03   ;
wire [`DW-1:0] b_step4_in_para01_04   ;
wire [`DW-1:0] b_step4_in_para01_05   ;
wire [`DW-1:0] b_step4_in_para01_06   ;
wire [`DW-1:0] b_step4_in_para01_07   ;
wire [`DW-1:0] b_step4_in_para01_08   ;
wire [`DW-1:0] b_step4_in_para01_09   ;
wire [`DW-1:0] b_step4_in_para01_10   ;
wire [`DW-1:0] b_step4_in_para01_11   ;
wire [`DW-1:0] b_step4_in_para01_12   ;
wire [`DW-1:0] b_step4_in_para01_13   ;
wire [`DW-1:0] b_step4_in_para01_14   ;
wire [`DW-1:0] b_step4_in_para01_15   ;
wire [`DW-1:0] b_step4_in_para01_16   ;
wire [`DW-1:0] b_step4_in_para01_17   ;
wire [`DW-1:0] b_step4_in_para01_18   ;
wire [`DW-1:0] b_step4_in_para01_19   ;
wire [`DW-1:0] b_step4_in_para01_20   ;
wire [`DW-1:0] b_step4_in_para01_21   ;
wire [`DW-1:0] b_step4_in_para01_22   ;
wire [`DW-1:0] b_step4_in_para01_23   ;
wire [`DW-1:0] b_step4_in_para01_24   ;
wire [`DW-1:0] b_step4_in_para01_25   ;
wire [`DW-1:0] b_step4_in_para01_26   ;
wire [`DW-1:0] b_step4_in_para01_27   ;
wire [`DW-1:0] b_step4_in_para01_28   ;
wire [`DW-1:0] b_step4_in_para01_29   ;
wire [`DW-1:0] b_step4_in_para01_30   ;
wire [`DW-1:0] b_step4_in_para01_31   ;


wire [`DW-1:0] a_step4_out_para01_00  ;
wire [`DW-1:0] a_step4_out_para01_01  ;
wire [`DW-1:0] a_step4_out_para01_02  ;
wire [`DW-1:0] a_step4_out_para01_03  ;
wire [`DW-1:0] a_step4_out_para01_04  ;
wire [`DW-1:0] a_step4_out_para01_05  ;
wire [`DW-1:0] a_step4_out_para01_06  ;
wire [`DW-1:0] a_step4_out_para01_07  ;
wire [`DW-1:0] a_step4_out_para01_08  ;
wire [`DW-1:0] a_step4_out_para01_09  ;
wire [`DW-1:0] a_step4_out_para01_10  ;
wire [`DW-1:0] a_step4_out_para01_11  ;
wire [`DW-1:0] a_step4_out_para01_12  ;
wire [`DW-1:0] a_step4_out_para01_13  ;
wire [`DW-1:0] a_step4_out_para01_14  ;
wire [`DW-1:0] a_step4_out_para01_15  ;
wire [`DW-1:0] a_step4_out_para01_16  ;
wire [`DW-1:0] a_step4_out_para01_17  ;
wire [`DW-1:0] a_step4_out_para01_18  ;
wire [`DW-1:0] a_step4_out_para01_19  ;
wire [`DW-1:0] a_step4_out_para01_20  ;
wire [`DW-1:0] a_step4_out_para01_21  ;
wire [`DW-1:0] a_step4_out_para01_22  ;
wire [`DW-1:0] a_step4_out_para01_23  ;
wire [`DW-1:0] a_step4_out_para01_24  ;
wire [`DW-1:0] a_step4_out_para01_25  ;
wire [`DW-1:0] a_step4_out_para01_26  ;
wire [`DW-1:0] a_step4_out_para01_27  ;
wire [`DW-1:0] a_step4_out_para01_28  ;
wire [`DW-1:0] a_step4_out_para01_29  ;
wire [`DW-1:0] a_step4_out_para01_30  ;
wire [`DW-1:0] a_step4_out_para01_31  ;


wire [`DW-1:0] b_step4_out_para01_00   ;
wire [`DW-1:0] b_step4_out_para01_01   ;
wire [`DW-1:0] b_step4_out_para01_02   ;
wire [`DW-1:0] b_step4_out_para01_03   ;
wire [`DW-1:0] b_step4_out_para01_04   ;
wire [`DW-1:0] b_step4_out_para01_05   ;
wire [`DW-1:0] b_step4_out_para01_06   ;
wire [`DW-1:0] b_step4_out_para01_07   ;
wire [`DW-1:0] b_step4_out_para01_08   ;
wire [`DW-1:0] b_step4_out_para01_09   ;
wire [`DW-1:0] b_step4_out_para01_10   ;
wire [`DW-1:0] b_step4_out_para01_11   ;
wire [`DW-1:0] b_step4_out_para01_12   ;
wire [`DW-1:0] b_step4_out_para01_13   ;
wire [`DW-1:0] b_step4_out_para01_14   ;
wire [`DW-1:0] b_step4_out_para01_15   ;
wire [`DW-1:0] b_step4_out_para01_16   ;
wire [`DW-1:0] b_step4_out_para01_17   ;
wire [`DW-1:0] b_step4_out_para01_18   ;
wire [`DW-1:0] b_step4_out_para01_19   ;
wire [`DW-1:0] b_step4_out_para01_20   ;
wire [`DW-1:0] b_step4_out_para01_21   ;
wire [`DW-1:0] b_step4_out_para01_22   ;
wire [`DW-1:0] b_step4_out_para01_23   ;
wire [`DW-1:0] b_step4_out_para01_24   ;
wire [`DW-1:0] b_step4_out_para01_25   ;
wire [`DW-1:0] b_step4_out_para01_26   ;
wire [`DW-1:0] b_step4_out_para01_27   ;
wire [`DW-1:0] b_step4_out_para01_28   ;
wire [`DW-1:0] b_step4_out_para01_29   ;
wire [`DW-1:0] b_step4_out_para01_30   ;
wire [`DW-1:0] b_step4_out_para01_31   ;



//step 5 input +step 5 output


wire [`DW-1:0] a_step5_in_para01_00  ;
wire [`DW-1:0] a_step5_in_para01_01  ;
wire [`DW-1:0] a_step5_in_para01_02  ;
wire [`DW-1:0] a_step5_in_para01_03  ;
wire [`DW-1:0] a_step5_in_para01_04  ;
wire [`DW-1:0] a_step5_in_para01_05  ;
wire [`DW-1:0] a_step5_in_para01_06  ;
wire [`DW-1:0] a_step5_in_para01_07  ;
wire [`DW-1:0] a_step5_in_para01_08  ;
wire [`DW-1:0] a_step5_in_para01_09  ;
wire [`DW-1:0] a_step5_in_para01_10  ;
wire [`DW-1:0] a_step5_in_para01_11  ;
wire [`DW-1:0] a_step5_in_para01_12  ;
wire [`DW-1:0] a_step5_in_para01_13  ;
wire [`DW-1:0] a_step5_in_para01_14  ;
wire [`DW-1:0] a_step5_in_para01_15  ;
wire [`DW-1:0] a_step5_in_para01_16  ;
wire [`DW-1:0] a_step5_in_para01_17  ;
wire [`DW-1:0] a_step5_in_para01_18  ;
wire [`DW-1:0] a_step5_in_para01_19  ;
wire [`DW-1:0] a_step5_in_para01_20  ;
wire [`DW-1:0] a_step5_in_para01_21  ;
wire [`DW-1:0] a_step5_in_para01_22  ;
wire [`DW-1:0] a_step5_in_para01_23  ;
wire [`DW-1:0] a_step5_in_para01_24  ;
wire [`DW-1:0] a_step5_in_para01_25  ;
wire [`DW-1:0] a_step5_in_para01_26  ;
wire [`DW-1:0] a_step5_in_para01_27  ;
wire [`DW-1:0] a_step5_in_para01_28  ;
wire [`DW-1:0] a_step5_in_para01_29  ;
wire [`DW-1:0] a_step5_in_para01_30  ;
wire [`DW-1:0] a_step5_in_para01_31  ;





wire [`DW-1:0] b_step5_in_para01_00   ;
wire [`DW-1:0] b_step5_in_para01_01   ;
wire [`DW-1:0] b_step5_in_para01_02   ;
wire [`DW-1:0] b_step5_in_para01_03   ;
wire [`DW-1:0] b_step5_in_para01_04   ;
wire [`DW-1:0] b_step5_in_para01_05   ;
wire [`DW-1:0] b_step5_in_para01_06   ;
wire [`DW-1:0] b_step5_in_para01_07   ;
wire [`DW-1:0] b_step5_in_para01_08   ;
wire [`DW-1:0] b_step5_in_para01_09   ;
wire [`DW-1:0] b_step5_in_para01_10   ;
wire [`DW-1:0] b_step5_in_para01_11   ;
wire [`DW-1:0] b_step5_in_para01_12   ;
wire [`DW-1:0] b_step5_in_para01_13   ;
wire [`DW-1:0] b_step5_in_para01_14   ;
wire [`DW-1:0] b_step5_in_para01_15   ;
wire [`DW-1:0] b_step5_in_para01_16   ;
wire [`DW-1:0] b_step5_in_para01_17   ;
wire [`DW-1:0] b_step5_in_para01_18   ;
wire [`DW-1:0] b_step5_in_para01_19   ;
wire [`DW-1:0] b_step5_in_para01_20   ;
wire [`DW-1:0] b_step5_in_para01_21   ;
wire [`DW-1:0] b_step5_in_para01_22   ;
wire [`DW-1:0] b_step5_in_para01_23   ;
wire [`DW-1:0] b_step5_in_para01_24   ;
wire [`DW-1:0] b_step5_in_para01_25   ;
wire [`DW-1:0] b_step5_in_para01_26   ;
wire [`DW-1:0] b_step5_in_para01_27   ;
wire [`DW-1:0] b_step5_in_para01_28   ;
wire [`DW-1:0] b_step5_in_para01_29   ;
wire [`DW-1:0] b_step5_in_para01_30   ;
wire [`DW-1:0] b_step5_in_para01_31   ;





wire [`DW-1:0] a_step5_out_para01_00  ;
wire [`DW-1:0] a_step5_out_para01_01  ;
wire [`DW-1:0] a_step5_out_para01_02  ;
wire [`DW-1:0] a_step5_out_para01_03  ;
wire [`DW-1:0] a_step5_out_para01_04  ;
wire [`DW-1:0] a_step5_out_para01_05  ;
wire [`DW-1:0] a_step5_out_para01_06  ;
wire [`DW-1:0] a_step5_out_para01_07  ;
wire [`DW-1:0] a_step5_out_para01_08  ;
wire [`DW-1:0] a_step5_out_para01_09  ;
wire [`DW-1:0] a_step5_out_para01_10  ;
wire [`DW-1:0] a_step5_out_para01_11  ;
wire [`DW-1:0] a_step5_out_para01_12  ;
wire [`DW-1:0] a_step5_out_para01_13  ;
wire [`DW-1:0] a_step5_out_para01_14  ;
wire [`DW-1:0] a_step5_out_para01_15  ;
wire [`DW-1:0] a_step5_out_para01_16  ;
wire [`DW-1:0] a_step5_out_para01_17  ;
wire [`DW-1:0] a_step5_out_para01_18  ;
wire [`DW-1:0] a_step5_out_para01_19  ;
wire [`DW-1:0] a_step5_out_para01_20  ;
wire [`DW-1:0] a_step5_out_para01_21  ;
wire [`DW-1:0] a_step5_out_para01_22  ;
wire [`DW-1:0] a_step5_out_para01_23  ;
wire [`DW-1:0] a_step5_out_para01_24  ;
wire [`DW-1:0] a_step5_out_para01_25  ;
wire [`DW-1:0] a_step5_out_para01_26  ;
wire [`DW-1:0] a_step5_out_para01_27  ;
wire [`DW-1:0] a_step5_out_para01_28  ;
wire [`DW-1:0] a_step5_out_para01_29  ;
wire [`DW-1:0] a_step5_out_para01_30  ;
wire [`DW-1:0] a_step5_out_para01_31  ;






wire [`DW-1:0] b_step5_out_para01_00   ;
wire [`DW-1:0] b_step5_out_para01_01   ;
wire [`DW-1:0] b_step5_out_para01_02   ;
wire [`DW-1:0] b_step5_out_para01_03   ;
wire [`DW-1:0] b_step5_out_para01_04   ;
wire [`DW-1:0] b_step5_out_para01_05   ;
wire [`DW-1:0] b_step5_out_para01_06   ;
wire [`DW-1:0] b_step5_out_para01_07   ;
wire [`DW-1:0] b_step5_out_para01_08   ;
wire [`DW-1:0] b_step5_out_para01_09   ;
wire [`DW-1:0] b_step5_out_para01_10   ;
wire [`DW-1:0] b_step5_out_para01_11   ;
wire [`DW-1:0] b_step5_out_para01_12   ;
wire [`DW-1:0] b_step5_out_para01_13   ;
wire [`DW-1:0] b_step5_out_para01_14   ;
wire [`DW-1:0] b_step5_out_para01_15   ;
wire [`DW-1:0] b_step5_out_para01_16   ;
wire [`DW-1:0] b_step5_out_para01_17   ;
wire [`DW-1:0] b_step5_out_para01_18   ;
wire [`DW-1:0] b_step5_out_para01_19   ;
wire [`DW-1:0] b_step5_out_para01_20   ;
wire [`DW-1:0] b_step5_out_para01_21   ;
wire [`DW-1:0] b_step5_out_para01_22   ;
wire [`DW-1:0] b_step5_out_para01_23   ;
wire [`DW-1:0] b_step5_out_para01_24   ;
wire [`DW-1:0] b_step5_out_para01_25   ;
wire [`DW-1:0] b_step5_out_para01_26   ;
wire [`DW-1:0] b_step5_out_para01_27   ;
wire [`DW-1:0] b_step5_out_para01_28   ;
wire [`DW-1:0] b_step5_out_para01_29   ;
wire [`DW-1:0] b_step5_out_para01_30   ;
wire [`DW-1:0] b_step5_out_para01_31   ;



//step 6 input +step 6 output                 
                                              
                                        
wire [`DW-1:0] data_step6_in_para01_00  ;     
wire [`DW-1:0] data_step6_in_para01_01  ;     
wire [`DW-1:0] data_step6_in_para01_02  ;     
wire [`DW-1:0] data_step6_in_para01_03  ;     
wire [`DW-1:0] data_step6_in_para01_04  ;     
wire [`DW-1:0] data_step6_in_para01_05  ;     
wire [`DW-1:0] data_step6_in_para01_06  ;     
wire [`DW-1:0] data_step6_in_para01_07  ;     
wire [`DW-1:0] data_step6_in_para01_08  ;     
wire [`DW-1:0] data_step6_in_para01_09  ;     
wire [`DW-1:0] data_step6_in_para01_10  ;     
wire [`DW-1:0] data_step6_in_para01_11  ;     
wire [`DW-1:0] data_step6_in_para01_12  ;     
wire [`DW-1:0] data_step6_in_para01_13  ;     
wire [`DW-1:0] data_step6_in_para01_14  ;     
wire [`DW-1:0] data_step6_in_para01_15  ;     
wire [`DW-1:0] data_step6_in_para01_16  ;     
wire [`DW-1:0] data_step6_in_para01_17  ;     
wire [`DW-1:0] data_step6_in_para01_18  ;     
wire [`DW-1:0] data_step6_in_para01_19  ;     
wire [`DW-1:0] data_step6_in_para01_20  ;     
wire [`DW-1:0] data_step6_in_para01_21  ;     
wire [`DW-1:0] data_step6_in_para01_22  ;     
wire [`DW-1:0] data_step6_in_para01_23  ;     
wire [`DW-1:0] data_step6_in_para01_24  ;     
wire [`DW-1:0] data_step6_in_para01_25  ;     
wire [`DW-1:0] data_step6_in_para01_26  ;     
wire [`DW-1:0] data_step6_in_para01_27  ;     
wire [`DW-1:0] data_step6_in_para01_28  ;     
wire [`DW-1:0] data_step6_in_para01_29  ;     
wire [`DW-1:0] data_step6_in_para01_30  ;     
wire [`DW-1:0] data_step6_in_para01_31  ;     
wire [`DW-1:0] data_step6_in_para01_32  ;     
wire [`DW-1:0] data_step6_in_para01_33  ;     
wire [`DW-1:0] data_step6_in_para01_34  ;     
wire [`DW-1:0] data_step6_in_para01_35  ;     
wire [`DW-1:0] data_step6_in_para01_36  ;     
wire [`DW-1:0] data_step6_in_para01_37  ;     
wire [`DW-1:0] data_step6_in_para01_38  ;     
wire [`DW-1:0] data_step6_in_para01_39  ;     
wire [`DW-1:0] data_step6_in_para01_40  ;     
wire [`DW-1:0] data_step6_in_para01_41  ;     
wire [`DW-1:0] data_step6_in_para01_42  ;     
wire [`DW-1:0] data_step6_in_para01_43  ;     
wire [`DW-1:0] data_step6_in_para01_44  ;     
wire [`DW-1:0] data_step6_in_para01_45  ;     
wire [`DW-1:0] data_step6_in_para01_46  ;     
wire [`DW-1:0] data_step6_in_para01_47  ;     
wire [`DW-1:0] data_step6_in_para01_48  ;     
wire [`DW-1:0] data_step6_in_para01_49  ;     
wire [`DW-1:0] data_step6_in_para01_50  ;     
wire [`DW-1:0] data_step6_in_para01_51  ;     
wire [`DW-1:0] data_step6_in_para01_52  ;     
wire [`DW-1:0] data_step6_in_para01_53  ;     
wire [`DW-1:0] data_step6_in_para01_54  ;     
wire [`DW-1:0] data_step6_in_para01_55  ;     
wire [`DW-1:0] data_step6_in_para01_56  ;     
wire [`DW-1:0] data_step6_in_para01_57  ;     
wire [`DW-1:0] data_step6_in_para01_58  ;     
wire [`DW-1:0] data_step6_in_para01_59  ;     
wire [`DW-1:0] data_step6_in_para01_60  ;     
wire [`DW-1:0] data_step6_in_para01_61  ;     
wire [`DW-1:0] data_step6_in_para01_62  ;     
wire [`DW-1:0] data_step6_in_para01_63  ;  

   
wire [`DW-1:0] data_step6_out_para01_00  ;     
wire [`DW-1:0] data_step6_out_para01_01  ;     
wire [`DW-1:0] data_step6_out_para01_02  ;     
wire [`DW-1:0] data_step6_out_para01_03  ;     
wire [`DW-1:0] data_step6_out_para01_04  ;     
wire [`DW-1:0] data_step6_out_para01_05  ;     
wire [`DW-1:0] data_step6_out_para01_06  ;     
wire [`DW-1:0] data_step6_out_para01_07  ;     
wire [`DW-1:0] data_step6_out_para01_08  ;     
wire [`DW-1:0] data_step6_out_para01_09  ;     
wire [`DW-1:0] data_step6_out_para01_10  ;     
wire [`DW-1:0] data_step6_out_para01_11  ;     
wire [`DW-1:0] data_step6_out_para01_12  ;     
wire [`DW-1:0] data_step6_out_para01_13  ;     
wire [`DW-1:0] data_step6_out_para01_14  ;     
wire [`DW-1:0] data_step6_out_para01_15  ;     
wire [`DW-1:0] data_step6_out_para02_00  ;     
wire [`DW-1:0] data_step6_out_para02_01  ;     
wire [`DW-1:0] data_step6_out_para02_02  ;     
wire [`DW-1:0] data_step6_out_para02_03  ;     
wire [`DW-1:0] data_step6_out_para02_04  ;     
wire [`DW-1:0] data_step6_out_para02_05  ;     
wire [`DW-1:0] data_step6_out_para02_06  ;     
wire [`DW-1:0] data_step6_out_para02_07  ;     
wire [`DW-1:0] data_step6_out_para02_08  ;     
wire [`DW-1:0] data_step6_out_para02_09  ;     
wire [`DW-1:0] data_step6_out_para02_10  ;     
wire [`DW-1:0] data_step6_out_para02_11  ;     
wire [`DW-1:0] data_step6_out_para02_12  ;     
wire [`DW-1:0] data_step6_out_para02_13  ;     
wire [`DW-1:0] data_step6_out_para02_14  ;     
wire [`DW-1:0] data_step6_out_para02_15  ;     
wire [`DW-1:0] data_step6_out_para03_00  ;     
wire [`DW-1:0] data_step6_out_para03_01  ;     
wire [`DW-1:0] data_step6_out_para03_02  ;     
wire [`DW-1:0] data_step6_out_para03_03  ;     
wire [`DW-1:0] data_step6_out_para03_04  ;     
wire [`DW-1:0] data_step6_out_para03_05  ;     
wire [`DW-1:0] data_step6_out_para03_06  ;     
wire [`DW-1:0] data_step6_out_para03_07  ;     
wire [`DW-1:0] data_step6_out_para03_08  ;     
wire [`DW-1:0] data_step6_out_para03_09  ;     
wire [`DW-1:0] data_step6_out_para03_10  ;     
wire [`DW-1:0] data_step6_out_para03_11  ;     
wire [`DW-1:0] data_step6_out_para03_12  ;     
wire [`DW-1:0] data_step6_out_para03_13  ;     
wire [`DW-1:0] data_step6_out_para03_14  ;     
wire [`DW-1:0] data_step6_out_para03_15  ;     
wire [`DW-1:0] data_step6_out_para04_00  ;     
wire [`DW-1:0] data_step6_out_para04_01  ;     
wire [`DW-1:0] data_step6_out_para04_02  ;     
wire [`DW-1:0] data_step6_out_para04_03  ;     
wire [`DW-1:0] data_step6_out_para04_04  ;     
wire [`DW-1:0] data_step6_out_para04_05  ;     
wire [`DW-1:0] data_step6_out_para04_06  ;     
wire [`DW-1:0] data_step6_out_para04_07  ;     
wire [`DW-1:0] data_step6_out_para04_08  ;     
wire [`DW-1:0] data_step6_out_para04_09  ;     
wire [`DW-1:0] data_step6_out_para04_10  ;     
wire [`DW-1:0] data_step6_out_para04_11  ;     
wire [`DW-1:0] data_step6_out_para04_12  ;     
wire [`DW-1:0] data_step6_out_para04_13  ;     
wire [`DW-1:0] data_step6_out_para04_14  ;     
wire [`DW-1:0] data_step6_out_para04_15  ; 

  



//step 7 input +step 7 output
wire [`DW-1:0] a_step7_in_para01_00  ;
wire [`DW-1:0] a_step7_in_para01_01  ;
wire [`DW-1:0] a_step7_in_para01_02  ;
wire [`DW-1:0] a_step7_in_para01_03  ;
wire [`DW-1:0] a_step7_in_para01_04  ;
wire [`DW-1:0] a_step7_in_para01_05  ;
wire [`DW-1:0] a_step7_in_para01_06  ;
wire [`DW-1:0] a_step7_in_para01_07  ;
wire [`DW-1:0] a_step7_in_para02_00  ;
wire [`DW-1:0] a_step7_in_para02_01  ;
wire [`DW-1:0] a_step7_in_para02_02  ;
wire [`DW-1:0] a_step7_in_para02_03  ;
wire [`DW-1:0] a_step7_in_para02_04  ;
wire [`DW-1:0] a_step7_in_para02_05  ;
wire [`DW-1:0] a_step7_in_para02_06  ;
wire [`DW-1:0] a_step7_in_para02_07  ;
wire [`DW-1:0] a_step7_in_para03_00  ;
wire [`DW-1:0] a_step7_in_para03_01  ;
wire [`DW-1:0] a_step7_in_para03_02  ;
wire [`DW-1:0] a_step7_in_para03_03  ;
wire [`DW-1:0] a_step7_in_para03_04  ;
wire [`DW-1:0] a_step7_in_para03_05  ;
wire [`DW-1:0] a_step7_in_para03_06  ;
wire [`DW-1:0] a_step7_in_para03_07  ;
wire [`DW-1:0] a_step7_in_para04_00  ;
wire [`DW-1:0] a_step7_in_para04_01  ;
wire [`DW-1:0] a_step7_in_para04_02  ;
wire [`DW-1:0] a_step7_in_para04_03  ;
wire [`DW-1:0] a_step7_in_para04_04  ;
wire [`DW-1:0] a_step7_in_para04_05  ;
wire [`DW-1:0] a_step7_in_para04_06  ;
wire [`DW-1:0] a_step7_in_para04_07  ;



wire [`DW-1:0] b_step7_in_para01_00   ;
wire [`DW-1:0] b_step7_in_para01_01   ;
wire [`DW-1:0] b_step7_in_para01_02   ;
wire [`DW-1:0] b_step7_in_para01_03   ;
wire [`DW-1:0] b_step7_in_para01_04   ;
wire [`DW-1:0] b_step7_in_para01_05   ;
wire [`DW-1:0] b_step7_in_para01_06   ;
wire [`DW-1:0] b_step7_in_para01_07   ;
wire [`DW-1:0] b_step7_in_para02_00   ;
wire [`DW-1:0] b_step7_in_para02_01   ;
wire [`DW-1:0] b_step7_in_para02_02   ;
wire [`DW-1:0] b_step7_in_para02_03   ;
wire [`DW-1:0] b_step7_in_para02_04   ;
wire [`DW-1:0] b_step7_in_para02_05   ;
wire [`DW-1:0] b_step7_in_para02_06   ;
wire [`DW-1:0] b_step7_in_para02_07   ;
wire [`DW-1:0] b_step7_in_para03_00   ;
wire [`DW-1:0] b_step7_in_para03_01   ;
wire [`DW-1:0] b_step7_in_para03_02   ;
wire [`DW-1:0] b_step7_in_para03_03   ;
wire [`DW-1:0] b_step7_in_para03_04   ;
wire [`DW-1:0] b_step7_in_para03_05   ;
wire [`DW-1:0] b_step7_in_para03_06   ;
wire [`DW-1:0] b_step7_in_para03_07   ;
wire [`DW-1:0] b_step7_in_para04_00   ;
wire [`DW-1:0] b_step7_in_para04_01   ;
wire [`DW-1:0] b_step7_in_para04_02   ;
wire [`DW-1:0] b_step7_in_para04_03   ;
wire [`DW-1:0] b_step7_in_para04_04   ;
wire [`DW-1:0] b_step7_in_para04_05   ;
wire [`DW-1:0] b_step7_in_para04_06   ;
wire [`DW-1:0] b_step7_in_para04_07   ;


wire [`DW-1:0] a_step7_out_para01_00  ;
wire [`DW-1:0] a_step7_out_para01_01  ;
wire [`DW-1:0] a_step7_out_para01_02  ;
wire [`DW-1:0] a_step7_out_para01_03  ;
wire [`DW-1:0] a_step7_out_para01_04  ;
wire [`DW-1:0] a_step7_out_para01_05  ;
wire [`DW-1:0] a_step7_out_para01_06  ;
wire [`DW-1:0] a_step7_out_para01_07  ;
wire [`DW-1:0] a_step7_out_para02_00  ;
wire [`DW-1:0] a_step7_out_para02_01  ;
wire [`DW-1:0] a_step7_out_para02_02  ;
wire [`DW-1:0] a_step7_out_para02_03  ;
wire [`DW-1:0] a_step7_out_para02_04  ;
wire [`DW-1:0] a_step7_out_para02_05  ;
wire [`DW-1:0] a_step7_out_para02_06  ;
wire [`DW-1:0] a_step7_out_para02_07  ;
wire [`DW-1:0] a_step7_out_para03_00  ;
wire [`DW-1:0] a_step7_out_para03_01  ;
wire [`DW-1:0] a_step7_out_para03_02  ;
wire [`DW-1:0] a_step7_out_para03_03  ;
wire [`DW-1:0] a_step7_out_para03_04  ;
wire [`DW-1:0] a_step7_out_para03_05  ;
wire [`DW-1:0] a_step7_out_para03_06  ;
wire [`DW-1:0] a_step7_out_para03_07  ;
wire [`DW-1:0] a_step7_out_para04_00  ;
wire [`DW-1:0] a_step7_out_para04_01  ;
wire [`DW-1:0] a_step7_out_para04_02  ;
wire [`DW-1:0] a_step7_out_para04_03  ;
wire [`DW-1:0] a_step7_out_para04_04  ;
wire [`DW-1:0] a_step7_out_para04_05  ;
wire [`DW-1:0] a_step7_out_para04_06  ;
wire [`DW-1:0] a_step7_out_para04_07  ;



wire [`DW-1:0] b_step7_out_para01_00   ;
wire [`DW-1:0] b_step7_out_para01_01   ;
wire [`DW-1:0] b_step7_out_para01_02   ;
wire [`DW-1:0] b_step7_out_para01_03   ;
wire [`DW-1:0] b_step7_out_para01_04   ;
wire [`DW-1:0] b_step7_out_para01_05   ;
wire [`DW-1:0] b_step7_out_para01_06   ;
wire [`DW-1:0] b_step7_out_para01_07   ;
wire [`DW-1:0] b_step7_out_para02_00   ;
wire [`DW-1:0] b_step7_out_para02_01   ;
wire [`DW-1:0] b_step7_out_para02_02   ;
wire [`DW-1:0] b_step7_out_para02_03   ;
wire [`DW-1:0] b_step7_out_para02_04   ;
wire [`DW-1:0] b_step7_out_para02_05   ;
wire [`DW-1:0] b_step7_out_para02_06   ;
wire [`DW-1:0] b_step7_out_para02_07   ;
wire [`DW-1:0] b_step7_out_para03_00   ;
wire [`DW-1:0] b_step7_out_para03_01   ;
wire [`DW-1:0] b_step7_out_para03_02   ;
wire [`DW-1:0] b_step7_out_para03_03   ;
wire [`DW-1:0] b_step7_out_para03_04   ;
wire [`DW-1:0] b_step7_out_para03_05   ;
wire [`DW-1:0] b_step7_out_para03_06   ;
wire [`DW-1:0] b_step7_out_para03_07   ;
wire [`DW-1:0] b_step7_out_para04_00   ;
wire [`DW-1:0] b_step7_out_para04_01   ;
wire [`DW-1:0] b_step7_out_para04_02   ;
wire [`DW-1:0] b_step7_out_para04_03   ;
wire [`DW-1:0] b_step7_out_para04_04   ;
wire [`DW-1:0] b_step7_out_para04_05   ;
wire [`DW-1:0] b_step7_out_para04_06   ;
wire [`DW-1:0] b_step7_out_para04_07   ;





wire [`DW-1:0] a_step8_in_para01_00  ;
wire [`DW-1:0] a_step8_in_para01_01  ;
wire [`DW-1:0] a_step8_in_para01_02  ;
wire [`DW-1:0] a_step8_in_para01_03  ;
wire [`DW-1:0] a_step8_in_para01_04  ;
wire [`DW-1:0] a_step8_in_para01_05  ;
wire [`DW-1:0] a_step8_in_para01_06  ;
wire [`DW-1:0] a_step8_in_para01_07  ;
wire [`DW-1:0] a_step8_in_para02_00  ;
wire [`DW-1:0] a_step8_in_para02_01  ;
wire [`DW-1:0] a_step8_in_para02_02  ;
wire [`DW-1:0] a_step8_in_para02_03  ;
wire [`DW-1:0] a_step8_in_para02_04  ;
wire [`DW-1:0] a_step8_in_para02_05  ;
wire [`DW-1:0] a_step8_in_para02_06  ;
wire [`DW-1:0] a_step8_in_para02_07  ;
wire [`DW-1:0] a_step8_in_para03_00  ;
wire [`DW-1:0] a_step8_in_para03_01  ;
wire [`DW-1:0] a_step8_in_para03_02  ;
wire [`DW-1:0] a_step8_in_para03_03  ;
wire [`DW-1:0] a_step8_in_para03_04  ;
wire [`DW-1:0] a_step8_in_para03_05  ;
wire [`DW-1:0] a_step8_in_para03_06  ;
wire [`DW-1:0] a_step8_in_para03_07  ;
wire [`DW-1:0] a_step8_in_para04_00  ;
wire [`DW-1:0] a_step8_in_para04_01  ;
wire [`DW-1:0] a_step8_in_para04_02  ;
wire [`DW-1:0] a_step8_in_para04_03  ;
wire [`DW-1:0] a_step8_in_para04_04  ;
wire [`DW-1:0] a_step8_in_para04_05  ;
wire [`DW-1:0] a_step8_in_para04_06  ;
wire [`DW-1:0] a_step8_in_para04_07  ;



wire [`DW-1:0] b_step8_in_para01_00   ;
wire [`DW-1:0] b_step8_in_para01_01   ;
wire [`DW-1:0] b_step8_in_para01_02   ;
wire [`DW-1:0] b_step8_in_para01_03   ;
wire [`DW-1:0] b_step8_in_para01_04   ;
wire [`DW-1:0] b_step8_in_para01_05   ;
wire [`DW-1:0] b_step8_in_para01_06   ;
wire [`DW-1:0] b_step8_in_para01_07   ;
wire [`DW-1:0] b_step8_in_para02_00   ;
wire [`DW-1:0] b_step8_in_para02_01   ;
wire [`DW-1:0] b_step8_in_para02_02   ;
wire [`DW-1:0] b_step8_in_para02_03   ;
wire [`DW-1:0] b_step8_in_para02_04   ;
wire [`DW-1:0] b_step8_in_para02_05   ;
wire [`DW-1:0] b_step8_in_para02_06   ;
wire [`DW-1:0] b_step8_in_para02_07   ;
wire [`DW-1:0] b_step8_in_para03_00   ;
wire [`DW-1:0] b_step8_in_para03_01   ;
wire [`DW-1:0] b_step8_in_para03_02   ;
wire [`DW-1:0] b_step8_in_para03_03   ;
wire [`DW-1:0] b_step8_in_para03_04   ;
wire [`DW-1:0] b_step8_in_para03_05   ;
wire [`DW-1:0] b_step8_in_para03_06   ;
wire [`DW-1:0] b_step8_in_para03_07   ;
wire [`DW-1:0] b_step8_in_para04_00   ;
wire [`DW-1:0] b_step8_in_para04_01   ;
wire [`DW-1:0] b_step8_in_para04_02   ;
wire [`DW-1:0] b_step8_in_para04_03   ;
wire [`DW-1:0] b_step8_in_para04_04   ;
wire [`DW-1:0] b_step8_in_para04_05   ;
wire [`DW-1:0] b_step8_in_para04_06   ;
wire [`DW-1:0] b_step8_in_para04_07   ;



wire [`DW-1:0] a_step8_out_para01_00  ;
wire [`DW-1:0] a_step8_out_para01_01  ;
wire [`DW-1:0] a_step8_out_para01_02  ;
wire [`DW-1:0] a_step8_out_para01_03  ;
wire [`DW-1:0] a_step8_out_para01_04  ;
wire [`DW-1:0] a_step8_out_para01_05  ;
wire [`DW-1:0] a_step8_out_para01_06  ;
wire [`DW-1:0] a_step8_out_para01_07  ;
wire [`DW-1:0] a_step8_out_para02_00  ;
wire [`DW-1:0] a_step8_out_para02_01  ;
wire [`DW-1:0] a_step8_out_para02_02  ;
wire [`DW-1:0] a_step8_out_para02_03  ;
wire [`DW-1:0] a_step8_out_para02_04  ;
wire [`DW-1:0] a_step8_out_para02_05  ;
wire [`DW-1:0] a_step8_out_para02_06  ;
wire [`DW-1:0] a_step8_out_para02_07  ;
wire [`DW-1:0] a_step8_out_para03_00  ;
wire [`DW-1:0] a_step8_out_para03_01  ;
wire [`DW-1:0] a_step8_out_para03_02  ;
wire [`DW-1:0] a_step8_out_para03_03  ;
wire [`DW-1:0] a_step8_out_para03_04  ;
wire [`DW-1:0] a_step8_out_para03_05  ;
wire [`DW-1:0] a_step8_out_para03_06  ;
wire [`DW-1:0] a_step8_out_para03_07  ;
wire [`DW-1:0] a_step8_out_para04_00  ;
wire [`DW-1:0] a_step8_out_para04_01  ;
wire [`DW-1:0] a_step8_out_para04_02  ;
wire [`DW-1:0] a_step8_out_para04_03  ;
wire [`DW-1:0] a_step8_out_para04_04  ;
wire [`DW-1:0] a_step8_out_para04_05  ;
wire [`DW-1:0] a_step8_out_para04_06  ;
wire [`DW-1:0] a_step8_out_para04_07  ;


wire [`DW-1:0] b_step8_out_para01_00   ;
wire [`DW-1:0] b_step8_out_para01_01   ;
wire [`DW-1:0] b_step8_out_para01_02   ;
wire [`DW-1:0] b_step8_out_para01_03   ;
wire [`DW-1:0] b_step8_out_para01_04   ;
wire [`DW-1:0] b_step8_out_para01_05   ;
wire [`DW-1:0] b_step8_out_para01_06   ;
wire [`DW-1:0] b_step8_out_para01_07   ;
wire [`DW-1:0] b_step8_out_para02_00   ;
wire [`DW-1:0] b_step8_out_para02_01   ;
wire [`DW-1:0] b_step8_out_para02_02   ;
wire [`DW-1:0] b_step8_out_para02_03   ;
wire [`DW-1:0] b_step8_out_para02_04   ;
wire [`DW-1:0] b_step8_out_para02_05   ;
wire [`DW-1:0] b_step8_out_para02_06   ;
wire [`DW-1:0] b_step8_out_para02_07   ;
wire [`DW-1:0] b_step8_out_para03_00   ;
wire [`DW-1:0] b_step8_out_para03_01   ;
wire [`DW-1:0] b_step8_out_para03_02   ;
wire [`DW-1:0] b_step8_out_para03_03   ;
wire [`DW-1:0] b_step8_out_para03_04   ;
wire [`DW-1:0] b_step8_out_para03_05   ;
wire [`DW-1:0] b_step8_out_para03_06   ;
wire [`DW-1:0] b_step8_out_para03_07   ;
wire [`DW-1:0] b_step8_out_para04_00   ;
wire [`DW-1:0] b_step8_out_para04_01   ;
wire [`DW-1:0] b_step8_out_para04_02   ;
wire [`DW-1:0] b_step8_out_para04_03   ;
wire [`DW-1:0] b_step8_out_para04_04   ;
wire [`DW-1:0] b_step8_out_para04_05   ;
wire [`DW-1:0] b_step8_out_para04_06   ;
wire [`DW-1:0] b_step8_out_para04_07   ;





wire [`DW-1:0] data_step9_in_para01_00  ;
wire [`DW-1:0] data_step9_in_para01_01  ;
wire [`DW-1:0] data_step9_in_para01_02  ;
wire [`DW-1:0] data_step9_in_para01_03  ;
wire [`DW-1:0] data_step9_in_para01_04  ;
wire [`DW-1:0] data_step9_in_para01_05  ;
wire [`DW-1:0] data_step9_in_para01_06  ;
wire [`DW-1:0] data_step9_in_para01_07  ;
wire [`DW-1:0] data_step9_in_para01_08  ;
wire [`DW-1:0] data_step9_in_para01_09  ;
wire [`DW-1:0] data_step9_in_para01_10  ;
wire [`DW-1:0] data_step9_in_para01_11  ;
wire [`DW-1:0] data_step9_in_para01_12  ;
wire [`DW-1:0] data_step9_in_para01_13  ;
wire [`DW-1:0] data_step9_in_para01_14  ;
wire [`DW-1:0] data_step9_in_para01_15  ;
wire [`DW-1:0] data_step9_in_para02_00  ;
wire [`DW-1:0] data_step9_in_para02_01  ;
wire [`DW-1:0] data_step9_in_para02_02  ;
wire [`DW-1:0] data_step9_in_para02_03  ;
wire [`DW-1:0] data_step9_in_para02_04  ;
wire [`DW-1:0] data_step9_in_para02_05  ;
wire [`DW-1:0] data_step9_in_para02_06  ;
wire [`DW-1:0] data_step9_in_para02_07  ;
wire [`DW-1:0] data_step9_in_para02_08  ;
wire [`DW-1:0] data_step9_in_para02_09  ;
wire [`DW-1:0] data_step9_in_para02_10  ;
wire [`DW-1:0] data_step9_in_para02_11  ;
wire [`DW-1:0] data_step9_in_para02_12  ;
wire [`DW-1:0] data_step9_in_para02_13  ;
wire [`DW-1:0] data_step9_in_para02_14  ;
wire [`DW-1:0] data_step9_in_para02_15  ;
wire [`DW-1:0] data_step9_in_para03_00  ;
wire [`DW-1:0] data_step9_in_para03_01  ;
wire [`DW-1:0] data_step9_in_para03_02  ;
wire [`DW-1:0] data_step9_in_para03_03  ;
wire [`DW-1:0] data_step9_in_para03_04  ;
wire [`DW-1:0] data_step9_in_para03_05  ;
wire [`DW-1:0] data_step9_in_para03_06  ;
wire [`DW-1:0] data_step9_in_para03_07  ;
wire [`DW-1:0] data_step9_in_para03_08  ;
wire [`DW-1:0] data_step9_in_para03_09  ;
wire [`DW-1:0] data_step9_in_para03_10  ;
wire [`DW-1:0] data_step9_in_para03_11  ;
wire [`DW-1:0] data_step9_in_para03_12  ;
wire [`DW-1:0] data_step9_in_para03_13  ;
wire [`DW-1:0] data_step9_in_para03_14  ;
wire [`DW-1:0] data_step9_in_para03_15  ;
wire [`DW-1:0] data_step9_in_para04_00  ;
wire [`DW-1:0] data_step9_in_para04_01  ;
wire [`DW-1:0] data_step9_in_para04_02  ;
wire [`DW-1:0] data_step9_in_para04_03  ;
wire [`DW-1:0] data_step9_in_para04_04  ;
wire [`DW-1:0] data_step9_in_para04_05  ;
wire [`DW-1:0] data_step9_in_para04_06  ;
wire [`DW-1:0] data_step9_in_para04_07  ;
wire [`DW-1:0] data_step9_in_para04_08  ;
wire [`DW-1:0] data_step9_in_para04_09  ;
wire [`DW-1:0] data_step9_in_para04_10  ;
wire [`DW-1:0] data_step9_in_para04_11  ;
wire [`DW-1:0] data_step9_in_para04_12  ;
wire [`DW-1:0] data_step9_in_para04_13  ;
wire [`DW-1:0] data_step9_in_para04_14  ;
wire [`DW-1:0] data_step9_in_para04_15  ;

wire [`DW-1:0] data_step9_out_para001_0  ;
wire [`DW-1:0] data_step9_out_para002_0  ;
wire [`DW-1:0] data_step9_out_para003_0  ;
wire [`DW-1:0] data_step9_out_para004_0  ;
wire [`DW-1:0] data_step9_out_para005_0  ;
wire [`DW-1:0] data_step9_out_para006_0  ;
wire [`DW-1:0] data_step9_out_para007_0  ;
wire [`DW-1:0] data_step9_out_para008_0  ;
wire [`DW-1:0] data_step9_out_para009_0  ;
wire [`DW-1:0] data_step9_out_para010_0  ;
wire [`DW-1:0] data_step9_out_para011_0  ;
wire [`DW-1:0] data_step9_out_para012_0  ;
wire [`DW-1:0] data_step9_out_para013_0  ;
wire [`DW-1:0] data_step9_out_para014_0  ;
wire [`DW-1:0] data_step9_out_para015_0  ;
wire [`DW-1:0] data_step9_out_para016_0  ;
wire [`DW-1:0] data_step9_out_para017_0  ;
wire [`DW-1:0] data_step9_out_para018_0  ;
wire [`DW-1:0] data_step9_out_para019_0  ;
wire [`DW-1:0] data_step9_out_para020_0  ;
wire [`DW-1:0] data_step9_out_para021_0  ;
wire [`DW-1:0] data_step9_out_para022_0  ;
wire [`DW-1:0] data_step9_out_para023_0  ;
wire [`DW-1:0] data_step9_out_para024_0  ;
wire [`DW-1:0] data_step9_out_para025_0  ;
wire [`DW-1:0] data_step9_out_para026_0  ;
wire [`DW-1:0] data_step9_out_para027_0  ;
wire [`DW-1:0] data_step9_out_para028_0  ;
wire [`DW-1:0] data_step9_out_para029_0  ;
wire [`DW-1:0] data_step9_out_para030_0  ;
wire [`DW-1:0] data_step9_out_para031_0  ;
wire [`DW-1:0] data_step9_out_para032_0  ;
wire [`DW-1:0] data_step9_out_para033_0  ;
wire [`DW-1:0] data_step9_out_para034_0  ;
wire [`DW-1:0] data_step9_out_para035_0  ;
wire [`DW-1:0] data_step9_out_para036_0  ;
wire [`DW-1:0] data_step9_out_para037_0  ;
wire [`DW-1:0] data_step9_out_para038_0  ;
wire [`DW-1:0] data_step9_out_para039_0  ;
wire [`DW-1:0] data_step9_out_para040_0  ;
wire [`DW-1:0] data_step9_out_para041_0  ;
wire [`DW-1:0] data_step9_out_para042_0  ;
wire [`DW-1:0] data_step9_out_para043_0  ;
wire [`DW-1:0] data_step9_out_para044_0  ;
wire [`DW-1:0] data_step9_out_para045_0  ;
wire [`DW-1:0] data_step9_out_para046_0  ;
wire [`DW-1:0] data_step9_out_para047_0  ;
wire [`DW-1:0] data_step9_out_para048_0  ;
wire [`DW-1:0] data_step9_out_para049_0  ;
wire [`DW-1:0] data_step9_out_para050_0  ;
wire [`DW-1:0] data_step9_out_para051_0  ;
wire [`DW-1:0] data_step9_out_para052_0  ;
wire [`DW-1:0] data_step9_out_para053_0  ;
wire [`DW-1:0] data_step9_out_para054_0  ;
wire [`DW-1:0] data_step9_out_para055_0  ;
wire [`DW-1:0] data_step9_out_para056_0  ;
wire [`DW-1:0] data_step9_out_para057_0  ;
wire [`DW-1:0] data_step9_out_para058_0  ;
wire [`DW-1:0] data_step9_out_para059_0  ;
wire [`DW-1:0] data_step9_out_para060_0  ;
wire [`DW-1:0] data_step9_out_para061_0  ;
wire [`DW-1:0] data_step9_out_para062_0  ;
wire [`DW-1:0] data_step9_out_para063_0  ;
wire [`DW-1:0] data_step9_out_para064_0  ;






wire [`DW-1:0] a_step10_in_para001_0  ;
wire [`DW-1:0] a_step10_in_para002_0  ;
wire [`DW-1:0] a_step10_in_para003_0  ;
wire [`DW-1:0] a_step10_in_para004_0  ;
wire [`DW-1:0] a_step10_in_para005_0  ;
wire [`DW-1:0] a_step10_in_para006_0  ;
wire [`DW-1:0] a_step10_in_para007_0  ;
wire [`DW-1:0] a_step10_in_para008_0  ;
wire [`DW-1:0] a_step10_in_para009_0  ;
wire [`DW-1:0] a_step10_in_para010_0  ;
wire [`DW-1:0] a_step10_in_para011_0  ;
wire [`DW-1:0] a_step10_in_para012_0  ;
wire [`DW-1:0] a_step10_in_para013_0  ;
wire [`DW-1:0] a_step10_in_para014_0  ;
wire [`DW-1:0] a_step10_in_para015_0  ;
wire [`DW-1:0] a_step10_in_para016_0  ;
wire [`DW-1:0] a_step10_in_para017_0  ;
wire [`DW-1:0] a_step10_in_para018_0  ;
wire [`DW-1:0] a_step10_in_para019_0  ;
wire [`DW-1:0] a_step10_in_para020_0  ;
wire [`DW-1:0] a_step10_in_para021_0  ;
wire [`DW-1:0] a_step10_in_para022_0  ;
wire [`DW-1:0] a_step10_in_para023_0  ;
wire [`DW-1:0] a_step10_in_para024_0  ;
wire [`DW-1:0] a_step10_in_para025_0  ;
wire [`DW-1:0] a_step10_in_para026_0  ;
wire [`DW-1:0] a_step10_in_para027_0  ;
wire [`DW-1:0] a_step10_in_para028_0  ;
wire [`DW-1:0] a_step10_in_para029_0  ;
wire [`DW-1:0] a_step10_in_para030_0  ;
wire [`DW-1:0] a_step10_in_para031_0  ;
wire [`DW-1:0] a_step10_in_para032_0  ;
wire [`DW-1:0] a_step10_in_para033_0  ;
wire [`DW-1:0] a_step10_in_para034_0  ;
wire [`DW-1:0] a_step10_in_para035_0  ;
wire [`DW-1:0] a_step10_in_para036_0  ;
wire [`DW-1:0] a_step10_in_para037_0  ;
wire [`DW-1:0] a_step10_in_para038_0  ;
wire [`DW-1:0] a_step10_in_para039_0  ;
wire [`DW-1:0] a_step10_in_para040_0  ;
wire [`DW-1:0] a_step10_in_para041_0  ;
wire [`DW-1:0] a_step10_in_para042_0  ;
wire [`DW-1:0] a_step10_in_para043_0  ;
wire [`DW-1:0] a_step10_in_para044_0  ;
wire [`DW-1:0] a_step10_in_para045_0  ;
wire [`DW-1:0] a_step10_in_para046_0  ;
wire [`DW-1:0] a_step10_in_para047_0  ;
wire [`DW-1:0] a_step10_in_para048_0  ;
wire [`DW-1:0] a_step10_in_para049_0  ;
wire [`DW-1:0] a_step10_in_para050_0  ;
wire [`DW-1:0] a_step10_in_para051_0  ;
wire [`DW-1:0] a_step10_in_para052_0  ;
wire [`DW-1:0] a_step10_in_para053_0  ;
wire [`DW-1:0] a_step10_in_para054_0  ;
wire [`DW-1:0] a_step10_in_para055_0  ;
wire [`DW-1:0] a_step10_in_para056_0  ;
wire [`DW-1:0] a_step10_in_para057_0  ;
wire [`DW-1:0] a_step10_in_para058_0  ;
wire [`DW-1:0] a_step10_in_para059_0  ;
wire [`DW-1:0] a_step10_in_para060_0  ;
wire [`DW-1:0] a_step10_in_para061_0  ;
wire [`DW-1:0] a_step10_in_para062_0  ;
wire [`DW-1:0] a_step10_in_para063_0  ;
wire [`DW-1:0] a_step10_in_para064_0  ;


wire [`DW-1:0] b_step10_in_para001_0   ;
wire [`DW-1:0] b_step10_in_para002_0   ;
wire [`DW-1:0] b_step10_in_para003_0   ;
wire [`DW-1:0] b_step10_in_para004_0   ;
wire [`DW-1:0] b_step10_in_para005_0   ;
wire [`DW-1:0] b_step10_in_para006_0   ;
wire [`DW-1:0] b_step10_in_para007_0   ;
wire [`DW-1:0] b_step10_in_para008_0   ;
wire [`DW-1:0] b_step10_in_para009_0   ;
wire [`DW-1:0] b_step10_in_para010_0   ;
wire [`DW-1:0] b_step10_in_para011_0   ;
wire [`DW-1:0] b_step10_in_para012_0   ;
wire [`DW-1:0] b_step10_in_para013_0   ;
wire [`DW-1:0] b_step10_in_para014_0   ;
wire [`DW-1:0] b_step10_in_para015_0   ;
wire [`DW-1:0] b_step10_in_para016_0   ;
wire [`DW-1:0] b_step10_in_para017_0   ;
wire [`DW-1:0] b_step10_in_para018_0   ;
wire [`DW-1:0] b_step10_in_para019_0   ;
wire [`DW-1:0] b_step10_in_para020_0   ;
wire [`DW-1:0] b_step10_in_para021_0   ;
wire [`DW-1:0] b_step10_in_para022_0   ;
wire [`DW-1:0] b_step10_in_para023_0   ;
wire [`DW-1:0] b_step10_in_para024_0   ;
wire [`DW-1:0] b_step10_in_para025_0   ;
wire [`DW-1:0] b_step10_in_para026_0   ;
wire [`DW-1:0] b_step10_in_para027_0   ;
wire [`DW-1:0] b_step10_in_para028_0   ;
wire [`DW-1:0] b_step10_in_para029_0   ;
wire [`DW-1:0] b_step10_in_para030_0   ;
wire [`DW-1:0] b_step10_in_para031_0   ;
wire [`DW-1:0] b_step10_in_para032_0   ;
wire [`DW-1:0] b_step10_in_para033_0   ;
wire [`DW-1:0] b_step10_in_para034_0   ;
wire [`DW-1:0] b_step10_in_para035_0   ;
wire [`DW-1:0] b_step10_in_para036_0   ;
wire [`DW-1:0] b_step10_in_para037_0   ;
wire [`DW-1:0] b_step10_in_para038_0   ;
wire [`DW-1:0] b_step10_in_para039_0   ;
wire [`DW-1:0] b_step10_in_para040_0   ;
wire [`DW-1:0] b_step10_in_para041_0   ;
wire [`DW-1:0] b_step10_in_para042_0   ;
wire [`DW-1:0] b_step10_in_para043_0   ;
wire [`DW-1:0] b_step10_in_para044_0   ;
wire [`DW-1:0] b_step10_in_para045_0   ;
wire [`DW-1:0] b_step10_in_para046_0   ;
wire [`DW-1:0] b_step10_in_para047_0   ;
wire [`DW-1:0] b_step10_in_para048_0   ;
wire [`DW-1:0] b_step10_in_para049_0   ;
wire [`DW-1:0] b_step10_in_para050_0   ;
wire [`DW-1:0] b_step10_in_para051_0   ;
wire [`DW-1:0] b_step10_in_para052_0   ;
wire [`DW-1:0] b_step10_in_para053_0   ;
wire [`DW-1:0] b_step10_in_para054_0   ;
wire [`DW-1:0] b_step10_in_para055_0   ;
wire [`DW-1:0] b_step10_in_para056_0   ;
wire [`DW-1:0] b_step10_in_para057_0   ;
wire [`DW-1:0] b_step10_in_para058_0   ;
wire [`DW-1:0] b_step10_in_para059_0   ;
wire [`DW-1:0] b_step10_in_para060_0   ;
wire [`DW-1:0] b_step10_in_para061_0   ;
wire [`DW-1:0] b_step10_in_para062_0   ;
wire [`DW-1:0] b_step10_in_para063_0   ;
wire [`DW-1:0] b_step10_in_para064_0   ;



wire [`DW-1:0] a_step10_out_para001_0  ;
wire [`DW-1:0] a_step10_out_para002_0  ;
wire [`DW-1:0] a_step10_out_para003_0  ;
wire [`DW-1:0] a_step10_out_para004_0  ;
wire [`DW-1:0] a_step10_out_para005_0  ;
wire [`DW-1:0] a_step10_out_para006_0  ;
wire [`DW-1:0] a_step10_out_para007_0  ;
wire [`DW-1:0] a_step10_out_para008_0  ;
wire [`DW-1:0] a_step10_out_para009_0  ;
wire [`DW-1:0] a_step10_out_para010_0  ;
wire [`DW-1:0] a_step10_out_para011_0  ;
wire [`DW-1:0] a_step10_out_para012_0  ;
wire [`DW-1:0] a_step10_out_para013_0  ;
wire [`DW-1:0] a_step10_out_para014_0  ;
wire [`DW-1:0] a_step10_out_para015_0  ;
wire [`DW-1:0] a_step10_out_para016_0  ;
wire [`DW-1:0] a_step10_out_para017_0  ;
wire [`DW-1:0] a_step10_out_para018_0  ;
wire [`DW-1:0] a_step10_out_para019_0  ;
wire [`DW-1:0] a_step10_out_para020_0  ;
wire [`DW-1:0] a_step10_out_para021_0  ;
wire [`DW-1:0] a_step10_out_para022_0  ;
wire [`DW-1:0] a_step10_out_para023_0  ;
wire [`DW-1:0] a_step10_out_para024_0  ;
wire [`DW-1:0] a_step10_out_para025_0  ;
wire [`DW-1:0] a_step10_out_para026_0  ;
wire [`DW-1:0] a_step10_out_para027_0  ;
wire [`DW-1:0] a_step10_out_para028_0  ;
wire [`DW-1:0] a_step10_out_para029_0  ;
wire [`DW-1:0] a_step10_out_para030_0  ;
wire [`DW-1:0] a_step10_out_para031_0  ;
wire [`DW-1:0] a_step10_out_para032_0  ;
wire [`DW-1:0] a_step10_out_para033_0  ;
wire [`DW-1:0] a_step10_out_para034_0  ;
wire [`DW-1:0] a_step10_out_para035_0  ;
wire [`DW-1:0] a_step10_out_para036_0  ;
wire [`DW-1:0] a_step10_out_para037_0  ;
wire [`DW-1:0] a_step10_out_para038_0  ;
wire [`DW-1:0] a_step10_out_para039_0  ;
wire [`DW-1:0] a_step10_out_para040_0  ;
wire [`DW-1:0] a_step10_out_para041_0  ;
wire [`DW-1:0] a_step10_out_para042_0  ;
wire [`DW-1:0] a_step10_out_para043_0  ;
wire [`DW-1:0] a_step10_out_para044_0  ;
wire [`DW-1:0] a_step10_out_para045_0  ;
wire [`DW-1:0] a_step10_out_para046_0  ;
wire [`DW-1:0] a_step10_out_para047_0  ;
wire [`DW-1:0] a_step10_out_para048_0  ;
wire [`DW-1:0] a_step10_out_para049_0  ;
wire [`DW-1:0] a_step10_out_para050_0  ;
wire [`DW-1:0] a_step10_out_para051_0  ;
wire [`DW-1:0] a_step10_out_para052_0  ;
wire [`DW-1:0] a_step10_out_para053_0  ;
wire [`DW-1:0] a_step10_out_para054_0  ;
wire [`DW-1:0] a_step10_out_para055_0  ;
wire [`DW-1:0] a_step10_out_para056_0  ;
wire [`DW-1:0] a_step10_out_para057_0  ;
wire [`DW-1:0] a_step10_out_para058_0  ;
wire [`DW-1:0] a_step10_out_para059_0  ;
wire [`DW-1:0] a_step10_out_para060_0  ;
wire [`DW-1:0] a_step10_out_para061_0  ;
wire [`DW-1:0] a_step10_out_para062_0  ;
wire [`DW-1:0] a_step10_out_para063_0  ;
wire [`DW-1:0] a_step10_out_para064_0  ;



wire [`DW-1:0] b_step10_out_para001_0   ;
wire [`DW-1:0] b_step10_out_para002_0   ;
wire [`DW-1:0] b_step10_out_para003_0   ;
wire [`DW-1:0] b_step10_out_para004_0   ;
wire [`DW-1:0] b_step10_out_para005_0   ;
wire [`DW-1:0] b_step10_out_para006_0   ;
wire [`DW-1:0] b_step10_out_para007_0   ;
wire [`DW-1:0] b_step10_out_para008_0   ;
wire [`DW-1:0] b_step10_out_para009_0   ;
wire [`DW-1:0] b_step10_out_para010_0   ;
wire [`DW-1:0] b_step10_out_para011_0   ;
wire [`DW-1:0] b_step10_out_para012_0   ;
wire [`DW-1:0] b_step10_out_para013_0   ;
wire [`DW-1:0] b_step10_out_para014_0   ;
wire [`DW-1:0] b_step10_out_para015_0   ;
wire [`DW-1:0] b_step10_out_para016_0   ;
wire [`DW-1:0] b_step10_out_para017_0   ;
wire [`DW-1:0] b_step10_out_para018_0   ;
wire [`DW-1:0] b_step10_out_para019_0   ;
wire [`DW-1:0] b_step10_out_para020_0   ;
wire [`DW-1:0] b_step10_out_para021_0   ;
wire [`DW-1:0] b_step10_out_para022_0   ;
wire [`DW-1:0] b_step10_out_para023_0   ;
wire [`DW-1:0] b_step10_out_para024_0   ;
wire [`DW-1:0] b_step10_out_para025_0   ;
wire [`DW-1:0] b_step10_out_para026_0   ;
wire [`DW-1:0] b_step10_out_para027_0   ;
wire [`DW-1:0] b_step10_out_para028_0   ;
wire [`DW-1:0] b_step10_out_para029_0   ;
wire [`DW-1:0] b_step10_out_para030_0   ;
wire [`DW-1:0] b_step10_out_para031_0   ;
wire [`DW-1:0] b_step10_out_para032_0   ;
wire [`DW-1:0] b_step10_out_para033_0   ;
wire [`DW-1:0] b_step10_out_para034_0   ;
wire [`DW-1:0] b_step10_out_para035_0   ;
wire [`DW-1:0] b_step10_out_para036_0   ;
wire [`DW-1:0] b_step10_out_para037_0   ;
wire [`DW-1:0] b_step10_out_para038_0   ;
wire [`DW-1:0] b_step10_out_para039_0   ;
wire [`DW-1:0] b_step10_out_para040_0   ;
wire [`DW-1:0] b_step10_out_para041_0   ;
wire [`DW-1:0] b_step10_out_para042_0   ;
wire [`DW-1:0] b_step10_out_para043_0   ;
wire [`DW-1:0] b_step10_out_para044_0   ;
wire [`DW-1:0] b_step10_out_para045_0   ;
wire [`DW-1:0] b_step10_out_para046_0   ;
wire [`DW-1:0] b_step10_out_para047_0   ;
wire [`DW-1:0] b_step10_out_para048_0   ;
wire [`DW-1:0] b_step10_out_para049_0   ;
wire [`DW-1:0] b_step10_out_para050_0   ;
wire [`DW-1:0] b_step10_out_para051_0   ;
wire [`DW-1:0] b_step10_out_para052_0   ;
wire [`DW-1:0] b_step10_out_para053_0   ;
wire [`DW-1:0] b_step10_out_para054_0   ;
wire [`DW-1:0] b_step10_out_para055_0   ;
wire [`DW-1:0] b_step10_out_para056_0   ;
wire [`DW-1:0] b_step10_out_para057_0   ;
wire [`DW-1:0] b_step10_out_para058_0   ;
wire [`DW-1:0] b_step10_out_para059_0   ;
wire [`DW-1:0] b_step10_out_para060_0   ;
wire [`DW-1:0] b_step10_out_para061_0   ;
wire [`DW-1:0] b_step10_out_para062_0   ;
wire [`DW-1:0] b_step10_out_para063_0   ;
wire [`DW-1:0] b_step10_out_para064_0   ;


//wire step10_done1;
wire step1_done;
wire step2_done;
wire step3_done;
wire step4_done;
wire step5_done;
wire step6_done;
wire step7_done;
wire step8_done;
wire step9_done;
wire step10_done;

wire step1_done_1,step1_done_2;
 wire step1_done_backup_1,step1_done_backup_2;
 wire step2_done_1,step2_done_2;
 wire step4_done_backup;
 wire step7_done_backup;

assign data_out_vaild = (&mode[1:0])?step10_done:step4_done;

reg [4:0] counter;          // 5bit �ɼƵ� 31
reg       fs_NTT_2;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        counter          <= 5'd0;
        fs_NTT_2   <= 1'b0;
    end
    else begin
        
        if (fs_NTT_2) begin
            fs_NTT_2 <= 1'b1;
            counter        <= counter; // ��ʡ��
        end
       
        else if (fs_NTT_begin_1) begin
            if (counter == 5'd31) begin
                fs_NTT_2 <= 1'b1; // ����������
            end
            else begin
                counter <= counter + 5'd1;
            end
        end
       
        else begin
            counter <= 5'd0; // �Ƿ����㣬�ɰ������?
        end
    end
end

assign fs_NTT_begin_2 = (mode[0]) ? fs_NTT_begin_1 : fs_NTT_2;

//wire fs_NTT_begin_1_1;

//===========================================================
// 将输入位反序
//step 1 input =bitreverse input
assign a_step1_in_para01_00  =  (fs_NTT_begin_1 == 1) ? data_in_para01_00 : 0 ;
assign b_step1_in_para01_00  =  (fs_NTT_begin_1 == 1) ? data_in_para01_16 : 0 ;
assign a_step1_in_para01_01  =  (fs_NTT_begin_1 == 1) ? data_in_para01_08 : 0 ;
assign b_step1_in_para01_01  =  (fs_NTT_begin_1 == 1) ? data_in_para01_24 : 0 ;
assign a_step1_in_para01_02  =  (fs_NTT_begin_1 == 1) ? data_in_para01_04 : 0 ;
assign b_step1_in_para01_02  =  (fs_NTT_begin_1 == 1) ? data_in_para01_20 : 0 ;
assign a_step1_in_para01_03  =  (fs_NTT_begin_1 == 1) ? data_in_para01_12 : 0 ;
assign b_step1_in_para01_03  =  (fs_NTT_begin_1 == 1) ? data_in_para01_28 : 0 ;
assign a_step1_in_para01_04  =  (fs_NTT_begin_1 == 1) ? data_in_para01_02 : 0 ;
assign b_step1_in_para01_04  =  (fs_NTT_begin_1 == 1) ? data_in_para01_18 : 0 ;
assign a_step1_in_para01_05  =  (fs_NTT_begin_1 == 1) ? data_in_para01_10 : 0 ;
assign b_step1_in_para01_05  =  (fs_NTT_begin_1 == 1) ? data_in_para01_26 : 0 ;
assign a_step1_in_para01_06  =  (fs_NTT_begin_1 == 1) ? data_in_para01_06 : 0 ;
assign b_step1_in_para01_06  =  (fs_NTT_begin_1 == 1) ? data_in_para01_22 : 0 ;
assign a_step1_in_para01_07  =  (fs_NTT_begin_1 == 1) ? data_in_para01_14 : 0 ;
assign b_step1_in_para01_07  =  (fs_NTT_begin_1 == 1) ? data_in_para01_30 : 0 ;
assign a_step1_in_para01_08  =  (fs_NTT_begin_1 == 1) ? data_in_para01_01 : 0 ;
assign b_step1_in_para01_08  =  (fs_NTT_begin_1 == 1) ? data_in_para01_17 : 0 ;
assign a_step1_in_para01_09  =  (fs_NTT_begin_1 == 1) ? data_in_para01_09 : 0 ;
assign b_step1_in_para01_09  =  (fs_NTT_begin_1 == 1) ? data_in_para01_25 : 0 ;
assign a_step1_in_para01_10  =  (fs_NTT_begin_1 == 1) ? data_in_para01_05 : 0 ;
assign b_step1_in_para01_10  =  (fs_NTT_begin_1 == 1) ? data_in_para01_21 : 0 ;
assign a_step1_in_para01_11  =  (fs_NTT_begin_1 == 1) ? data_in_para01_13 : 0 ;
assign b_step1_in_para01_11  =  (fs_NTT_begin_1 == 1) ? data_in_para01_29 : 0 ;
assign a_step1_in_para01_12  =  (fs_NTT_begin_1 == 1) ? data_in_para01_03 : 0 ;
assign b_step1_in_para01_12  =  (fs_NTT_begin_1 == 1) ? data_in_para01_19 : 0 ;
assign a_step1_in_para01_13  =  (fs_NTT_begin_1 == 1) ? data_in_para01_11 : 0 ;
assign b_step1_in_para01_13  =  (fs_NTT_begin_1 == 1) ? data_in_para01_27 : 0 ;
assign a_step1_in_para01_14  =  (fs_NTT_begin_1 == 1) ? data_in_para01_07 : 0 ;
assign b_step1_in_para01_14  =  (fs_NTT_begin_1 == 1) ? data_in_para01_23 : 0 ;
assign a_step1_in_para01_15  =  (fs_NTT_begin_1 == 1) ? data_in_para01_15 : 0 ;
assign b_step1_in_para01_15  =  (fs_NTT_begin_1 == 1) ? data_in_para01_31 : 0 ;
assign a_step1_in_para02_00  =  (fs_NTT_begin_1 == 1) ? data_in_para02_00 : 0 ;
assign b_step1_in_para02_00  =  (fs_NTT_begin_1 == 1) ? data_in_para02_16 : 0 ;
assign a_step1_in_para02_01  =  (fs_NTT_begin_1 == 1) ? data_in_para02_08 : 0 ;
assign b_step1_in_para02_01  =  (fs_NTT_begin_1 == 1) ? data_in_para02_24 : 0 ;
assign a_step1_in_para02_02  =  (fs_NTT_begin_1 == 1) ? data_in_para02_04 : 0 ;
assign b_step1_in_para02_02  =  (fs_NTT_begin_1 == 1) ? data_in_para02_20 : 0 ;
assign a_step1_in_para02_03  =  (fs_NTT_begin_1 == 1) ? data_in_para02_12 : 0 ;
assign b_step1_in_para02_03  =  (fs_NTT_begin_1 == 1) ? data_in_para02_28 : 0 ;
assign a_step1_in_para02_04  =  (fs_NTT_begin_1 == 1) ? data_in_para02_02 : 0 ;
assign b_step1_in_para02_04  =  (fs_NTT_begin_1 == 1) ? data_in_para02_18 : 0 ;
assign a_step1_in_para02_05  =  (fs_NTT_begin_1 == 1) ? data_in_para02_10 : 0 ;
assign b_step1_in_para02_05  =  (fs_NTT_begin_1 == 1) ? data_in_para02_26 : 0 ;
assign a_step1_in_para02_06  =  (fs_NTT_begin_1 == 1) ? data_in_para02_06 : 0 ;
assign b_step1_in_para02_06  =  (fs_NTT_begin_1 == 1) ? data_in_para02_22 : 0 ;
assign a_step1_in_para02_07  =  (fs_NTT_begin_1 == 1) ? data_in_para02_14 : 0 ;
assign b_step1_in_para02_07  =  (fs_NTT_begin_1 == 1) ? data_in_para02_30 : 0 ;
assign a_step1_in_para02_08  =  (fs_NTT_begin_1 == 1) ? data_in_para02_01 : 0 ;
assign b_step1_in_para02_08  =  (fs_NTT_begin_1 == 1) ? data_in_para02_17 : 0 ;
assign a_step1_in_para02_09  =  (fs_NTT_begin_1 == 1) ? data_in_para02_09 : 0 ;
assign b_step1_in_para02_09  =  (fs_NTT_begin_1 == 1) ? data_in_para02_25 : 0 ;
assign a_step1_in_para02_10  =  (fs_NTT_begin_1 == 1) ? data_in_para02_05 : 0 ;
assign b_step1_in_para02_10  =  (fs_NTT_begin_1 == 1) ? data_in_para02_21 : 0 ;
assign a_step1_in_para02_11  =  (fs_NTT_begin_1 == 1) ? data_in_para02_13 : 0 ;
assign b_step1_in_para02_11  =  (fs_NTT_begin_1 == 1) ? data_in_para02_29 : 0 ;
assign a_step1_in_para02_12  =  (fs_NTT_begin_1 == 1) ? data_in_para02_03 : 0 ;
assign b_step1_in_para02_12  =  (fs_NTT_begin_1 == 1) ? data_in_para02_19 : 0 ;
assign a_step1_in_para02_13  =  (fs_NTT_begin_1 == 1) ? data_in_para02_11 : 0 ;
assign b_step1_in_para02_13  =  (fs_NTT_begin_1 == 1) ? data_in_para02_27 : 0 ;
assign a_step1_in_para02_14  =  (fs_NTT_begin_1 == 1) ? data_in_para02_07 : 0 ;
assign b_step1_in_para02_14  =  (fs_NTT_begin_1 == 1) ? data_in_para02_23 : 0 ;
assign a_step1_in_para02_15  =  (fs_NTT_begin_1 == 1) ? data_in_para02_15 : 0 ;
assign b_step1_in_para02_15  =  (fs_NTT_begin_1 == 1) ? data_in_para02_31 : 0 ;




  
Stage1_P32_DIT_NTT Stage1_P32_DIT_NTT (
    .clk              (clk),
    .rstn             (rstn),
    .NTT_mode_singal(mode[2] ),
    .enable_1   (fs_NTT_begin_1),
    .enable_2   (fs_NTT_begin_2),
    .SC_singal(SC_singal),
    .a_step1_in_para01_00     (a_step1_in_para01_00),
    .a_step1_in_para01_01     (a_step1_in_para01_01),
    .a_step1_in_para01_02     (a_step1_in_para01_02),
    .a_step1_in_para01_03     (a_step1_in_para01_03),
    .a_step1_in_para01_04     (a_step1_in_para01_04),
    .a_step1_in_para01_05     (a_step1_in_para01_05),
    .a_step1_in_para01_06     (a_step1_in_para01_06),
    .a_step1_in_para01_07     (a_step1_in_para01_07),
    .a_step1_in_para01_08     (a_step1_in_para01_08),
    .a_step1_in_para01_09     (a_step1_in_para01_09),
    .a_step1_in_para01_10     (a_step1_in_para01_10),
    .a_step1_in_para01_11     (a_step1_in_para01_11),
    .a_step1_in_para01_12     (a_step1_in_para01_12),
    .a_step1_in_para01_13     (a_step1_in_para01_13),
    .a_step1_in_para01_14     (a_step1_in_para01_14),
    .a_step1_in_para01_15     (a_step1_in_para01_15),
    .a_step1_in_para02_00     (a_step1_in_para02_00),
    .a_step1_in_para02_01     (a_step1_in_para02_01),
    .a_step1_in_para02_02     (a_step1_in_para02_02),
    .a_step1_in_para02_03     (a_step1_in_para02_03),
    .a_step1_in_para02_04     (a_step1_in_para02_04),
    .a_step1_in_para02_05     (a_step1_in_para02_05),
    .a_step1_in_para02_06     (a_step1_in_para02_06),
    .a_step1_in_para02_07     (a_step1_in_para02_07),
    .a_step1_in_para02_08     (a_step1_in_para02_08),
    .a_step1_in_para02_09     (a_step1_in_para02_09),
    .a_step1_in_para02_10     (a_step1_in_para02_10),
    .a_step1_in_para02_11     (a_step1_in_para02_11),
    .a_step1_in_para02_12     (a_step1_in_para02_12),
    .a_step1_in_para02_13     (a_step1_in_para02_13),
    .a_step1_in_para02_14     (a_step1_in_para02_14),
    .a_step1_in_para02_15     (a_step1_in_para02_15),
  
    .b_step1_in_para01_00     (b_step1_in_para01_00),
    .b_step1_in_para01_01     (b_step1_in_para01_01),
    .b_step1_in_para01_02     (b_step1_in_para01_02),
    .b_step1_in_para01_03     (b_step1_in_para01_03),
    .b_step1_in_para01_04     (b_step1_in_para01_04),
    .b_step1_in_para01_05     (b_step1_in_para01_05),
    .b_step1_in_para01_06     (b_step1_in_para01_06),
    .b_step1_in_para01_07     (b_step1_in_para01_07),
    .b_step1_in_para01_08     (b_step1_in_para01_08),
    .b_step1_in_para01_09     (b_step1_in_para01_09),
    .b_step1_in_para01_10     (b_step1_in_para01_10),
    .b_step1_in_para01_11     (b_step1_in_para01_11),
    .b_step1_in_para01_12     (b_step1_in_para01_12),
    .b_step1_in_para01_13     (b_step1_in_para01_13),
    .b_step1_in_para01_14     (b_step1_in_para01_14),
    .b_step1_in_para01_15     (b_step1_in_para01_15),
    .b_step1_in_para02_00     (b_step1_in_para02_00),
    .b_step1_in_para02_01     (b_step1_in_para02_01),
    .b_step1_in_para02_02     (b_step1_in_para02_02),
    .b_step1_in_para02_03     (b_step1_in_para02_03),
    .b_step1_in_para02_04     (b_step1_in_para02_04),
    .b_step1_in_para02_05     (b_step1_in_para02_05),
    .b_step1_in_para02_06     (b_step1_in_para02_06),
    .b_step1_in_para02_07     (b_step1_in_para02_07),
    .b_step1_in_para02_08     (b_step1_in_para02_08),
    .b_step1_in_para02_09     (b_step1_in_para02_09),
    .b_step1_in_para02_10     (b_step1_in_para02_10),
    .b_step1_in_para02_11     (b_step1_in_para02_11),
    .b_step1_in_para02_12     (b_step1_in_para02_12),
    .b_step1_in_para02_13     (b_step1_in_para02_13),
    .b_step1_in_para02_14     (b_step1_in_para02_14),
    .b_step1_in_para02_15     (b_step1_in_para02_15),


    .a_step1_out_para01_00    (a_step1_out_para01_00),
    .a_step1_out_para01_01    (a_step1_out_para01_01),
    .a_step1_out_para01_02    (a_step1_out_para01_02),
    .a_step1_out_para01_03    (a_step1_out_para01_03),
    .a_step1_out_para01_04    (a_step1_out_para01_04),
    .a_step1_out_para01_05    (a_step1_out_para01_05),
    .a_step1_out_para01_06    (a_step1_out_para01_06),
    .a_step1_out_para01_07    (a_step1_out_para01_07),
    .a_step1_out_para01_08    (a_step1_out_para01_08),
    .a_step1_out_para01_09    (a_step1_out_para01_09),
    .a_step1_out_para01_10    (a_step1_out_para01_10),
    .a_step1_out_para01_11    (a_step1_out_para01_11),
    .a_step1_out_para01_12    (a_step1_out_para01_12),
    .a_step1_out_para01_13    (a_step1_out_para01_13),
    .a_step1_out_para01_14    (a_step1_out_para01_14),
    .a_step1_out_para01_15    (a_step1_out_para01_15),
    .a_step1_out_para02_00    (a_step1_out_para02_00),
    .a_step1_out_para02_01    (a_step1_out_para02_01),
    .a_step1_out_para02_02    (a_step1_out_para02_02),
    .a_step1_out_para02_03    (a_step1_out_para02_03),
    .a_step1_out_para02_04    (a_step1_out_para02_04),
    .a_step1_out_para02_05    (a_step1_out_para02_05),
    .a_step1_out_para02_06    (a_step1_out_para02_06),
    .a_step1_out_para02_07    (a_step1_out_para02_07),
    .a_step1_out_para02_08    (a_step1_out_para02_08),
    .a_step1_out_para02_09    (a_step1_out_para02_09),
    .a_step1_out_para02_10    (a_step1_out_para02_10),
    .a_step1_out_para02_11    (a_step1_out_para02_11),
    .a_step1_out_para02_12    (a_step1_out_para02_12),
    .a_step1_out_para02_13    (a_step1_out_para02_13),
    .a_step1_out_para02_14    (a_step1_out_para02_14),
    .a_step1_out_para02_15    (a_step1_out_para02_15),

    .b_step1_out_para01_00    (b_step1_out_para01_00),
    .b_step1_out_para01_01    (b_step1_out_para01_01),
    .b_step1_out_para01_02    (b_step1_out_para01_02),
    .b_step1_out_para01_03    (b_step1_out_para01_03),
    .b_step1_out_para01_04    (b_step1_out_para01_04),
    .b_step1_out_para01_05    (b_step1_out_para01_05),
    .b_step1_out_para01_06    (b_step1_out_para01_06),
    .b_step1_out_para01_07    (b_step1_out_para01_07),
    .b_step1_out_para01_08    (b_step1_out_para01_08),
    .b_step1_out_para01_09    (b_step1_out_para01_09),
    .b_step1_out_para01_10    (b_step1_out_para01_10),
    .b_step1_out_para01_11    (b_step1_out_para01_11),
    .b_step1_out_para01_12    (b_step1_out_para01_12),
    .b_step1_out_para01_13    (b_step1_out_para01_13),
    .b_step1_out_para01_14    (b_step1_out_para01_14),
    .b_step1_out_para01_15    (b_step1_out_para01_15),
    .b_step1_out_para02_00    (b_step1_out_para02_00),
    .b_step1_out_para02_01    (b_step1_out_para02_01),
    .b_step1_out_para02_02    (b_step1_out_para02_02),
    .b_step1_out_para02_03    (b_step1_out_para02_03),
    .b_step1_out_para02_04    (b_step1_out_para02_04),
    .b_step1_out_para02_05    (b_step1_out_para02_05),
    .b_step1_out_para02_06    (b_step1_out_para02_06),
    .b_step1_out_para02_07    (b_step1_out_para02_07),
    .b_step1_out_para02_08    (b_step1_out_para02_08),
    .b_step1_out_para02_09    (b_step1_out_para02_09),
    .b_step1_out_para02_10    (b_step1_out_para02_10),
    .b_step1_out_para02_11    (b_step1_out_para02_11),
    .b_step1_out_para02_12    (b_step1_out_para02_12),
    .b_step1_out_para02_13    (b_step1_out_para02_13),
    .b_step1_out_para02_14    (b_step1_out_para02_14),
    .b_step1_out_para02_15    (b_step1_out_para02_15),

    .step1_done_1               (step1_done_1),
    .step1_done_2               (step1_done_2),
    .step1_done_backup_1        (step1_done_backup_1),
    .step1_done_backup_2        (step1_done_backup_2)
);









//step 2 input=step 1 output
//MOD MUL
//assign a_step2_in_para01_31=a_step1_out_para01_31;




assign a_step2_in_para01_00 = a_step1_out_para01_00;
assign a_step2_in_para01_01 = a_step1_out_para01_01;
assign a_step2_in_para01_02 = a_step1_out_para01_02;
assign a_step2_in_para01_03 = a_step1_out_para01_03;
assign a_step2_in_para01_04 = a_step1_out_para01_04;
assign a_step2_in_para01_05 = a_step1_out_para01_05;
assign a_step2_in_para01_06 = a_step1_out_para01_06;
assign a_step2_in_para01_07 = a_step1_out_para01_07;
assign a_step2_in_para01_08 = a_step1_out_para01_08;
assign a_step2_in_para01_09 = a_step1_out_para01_09;
assign a_step2_in_para01_10 = a_step1_out_para01_10;
assign a_step2_in_para01_11 = a_step1_out_para01_11;
assign a_step2_in_para01_12 = a_step1_out_para01_12;
assign a_step2_in_para01_13 = a_step1_out_para01_13;
assign a_step2_in_para01_14 = a_step1_out_para01_14;
assign a_step2_in_para01_15 = a_step1_out_para01_15;
assign a_step2_in_para02_00 = a_step1_out_para02_00;
assign a_step2_in_para02_01 = a_step1_out_para02_01;
assign a_step2_in_para02_02 = a_step1_out_para02_02;
assign a_step2_in_para02_03 = a_step1_out_para02_03;
assign a_step2_in_para02_04 = a_step1_out_para02_04;
assign a_step2_in_para02_05 = a_step1_out_para02_05;
assign a_step2_in_para02_06 = a_step1_out_para02_06;
assign a_step2_in_para02_07 = a_step1_out_para02_07;
assign a_step2_in_para02_08 = a_step1_out_para02_08;
assign a_step2_in_para02_09 = a_step1_out_para02_09;
assign a_step2_in_para02_10 = a_step1_out_para02_10;
assign a_step2_in_para02_11 = a_step1_out_para02_11;
assign a_step2_in_para02_12 = a_step1_out_para02_12;
assign a_step2_in_para02_13 = a_step1_out_para02_13;
assign a_step2_in_para02_14 = a_step1_out_para02_14;
assign a_step2_in_para02_15 = a_step1_out_para02_15;






assign b_step2_in_para01_00 = b_step1_out_para01_00;
assign b_step2_in_para01_01 = b_step1_out_para01_01;
assign b_step2_in_para01_02 = b_step1_out_para01_02;
assign b_step2_in_para01_03 = b_step1_out_para01_03;
assign b_step2_in_para01_04 = b_step1_out_para01_04;
assign b_step2_in_para01_05 = b_step1_out_para01_05;
assign b_step2_in_para01_06 = b_step1_out_para01_06;
assign b_step2_in_para01_07 = b_step1_out_para01_07;
assign b_step2_in_para01_08 = b_step1_out_para01_08;
assign b_step2_in_para01_09 = b_step1_out_para01_09;
assign b_step2_in_para01_10 = b_step1_out_para01_10;
assign b_step2_in_para01_11 = b_step1_out_para01_11;
assign b_step2_in_para01_12 = b_step1_out_para01_12;
assign b_step2_in_para01_13 = b_step1_out_para01_13;
assign b_step2_in_para01_14 = b_step1_out_para01_14;
assign b_step2_in_para01_15 = b_step1_out_para01_15;
assign b_step2_in_para02_00 = b_step1_out_para02_00;
assign b_step2_in_para02_01 = b_step1_out_para02_01;
assign b_step2_in_para02_02 = b_step1_out_para02_02;
assign b_step2_in_para02_03 = b_step1_out_para02_03;
assign b_step2_in_para02_04 = b_step1_out_para02_04;
assign b_step2_in_para02_05 = b_step1_out_para02_05;
assign b_step2_in_para02_06 = b_step1_out_para02_06;
assign b_step2_in_para02_07 = b_step1_out_para02_07;
assign b_step2_in_para02_08 = b_step1_out_para02_08;
assign b_step2_in_para02_09 = b_step1_out_para02_09;
assign b_step2_in_para02_10 = b_step1_out_para02_10;
assign b_step2_in_para02_11 = b_step1_out_para02_11;
assign b_step2_in_para02_12 = b_step1_out_para02_12;
assign b_step2_in_para02_13 = b_step1_out_para02_13;
assign b_step2_in_para02_14 = b_step1_out_para02_14;
assign b_step2_in_para02_15 = b_step1_out_para02_15;






//*/



//step 2
// 不同clk的输出数据需要乘以不同的旋转因子�??
//MOD MUL �??以必须要上面的模块必须输出一个结束信号来作为下一个模块的启动信号
  

wire  stage1_tw_en_1,stage1_tw_en_2;
//assign stage1_tw_en = step1_done1 & step1_done2 & step1_done3 & step1_done4 &
//                      step1_done5 & step1_done6 & step1_done7 & step1_done8 ;
//                      &
//                      step1_done9 & step1_done10 & step1_done11 & step1_done12 &
//                      step1_done13 & step1_done14 & step1_done15 & step1_done16;
//assign stage1_tw_en = step1_done_backup1 & step1_done_backup2 & step1_done_backup3 & step1_done_backup4 &
//                      step1_done_backup5 & step1_done_backup6 & step1_done_backup7 & step1_done_backup8 ;
assign stage1_tw_en_1 = step1_done_backup_1 ;
assign stage1_tw_en_2 = step1_done_backup_2 ;

wire step2_en_1,step2_en_2;
assign step2_en_1 = step1_done_1;
assign step2_en_2 = step1_done_2;

  
Stage1_ModMul Stage1_ModMul (
    .clk          (clk),
    .rstn         (rstn),
    .stage1_tw_en_1 (stage1_tw_en_1),
    .stage1_tw_en_2 (stage1_tw_en_2),
    .step2_en_1     (step2_en_1),
    .step2_en_2     (step2_en_2),
    .SC_singal(SC_singal),
    .sel(mode[2:0]),
    .a_step2_in_para01_00 (a_step2_in_para01_00),
    .a_step2_in_para01_01 (a_step2_in_para01_01),
    .a_step2_in_para01_02 (a_step2_in_para01_02),
    .a_step2_in_para01_03 (a_step2_in_para01_03),
    .a_step2_in_para01_04 (a_step2_in_para01_04),
    .a_step2_in_para01_05 (a_step2_in_para01_05),
    .a_step2_in_para01_06 (a_step2_in_para01_06),
    .a_step2_in_para01_07 (a_step2_in_para01_07),
    .a_step2_in_para01_08 (a_step2_in_para01_08),
    .a_step2_in_para01_09 (a_step2_in_para01_09),
    .a_step2_in_para01_10 (a_step2_in_para01_10),
    .a_step2_in_para01_11 (a_step2_in_para01_11),
    .a_step2_in_para01_12 (a_step2_in_para01_12),
    .a_step2_in_para01_13 (a_step2_in_para01_13),
    .a_step2_in_para01_14 (a_step2_in_para01_14),
    .a_step2_in_para01_15 (a_step2_in_para01_15),
    .a_step2_in_para02_00 (a_step2_in_para02_00),
    .a_step2_in_para02_01 (a_step2_in_para02_01),
    .a_step2_in_para02_02 (a_step2_in_para02_02),
    .a_step2_in_para02_03 (a_step2_in_para02_03),
    .a_step2_in_para02_04 (a_step2_in_para02_04),
    .a_step2_in_para02_05 (a_step2_in_para02_05),
    .a_step2_in_para02_06 (a_step2_in_para02_06),
    .a_step2_in_para02_07 (a_step2_in_para02_07),
    .a_step2_in_para02_08 (a_step2_in_para02_08),
    .a_step2_in_para02_09 (a_step2_in_para02_09),
    .a_step2_in_para02_10 (a_step2_in_para02_10),
    .a_step2_in_para02_11 (a_step2_in_para02_11),
    .a_step2_in_para02_12 (a_step2_in_para02_12),
    .a_step2_in_para02_13 (a_step2_in_para02_13),
    .a_step2_in_para02_14 (a_step2_in_para02_14),
    .a_step2_in_para02_15 (a_step2_in_para02_15),





    .b_step2_in_para01_00 (b_step2_in_para01_00),
    .b_step2_in_para01_01 (b_step2_in_para01_01),
    .b_step2_in_para01_02 (b_step2_in_para01_02),
    .b_step2_in_para01_03 (b_step2_in_para01_03),
    .b_step2_in_para01_04 (b_step2_in_para01_04),
    .b_step2_in_para01_05 (b_step2_in_para01_05),
    .b_step2_in_para01_06 (b_step2_in_para01_06),
    .b_step2_in_para01_07 (b_step2_in_para01_07),
    .b_step2_in_para01_08 (b_step2_in_para01_08),
    .b_step2_in_para01_09 (b_step2_in_para01_09),
    .b_step2_in_para01_10 (b_step2_in_para01_10),
    .b_step2_in_para01_11 (b_step2_in_para01_11),
    .b_step2_in_para01_12 (b_step2_in_para01_12),
    .b_step2_in_para01_13 (b_step2_in_para01_13),
    .b_step2_in_para01_14 (b_step2_in_para01_14),
    .b_step2_in_para01_15 (b_step2_in_para01_15),
    .b_step2_in_para02_00 (b_step2_in_para02_00),
    .b_step2_in_para02_01 (b_step2_in_para02_01),
    .b_step2_in_para02_02 (b_step2_in_para02_02),
    .b_step2_in_para02_03 (b_step2_in_para02_03),
    .b_step2_in_para02_04 (b_step2_in_para02_04),
    .b_step2_in_para02_05 (b_step2_in_para02_05),
    .b_step2_in_para02_06 (b_step2_in_para02_06),
    .b_step2_in_para02_07 (b_step2_in_para02_07),
    .b_step2_in_para02_08 (b_step2_in_para02_08),
    .b_step2_in_para02_09 (b_step2_in_para02_09),
    .b_step2_in_para02_10 (b_step2_in_para02_10),
    .b_step2_in_para02_11 (b_step2_in_para02_11),
    .b_step2_in_para02_12 (b_step2_in_para02_12),
    .b_step2_in_para02_13 (b_step2_in_para02_13),
    .b_step2_in_para02_14 (b_step2_in_para02_14),
    .b_step2_in_para02_15 (b_step2_in_para02_15),

    
    .a_step2_out_para01_00 (a_step2_out_para01_00),
    .a_step2_out_para01_01 (a_step2_out_para01_01),
    .a_step2_out_para01_02 (a_step2_out_para01_02),
    .a_step2_out_para01_03 (a_step2_out_para01_03),
    .a_step2_out_para01_04 (a_step2_out_para01_04),
    .a_step2_out_para01_05 (a_step2_out_para01_05),
    .a_step2_out_para01_06 (a_step2_out_para01_06),
    .a_step2_out_para01_07 (a_step2_out_para01_07),
    .a_step2_out_para01_08 (a_step2_out_para01_08),
    .a_step2_out_para01_09 (a_step2_out_para01_09),
    .a_step2_out_para01_10 (a_step2_out_para01_10),
    .a_step2_out_para01_11 (a_step2_out_para01_11),
    .a_step2_out_para01_12 (a_step2_out_para01_12),
    .a_step2_out_para01_13 (a_step2_out_para01_13),
    .a_step2_out_para01_14 (a_step2_out_para01_14),
    .a_step2_out_para01_15 (a_step2_out_para01_15),
    .a_step2_out_para02_00 (a_step2_out_para02_00),
    .a_step2_out_para02_01 (a_step2_out_para02_01),
    .a_step2_out_para02_02 (a_step2_out_para02_02),
    .a_step2_out_para02_03 (a_step2_out_para02_03),
    .a_step2_out_para02_04 (a_step2_out_para02_04),
    .a_step2_out_para02_05 (a_step2_out_para02_05),
    .a_step2_out_para02_06 (a_step2_out_para02_06),
    .a_step2_out_para02_07 (a_step2_out_para02_07),
    .a_step2_out_para02_08 (a_step2_out_para02_08),
    .a_step2_out_para02_09 (a_step2_out_para02_09),
    .a_step2_out_para02_10 (a_step2_out_para02_10),
    .a_step2_out_para02_11 (a_step2_out_para02_11),
    .a_step2_out_para02_12 (a_step2_out_para02_12),
    .a_step2_out_para02_13 (a_step2_out_para02_13),
    .a_step2_out_para02_14 (a_step2_out_para02_14),
    .a_step2_out_para02_15 (a_step2_out_para02_15),

    .b_step2_out_para01_00 (b_step2_out_para01_00),
    .b_step2_out_para01_01 (b_step2_out_para01_01),
    .b_step2_out_para01_02 (b_step2_out_para01_02),
    .b_step2_out_para01_03 (b_step2_out_para01_03),
    .b_step2_out_para01_04 (b_step2_out_para01_04),
    .b_step2_out_para01_05 (b_step2_out_para01_05),
    .b_step2_out_para01_06 (b_step2_out_para01_06),
    .b_step2_out_para01_07 (b_step2_out_para01_07),
    .b_step2_out_para01_08 (b_step2_out_para01_08),
    .b_step2_out_para01_09 (b_step2_out_para01_09),
    .b_step2_out_para01_10 (b_step2_out_para01_10),
    .b_step2_out_para01_11 (b_step2_out_para01_11),
    .b_step2_out_para01_12 (b_step2_out_para01_12),
    .b_step2_out_para01_13 (b_step2_out_para01_13),
    .b_step2_out_para01_14 (b_step2_out_para01_14),
    .b_step2_out_para01_15 (b_step2_out_para01_15),
    .b_step2_out_para02_00 (b_step2_out_para02_00),
    .b_step2_out_para02_01 (b_step2_out_para02_01),
    .b_step2_out_para02_02 (b_step2_out_para02_02),
    .b_step2_out_para02_03 (b_step2_out_para02_03),
    .b_step2_out_para02_04 (b_step2_out_para02_04),
    .b_step2_out_para02_05 (b_step2_out_para02_05),
    .b_step2_out_para02_06 (b_step2_out_para02_06),
    .b_step2_out_para02_07 (b_step2_out_para02_07),
    .b_step2_out_para02_08 (b_step2_out_para02_08),
    .b_step2_out_para02_09 (b_step2_out_para02_09),
    .b_step2_out_para02_10 (b_step2_out_para02_10),
    .b_step2_out_para02_11 (b_step2_out_para02_11),
    .b_step2_out_para02_12 (b_step2_out_para02_12),
    .b_step2_out_para02_13 (b_step2_out_para02_13),
    .b_step2_out_para02_14 (b_step2_out_para02_14),
    .b_step2_out_para02_15 (b_step2_out_para02_15),

    .step2_done_1 (step2_done_1),
    .step2_done_2 (step2_done_2)
);










//step 3
//step 3 input =step 2 output
//TRANSPOSITION FIFO


assign data_step3_in_para01_00 = a_step2_out_para01_00;
assign data_step3_in_para01_01 = a_step2_out_para01_01;
assign data_step3_in_para01_02 = a_step2_out_para01_02;
assign data_step3_in_para01_03 = a_step2_out_para01_03;
assign data_step3_in_para01_04 = a_step2_out_para01_04;
assign data_step3_in_para01_05 = a_step2_out_para01_05;
assign data_step3_in_para01_06 = a_step2_out_para01_06;
assign data_step3_in_para01_07 = a_step2_out_para01_07;
assign data_step3_in_para01_08 = a_step2_out_para01_08;
assign data_step3_in_para01_09 = a_step2_out_para01_09;
assign data_step3_in_para01_10 = a_step2_out_para01_10;
assign data_step3_in_para01_11 = a_step2_out_para01_11;
assign data_step3_in_para01_12 = a_step2_out_para01_12;
assign data_step3_in_para01_13 = a_step2_out_para01_13;
assign data_step3_in_para01_14 = a_step2_out_para01_14;
assign data_step3_in_para01_15 = a_step2_out_para01_15;
assign data_step3_in_para01_16 = b_step2_out_para01_00;
assign data_step3_in_para01_17 = b_step2_out_para01_01;
assign data_step3_in_para01_18 = b_step2_out_para01_02;
assign data_step3_in_para01_19 = b_step2_out_para01_03;
assign data_step3_in_para01_20 = b_step2_out_para01_04;
assign data_step3_in_para01_21 = b_step2_out_para01_05;
assign data_step3_in_para01_22 = b_step2_out_para01_06;
assign data_step3_in_para01_23 = b_step2_out_para01_07;
assign data_step3_in_para01_24 = b_step2_out_para01_08;
assign data_step3_in_para01_25 = b_step2_out_para01_09;
assign data_step3_in_para01_26 = b_step2_out_para01_10;
assign data_step3_in_para01_27 = b_step2_out_para01_11;
assign data_step3_in_para01_28 = b_step2_out_para01_12;
assign data_step3_in_para01_29 = b_step2_out_para01_13;
assign data_step3_in_para01_30 = b_step2_out_para01_14;
assign data_step3_in_para01_31 = b_step2_out_para01_15;
assign data_step3_in_para02_00 = a_step2_out_para02_00;
assign data_step3_in_para02_01 = a_step2_out_para02_01;
assign data_step3_in_para02_02 = a_step2_out_para02_02;
assign data_step3_in_para02_03 = a_step2_out_para02_03;
assign data_step3_in_para02_04 = a_step2_out_para02_04;
assign data_step3_in_para02_05 = a_step2_out_para02_05;
assign data_step3_in_para02_06 = a_step2_out_para02_06;
assign data_step3_in_para02_07 = a_step2_out_para02_07;
assign data_step3_in_para02_08 = a_step2_out_para02_08;
assign data_step3_in_para02_09 = a_step2_out_para02_09;
assign data_step3_in_para02_10 = a_step2_out_para02_10;
assign data_step3_in_para02_11 = a_step2_out_para02_11;
assign data_step3_in_para02_12 = a_step2_out_para02_12;
assign data_step3_in_para02_13 = a_step2_out_para02_13;
assign data_step3_in_para02_14 = a_step2_out_para02_14;
assign data_step3_in_para02_15 = a_step2_out_para02_15;
assign data_step3_in_para02_16 = b_step2_out_para02_00;
assign data_step3_in_para02_17 = b_step2_out_para02_01;
assign data_step3_in_para02_18 = b_step2_out_para02_02;
assign data_step3_in_para02_19 = b_step2_out_para02_03;
assign data_step3_in_para02_20 = b_step2_out_para02_04;
assign data_step3_in_para02_21 = b_step2_out_para02_05;
assign data_step3_in_para02_22 = b_step2_out_para02_06;
assign data_step3_in_para02_23 = b_step2_out_para02_07;
assign data_step3_in_para02_24 = b_step2_out_para02_08;
assign data_step3_in_para02_25 = b_step2_out_para02_09;
assign data_step3_in_para02_26 = b_step2_out_para02_10;
assign data_step3_in_para02_27 = b_step2_out_para02_11;
assign data_step3_in_para02_28 = b_step2_out_para02_12;
assign data_step3_in_para02_29 = b_step2_out_para02_13;
assign data_step3_in_para02_30 = b_step2_out_para02_14;
assign data_step3_in_para02_31 = b_step2_out_para02_15;




//wire step2_done;
assign step2_done = step2_done_1&step2_done_2 ;


  
Stage1_Transpose Stage1_Transpose (
    .clk(clk),
    .rstn(rstn),
    .sel(mode[1:0]),
    .enable_1(step2_done_1),
    .enable_2(step2_done),
//    .stage1_wr_enable(stage1_wr_enable),

    .data_step3_in_para01_00(data_step3_in_para01_00),
    .data_step3_in_para01_01(data_step3_in_para01_01),
    .data_step3_in_para01_02(data_step3_in_para01_02),
    .data_step3_in_para01_03(data_step3_in_para01_03),
    .data_step3_in_para01_04(data_step3_in_para01_04),
    .data_step3_in_para01_05(data_step3_in_para01_05),
    .data_step3_in_para01_06(data_step3_in_para01_06),
    .data_step3_in_para01_07(data_step3_in_para01_07),
    .data_step3_in_para01_08(data_step3_in_para01_08),
    .data_step3_in_para01_09(data_step3_in_para01_09),
    .data_step3_in_para01_10(data_step3_in_para01_10),
    .data_step3_in_para01_11(data_step3_in_para01_11),
    .data_step3_in_para01_12(data_step3_in_para01_12),
    .data_step3_in_para01_13(data_step3_in_para01_13),
    .data_step3_in_para01_14(data_step3_in_para01_14),
    .data_step3_in_para01_15(data_step3_in_para01_15),
    .data_step3_in_para01_16(data_step3_in_para01_16),
    .data_step3_in_para01_17(data_step3_in_para01_17),
    .data_step3_in_para01_18(data_step3_in_para01_18),
    .data_step3_in_para01_19(data_step3_in_para01_19),
    .data_step3_in_para01_20(data_step3_in_para01_20),
    .data_step3_in_para01_21(data_step3_in_para01_21),
    .data_step3_in_para01_22(data_step3_in_para01_22),
    .data_step3_in_para01_23(data_step3_in_para01_23),
    .data_step3_in_para01_24(data_step3_in_para01_24),
    .data_step3_in_para01_25(data_step3_in_para01_25),
    .data_step3_in_para01_26(data_step3_in_para01_26),
    .data_step3_in_para01_27(data_step3_in_para01_27),
    .data_step3_in_para01_28(data_step3_in_para01_28),
    .data_step3_in_para01_29(data_step3_in_para01_29),
    .data_step3_in_para01_30(data_step3_in_para01_30),
    .data_step3_in_para01_31(data_step3_in_para01_31),
    .data_step3_in_para02_00(data_step3_in_para02_00),
    .data_step3_in_para02_01(data_step3_in_para02_01),
    .data_step3_in_para02_02(data_step3_in_para02_02),
    .data_step3_in_para02_03(data_step3_in_para02_03),
    .data_step3_in_para02_04(data_step3_in_para02_04),
    .data_step3_in_para02_05(data_step3_in_para02_05),
    .data_step3_in_para02_06(data_step3_in_para02_06),
    .data_step3_in_para02_07(data_step3_in_para02_07),
    .data_step3_in_para02_08(data_step3_in_para02_08),
    .data_step3_in_para02_09(data_step3_in_para02_09),
    .data_step3_in_para02_10(data_step3_in_para02_10),
    .data_step3_in_para02_11(data_step3_in_para02_11),
    .data_step3_in_para02_12(data_step3_in_para02_12),
    .data_step3_in_para02_13(data_step3_in_para02_13),
    .data_step3_in_para02_14(data_step3_in_para02_14),
    .data_step3_in_para02_15(data_step3_in_para02_15),
    .data_step3_in_para02_16(data_step3_in_para02_16),
    .data_step3_in_para02_17(data_step3_in_para02_17),
    .data_step3_in_para02_18(data_step3_in_para02_18),
    .data_step3_in_para02_19(data_step3_in_para02_19),
    .data_step3_in_para02_20(data_step3_in_para02_20),
    .data_step3_in_para02_21(data_step3_in_para02_21),
    .data_step3_in_para02_22(data_step3_in_para02_22),
    .data_step3_in_para02_23(data_step3_in_para02_23),
    .data_step3_in_para02_24(data_step3_in_para02_24),
    .data_step3_in_para02_25(data_step3_in_para02_25),
    .data_step3_in_para02_26(data_step3_in_para02_26),
    .data_step3_in_para02_27(data_step3_in_para02_27),
    .data_step3_in_para02_28(data_step3_in_para02_28),
    .data_step3_in_para02_29(data_step3_in_para02_29),
    .data_step3_in_para02_30(data_step3_in_para02_30),
    .data_step3_in_para02_31(data_step3_in_para02_31),
    
    
   
    .data_step3_out_para01_00(data_step3_out_para01_00),
    .data_step3_out_para01_01(data_step3_out_para01_01),
    .data_step3_out_para01_02(data_step3_out_para01_02),
    .data_step3_out_para01_03(data_step3_out_para01_03),
    .data_step3_out_para01_04(data_step3_out_para01_04),
    .data_step3_out_para01_05(data_step3_out_para01_05),
    .data_step3_out_para01_06(data_step3_out_para01_06),
    .data_step3_out_para01_07(data_step3_out_para01_07),
    .data_step3_out_para01_08(data_step3_out_para01_08),
    .data_step3_out_para01_09(data_step3_out_para01_09),
    .data_step3_out_para01_10(data_step3_out_para01_10),
    .data_step3_out_para01_11(data_step3_out_para01_11),
    .data_step3_out_para01_12(data_step3_out_para01_12),
    .data_step3_out_para01_13(data_step3_out_para01_13),
    .data_step3_out_para01_14(data_step3_out_para01_14),
    .data_step3_out_para01_15(data_step3_out_para01_15),
    .data_step3_out_para01_16(data_step3_out_para01_16),
    .data_step3_out_para01_17(data_step3_out_para01_17),
    .data_step3_out_para01_18(data_step3_out_para01_18),
    .data_step3_out_para01_19(data_step3_out_para01_19),
    .data_step3_out_para01_20(data_step3_out_para01_20),
    .data_step3_out_para01_21(data_step3_out_para01_21),
    .data_step3_out_para01_22(data_step3_out_para01_22),
    .data_step3_out_para01_23(data_step3_out_para01_23),
    .data_step3_out_para01_24(data_step3_out_para01_24),
    .data_step3_out_para01_25(data_step3_out_para01_25),
    .data_step3_out_para01_26(data_step3_out_para01_26),
    .data_step3_out_para01_27(data_step3_out_para01_27),
    .data_step3_out_para01_28(data_step3_out_para01_28),
    .data_step3_out_para01_29(data_step3_out_para01_29),
    .data_step3_out_para01_30(data_step3_out_para01_30),
    .data_step3_out_para01_31(data_step3_out_para01_31),
    .data_step3_out_para01_32(data_step3_out_para01_32),
    .data_step3_out_para01_33(data_step3_out_para01_33),
    .data_step3_out_para01_34(data_step3_out_para01_34),
    .data_step3_out_para01_35(data_step3_out_para01_35),
    .data_step3_out_para01_36(data_step3_out_para01_36),
    .data_step3_out_para01_37(data_step3_out_para01_37),
    .data_step3_out_para01_38(data_step3_out_para01_38),
    .data_step3_out_para01_39(data_step3_out_para01_39),
    .data_step3_out_para01_40(data_step3_out_para01_40),
    .data_step3_out_para01_41(data_step3_out_para01_41),
    .data_step3_out_para01_42(data_step3_out_para01_42),
    .data_step3_out_para01_43(data_step3_out_para01_43),
    .data_step3_out_para01_44(data_step3_out_para01_44),
    .data_step3_out_para01_45(data_step3_out_para01_45),
    .data_step3_out_para01_46(data_step3_out_para01_46),
    .data_step3_out_para01_47(data_step3_out_para01_47),
    .data_step3_out_para01_48(data_step3_out_para01_48),
    .data_step3_out_para01_49(data_step3_out_para01_49),
    .data_step3_out_para01_50(data_step3_out_para01_50),
    .data_step3_out_para01_51(data_step3_out_para01_51),
    .data_step3_out_para01_52(data_step3_out_para01_52),
    .data_step3_out_para01_53(data_step3_out_para01_53),
    .data_step3_out_para01_54(data_step3_out_para01_54),
    .data_step3_out_para01_55(data_step3_out_para01_55),
    .data_step3_out_para01_56(data_step3_out_para01_56),
    .data_step3_out_para01_57(data_step3_out_para01_57),
    .data_step3_out_para01_58(data_step3_out_para01_58),
    .data_step3_out_para01_59(data_step3_out_para01_59),
    .data_step3_out_para01_60(data_step3_out_para01_60),
    .data_step3_out_para01_61(data_step3_out_para01_61),
    .data_step3_out_para01_62(data_step3_out_para01_62),
    .data_step3_out_para01_63(data_step3_out_para01_63),
    
   

    .step3_done(step3_done)
);







assign a_step4_in_para01_00 = data_step3_out_para01_00;
assign a_step4_in_para01_01 = data_step3_out_para01_01;
assign a_step4_in_para01_02 = data_step3_out_para01_02;
assign a_step4_in_para01_03 = data_step3_out_para01_03;
assign a_step4_in_para01_04 = data_step3_out_para01_04;
assign a_step4_in_para01_05 = data_step3_out_para01_05;
assign a_step4_in_para01_06 = data_step3_out_para01_06;
assign a_step4_in_para01_07 = data_step3_out_para01_07;
assign a_step4_in_para01_08 = data_step3_out_para01_08;
assign a_step4_in_para01_09 = data_step3_out_para01_09;
assign a_step4_in_para01_10 = data_step3_out_para01_10;
assign a_step4_in_para01_11 = data_step3_out_para01_11;
assign a_step4_in_para01_12 = data_step3_out_para01_12;
assign a_step4_in_para01_13 = data_step3_out_para01_13;
assign a_step4_in_para01_14 = data_step3_out_para01_14;
assign a_step4_in_para01_15 = data_step3_out_para01_15;
assign a_step4_in_para01_16 = data_step3_out_para01_16;
assign a_step4_in_para01_17 = data_step3_out_para01_17;
assign a_step4_in_para01_18 = data_step3_out_para01_18;
assign a_step4_in_para01_19 = data_step3_out_para01_19;
assign a_step4_in_para01_20 = data_step3_out_para01_20;
assign a_step4_in_para01_21 = data_step3_out_para01_21;
assign a_step4_in_para01_22 = data_step3_out_para01_22;
assign a_step4_in_para01_23 = data_step3_out_para01_23;
assign a_step4_in_para01_24 = data_step3_out_para01_24;
assign a_step4_in_para01_25 = data_step3_out_para01_25;
assign a_step4_in_para01_26 = data_step3_out_para01_26;
assign a_step4_in_para01_27 = data_step3_out_para01_27;
assign a_step4_in_para01_28 = data_step3_out_para01_28;
assign a_step4_in_para01_29 = data_step3_out_para01_29;
assign a_step4_in_para01_30 = data_step3_out_para01_30;
assign a_step4_in_para01_31 = data_step3_out_para01_31;
assign b_step4_in_para01_00 = data_step3_out_para01_32;
assign b_step4_in_para01_01 = data_step3_out_para01_33;
assign b_step4_in_para01_02 = data_step3_out_para01_34;
assign b_step4_in_para01_03 = data_step3_out_para01_35;
assign b_step4_in_para01_04 = data_step3_out_para01_36;
assign b_step4_in_para01_05 = data_step3_out_para01_37;
assign b_step4_in_para01_06 = data_step3_out_para01_38;
assign b_step4_in_para01_07 = data_step3_out_para01_39;
assign b_step4_in_para01_08 = data_step3_out_para01_40;
assign b_step4_in_para01_09 = data_step3_out_para01_41;
assign b_step4_in_para01_10 = data_step3_out_para01_42;
assign b_step4_in_para01_11 = data_step3_out_para01_43;
assign b_step4_in_para01_12 = data_step3_out_para01_44;
assign b_step4_in_para01_13 = data_step3_out_para01_45;
assign b_step4_in_para01_14 = data_step3_out_para01_46;
assign b_step4_in_para01_15 = data_step3_out_para01_47;
assign b_step4_in_para01_16 = data_step3_out_para01_48;
assign b_step4_in_para01_17 = data_step3_out_para01_49;
assign b_step4_in_para01_18 = data_step3_out_para01_50;
assign b_step4_in_para01_19 = data_step3_out_para01_51;
assign b_step4_in_para01_20 = data_step3_out_para01_52;
assign b_step4_in_para01_21 = data_step3_out_para01_53;
assign b_step4_in_para01_22 = data_step3_out_para01_54;
assign b_step4_in_para01_23 = data_step3_out_para01_55;
assign b_step4_in_para01_24 = data_step3_out_para01_56;
assign b_step4_in_para01_25 = data_step3_out_para01_57;
assign b_step4_in_para01_26 = data_step3_out_para01_58;
assign b_step4_in_para01_27 = data_step3_out_para01_59;
assign b_step4_in_para01_28 = data_step3_out_para01_60;
assign b_step4_in_para01_29 = data_step3_out_para01_61;
assign b_step4_in_para01_30 = data_step3_out_para01_62;
assign b_step4_in_para01_31 = data_step3_out_para01_63;





  
Stage2_P64_DIF_NTT Stage2_P64_DIF_NTT (
    .clk(clk),
    .rstn(rstn),
    .NTT_mode_singal(mode[2] ),
    .enable(step3_done),
    .sel(mode[1]),
    .SC_singal(SC_singal),
    .a_step4_in_para01_00(a_step4_in_para01_00),
    .a_step4_in_para01_01(a_step4_in_para01_01),
    .a_step4_in_para01_02(a_step4_in_para01_02),
    .a_step4_in_para01_03(a_step4_in_para01_03),
    .a_step4_in_para01_04(a_step4_in_para01_04),
    .a_step4_in_para01_05(a_step4_in_para01_05),
    .a_step4_in_para01_06(a_step4_in_para01_06),
    .a_step4_in_para01_07(a_step4_in_para01_07),
    .a_step4_in_para01_08(a_step4_in_para01_08),
    .a_step4_in_para01_09(a_step4_in_para01_09),
    .a_step4_in_para01_10(a_step4_in_para01_10),
    .a_step4_in_para01_11(a_step4_in_para01_11),
    .a_step4_in_para01_12(a_step4_in_para01_12),
    .a_step4_in_para01_13(a_step4_in_para01_13),
    .a_step4_in_para01_14(a_step4_in_para01_14),
    .a_step4_in_para01_15(a_step4_in_para01_15),
    .a_step4_in_para01_16(a_step4_in_para01_16),
    .a_step4_in_para01_17(a_step4_in_para01_17),
    .a_step4_in_para01_18(a_step4_in_para01_18),
    .a_step4_in_para01_19(a_step4_in_para01_19),
    .a_step4_in_para01_20(a_step4_in_para01_20),
    .a_step4_in_para01_21(a_step4_in_para01_21),
    .a_step4_in_para01_22(a_step4_in_para01_22),
    .a_step4_in_para01_23(a_step4_in_para01_23),
    .a_step4_in_para01_24(a_step4_in_para01_24),
    .a_step4_in_para01_25(a_step4_in_para01_25),
    .a_step4_in_para01_26(a_step4_in_para01_26),
    .a_step4_in_para01_27(a_step4_in_para01_27),
    .a_step4_in_para01_28(a_step4_in_para01_28),
    .a_step4_in_para01_29(a_step4_in_para01_29),
    .a_step4_in_para01_30(a_step4_in_para01_30),
    .a_step4_in_para01_31(a_step4_in_para01_31),
    
    
    .b_step4_in_para01_00(b_step4_in_para01_00),
    .b_step4_in_para01_01(b_step4_in_para01_01),
    .b_step4_in_para01_02(b_step4_in_para01_02),
    .b_step4_in_para01_03(b_step4_in_para01_03),
    .b_step4_in_para01_04(b_step4_in_para01_04),
    .b_step4_in_para01_05(b_step4_in_para01_05),
    .b_step4_in_para01_06(b_step4_in_para01_06),
    .b_step4_in_para01_07(b_step4_in_para01_07),
    .b_step4_in_para01_08(b_step4_in_para01_08),
    .b_step4_in_para01_09(b_step4_in_para01_09),
    .b_step4_in_para01_10(b_step4_in_para01_10),
    .b_step4_in_para01_11(b_step4_in_para01_11),
    .b_step4_in_para01_12(b_step4_in_para01_12),
    .b_step4_in_para01_13(b_step4_in_para01_13),
    .b_step4_in_para01_14(b_step4_in_para01_14),
    .b_step4_in_para01_15(b_step4_in_para01_15),
    .b_step4_in_para01_16(b_step4_in_para01_16),
    .b_step4_in_para01_17(b_step4_in_para01_17),
    .b_step4_in_para01_18(b_step4_in_para01_18),
    .b_step4_in_para01_19(b_step4_in_para01_19),
    .b_step4_in_para01_20(b_step4_in_para01_20),
    .b_step4_in_para01_21(b_step4_in_para01_21),
    .b_step4_in_para01_22(b_step4_in_para01_22),
    .b_step4_in_para01_23(b_step4_in_para01_23),
    .b_step4_in_para01_24(b_step4_in_para01_24),
    .b_step4_in_para01_25(b_step4_in_para01_25),
    .b_step4_in_para01_26(b_step4_in_para01_26),
    .b_step4_in_para01_27(b_step4_in_para01_27),
    .b_step4_in_para01_28(b_step4_in_para01_28),
    .b_step4_in_para01_29(b_step4_in_para01_29),
    .b_step4_in_para01_30(b_step4_in_para01_30),
    .b_step4_in_para01_31(b_step4_in_para01_31),
    
    
    .a_step4_out_para01_00(a_step4_out_para01_00),
    .a_step4_out_para01_01(a_step4_out_para01_01),
    .a_step4_out_para01_02(a_step4_out_para01_02),
    .a_step4_out_para01_03(a_step4_out_para01_03),
    .a_step4_out_para01_04(a_step4_out_para01_04),
    .a_step4_out_para01_05(a_step4_out_para01_05),
    .a_step4_out_para01_06(a_step4_out_para01_06),
    .a_step4_out_para01_07(a_step4_out_para01_07),
    .a_step4_out_para01_08(a_step4_out_para01_08),
    .a_step4_out_para01_09(a_step4_out_para01_09),
    .a_step4_out_para01_10(a_step4_out_para01_10),
    .a_step4_out_para01_11(a_step4_out_para01_11),
    .a_step4_out_para01_12(a_step4_out_para01_12),
    .a_step4_out_para01_13(a_step4_out_para01_13),
    .a_step4_out_para01_14(a_step4_out_para01_14),
    .a_step4_out_para01_15(a_step4_out_para01_15),
    .a_step4_out_para01_16(a_step4_out_para01_16),
    .a_step4_out_para01_17(a_step4_out_para01_17),
    .a_step4_out_para01_18(a_step4_out_para01_18),
    .a_step4_out_para01_19(a_step4_out_para01_19),
    .a_step4_out_para01_20(a_step4_out_para01_20),
    .a_step4_out_para01_21(a_step4_out_para01_21),
    .a_step4_out_para01_22(a_step4_out_para01_22),
    .a_step4_out_para01_23(a_step4_out_para01_23),
    .a_step4_out_para01_24(a_step4_out_para01_24),
    .a_step4_out_para01_25(a_step4_out_para01_25),
    .a_step4_out_para01_26(a_step4_out_para01_26),
    .a_step4_out_para01_27(a_step4_out_para01_27),
    .a_step4_out_para01_28(a_step4_out_para01_28),
    .a_step4_out_para01_29(a_step4_out_para01_29),
    .a_step4_out_para01_30(a_step4_out_para01_30),
    .a_step4_out_para01_31(a_step4_out_para01_31),
    
    
    .b_step4_out_para01_00(b_step4_out_para01_00),
    .b_step4_out_para01_01(b_step4_out_para01_01),
    .b_step4_out_para01_02(b_step4_out_para01_02),
    .b_step4_out_para01_03(b_step4_out_para01_03),
    .b_step4_out_para01_04(b_step4_out_para01_04),
    .b_step4_out_para01_05(b_step4_out_para01_05),
    .b_step4_out_para01_06(b_step4_out_para01_06),
    .b_step4_out_para01_07(b_step4_out_para01_07),
    .b_step4_out_para01_08(b_step4_out_para01_08),
    .b_step4_out_para01_09(b_step4_out_para01_09),
    .b_step4_out_para01_10(b_step4_out_para01_10),
    .b_step4_out_para01_11(b_step4_out_para01_11),
    .b_step4_out_para01_12(b_step4_out_para01_12),
    .b_step4_out_para01_13(b_step4_out_para01_13),
    .b_step4_out_para01_14(b_step4_out_para01_14),
    .b_step4_out_para01_15(b_step4_out_para01_15),
    .b_step4_out_para01_16(b_step4_out_para01_16),
    .b_step4_out_para01_17(b_step4_out_para01_17),
    .b_step4_out_para01_18(b_step4_out_para01_18),
    .b_step4_out_para01_19(b_step4_out_para01_19),
    .b_step4_out_para01_20(b_step4_out_para01_20),
    .b_step4_out_para01_21(b_step4_out_para01_21),
    .b_step4_out_para01_22(b_step4_out_para01_22),
    .b_step4_out_para01_23(b_step4_out_para01_23),
    .b_step4_out_para01_24(b_step4_out_para01_24),
    .b_step4_out_para01_25(b_step4_out_para01_25),
    .b_step4_out_para01_26(b_step4_out_para01_26),
    .b_step4_out_para01_27(b_step4_out_para01_27),
    .b_step4_out_para01_28(b_step4_out_para01_28),
    .b_step4_out_para01_29(b_step4_out_para01_29),
    .b_step4_out_para01_30(b_step4_out_para01_30),
    .b_step4_out_para01_31(b_step4_out_para01_31),
    
    
    .step4_done(step4_done),
    .step4_done_backup(step4_done_backup)
);

    
    
 wire  stage2_tw_en;
      
 //assign stage2_tw_en = step4_done_backup1 & step4_done_backup2 & step4_done_backup3 & step4_done_backup4 ;

 assign stage2_tw_en = step4_done_backup;



//reg stage2_tw_en_d1;
//reg step5_en;   // 第二�??
wire step5_en;   // 第二

assign step5_en = step4_done ;
                    

assign a_step5_in_para01_00  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_00: a_step4_out_para01_00) : 0 ;
assign b_step5_in_para01_00  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_00: b_step4_out_para01_00) : 0 ;
assign a_step5_in_para01_16  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_16: a_step4_out_para01_01) : 0 ;
assign b_step5_in_para01_16  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_16: b_step4_out_para01_01) : 0 ;
assign a_step5_in_para01_08  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_01: a_step4_out_para01_02) : 0 ;
assign b_step5_in_para01_08  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_01: b_step4_out_para01_02) : 0 ;
assign a_step5_in_para01_24  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_17: a_step4_out_para01_03) : 0 ;
assign b_step5_in_para01_24  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_17: b_step4_out_para01_03) : 0 ;
assign a_step5_in_para01_04  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_02: a_step4_out_para01_04) : 0 ;
assign b_step5_in_para01_04  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_02: b_step4_out_para01_04) : 0 ;
assign a_step5_in_para01_20  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_18: a_step4_out_para01_05) : 0 ;
assign b_step5_in_para01_20  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_18: b_step4_out_para01_05) : 0 ;
assign a_step5_in_para01_12  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_03: a_step4_out_para01_06) : 0 ;
assign b_step5_in_para01_12  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_03: b_step4_out_para01_06) : 0 ;
assign a_step5_in_para01_28  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_19: a_step4_out_para01_07) : 0 ;
assign b_step5_in_para01_28  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_19: b_step4_out_para01_07) : 0 ;
assign a_step5_in_para01_02  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_04: a_step4_out_para01_08) : 0 ;
assign b_step5_in_para01_02  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_04: b_step4_out_para01_08) : 0 ;
assign a_step5_in_para01_18  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_20: a_step4_out_para01_09) : 0 ;
assign b_step5_in_para01_18  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_20: b_step4_out_para01_09) : 0 ;
assign a_step5_in_para01_10  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_05: a_step4_out_para01_10) : 0 ;
assign b_step5_in_para01_10  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_05: b_step4_out_para01_10) : 0 ;
assign a_step5_in_para01_26  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_21: a_step4_out_para01_11) : 0 ;
assign b_step5_in_para01_26  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_21: b_step4_out_para01_11) : 0 ;
assign a_step5_in_para01_06  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_06: a_step4_out_para01_12) : 0 ;
assign b_step5_in_para01_06  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_06: b_step4_out_para01_12) : 0 ;
assign a_step5_in_para01_22  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_22: a_step4_out_para01_13) : 0 ;
assign b_step5_in_para01_22  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_22: b_step4_out_para01_13) : 0 ;
assign a_step5_in_para01_14  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_07: a_step4_out_para01_14) : 0 ;
assign b_step5_in_para01_14  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_07: b_step4_out_para01_14) : 0 ;
assign a_step5_in_para01_30  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_23: a_step4_out_para01_15) : 0 ;
assign b_step5_in_para01_30  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_23: b_step4_out_para01_15) : 0 ;
assign a_step5_in_para01_01  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_08: a_step4_out_para01_16) : 0 ;
assign b_step5_in_para01_01  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_08: b_step4_out_para01_16) : 0 ;
assign a_step5_in_para01_17  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_24: a_step4_out_para01_17) : 0 ;
assign b_step5_in_para01_17  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_24: b_step4_out_para01_17) : 0 ;
assign a_step5_in_para01_09  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_09: a_step4_out_para01_18) : 0 ;
assign b_step5_in_para01_09  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_09: b_step4_out_para01_18) : 0 ;
assign a_step5_in_para01_25  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_25: a_step4_out_para01_19) : 0 ;
assign b_step5_in_para01_25  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_25: b_step4_out_para01_19) : 0 ;
assign a_step5_in_para01_05  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_10: a_step4_out_para01_20) : 0 ;
assign b_step5_in_para01_05  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_10: b_step4_out_para01_20) : 0 ;
assign a_step5_in_para01_21  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_26: a_step4_out_para01_21) : 0 ;
assign b_step5_in_para01_21  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_26: b_step4_out_para01_21) : 0 ;
assign a_step5_in_para01_13  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_11: a_step4_out_para01_22) : 0 ;
assign b_step5_in_para01_13  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_11: b_step4_out_para01_22) : 0 ;
assign a_step5_in_para01_29  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_27: a_step4_out_para01_23) : 0 ;
assign b_step5_in_para01_29  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_27: b_step4_out_para01_23) : 0 ;
assign a_step5_in_para01_03  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_12: a_step4_out_para01_24) : 0 ;
assign b_step5_in_para01_03  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_12: b_step4_out_para01_24) : 0 ;
assign a_step5_in_para01_19  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_28: a_step4_out_para01_25) : 0 ;
assign b_step5_in_para01_19  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_28: b_step4_out_para01_25) : 0 ;
assign a_step5_in_para01_11  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_13: a_step4_out_para01_26) : 0 ;
assign b_step5_in_para01_11  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_13: b_step4_out_para01_26) : 0 ;
assign a_step5_in_para01_27  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_29: a_step4_out_para01_27) : 0 ;
assign b_step5_in_para01_27  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_29: b_step4_out_para01_27) : 0 ;
assign a_step5_in_para01_07  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_14: a_step4_out_para01_28) : 0 ;
assign b_step5_in_para01_07  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_14: b_step4_out_para01_28) : 0 ;
assign a_step5_in_para01_23  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_30: a_step4_out_para01_29) : 0 ;
assign b_step5_in_para01_23  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_30: b_step4_out_para01_29) : 0 ;
assign a_step5_in_para01_15  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_15: a_step4_out_para01_30) : 0 ;
assign b_step5_in_para01_15  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_15: b_step4_out_para01_30) : 0 ;
assign a_step5_in_para01_31  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? a_step4_out_para01_31: a_step4_out_para01_31) : 0 ;
assign b_step5_in_para01_31  =  (step5_en == 1) ? ((mode[1:0] == 2'b01) ? b_step4_out_para01_31: b_step4_out_para01_31) : 0 ;






  
Stage2_ModMul Stage2_ModMul (
    .clk          (clk),
    .rstn         (rstn),
    .stage2_tw_en (stage2_tw_en),
    .step5_en     (step5_en),
    .SC_singal(SC_singal),
    .a_step5_in_para01_00 (a_step5_in_para01_00),
    .a_step5_in_para01_01 (a_step5_in_para01_01),
    .a_step5_in_para01_02 (a_step5_in_para01_02),
    .a_step5_in_para01_03 (a_step5_in_para01_03),
    .a_step5_in_para01_04 (a_step5_in_para01_04),
    .a_step5_in_para01_05 (a_step5_in_para01_05),
    .a_step5_in_para01_06 (a_step5_in_para01_06),
    .a_step5_in_para01_07 (a_step5_in_para01_07),
    .a_step5_in_para01_08 (a_step5_in_para01_08),
    .a_step5_in_para01_09 (a_step5_in_para01_09),
    .a_step5_in_para01_10 (a_step5_in_para01_10),
    .a_step5_in_para01_11 (a_step5_in_para01_11),
    .a_step5_in_para01_12 (a_step5_in_para01_12),
    .a_step5_in_para01_13 (a_step5_in_para01_13),
    .a_step5_in_para01_14 (a_step5_in_para01_14),
    .a_step5_in_para01_15 (a_step5_in_para01_15),
    .a_step5_in_para01_16 (a_step5_in_para01_16),
    .a_step5_in_para01_17 (a_step5_in_para01_17),
    .a_step5_in_para01_18 (a_step5_in_para01_18),
    .a_step5_in_para01_19 (a_step5_in_para01_19),
    .a_step5_in_para01_20 (a_step5_in_para01_20),
    .a_step5_in_para01_21 (a_step5_in_para01_21),
    .a_step5_in_para01_22 (a_step5_in_para01_22),
    .a_step5_in_para01_23 (a_step5_in_para01_23),
    .a_step5_in_para01_24 (a_step5_in_para01_24),
    .a_step5_in_para01_25 (a_step5_in_para01_25),
    .a_step5_in_para01_26 (a_step5_in_para01_26),
    .a_step5_in_para01_27 (a_step5_in_para01_27),
    .a_step5_in_para01_28 (a_step5_in_para01_28),
    .a_step5_in_para01_29 (a_step5_in_para01_29),
    .a_step5_in_para01_30 (a_step5_in_para01_30),
    .a_step5_in_para01_31 (a_step5_in_para01_31),
   
    .b_step5_in_para01_00 (b_step5_in_para01_00),
    .b_step5_in_para01_01 (b_step5_in_para01_01),
    .b_step5_in_para01_02 (b_step5_in_para01_02),
    .b_step5_in_para01_03 (b_step5_in_para01_03),
    .b_step5_in_para01_04 (b_step5_in_para01_04),
    .b_step5_in_para01_05 (b_step5_in_para01_05),
    .b_step5_in_para01_06 (b_step5_in_para01_06),
    .b_step5_in_para01_07 (b_step5_in_para01_07),
    .b_step5_in_para01_08 (b_step5_in_para01_08),
    .b_step5_in_para01_09 (b_step5_in_para01_09),
    .b_step5_in_para01_10 (b_step5_in_para01_10),
    .b_step5_in_para01_11 (b_step5_in_para01_11),
    .b_step5_in_para01_12 (b_step5_in_para01_12),
    .b_step5_in_para01_13 (b_step5_in_para01_13),
    .b_step5_in_para01_14 (b_step5_in_para01_14),
    .b_step5_in_para01_15 (b_step5_in_para01_15),
    .b_step5_in_para01_16 (b_step5_in_para01_16),
    .b_step5_in_para01_17 (b_step5_in_para01_17),
    .b_step5_in_para01_18 (b_step5_in_para01_18),
    .b_step5_in_para01_19 (b_step5_in_para01_19),
    .b_step5_in_para01_20 (b_step5_in_para01_20),
    .b_step5_in_para01_21 (b_step5_in_para01_21),
    .b_step5_in_para01_22 (b_step5_in_para01_22),
    .b_step5_in_para01_23 (b_step5_in_para01_23),
    .b_step5_in_para01_24 (b_step5_in_para01_24),
    .b_step5_in_para01_25 (b_step5_in_para01_25),
    .b_step5_in_para01_26 (b_step5_in_para01_26),
    .b_step5_in_para01_27 (b_step5_in_para01_27),
    .b_step5_in_para01_28 (b_step5_in_para01_28),
    .b_step5_in_para01_29 (b_step5_in_para01_29),
    .b_step5_in_para01_30 (b_step5_in_para01_30),
    .b_step5_in_para01_31 (b_step5_in_para01_31),
    
    
    .a_step5_out_para01_00 (a_step5_out_para01_00),
    .a_step5_out_para01_01 (a_step5_out_para01_01),
    .a_step5_out_para01_02 (a_step5_out_para01_02),
    .a_step5_out_para01_03 (a_step5_out_para01_03),
    .a_step5_out_para01_04 (a_step5_out_para01_04),
    .a_step5_out_para01_05 (a_step5_out_para01_05),
    .a_step5_out_para01_06 (a_step5_out_para01_06),
    .a_step5_out_para01_07 (a_step5_out_para01_07),
    .a_step5_out_para01_08 (a_step5_out_para01_08),
    .a_step5_out_para01_09 (a_step5_out_para01_09),
    .a_step5_out_para01_10 (a_step5_out_para01_10),
    .a_step5_out_para01_11 (a_step5_out_para01_11),
    .a_step5_out_para01_12 (a_step5_out_para01_12),
    .a_step5_out_para01_13 (a_step5_out_para01_13),
    .a_step5_out_para01_14 (a_step5_out_para01_14),
    .a_step5_out_para01_15 (a_step5_out_para01_15),
    .a_step5_out_para01_16 (a_step5_out_para01_16),
    .a_step5_out_para01_17 (a_step5_out_para01_17),
    .a_step5_out_para01_18 (a_step5_out_para01_18),
    .a_step5_out_para01_19 (a_step5_out_para01_19),
    .a_step5_out_para01_20 (a_step5_out_para01_20),
    .a_step5_out_para01_21 (a_step5_out_para01_21),
    .a_step5_out_para01_22 (a_step5_out_para01_22),
    .a_step5_out_para01_23 (a_step5_out_para01_23),
    .a_step5_out_para01_24 (a_step5_out_para01_24),
    .a_step5_out_para01_25 (a_step5_out_para01_25),
    .a_step5_out_para01_26 (a_step5_out_para01_26),
    .a_step5_out_para01_27 (a_step5_out_para01_27),
    .a_step5_out_para01_28 (a_step5_out_para01_28),
    .a_step5_out_para01_29 (a_step5_out_para01_29),
    .a_step5_out_para01_30 (a_step5_out_para01_30),
    .a_step5_out_para01_31 (a_step5_out_para01_31),
    

    .b_step5_out_para01_00 (b_step5_out_para01_00),
    .b_step5_out_para01_01 (b_step5_out_para01_01),
    .b_step5_out_para01_02 (b_step5_out_para01_02),
    .b_step5_out_para01_03 (b_step5_out_para01_03),
    .b_step5_out_para01_04 (b_step5_out_para01_04),
    .b_step5_out_para01_05 (b_step5_out_para01_05),
    .b_step5_out_para01_06 (b_step5_out_para01_06),
    .b_step5_out_para01_07 (b_step5_out_para01_07),
    .b_step5_out_para01_08 (b_step5_out_para01_08),
    .b_step5_out_para01_09 (b_step5_out_para01_09),
    .b_step5_out_para01_10 (b_step5_out_para01_10),
    .b_step5_out_para01_11 (b_step5_out_para01_11),
    .b_step5_out_para01_12 (b_step5_out_para01_12),
    .b_step5_out_para01_13 (b_step5_out_para01_13),
    .b_step5_out_para01_14 (b_step5_out_para01_14),
    .b_step5_out_para01_15 (b_step5_out_para01_15),
    .b_step5_out_para01_16 (b_step5_out_para01_16),
    .b_step5_out_para01_17 (b_step5_out_para01_17),
    .b_step5_out_para01_18 (b_step5_out_para01_18),
    .b_step5_out_para01_19 (b_step5_out_para01_19),
    .b_step5_out_para01_20 (b_step5_out_para01_20),
    .b_step5_out_para01_21 (b_step5_out_para01_21),
    .b_step5_out_para01_22 (b_step5_out_para01_22),
    .b_step5_out_para01_23 (b_step5_out_para01_23),
    .b_step5_out_para01_24 (b_step5_out_para01_24),
    .b_step5_out_para01_25 (b_step5_out_para01_25),
    .b_step5_out_para01_26 (b_step5_out_para01_26),
    .b_step5_out_para01_27 (b_step5_out_para01_27),
    .b_step5_out_para01_28 (b_step5_out_para01_28),
    .b_step5_out_para01_29 (b_step5_out_para01_29),
    .b_step5_out_para01_30 (b_step5_out_para01_30),
    .b_step5_out_para01_31 (b_step5_out_para01_31),
    
    
  
    .step5_done   (step5_done)
);


assign stage2_wr_enable = step5_done ;

//assign stage2_wr_enable = step5_done1 & step5_done2 & step5_done3 & step5_done4 ;
//&
//                   step5_done5 & step5_done6 & step5_done7 & step5_done8 ;

// 写入控制

//step 6
assign data_step6_in_para01_00 = a_step5_out_para01_00;
assign data_step6_in_para01_01 = a_step5_out_para01_01;
assign data_step6_in_para01_02 = a_step5_out_para01_02;
assign data_step6_in_para01_03 = a_step5_out_para01_03;
assign data_step6_in_para01_04 = a_step5_out_para01_04;
assign data_step6_in_para01_05 = a_step5_out_para01_05;
assign data_step6_in_para01_06 = a_step5_out_para01_06;
assign data_step6_in_para01_07 = a_step5_out_para01_07;
assign data_step6_in_para01_08 = a_step5_out_para01_08;
assign data_step6_in_para01_09 = a_step5_out_para01_09;
assign data_step6_in_para01_10 = a_step5_out_para01_10;
assign data_step6_in_para01_11 = a_step5_out_para01_11;
assign data_step6_in_para01_12 = a_step5_out_para01_12;
assign data_step6_in_para01_13 = a_step5_out_para01_13;
assign data_step6_in_para01_14 = a_step5_out_para01_14;
assign data_step6_in_para01_15 = a_step5_out_para01_15;
assign data_step6_in_para01_16 = a_step5_out_para01_16;
assign data_step6_in_para01_17 = a_step5_out_para01_17;
assign data_step6_in_para01_18 = a_step5_out_para01_18;
assign data_step6_in_para01_19 = a_step5_out_para01_19;
assign data_step6_in_para01_20 = a_step5_out_para01_20;
assign data_step6_in_para01_21 = a_step5_out_para01_21;
assign data_step6_in_para01_22 = a_step5_out_para01_22;
assign data_step6_in_para01_23 = a_step5_out_para01_23;
assign data_step6_in_para01_24 = a_step5_out_para01_24;
assign data_step6_in_para01_25 = a_step5_out_para01_25;
assign data_step6_in_para01_26 = a_step5_out_para01_26;
assign data_step6_in_para01_27 = a_step5_out_para01_27;
assign data_step6_in_para01_28 = a_step5_out_para01_28;
assign data_step6_in_para01_29 = a_step5_out_para01_29;
assign data_step6_in_para01_30 = a_step5_out_para01_30;
assign data_step6_in_para01_31 = a_step5_out_para01_31;
assign data_step6_in_para01_32 = b_step5_out_para01_00;
assign data_step6_in_para01_33 = b_step5_out_para01_01;
assign data_step6_in_para01_34 = b_step5_out_para01_02;
assign data_step6_in_para01_35 = b_step5_out_para01_03;
assign data_step6_in_para01_36 = b_step5_out_para01_04;
assign data_step6_in_para01_37 = b_step5_out_para01_05;
assign data_step6_in_para01_38 = b_step5_out_para01_06;
assign data_step6_in_para01_39 = b_step5_out_para01_07;
assign data_step6_in_para01_40 = b_step5_out_para01_08;
assign data_step6_in_para01_41 = b_step5_out_para01_09;
assign data_step6_in_para01_42 = b_step5_out_para01_10;
assign data_step6_in_para01_43 = b_step5_out_para01_11;
assign data_step6_in_para01_44 = b_step5_out_para01_12;
assign data_step6_in_para01_45 = b_step5_out_para01_13;
assign data_step6_in_para01_46 = b_step5_out_para01_14;
assign data_step6_in_para01_47 = b_step5_out_para01_15;
assign data_step6_in_para01_48 = b_step5_out_para01_16;
assign data_step6_in_para01_49 = b_step5_out_para01_17;
assign data_step6_in_para01_50 = b_step5_out_para01_18;
assign data_step6_in_para01_51 = b_step5_out_para01_19;
assign data_step6_in_para01_52 = b_step5_out_para01_20;
assign data_step6_in_para01_53 = b_step5_out_para01_21;
assign data_step6_in_para01_54 = b_step5_out_para01_22;
assign data_step6_in_para01_55 = b_step5_out_para01_23;
assign data_step6_in_para01_56 = b_step5_out_para01_24;
assign data_step6_in_para01_57 = b_step5_out_para01_25;
assign data_step6_in_para01_58 = b_step5_out_para01_26;
assign data_step6_in_para01_59 = b_step5_out_para01_27;
assign data_step6_in_para01_60 = b_step5_out_para01_28;
assign data_step6_in_para01_61 = b_step5_out_para01_29;
assign data_step6_in_para01_62 = b_step5_out_para01_30;
assign data_step6_in_para01_63 = b_step5_out_para01_31;



  
Stage2_Transpose Stage2_Transpose (
    .clk             (clk),
    .rstn            (rstn),
    .stage2_wr_enable(stage2_wr_enable),
    .data_step6_in_para01_00(data_step6_in_para01_00),
    .data_step6_in_para01_01(data_step6_in_para01_01),
    .data_step6_in_para01_02(data_step6_in_para01_02),
    .data_step6_in_para01_03(data_step6_in_para01_03),
    .data_step6_in_para01_04(data_step6_in_para01_04),
    .data_step6_in_para01_05(data_step6_in_para01_05),
    .data_step6_in_para01_06(data_step6_in_para01_06),
    .data_step6_in_para01_07(data_step6_in_para01_07),
    .data_step6_in_para01_08(data_step6_in_para01_08),
    .data_step6_in_para01_09(data_step6_in_para01_09),
    .data_step6_in_para01_10(data_step6_in_para01_10),
    .data_step6_in_para01_11(data_step6_in_para01_11),
    .data_step6_in_para01_12(data_step6_in_para01_12),
    .data_step6_in_para01_13(data_step6_in_para01_13),
    .data_step6_in_para01_14(data_step6_in_para01_14),
    .data_step6_in_para01_15(data_step6_in_para01_15),
    .data_step6_in_para01_16(data_step6_in_para01_16),
    .data_step6_in_para01_17(data_step6_in_para01_17),
    .data_step6_in_para01_18(data_step6_in_para01_18),
    .data_step6_in_para01_19(data_step6_in_para01_19),
    .data_step6_in_para01_20(data_step6_in_para01_20),
    .data_step6_in_para01_21(data_step6_in_para01_21),
    .data_step6_in_para01_22(data_step6_in_para01_22),
    .data_step6_in_para01_23(data_step6_in_para01_23),
    .data_step6_in_para01_24(data_step6_in_para01_24),
    .data_step6_in_para01_25(data_step6_in_para01_25),
    .data_step6_in_para01_26(data_step6_in_para01_26),
    .data_step6_in_para01_27(data_step6_in_para01_27),
    .data_step6_in_para01_28(data_step6_in_para01_28),
    .data_step6_in_para01_29(data_step6_in_para01_29),
    .data_step6_in_para01_30(data_step6_in_para01_30),
    .data_step6_in_para01_31(data_step6_in_para01_31),
    .data_step6_in_para01_32(data_step6_in_para01_32),
    .data_step6_in_para01_33(data_step6_in_para01_33),
    .data_step6_in_para01_34(data_step6_in_para01_34),
    .data_step6_in_para01_35(data_step6_in_para01_35),
    .data_step6_in_para01_36(data_step6_in_para01_36),
    .data_step6_in_para01_37(data_step6_in_para01_37),
    .data_step6_in_para01_38(data_step6_in_para01_38),
    .data_step6_in_para01_39(data_step6_in_para01_39),
    .data_step6_in_para01_40(data_step6_in_para01_40),
    .data_step6_in_para01_41(data_step6_in_para01_41),
    .data_step6_in_para01_42(data_step6_in_para01_42),
    .data_step6_in_para01_43(data_step6_in_para01_43),
    .data_step6_in_para01_44(data_step6_in_para01_44),
    .data_step6_in_para01_45(data_step6_in_para01_45),
    .data_step6_in_para01_46(data_step6_in_para01_46),
    .data_step6_in_para01_47(data_step6_in_para01_47),
    .data_step6_in_para01_48(data_step6_in_para01_48),
    .data_step6_in_para01_49(data_step6_in_para01_49),
    .data_step6_in_para01_50(data_step6_in_para01_50),
    .data_step6_in_para01_51(data_step6_in_para01_51),
    .data_step6_in_para01_52(data_step6_in_para01_52),
    .data_step6_in_para01_53(data_step6_in_para01_53),
    .data_step6_in_para01_54(data_step6_in_para01_54),
    .data_step6_in_para01_55(data_step6_in_para01_55),
    .data_step6_in_para01_56(data_step6_in_para01_56),
    .data_step6_in_para01_57(data_step6_in_para01_57),
    .data_step6_in_para01_58(data_step6_in_para01_58),
    .data_step6_in_para01_59(data_step6_in_para01_59),
    .data_step6_in_para01_60(data_step6_in_para01_60),
    .data_step6_in_para01_61(data_step6_in_para01_61),
    .data_step6_in_para01_62(data_step6_in_para01_62),
    .data_step6_in_para01_63(data_step6_in_para01_63),
   
    .data_step6_out_para01_00(data_step6_out_para01_00),
    .data_step6_out_para01_01(data_step6_out_para01_01),
    .data_step6_out_para01_02(data_step6_out_para01_02),
    .data_step6_out_para01_03(data_step6_out_para01_03),
    .data_step6_out_para01_04(data_step6_out_para01_04),
    .data_step6_out_para01_05(data_step6_out_para01_05),
    .data_step6_out_para01_06(data_step6_out_para01_06),
    .data_step6_out_para01_07(data_step6_out_para01_07),
    .data_step6_out_para01_08(data_step6_out_para01_08),
    .data_step6_out_para01_09(data_step6_out_para01_09),
    .data_step6_out_para01_10(data_step6_out_para01_10),
    .data_step6_out_para01_11(data_step6_out_para01_11),
    .data_step6_out_para01_12(data_step6_out_para01_12),
    .data_step6_out_para01_13(data_step6_out_para01_13),
    .data_step6_out_para01_14(data_step6_out_para01_14),
    .data_step6_out_para01_15(data_step6_out_para01_15),
    .data_step6_out_para02_00(data_step6_out_para02_00),
    .data_step6_out_para02_01(data_step6_out_para02_01),
    .data_step6_out_para02_02(data_step6_out_para02_02),
    .data_step6_out_para02_03(data_step6_out_para02_03),
    .data_step6_out_para02_04(data_step6_out_para02_04),
    .data_step6_out_para02_05(data_step6_out_para02_05),
    .data_step6_out_para02_06(data_step6_out_para02_06),
    .data_step6_out_para02_07(data_step6_out_para02_07),
    .data_step6_out_para02_08(data_step6_out_para02_08),
    .data_step6_out_para02_09(data_step6_out_para02_09),
    .data_step6_out_para02_10(data_step6_out_para02_10),
    .data_step6_out_para02_11(data_step6_out_para02_11),
    .data_step6_out_para02_12(data_step6_out_para02_12),
    .data_step6_out_para02_13(data_step6_out_para02_13),
    .data_step6_out_para02_14(data_step6_out_para02_14),
    .data_step6_out_para02_15(data_step6_out_para02_15),
    .data_step6_out_para03_00(data_step6_out_para03_00),
    .data_step6_out_para03_01(data_step6_out_para03_01),
    .data_step6_out_para03_02(data_step6_out_para03_02),
    .data_step6_out_para03_03(data_step6_out_para03_03),
    .data_step6_out_para03_04(data_step6_out_para03_04),
    .data_step6_out_para03_05(data_step6_out_para03_05),
    .data_step6_out_para03_06(data_step6_out_para03_06),
    .data_step6_out_para03_07(data_step6_out_para03_07),
    .data_step6_out_para03_08(data_step6_out_para03_08),
    .data_step6_out_para03_09(data_step6_out_para03_09),
    .data_step6_out_para03_10(data_step6_out_para03_10),
    .data_step6_out_para03_11(data_step6_out_para03_11),
    .data_step6_out_para03_12(data_step6_out_para03_12),
    .data_step6_out_para03_13(data_step6_out_para03_13),
    .data_step6_out_para03_14(data_step6_out_para03_14),
    .data_step6_out_para03_15(data_step6_out_para03_15),
    .data_step6_out_para04_00(data_step6_out_para04_00),
    .data_step6_out_para04_01(data_step6_out_para04_01),
    .data_step6_out_para04_02(data_step6_out_para04_02),
    .data_step6_out_para04_03(data_step6_out_para04_03),
    .data_step6_out_para04_04(data_step6_out_para04_04),
    .data_step6_out_para04_05(data_step6_out_para04_05),
    .data_step6_out_para04_06(data_step6_out_para04_06),
    .data_step6_out_para04_07(data_step6_out_para04_07),
    .data_step6_out_para04_08(data_step6_out_para04_08),
    .data_step6_out_para04_09(data_step6_out_para04_09),
    .data_step6_out_para04_10(data_step6_out_para04_10),
    .data_step6_out_para04_11(data_step6_out_para04_11),
    .data_step6_out_para04_12(data_step6_out_para04_12),
    .data_step6_out_para04_13(data_step6_out_para04_13),
    .data_step6_out_para04_14(data_step6_out_para04_14),
    .data_step6_out_para04_15(data_step6_out_para04_15),
 
    .step6_done(step6_done)
);





assign a_step7_in_para01_00 = data_step6_out_para01_00;
assign a_step7_in_para01_01 = data_step6_out_para01_01;
assign a_step7_in_para01_02 = data_step6_out_para01_02;
assign a_step7_in_para01_03 = data_step6_out_para01_03;
assign a_step7_in_para01_04 = data_step6_out_para01_04;
assign a_step7_in_para01_05 = data_step6_out_para01_05;
assign a_step7_in_para01_06 = data_step6_out_para01_06;
assign a_step7_in_para01_07 = data_step6_out_para01_07;
assign b_step7_in_para01_00 = data_step6_out_para01_08;
assign b_step7_in_para01_01 = data_step6_out_para01_09;
assign b_step7_in_para01_02 = data_step6_out_para01_10;
assign b_step7_in_para01_03 = data_step6_out_para01_11;
assign b_step7_in_para01_04 = data_step6_out_para01_12;
assign b_step7_in_para01_05 = data_step6_out_para01_13;
assign b_step7_in_para01_06 = data_step6_out_para01_14;
assign b_step7_in_para01_07 = data_step6_out_para01_15;
assign a_step7_in_para02_00 = data_step6_out_para02_00;
assign a_step7_in_para02_01 = data_step6_out_para02_01;
assign a_step7_in_para02_02 = data_step6_out_para02_02;
assign a_step7_in_para02_03 = data_step6_out_para02_03;
assign a_step7_in_para02_04 = data_step6_out_para02_04;
assign a_step7_in_para02_05 = data_step6_out_para02_05;
assign a_step7_in_para02_06 = data_step6_out_para02_06;
assign a_step7_in_para02_07 = data_step6_out_para02_07;
assign b_step7_in_para02_00 = data_step6_out_para02_08;
assign b_step7_in_para02_01 = data_step6_out_para02_09;
assign b_step7_in_para02_02 = data_step6_out_para02_10;
assign b_step7_in_para02_03 = data_step6_out_para02_11;
assign b_step7_in_para02_04 = data_step6_out_para02_12;
assign b_step7_in_para02_05 = data_step6_out_para02_13;
assign b_step7_in_para02_06 = data_step6_out_para02_14;
assign b_step7_in_para02_07 = data_step6_out_para02_15;
assign a_step7_in_para03_00 = data_step6_out_para03_00;
assign a_step7_in_para03_01 = data_step6_out_para03_01;
assign a_step7_in_para03_02 = data_step6_out_para03_02;
assign a_step7_in_para03_03 = data_step6_out_para03_03;
assign a_step7_in_para03_04 = data_step6_out_para03_04;
assign a_step7_in_para03_05 = data_step6_out_para03_05;
assign a_step7_in_para03_06 = data_step6_out_para03_06;
assign a_step7_in_para03_07 = data_step6_out_para03_07;
assign b_step7_in_para03_00 = data_step6_out_para03_08;
assign b_step7_in_para03_01 = data_step6_out_para03_09;
assign b_step7_in_para03_02 = data_step6_out_para03_10;
assign b_step7_in_para03_03 = data_step6_out_para03_11;
assign b_step7_in_para03_04 = data_step6_out_para03_12;
assign b_step7_in_para03_05 = data_step6_out_para03_13;
assign b_step7_in_para03_06 = data_step6_out_para03_14;
assign b_step7_in_para03_07 = data_step6_out_para03_15;
assign a_step7_in_para04_00 = data_step6_out_para04_00;
assign a_step7_in_para04_01 = data_step6_out_para04_01;
assign a_step7_in_para04_02 = data_step6_out_para04_02;
assign a_step7_in_para04_03 = data_step6_out_para04_03;
assign a_step7_in_para04_04 = data_step6_out_para04_04;
assign a_step7_in_para04_05 = data_step6_out_para04_05;
assign a_step7_in_para04_06 = data_step6_out_para04_06;
assign a_step7_in_para04_07 = data_step6_out_para04_07;
assign b_step7_in_para04_00 = data_step6_out_para04_08;
assign b_step7_in_para04_01 = data_step6_out_para04_09;
assign b_step7_in_para04_02 = data_step6_out_para04_10;
assign b_step7_in_para04_03 = data_step6_out_para04_11;
assign b_step7_in_para04_04 = data_step6_out_para04_12;
assign b_step7_in_para04_05 = data_step6_out_para04_13;
assign b_step7_in_para04_06 = data_step6_out_para04_14;
assign b_step7_in_para04_07 = data_step6_out_para04_15;





  
Stage3_P16_DIF_NTT Stage3_P16_DIF_NTT (
    .clk   (clk),
    .rstn  (rstn),
    .NTT_mode_singal(mode[2] ),
    .enable(step6_done),
    .SC_singal(SC_singal),
    .a_step7_in_para01_00(a_step7_in_para01_00),
    .a_step7_in_para01_01(a_step7_in_para01_01),
    .a_step7_in_para01_02(a_step7_in_para01_02),
    .a_step7_in_para01_03(a_step7_in_para01_03),
    .a_step7_in_para01_04(a_step7_in_para01_04),
    .a_step7_in_para01_05(a_step7_in_para01_05),
    .a_step7_in_para01_06(a_step7_in_para01_06),
    .a_step7_in_para01_07(a_step7_in_para01_07),
    .a_step7_in_para02_00(a_step7_in_para02_00),
    .a_step7_in_para02_01(a_step7_in_para02_01),
    .a_step7_in_para02_02(a_step7_in_para02_02),
    .a_step7_in_para02_03(a_step7_in_para02_03),
    .a_step7_in_para02_04(a_step7_in_para02_04),
    .a_step7_in_para02_05(a_step7_in_para02_05),
    .a_step7_in_para02_06(a_step7_in_para02_06),
    .a_step7_in_para02_07(a_step7_in_para02_07),
    .a_step7_in_para03_00(a_step7_in_para03_00),
    .a_step7_in_para03_01(a_step7_in_para03_01),
    .a_step7_in_para03_02(a_step7_in_para03_02),
    .a_step7_in_para03_03(a_step7_in_para03_03),
    .a_step7_in_para03_04(a_step7_in_para03_04),
    .a_step7_in_para03_05(a_step7_in_para03_05),
    .a_step7_in_para03_06(a_step7_in_para03_06),
    .a_step7_in_para03_07(a_step7_in_para03_07),
    .a_step7_in_para04_00(a_step7_in_para04_00),
    .a_step7_in_para04_01(a_step7_in_para04_01),
    .a_step7_in_para04_02(a_step7_in_para04_02),
    .a_step7_in_para04_03(a_step7_in_para04_03),
    .a_step7_in_para04_04(a_step7_in_para04_04),
    .a_step7_in_para04_05(a_step7_in_para04_05),
    .a_step7_in_para04_06(a_step7_in_para04_06),
    .a_step7_in_para04_07(a_step7_in_para04_07),
  
    .b_step7_in_para01_00(b_step7_in_para01_00),
    .b_step7_in_para01_01(b_step7_in_para01_01),
    .b_step7_in_para01_02(b_step7_in_para01_02),
    .b_step7_in_para01_03(b_step7_in_para01_03),
    .b_step7_in_para01_04(b_step7_in_para01_04),
    .b_step7_in_para01_05(b_step7_in_para01_05),
    .b_step7_in_para01_06(b_step7_in_para01_06),
    .b_step7_in_para01_07(b_step7_in_para01_07),
    .b_step7_in_para02_00(b_step7_in_para02_00),
    .b_step7_in_para02_01(b_step7_in_para02_01),
    .b_step7_in_para02_02(b_step7_in_para02_02),
    .b_step7_in_para02_03(b_step7_in_para02_03),
    .b_step7_in_para02_04(b_step7_in_para02_04),
    .b_step7_in_para02_05(b_step7_in_para02_05),
    .b_step7_in_para02_06(b_step7_in_para02_06),
    .b_step7_in_para02_07(b_step7_in_para02_07),
    .b_step7_in_para03_00(b_step7_in_para03_00),
    .b_step7_in_para03_01(b_step7_in_para03_01),
    .b_step7_in_para03_02(b_step7_in_para03_02),
    .b_step7_in_para03_03(b_step7_in_para03_03),
    .b_step7_in_para03_04(b_step7_in_para03_04),
    .b_step7_in_para03_05(b_step7_in_para03_05),
    .b_step7_in_para03_06(b_step7_in_para03_06),
    .b_step7_in_para03_07(b_step7_in_para03_07),
    .b_step7_in_para04_00(b_step7_in_para04_00),
    .b_step7_in_para04_01(b_step7_in_para04_01),
    .b_step7_in_para04_02(b_step7_in_para04_02),
    .b_step7_in_para04_03(b_step7_in_para04_03),
    .b_step7_in_para04_04(b_step7_in_para04_04),
    .b_step7_in_para04_05(b_step7_in_para04_05),
    .b_step7_in_para04_06(b_step7_in_para04_06),
    .b_step7_in_para04_07(b_step7_in_para04_07),
  
    .a_step7_out_para01_00(a_step7_out_para01_00),
    .a_step7_out_para01_01(a_step7_out_para01_01),
    .a_step7_out_para01_02(a_step7_out_para01_02),
    .a_step7_out_para01_03(a_step7_out_para01_03),
    .a_step7_out_para01_04(a_step7_out_para01_04),
    .a_step7_out_para01_05(a_step7_out_para01_05),
    .a_step7_out_para01_06(a_step7_out_para01_06),
    .a_step7_out_para01_07(a_step7_out_para01_07),
    .a_step7_out_para02_00(a_step7_out_para02_00),
    .a_step7_out_para02_01(a_step7_out_para02_01),
    .a_step7_out_para02_02(a_step7_out_para02_02),
    .a_step7_out_para02_03(a_step7_out_para02_03),
    .a_step7_out_para02_04(a_step7_out_para02_04),
    .a_step7_out_para02_05(a_step7_out_para02_05),
    .a_step7_out_para02_06(a_step7_out_para02_06),
    .a_step7_out_para02_07(a_step7_out_para02_07),
    .a_step7_out_para03_00(a_step7_out_para03_00),
    .a_step7_out_para03_01(a_step7_out_para03_01),
    .a_step7_out_para03_02(a_step7_out_para03_02),
    .a_step7_out_para03_03(a_step7_out_para03_03),
    .a_step7_out_para03_04(a_step7_out_para03_04),
    .a_step7_out_para03_05(a_step7_out_para03_05),
    .a_step7_out_para03_06(a_step7_out_para03_06),
    .a_step7_out_para03_07(a_step7_out_para03_07),
    .a_step7_out_para04_00(a_step7_out_para04_00),
    .a_step7_out_para04_01(a_step7_out_para04_01),
    .a_step7_out_para04_02(a_step7_out_para04_02),
    .a_step7_out_para04_03(a_step7_out_para04_03),
    .a_step7_out_para04_04(a_step7_out_para04_04),
    .a_step7_out_para04_05(a_step7_out_para04_05),
    .a_step7_out_para04_06(a_step7_out_para04_06),
    .a_step7_out_para04_07(a_step7_out_para04_07),
  
    .b_step7_out_para01_00(b_step7_out_para01_00),
    .b_step7_out_para01_01(b_step7_out_para01_01),
    .b_step7_out_para01_02(b_step7_out_para01_02),
    .b_step7_out_para01_03(b_step7_out_para01_03),
    .b_step7_out_para01_04(b_step7_out_para01_04),
    .b_step7_out_para01_05(b_step7_out_para01_05),
    .b_step7_out_para01_06(b_step7_out_para01_06),
    .b_step7_out_para01_07(b_step7_out_para01_07),
    .b_step7_out_para02_00(b_step7_out_para02_00),
    .b_step7_out_para02_01(b_step7_out_para02_01),
    .b_step7_out_para02_02(b_step7_out_para02_02),
    .b_step7_out_para02_03(b_step7_out_para02_03),
    .b_step7_out_para02_04(b_step7_out_para02_04),
    .b_step7_out_para02_05(b_step7_out_para02_05),
    .b_step7_out_para02_06(b_step7_out_para02_06),
    .b_step7_out_para02_07(b_step7_out_para02_07),
    .b_step7_out_para03_00(b_step7_out_para03_00),
    .b_step7_out_para03_01(b_step7_out_para03_01),
    .b_step7_out_para03_02(b_step7_out_para03_02),
    .b_step7_out_para03_03(b_step7_out_para03_03),
    .b_step7_out_para03_04(b_step7_out_para03_04),
    .b_step7_out_para03_05(b_step7_out_para03_05),
    .b_step7_out_para03_06(b_step7_out_para03_06),
    .b_step7_out_para03_07(b_step7_out_para03_07),
    .b_step7_out_para04_00(b_step7_out_para04_00),
    .b_step7_out_para04_01(b_step7_out_para04_01),
    .b_step7_out_para04_02(b_step7_out_para04_02),
    .b_step7_out_para04_03(b_step7_out_para04_03),
    .b_step7_out_para04_04(b_step7_out_para04_04),
    .b_step7_out_para04_05(b_step7_out_para04_05),
    .b_step7_out_para04_06(b_step7_out_para04_06),
    .b_step7_out_para04_07(b_step7_out_para04_07),
  
    .step7_done        (step7_done),
    .step7_done_backup(step7_done_backup)
);





 wire  stage3_tw_en;
//step _done1   need reverse
//assign stage2_tw_en = step2_done1 & step2_done2 & step2_done3 & step2_done4 &
//                      step2_done5 & step2_done6 & step2_done7 & step2_done8 &
//                      step2_done9 & step2_done10 & step2_done11 & step2_done12 &
//                      step2_done13 & step2_done14 & step2_done15 & step2_done16;
                      
//assign stage2_tw_en= step3_done;       
      
 
 assign stage3_tw_en =step7_done_backup ;
//assign stage3_tw_en = 
//    step7_done_backup1  & step7_done_backup2  & step7_done_backup3  & 
//    step7_done_backup4  & step7_done_backup5  & step7_done_backup6  &
//    step7_done_backup7  & step7_done_backup8  & step7_done_backup9  &
//    step7_done_backup10 & step7_done_backup11 & step7_done_backup12 &
//    step7_done_backup13 & step7_done_backup14 & step7_done_backup15 &
//    step7_done_backup16 ;
//    & step7_done_backup17 & step7_done_backup18 &
//    step7_done_backup19 & step7_done_backup20 & step7_done_backup21 &
//    step7_done_backup22 & step7_done_backup23 & step7_done_backup24 &
//    step7_done_backup25 & step7_done_backup26 & step7_done_backup27 &
//    step7_done_backup28 & step7_done_backup29 & step7_done_backup30 &
//    step7_done_backup31 & step7_done_backup32 ;



wire step8_en;   

//assign step8_en = 
//    stage3_tw_modmul_done1  & stage3_tw_modmul_done2  & stage3_tw_modmul_done3  & stage3_tw_modmul_done4  & stage3_tw_modmul_done5  & stage3_tw_modmul_done6  &
//    stage3_tw_modmul_done7  & stage3_tw_modmul_done8  & stage3_tw_modmul_done9  & stage3_tw_modmul_done10 & stage3_tw_modmul_done11 & stage3_tw_modmul_done12 &
//    stage3_tw_modmul_done13 & stage3_tw_modmul_done14 & stage3_tw_modmul_done15 & stage3_tw_modmul_done16 ;

assign step8_en = step7_done;

assign a_step8_in_para01_00  =  (step8_en == 1) ? a_step7_out_para01_00 : 0 ;
assign b_step8_in_para01_00  =  (step8_en == 1) ? b_step7_out_para01_00 : 0 ;
assign a_step8_in_para01_04  =  (step8_en == 1) ? a_step7_out_para01_01 : 0 ;
assign b_step8_in_para01_04  =  (step8_en == 1) ? b_step7_out_para01_01 : 0 ;
assign a_step8_in_para01_02  =  (step8_en == 1) ? a_step7_out_para01_02 : 0 ;
assign b_step8_in_para01_02  =  (step8_en == 1) ? b_step7_out_para01_02 : 0 ;
assign a_step8_in_para01_06  =  (step8_en == 1) ? a_step7_out_para01_03 : 0 ;
assign b_step8_in_para01_06  =  (step8_en == 1) ? b_step7_out_para01_03 : 0 ;
assign a_step8_in_para01_01  =  (step8_en == 1) ? a_step7_out_para01_04 : 0 ;
assign b_step8_in_para01_01  =  (step8_en == 1) ? b_step7_out_para01_04 : 0 ;
assign a_step8_in_para01_05  =  (step8_en == 1) ? a_step7_out_para01_05 : 0 ;
assign b_step8_in_para01_05  =  (step8_en == 1) ? b_step7_out_para01_05 : 0 ;
assign a_step8_in_para01_03  =  (step8_en == 1) ? a_step7_out_para01_06 : 0 ;
assign b_step8_in_para01_03  =  (step8_en == 1) ? b_step7_out_para01_06 : 0 ;
assign a_step8_in_para01_07  =  (step8_en == 1) ? a_step7_out_para01_07 : 0 ;
assign b_step8_in_para01_07  =  (step8_en == 1) ? b_step7_out_para01_07 : 0 ;
assign a_step8_in_para02_00  =  (step8_en == 1) ? a_step7_out_para02_00 : 0 ;
assign b_step8_in_para02_00  =  (step8_en == 1) ? b_step7_out_para02_00 : 0 ;
assign a_step8_in_para02_04  =  (step8_en == 1) ? a_step7_out_para02_01 : 0 ;
assign b_step8_in_para02_04  =  (step8_en == 1) ? b_step7_out_para02_01 : 0 ;
assign a_step8_in_para02_02  =  (step8_en == 1) ? a_step7_out_para02_02 : 0 ;
assign b_step8_in_para02_02  =  (step8_en == 1) ? b_step7_out_para02_02 : 0 ;
assign a_step8_in_para02_06  =  (step8_en == 1) ? a_step7_out_para02_03 : 0 ;
assign b_step8_in_para02_06  =  (step8_en == 1) ? b_step7_out_para02_03 : 0 ;
assign a_step8_in_para02_01  =  (step8_en == 1) ? a_step7_out_para02_04 : 0 ;
assign b_step8_in_para02_01  =  (step8_en == 1) ? b_step7_out_para02_04 : 0 ;
assign a_step8_in_para02_05  =  (step8_en == 1) ? a_step7_out_para02_05 : 0 ;
assign b_step8_in_para02_05  =  (step8_en == 1) ? b_step7_out_para02_05 : 0 ;
assign a_step8_in_para02_03  =  (step8_en == 1) ? a_step7_out_para02_06 : 0 ;
assign b_step8_in_para02_03  =  (step8_en == 1) ? b_step7_out_para02_06 : 0 ;
assign a_step8_in_para02_07  =  (step8_en == 1) ? a_step7_out_para02_07 : 0 ;
assign b_step8_in_para02_07  =  (step8_en == 1) ? b_step7_out_para02_07 : 0 ;
assign a_step8_in_para03_00  =  (step8_en == 1) ? a_step7_out_para03_00 : 0 ;
assign b_step8_in_para03_00  =  (step8_en == 1) ? b_step7_out_para03_00 : 0 ;
assign a_step8_in_para03_04  =  (step8_en == 1) ? a_step7_out_para03_01 : 0 ;
assign b_step8_in_para03_04  =  (step8_en == 1) ? b_step7_out_para03_01 : 0 ;
assign a_step8_in_para03_02  =  (step8_en == 1) ? a_step7_out_para03_02 : 0 ;
assign b_step8_in_para03_02  =  (step8_en == 1) ? b_step7_out_para03_02 : 0 ;
assign a_step8_in_para03_06  =  (step8_en == 1) ? a_step7_out_para03_03 : 0 ;
assign b_step8_in_para03_06  =  (step8_en == 1) ? b_step7_out_para03_03 : 0 ;
assign a_step8_in_para03_01  =  (step8_en == 1) ? a_step7_out_para03_04 : 0 ;
assign b_step8_in_para03_01  =  (step8_en == 1) ? b_step7_out_para03_04 : 0 ;
assign a_step8_in_para03_05  =  (step8_en == 1) ? a_step7_out_para03_05 : 0 ;
assign b_step8_in_para03_05  =  (step8_en == 1) ? b_step7_out_para03_05 : 0 ;
assign a_step8_in_para03_03  =  (step8_en == 1) ? a_step7_out_para03_06 : 0 ;
assign b_step8_in_para03_03  =  (step8_en == 1) ? b_step7_out_para03_06 : 0 ;
assign a_step8_in_para03_07  =  (step8_en == 1) ? a_step7_out_para03_07 : 0 ;
assign b_step8_in_para03_07  =  (step8_en == 1) ? b_step7_out_para03_07 : 0 ;
assign a_step8_in_para04_00  =  (step8_en == 1) ? a_step7_out_para04_00 : 0 ;
assign b_step8_in_para04_00  =  (step8_en == 1) ? b_step7_out_para04_00 : 0 ;
assign a_step8_in_para04_04  =  (step8_en == 1) ? a_step7_out_para04_01 : 0 ;
assign b_step8_in_para04_04  =  (step8_en == 1) ? b_step7_out_para04_01 : 0 ;
assign a_step8_in_para04_02  =  (step8_en == 1) ? a_step7_out_para04_02 : 0 ;
assign b_step8_in_para04_02  =  (step8_en == 1) ? b_step7_out_para04_02 : 0 ;
assign a_step8_in_para04_06  =  (step8_en == 1) ? a_step7_out_para04_03 : 0 ;
assign b_step8_in_para04_06  =  (step8_en == 1) ? b_step7_out_para04_03 : 0 ;
assign a_step8_in_para04_01  =  (step8_en == 1) ? a_step7_out_para04_04 : 0 ;
assign b_step8_in_para04_01  =  (step8_en == 1) ? b_step7_out_para04_04 : 0 ;
assign a_step8_in_para04_05  =  (step8_en == 1) ? a_step7_out_para04_05 : 0 ;
assign b_step8_in_para04_05  =  (step8_en == 1) ? b_step7_out_para04_05 : 0 ;
assign a_step8_in_para04_03  =  (step8_en == 1) ? a_step7_out_para04_06 : 0 ;
assign b_step8_in_para04_03  =  (step8_en == 1) ? b_step7_out_para04_06 : 0 ;
assign a_step8_in_para04_07  =  (step8_en == 1) ? a_step7_out_para04_07 : 0 ;
assign b_step8_in_para04_07  =  (step8_en == 1) ? b_step7_out_para04_07 : 0 ;



  
Stage3_ModMul Stage3_ModMul (
    .clk          (clk),
    .rstn         (rstn),
    .stage3_tw_en(stage3_tw_en),
    .step8_en    (step8_en),
    .SC_singal(SC_singal),
    .a_step8_in_para01_00(a_step8_in_para01_00),
    .a_step8_in_para01_01(a_step8_in_para01_01),
    .a_step8_in_para01_02(a_step8_in_para01_02),
    .a_step8_in_para01_03(a_step8_in_para01_03),
    .a_step8_in_para01_04(a_step8_in_para01_04),
    .a_step8_in_para01_05(a_step8_in_para01_05),
    .a_step8_in_para01_06(a_step8_in_para01_06),
    .a_step8_in_para01_07(a_step8_in_para01_07),
    .a_step8_in_para02_00(a_step8_in_para02_00),
    .a_step8_in_para02_01(a_step8_in_para02_01),
    .a_step8_in_para02_02(a_step8_in_para02_02),
    .a_step8_in_para02_03(a_step8_in_para02_03),
    .a_step8_in_para02_04(a_step8_in_para02_04),
    .a_step8_in_para02_05(a_step8_in_para02_05),
    .a_step8_in_para02_06(a_step8_in_para02_06),
    .a_step8_in_para02_07(a_step8_in_para02_07),
    .a_step8_in_para03_00(a_step8_in_para03_00),
    .a_step8_in_para03_01(a_step8_in_para03_01),
    .a_step8_in_para03_02(a_step8_in_para03_02),
    .a_step8_in_para03_03(a_step8_in_para03_03),
    .a_step8_in_para03_04(a_step8_in_para03_04),
    .a_step8_in_para03_05(a_step8_in_para03_05),
    .a_step8_in_para03_06(a_step8_in_para03_06),
    .a_step8_in_para03_07(a_step8_in_para03_07),
    .a_step8_in_para04_00(a_step8_in_para04_00),
    .a_step8_in_para04_01(a_step8_in_para04_01),
    .a_step8_in_para04_02(a_step8_in_para04_02),
    .a_step8_in_para04_03(a_step8_in_para04_03),
    .a_step8_in_para04_04(a_step8_in_para04_04),
    .a_step8_in_para04_05(a_step8_in_para04_05),
    .a_step8_in_para04_06(a_step8_in_para04_06),
    .a_step8_in_para04_07(a_step8_in_para04_07),
 
    .b_step8_in_para01_00(b_step8_in_para01_00),
    .b_step8_in_para01_01(b_step8_in_para01_01),
    .b_step8_in_para01_02(b_step8_in_para01_02),
    .b_step8_in_para01_03(b_step8_in_para01_03),
    .b_step8_in_para01_04(b_step8_in_para01_04),
    .b_step8_in_para01_05(b_step8_in_para01_05),
    .b_step8_in_para01_06(b_step8_in_para01_06),
    .b_step8_in_para01_07(b_step8_in_para01_07),
    .b_step8_in_para02_00(b_step8_in_para02_00),
    .b_step8_in_para02_01(b_step8_in_para02_01),
    .b_step8_in_para02_02(b_step8_in_para02_02),
    .b_step8_in_para02_03(b_step8_in_para02_03),
    .b_step8_in_para02_04(b_step8_in_para02_04),
    .b_step8_in_para02_05(b_step8_in_para02_05),
    .b_step8_in_para02_06(b_step8_in_para02_06),
    .b_step8_in_para02_07(b_step8_in_para02_07),
    .b_step8_in_para03_00(b_step8_in_para03_00),
    .b_step8_in_para03_01(b_step8_in_para03_01),
    .b_step8_in_para03_02(b_step8_in_para03_02),
    .b_step8_in_para03_03(b_step8_in_para03_03),
    .b_step8_in_para03_04(b_step8_in_para03_04),
    .b_step8_in_para03_05(b_step8_in_para03_05),
    .b_step8_in_para03_06(b_step8_in_para03_06),
    .b_step8_in_para03_07(b_step8_in_para03_07),
    .b_step8_in_para04_00(b_step8_in_para04_00),
    .b_step8_in_para04_01(b_step8_in_para04_01),
    .b_step8_in_para04_02(b_step8_in_para04_02),
    .b_step8_in_para04_03(b_step8_in_para04_03),
    .b_step8_in_para04_04(b_step8_in_para04_04),
    .b_step8_in_para04_05(b_step8_in_para04_05),
    .b_step8_in_para04_06(b_step8_in_para04_06),
    .b_step8_in_para04_07(b_step8_in_para04_07),
   
    .a_step8_out_para01_00(a_step8_out_para01_00),
    .a_step8_out_para01_01(a_step8_out_para01_01),
    .a_step8_out_para01_02(a_step8_out_para01_02),
    .a_step8_out_para01_03(a_step8_out_para01_03),
    .a_step8_out_para01_04(a_step8_out_para01_04),
    .a_step8_out_para01_05(a_step8_out_para01_05),
    .a_step8_out_para01_06(a_step8_out_para01_06),
    .a_step8_out_para01_07(a_step8_out_para01_07),
    .a_step8_out_para02_00(a_step8_out_para02_00),
    .a_step8_out_para02_01(a_step8_out_para02_01),
    .a_step8_out_para02_02(a_step8_out_para02_02),
    .a_step8_out_para02_03(a_step8_out_para02_03),
    .a_step8_out_para02_04(a_step8_out_para02_04),
    .a_step8_out_para02_05(a_step8_out_para02_05),
    .a_step8_out_para02_06(a_step8_out_para02_06),
    .a_step8_out_para02_07(a_step8_out_para02_07),
    .a_step8_out_para03_00(a_step8_out_para03_00),
    .a_step8_out_para03_01(a_step8_out_para03_01),
    .a_step8_out_para03_02(a_step8_out_para03_02),
    .a_step8_out_para03_03(a_step8_out_para03_03),
    .a_step8_out_para03_04(a_step8_out_para03_04),
    .a_step8_out_para03_05(a_step8_out_para03_05),
    .a_step8_out_para03_06(a_step8_out_para03_06),
    .a_step8_out_para03_07(a_step8_out_para03_07),
    .a_step8_out_para04_00(a_step8_out_para04_00),
    .a_step8_out_para04_01(a_step8_out_para04_01),
    .a_step8_out_para04_02(a_step8_out_para04_02),
    .a_step8_out_para04_03(a_step8_out_para04_03),
    .a_step8_out_para04_04(a_step8_out_para04_04),
    .a_step8_out_para04_05(a_step8_out_para04_05),
    .a_step8_out_para04_06(a_step8_out_para04_06),
    .a_step8_out_para04_07(a_step8_out_para04_07),
   
    .b_step8_out_para01_00(b_step8_out_para01_00),
    .b_step8_out_para01_01(b_step8_out_para01_01),
    .b_step8_out_para01_02(b_step8_out_para01_02),
    .b_step8_out_para01_03(b_step8_out_para01_03),
    .b_step8_out_para01_04(b_step8_out_para01_04),
    .b_step8_out_para01_05(b_step8_out_para01_05),
    .b_step8_out_para01_06(b_step8_out_para01_06),
    .b_step8_out_para01_07(b_step8_out_para01_07),
    .b_step8_out_para02_00(b_step8_out_para02_00),
    .b_step8_out_para02_01(b_step8_out_para02_01),
    .b_step8_out_para02_02(b_step8_out_para02_02),
    .b_step8_out_para02_03(b_step8_out_para02_03),
    .b_step8_out_para02_04(b_step8_out_para02_04),
    .b_step8_out_para02_05(b_step8_out_para02_05),
    .b_step8_out_para02_06(b_step8_out_para02_06),
    .b_step8_out_para02_07(b_step8_out_para02_07),
    .b_step8_out_para03_00(b_step8_out_para03_00),
    .b_step8_out_para03_01(b_step8_out_para03_01),
    .b_step8_out_para03_02(b_step8_out_para03_02),
    .b_step8_out_para03_03(b_step8_out_para03_03),
    .b_step8_out_para03_04(b_step8_out_para03_04),
    .b_step8_out_para03_05(b_step8_out_para03_05),
    .b_step8_out_para03_06(b_step8_out_para03_06),
    .b_step8_out_para03_07(b_step8_out_para03_07),
    .b_step8_out_para04_00(b_step8_out_para04_00),
    .b_step8_out_para04_01(b_step8_out_para04_01),
    .b_step8_out_para04_02(b_step8_out_para04_02),
    .b_step8_out_para04_03(b_step8_out_para04_03),
    .b_step8_out_para04_04(b_step8_out_para04_04),
    .b_step8_out_para04_05(b_step8_out_para04_05),
    .b_step8_out_para04_06(b_step8_out_para04_06),
    .b_step8_out_para04_07(b_step8_out_para04_07),
  
    .step8_done(step8_done)
);









assign data_step9_in_para01_00 = a_step8_out_para01_00;
assign data_step9_in_para01_01 = a_step8_out_para01_01;
assign data_step9_in_para01_02 = a_step8_out_para01_02;
assign data_step9_in_para01_03 = a_step8_out_para01_03;
assign data_step9_in_para01_04 = a_step8_out_para01_04;
assign data_step9_in_para01_05 = a_step8_out_para01_05;
assign data_step9_in_para01_06 = a_step8_out_para01_06;
assign data_step9_in_para01_07 = a_step8_out_para01_07;
assign data_step9_in_para01_08 = b_step8_out_para01_00;
assign data_step9_in_para01_09 = b_step8_out_para01_01;
assign data_step9_in_para01_10 = b_step8_out_para01_02;
assign data_step9_in_para01_11 = b_step8_out_para01_03;
assign data_step9_in_para01_12 = b_step8_out_para01_04;
assign data_step9_in_para01_13 = b_step8_out_para01_05;
assign data_step9_in_para01_14 = b_step8_out_para01_06;
assign data_step9_in_para01_15 = b_step8_out_para01_07;
assign data_step9_in_para02_00 = a_step8_out_para02_00;
assign data_step9_in_para02_01 = a_step8_out_para02_01;
assign data_step9_in_para02_02 = a_step8_out_para02_02;
assign data_step9_in_para02_03 = a_step8_out_para02_03;
assign data_step9_in_para02_04 = a_step8_out_para02_04;
assign data_step9_in_para02_05 = a_step8_out_para02_05;
assign data_step9_in_para02_06 = a_step8_out_para02_06;
assign data_step9_in_para02_07 = a_step8_out_para02_07;
assign data_step9_in_para02_08 = b_step8_out_para02_00;
assign data_step9_in_para02_09 = b_step8_out_para02_01;
assign data_step9_in_para02_10 = b_step8_out_para02_02;
assign data_step9_in_para02_11 = b_step8_out_para02_03;
assign data_step9_in_para02_12 = b_step8_out_para02_04;
assign data_step9_in_para02_13 = b_step8_out_para02_05;
assign data_step9_in_para02_14 = b_step8_out_para02_06;
assign data_step9_in_para02_15 = b_step8_out_para02_07;
assign data_step9_in_para03_00 = a_step8_out_para03_00;
assign data_step9_in_para03_01 = a_step8_out_para03_01;
assign data_step9_in_para03_02 = a_step8_out_para03_02;
assign data_step9_in_para03_03 = a_step8_out_para03_03;
assign data_step9_in_para03_04 = a_step8_out_para03_04;
assign data_step9_in_para03_05 = a_step8_out_para03_05;
assign data_step9_in_para03_06 = a_step8_out_para03_06;
assign data_step9_in_para03_07 = a_step8_out_para03_07;
assign data_step9_in_para03_08 = b_step8_out_para03_00;
assign data_step9_in_para03_09 = b_step8_out_para03_01;
assign data_step9_in_para03_10 = b_step8_out_para03_02;
assign data_step9_in_para03_11 = b_step8_out_para03_03;
assign data_step9_in_para03_12 = b_step8_out_para03_04;
assign data_step9_in_para03_13 = b_step8_out_para03_05;
assign data_step9_in_para03_14 = b_step8_out_para03_06;
assign data_step9_in_para03_15 = b_step8_out_para03_07;
assign data_step9_in_para04_00 = a_step8_out_para04_00;
assign data_step9_in_para04_01 = a_step8_out_para04_01;
assign data_step9_in_para04_02 = a_step8_out_para04_02;
assign data_step9_in_para04_03 = a_step8_out_para04_03;
assign data_step9_in_para04_04 = a_step8_out_para04_04;
assign data_step9_in_para04_05 = a_step8_out_para04_05;
assign data_step9_in_para04_06 = a_step8_out_para04_06;
assign data_step9_in_para04_07 = a_step8_out_para04_07;
assign data_step9_in_para04_08 = b_step8_out_para04_00;
assign data_step9_in_para04_09 = b_step8_out_para04_01;
assign data_step9_in_para04_10 = b_step8_out_para04_02;
assign data_step9_in_para04_11 = b_step8_out_para04_03;
assign data_step9_in_para04_12 = b_step8_out_para04_04;
assign data_step9_in_para04_13 = b_step8_out_para04_05;
assign data_step9_in_para04_14 = b_step8_out_para04_06;
assign data_step9_in_para04_15 = b_step8_out_para04_07;









//assign stage3_wr_enable = step8_done1 & step8_done2 & step8_done3 & step8_done4 & step8_done5 & step8_done6 &
//                          step8_done7 & step8_done8 & step8_done9 & step8_done10 & step8_done11 & step8_done12 &
//                          step8_done13 & step8_done14 & step8_done15 & step8_done16 ;
wire stage3_wr_enable;
assign stage3_wr_enable = step8_done ;


wire stage3_write_cycle_msb;



  
Stage3_Transpose Stage3_Transpose (
    .clk   (clk),
    .rstn  (rstn),
    .stage3_wr_enable(stage3_wr_enable),
    .data_step9_in_para01_00(data_step9_in_para01_00),
    .data_step9_in_para01_01(data_step9_in_para01_01),
    .data_step9_in_para01_02(data_step9_in_para01_02),
    .data_step9_in_para01_03(data_step9_in_para01_03),
    .data_step9_in_para01_04(data_step9_in_para01_04),
    .data_step9_in_para01_05(data_step9_in_para01_05),
    .data_step9_in_para01_06(data_step9_in_para01_06),
    .data_step9_in_para01_07(data_step9_in_para01_07),
    .data_step9_in_para01_08(data_step9_in_para01_08),
    .data_step9_in_para01_09(data_step9_in_para01_09),
    .data_step9_in_para01_10(data_step9_in_para01_10),
    .data_step9_in_para01_11(data_step9_in_para01_11),
    .data_step9_in_para01_12(data_step9_in_para01_12),
    .data_step9_in_para01_13(data_step9_in_para01_13),
    .data_step9_in_para01_14(data_step9_in_para01_14),
    .data_step9_in_para01_15(data_step9_in_para01_15),
    .data_step9_in_para02_00(data_step9_in_para02_00),
    .data_step9_in_para02_01(data_step9_in_para02_01),
    .data_step9_in_para02_02(data_step9_in_para02_02),
    .data_step9_in_para02_03(data_step9_in_para02_03),
    .data_step9_in_para02_04(data_step9_in_para02_04),
    .data_step9_in_para02_05(data_step9_in_para02_05),
    .data_step9_in_para02_06(data_step9_in_para02_06),
    .data_step9_in_para02_07(data_step9_in_para02_07),
    .data_step9_in_para02_08(data_step9_in_para02_08),
    .data_step9_in_para02_09(data_step9_in_para02_09),
    .data_step9_in_para02_10(data_step9_in_para02_10),
    .data_step9_in_para02_11(data_step9_in_para02_11),
    .data_step9_in_para02_12(data_step9_in_para02_12),
    .data_step9_in_para02_13(data_step9_in_para02_13),
    .data_step9_in_para02_14(data_step9_in_para02_14),
    .data_step9_in_para02_15(data_step9_in_para02_15),
    .data_step9_in_para03_00(data_step9_in_para03_00),
    .data_step9_in_para03_01(data_step9_in_para03_01),
    .data_step9_in_para03_02(data_step9_in_para03_02),
    .data_step9_in_para03_03(data_step9_in_para03_03),
    .data_step9_in_para03_04(data_step9_in_para03_04),
    .data_step9_in_para03_05(data_step9_in_para03_05),
    .data_step9_in_para03_06(data_step9_in_para03_06),
    .data_step9_in_para03_07(data_step9_in_para03_07),
    .data_step9_in_para03_08(data_step9_in_para03_08),
    .data_step9_in_para03_09(data_step9_in_para03_09),
    .data_step9_in_para03_10(data_step9_in_para03_10),
    .data_step9_in_para03_11(data_step9_in_para03_11),
    .data_step9_in_para03_12(data_step9_in_para03_12),
    .data_step9_in_para03_13(data_step9_in_para03_13),
    .data_step9_in_para03_14(data_step9_in_para03_14),
    .data_step9_in_para03_15(data_step9_in_para03_15),
    .data_step9_in_para04_00(data_step9_in_para04_00),
    .data_step9_in_para04_01(data_step9_in_para04_01),
    .data_step9_in_para04_02(data_step9_in_para04_02),
    .data_step9_in_para04_03(data_step9_in_para04_03),
    .data_step9_in_para04_04(data_step9_in_para04_04),
    .data_step9_in_para04_05(data_step9_in_para04_05),
    .data_step9_in_para04_06(data_step9_in_para04_06),
    .data_step9_in_para04_07(data_step9_in_para04_07),
    .data_step9_in_para04_08(data_step9_in_para04_08),
    .data_step9_in_para04_09(data_step9_in_para04_09),
    .data_step9_in_para04_10(data_step9_in_para04_10),
    .data_step9_in_para04_11(data_step9_in_para04_11),
    .data_step9_in_para04_12(data_step9_in_para04_12),
    .data_step9_in_para04_13(data_step9_in_para04_13),
    .data_step9_in_para04_14(data_step9_in_para04_14),
    .data_step9_in_para04_15(data_step9_in_para04_15),
    
    .data_step9_out_para001_0(data_step9_out_para001_0),
    .data_step9_out_para002_0(data_step9_out_para002_0),
    .data_step9_out_para003_0(data_step9_out_para003_0),
    .data_step9_out_para004_0(data_step9_out_para004_0),
    .data_step9_out_para005_0(data_step9_out_para005_0),
    .data_step9_out_para006_0(data_step9_out_para006_0),
    .data_step9_out_para007_0(data_step9_out_para007_0),
    .data_step9_out_para008_0(data_step9_out_para008_0),
    .data_step9_out_para009_0(data_step9_out_para009_0),
    .data_step9_out_para010_0(data_step9_out_para010_0),
    .data_step9_out_para011_0(data_step9_out_para011_0),
    .data_step9_out_para012_0(data_step9_out_para012_0),
    .data_step9_out_para013_0(data_step9_out_para013_0),
    .data_step9_out_para014_0(data_step9_out_para014_0),
    .data_step9_out_para015_0(data_step9_out_para015_0),
    .data_step9_out_para016_0(data_step9_out_para016_0),
    .data_step9_out_para017_0(data_step9_out_para017_0),
    .data_step9_out_para018_0(data_step9_out_para018_0),
    .data_step9_out_para019_0(data_step9_out_para019_0),
    .data_step9_out_para020_0(data_step9_out_para020_0),
    .data_step9_out_para021_0(data_step9_out_para021_0),
    .data_step9_out_para022_0(data_step9_out_para022_0),
    .data_step9_out_para023_0(data_step9_out_para023_0),
    .data_step9_out_para024_0(data_step9_out_para024_0),
    .data_step9_out_para025_0(data_step9_out_para025_0),
    .data_step9_out_para026_0(data_step9_out_para026_0),
    .data_step9_out_para027_0(data_step9_out_para027_0),
    .data_step9_out_para028_0(data_step9_out_para028_0),
    .data_step9_out_para029_0(data_step9_out_para029_0),
    .data_step9_out_para030_0(data_step9_out_para030_0),
    .data_step9_out_para031_0(data_step9_out_para031_0),
    .data_step9_out_para032_0(data_step9_out_para032_0),
    .data_step9_out_para033_0(data_step9_out_para033_0),
    .data_step9_out_para034_0(data_step9_out_para034_0),
    .data_step9_out_para035_0(data_step9_out_para035_0),
    .data_step9_out_para036_0(data_step9_out_para036_0),
    .data_step9_out_para037_0(data_step9_out_para037_0),
    .data_step9_out_para038_0(data_step9_out_para038_0),
    .data_step9_out_para039_0(data_step9_out_para039_0),
    .data_step9_out_para040_0(data_step9_out_para040_0),
    .data_step9_out_para041_0(data_step9_out_para041_0),
    .data_step9_out_para042_0(data_step9_out_para042_0),
    .data_step9_out_para043_0(data_step9_out_para043_0),
    .data_step9_out_para044_0(data_step9_out_para044_0),
    .data_step9_out_para045_0(data_step9_out_para045_0),
    .data_step9_out_para046_0(data_step9_out_para046_0),
    .data_step9_out_para047_0(data_step9_out_para047_0),
    .data_step9_out_para048_0(data_step9_out_para048_0),
    .data_step9_out_para049_0(data_step9_out_para049_0),
    .data_step9_out_para050_0(data_step9_out_para050_0),
    .data_step9_out_para051_0(data_step9_out_para051_0),
    .data_step9_out_para052_0(data_step9_out_para052_0),
    .data_step9_out_para053_0(data_step9_out_para053_0),
    .data_step9_out_para054_0(data_step9_out_para054_0),
    .data_step9_out_para055_0(data_step9_out_para055_0),
    .data_step9_out_para056_0(data_step9_out_para056_0),
    .data_step9_out_para057_0(data_step9_out_para057_0),
    .data_step9_out_para058_0(data_step9_out_para058_0),
    .data_step9_out_para059_0(data_step9_out_para059_0),
    .data_step9_out_para060_0(data_step9_out_para060_0),
    .data_step9_out_para061_0(data_step9_out_para061_0),
    .data_step9_out_para062_0(data_step9_out_para062_0),
    .data_step9_out_para063_0(data_step9_out_para063_0),
    .data_step9_out_para064_0(data_step9_out_para064_0),
    
    .stage3_write_cycle_msb(stage3_write_cycle_msb)
);




assign a_step10_in_para001_0 = data_step9_out_para001_0;
assign a_step10_in_para002_0 = data_step9_out_para002_0;
assign a_step10_in_para003_0 = data_step9_out_para003_0;
assign a_step10_in_para004_0 = data_step9_out_para004_0;
assign a_step10_in_para005_0 = data_step9_out_para005_0;
assign a_step10_in_para006_0 = data_step9_out_para006_0;
assign a_step10_in_para007_0 = data_step9_out_para007_0;
assign a_step10_in_para008_0 = data_step9_out_para008_0;
assign a_step10_in_para009_0 = data_step9_out_para009_0;
assign a_step10_in_para010_0 = data_step9_out_para010_0;
assign a_step10_in_para011_0 = data_step9_out_para011_0;
assign a_step10_in_para012_0 = data_step9_out_para012_0;
assign a_step10_in_para013_0 = data_step9_out_para013_0;
assign a_step10_in_para014_0 = data_step9_out_para014_0;
assign a_step10_in_para015_0 = data_step9_out_para015_0;
assign a_step10_in_para016_0 = data_step9_out_para016_0;
assign a_step10_in_para017_0 = data_step9_out_para017_0;
assign a_step10_in_para018_0 = data_step9_out_para018_0;
assign a_step10_in_para019_0 = data_step9_out_para019_0;
assign a_step10_in_para020_0 = data_step9_out_para020_0;
assign a_step10_in_para021_0 = data_step9_out_para021_0;
assign a_step10_in_para022_0 = data_step9_out_para022_0;
assign a_step10_in_para023_0 = data_step9_out_para023_0;
assign a_step10_in_para024_0 = data_step9_out_para024_0;
assign a_step10_in_para025_0 = data_step9_out_para025_0;
assign a_step10_in_para026_0 = data_step9_out_para026_0;
assign a_step10_in_para027_0 = data_step9_out_para027_0;
assign a_step10_in_para028_0 = data_step9_out_para028_0;
assign a_step10_in_para029_0 = data_step9_out_para029_0;
assign a_step10_in_para030_0 = data_step9_out_para030_0;
assign a_step10_in_para031_0 = data_step9_out_para031_0;
assign a_step10_in_para032_0 = data_step9_out_para032_0;
assign a_step10_in_para033_0 = data_step9_out_para033_0;
assign a_step10_in_para034_0 = data_step9_out_para034_0;
assign a_step10_in_para035_0 = data_step9_out_para035_0;
assign a_step10_in_para036_0 = data_step9_out_para036_0;
assign a_step10_in_para037_0 = data_step9_out_para037_0;
assign a_step10_in_para038_0 = data_step9_out_para038_0;
assign a_step10_in_para039_0 = data_step9_out_para039_0;
assign a_step10_in_para040_0 = data_step9_out_para040_0;
assign a_step10_in_para041_0 = data_step9_out_para041_0;
assign a_step10_in_para042_0 = data_step9_out_para042_0;
assign a_step10_in_para043_0 = data_step9_out_para043_0;
assign a_step10_in_para044_0 = data_step9_out_para044_0;
assign a_step10_in_para045_0 = data_step9_out_para045_0;
assign a_step10_in_para046_0 = data_step9_out_para046_0;
assign a_step10_in_para047_0 = data_step9_out_para047_0;
assign a_step10_in_para048_0 = data_step9_out_para048_0;
assign a_step10_in_para049_0 = data_step9_out_para049_0;
assign a_step10_in_para050_0 = data_step9_out_para050_0;
assign a_step10_in_para051_0 = data_step9_out_para051_0;
assign a_step10_in_para052_0 = data_step9_out_para052_0;
assign a_step10_in_para053_0 = data_step9_out_para053_0;
assign a_step10_in_para054_0 = data_step9_out_para054_0;
assign a_step10_in_para055_0 = data_step9_out_para055_0;
assign a_step10_in_para056_0 = data_step9_out_para056_0;
assign a_step10_in_para057_0 = data_step9_out_para057_0;
assign a_step10_in_para058_0 = data_step9_out_para058_0;
assign a_step10_in_para059_0 = data_step9_out_para059_0;
assign a_step10_in_para060_0 = data_step9_out_para060_0;
assign a_step10_in_para061_0 = data_step9_out_para061_0;
assign a_step10_in_para062_0 = data_step9_out_para062_0;
assign a_step10_in_para063_0 = data_step9_out_para063_0;
assign a_step10_in_para064_0 = data_step9_out_para064_0;



assign b_step10_in_para001_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_00 : 0 ;
assign b_step10_in_para002_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_01 : 0 ;
assign b_step10_in_para003_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_02 : 0 ;
assign b_step10_in_para004_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_03 : 0 ;
assign b_step10_in_para005_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_04 : 0 ;
assign b_step10_in_para006_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_05 : 0 ;
assign b_step10_in_para007_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_06 : 0 ;
assign b_step10_in_para008_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para01_07 : 0 ;
assign b_step10_in_para009_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_00 : 0 ;
assign b_step10_in_para010_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_01 : 0 ;
assign b_step10_in_para011_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_02 : 0 ;
assign b_step10_in_para012_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_03 : 0 ;
assign b_step10_in_para013_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_04 : 0 ;
assign b_step10_in_para014_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_05 : 0 ;
assign b_step10_in_para015_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_06 : 0 ;
assign b_step10_in_para016_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para01_07 : 0 ;
assign b_step10_in_para017_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_00 : 0 ;
assign b_step10_in_para018_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_01 : 0 ;
assign b_step10_in_para019_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_02 : 0 ;
assign b_step10_in_para020_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_03 : 0 ;
assign b_step10_in_para021_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_04 : 0 ;
assign b_step10_in_para022_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_05 : 0 ;
assign b_step10_in_para023_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_06 : 0 ;
assign b_step10_in_para024_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para02_07 : 0 ;
assign b_step10_in_para025_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_00 : 0 ;
assign b_step10_in_para026_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_01 : 0 ;
assign b_step10_in_para027_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_02 : 0 ;
assign b_step10_in_para028_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_03 : 0 ;
assign b_step10_in_para029_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_04 : 0 ;
assign b_step10_in_para030_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_05 : 0 ;
assign b_step10_in_para031_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_06 : 0 ;
assign b_step10_in_para032_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para02_07 : 0 ;
assign b_step10_in_para033_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_00 : 0 ;
assign b_step10_in_para034_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_01 : 0 ;
assign b_step10_in_para035_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_02 : 0 ;
assign b_step10_in_para036_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_03 : 0 ;
assign b_step10_in_para037_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_04 : 0 ;
assign b_step10_in_para038_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_05 : 0 ;
assign b_step10_in_para039_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_06 : 0 ;
assign b_step10_in_para040_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para03_07 : 0 ;
assign b_step10_in_para041_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_00 : 0 ;
assign b_step10_in_para042_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_01 : 0 ;
assign b_step10_in_para043_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_02 : 0 ;
assign b_step10_in_para044_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_03 : 0 ;
assign b_step10_in_para045_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_04 : 0 ;
assign b_step10_in_para046_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_05 : 0 ;
assign b_step10_in_para047_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_06 : 0 ;
assign b_step10_in_para048_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para03_07 : 0 ;
assign b_step10_in_para049_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_00 : 0 ;
assign b_step10_in_para050_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_01 : 0 ;
assign b_step10_in_para051_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_02 : 0 ;
assign b_step10_in_para052_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_03 : 0 ;
assign b_step10_in_para053_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_04 : 0 ;
assign b_step10_in_para054_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_05 : 0 ;
assign b_step10_in_para055_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_06 : 0 ;
assign b_step10_in_para056_0  =  (stage3_write_cycle_msb== 1) ? a_step8_out_para04_07 : 0 ;
assign b_step10_in_para057_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_00 : 0 ;
assign b_step10_in_para058_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_01 : 0 ;
assign b_step10_in_para059_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_02 : 0 ;
assign b_step10_in_para060_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_03 : 0 ;
assign b_step10_in_para061_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_04 : 0 ;
assign b_step10_in_para062_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_05 : 0 ;
assign b_step10_in_para063_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_06 : 0 ;
assign b_step10_in_para064_0  =  (stage3_write_cycle_msb== 1) ? b_step8_out_para04_07 : 0 ;




  
Stage4_P2_NTT Stage4_P2_NTT (
    .clk    (clk),
    .rstn   (rstn),
    .enable (stage3_write_cycle_msb),
    .SC_singal(SC_singal),
    .a_step10_in_para001_0 (a_step10_in_para001_0),
    .a_step10_in_para002_0 (a_step10_in_para002_0),
    .a_step10_in_para003_0 (a_step10_in_para003_0),
    .a_step10_in_para004_0 (a_step10_in_para004_0),
    .a_step10_in_para005_0 (a_step10_in_para005_0),
    .a_step10_in_para006_0 (a_step10_in_para006_0),
    .a_step10_in_para007_0 (a_step10_in_para007_0),
    .a_step10_in_para008_0 (a_step10_in_para008_0),
    .a_step10_in_para009_0 (a_step10_in_para009_0),
    .a_step10_in_para010_0 (a_step10_in_para010_0),
    .a_step10_in_para011_0 (a_step10_in_para011_0),
    .a_step10_in_para012_0 (a_step10_in_para012_0),
    .a_step10_in_para013_0 (a_step10_in_para013_0),
    .a_step10_in_para014_0 (a_step10_in_para014_0),
    .a_step10_in_para015_0 (a_step10_in_para015_0),
    .a_step10_in_para016_0 (a_step10_in_para016_0),
    .a_step10_in_para017_0 (a_step10_in_para017_0),
    .a_step10_in_para018_0 (a_step10_in_para018_0),
    .a_step10_in_para019_0 (a_step10_in_para019_0),
    .a_step10_in_para020_0 (a_step10_in_para020_0),
    .a_step10_in_para021_0 (a_step10_in_para021_0),
    .a_step10_in_para022_0 (a_step10_in_para022_0),
    .a_step10_in_para023_0 (a_step10_in_para023_0),
    .a_step10_in_para024_0 (a_step10_in_para024_0),
    .a_step10_in_para025_0 (a_step10_in_para025_0),
    .a_step10_in_para026_0 (a_step10_in_para026_0),
    .a_step10_in_para027_0 (a_step10_in_para027_0),
    .a_step10_in_para028_0 (a_step10_in_para028_0),
    .a_step10_in_para029_0 (a_step10_in_para029_0),
    .a_step10_in_para030_0 (a_step10_in_para030_0),
    .a_step10_in_para031_0 (a_step10_in_para031_0),
    .a_step10_in_para032_0 (a_step10_in_para032_0),
    .a_step10_in_para033_0 (a_step10_in_para033_0),
    .a_step10_in_para034_0 (a_step10_in_para034_0),
    .a_step10_in_para035_0 (a_step10_in_para035_0),
    .a_step10_in_para036_0 (a_step10_in_para036_0),
    .a_step10_in_para037_0 (a_step10_in_para037_0),
    .a_step10_in_para038_0 (a_step10_in_para038_0),
    .a_step10_in_para039_0 (a_step10_in_para039_0),
    .a_step10_in_para040_0 (a_step10_in_para040_0),
    .a_step10_in_para041_0 (a_step10_in_para041_0),
    .a_step10_in_para042_0 (a_step10_in_para042_0),
    .a_step10_in_para043_0 (a_step10_in_para043_0),
    .a_step10_in_para044_0 (a_step10_in_para044_0),
    .a_step10_in_para045_0 (a_step10_in_para045_0),
    .a_step10_in_para046_0 (a_step10_in_para046_0),
    .a_step10_in_para047_0 (a_step10_in_para047_0),
    .a_step10_in_para048_0 (a_step10_in_para048_0),
    .a_step10_in_para049_0 (a_step10_in_para049_0),
    .a_step10_in_para050_0 (a_step10_in_para050_0),
    .a_step10_in_para051_0 (a_step10_in_para051_0),
    .a_step10_in_para052_0 (a_step10_in_para052_0),
    .a_step10_in_para053_0 (a_step10_in_para053_0),
    .a_step10_in_para054_0 (a_step10_in_para054_0),
    .a_step10_in_para055_0 (a_step10_in_para055_0),
    .a_step10_in_para056_0 (a_step10_in_para056_0),
    .a_step10_in_para057_0 (a_step10_in_para057_0),
    .a_step10_in_para058_0 (a_step10_in_para058_0),
    .a_step10_in_para059_0 (a_step10_in_para059_0),
    .a_step10_in_para060_0 (a_step10_in_para060_0),
    .a_step10_in_para061_0 (a_step10_in_para061_0),
    .a_step10_in_para062_0 (a_step10_in_para062_0),
    .a_step10_in_para063_0 (a_step10_in_para063_0),
    .a_step10_in_para064_0 (a_step10_in_para064_0),
  
    .b_step10_in_para001_0 (b_step10_in_para001_0),
    .b_step10_in_para002_0 (b_step10_in_para002_0),
    .b_step10_in_para003_0 (b_step10_in_para003_0),
    .b_step10_in_para004_0 (b_step10_in_para004_0),
    .b_step10_in_para005_0 (b_step10_in_para005_0),
    .b_step10_in_para006_0 (b_step10_in_para006_0),
    .b_step10_in_para007_0 (b_step10_in_para007_0),
    .b_step10_in_para008_0 (b_step10_in_para008_0),
    .b_step10_in_para009_0 (b_step10_in_para009_0),
    .b_step10_in_para010_0 (b_step10_in_para010_0),
    .b_step10_in_para011_0 (b_step10_in_para011_0),
    .b_step10_in_para012_0 (b_step10_in_para012_0),
    .b_step10_in_para013_0 (b_step10_in_para013_0),
    .b_step10_in_para014_0 (b_step10_in_para014_0),
    .b_step10_in_para015_0 (b_step10_in_para015_0),
    .b_step10_in_para016_0 (b_step10_in_para016_0),
    .b_step10_in_para017_0 (b_step10_in_para017_0),
    .b_step10_in_para018_0 (b_step10_in_para018_0),
    .b_step10_in_para019_0 (b_step10_in_para019_0),
    .b_step10_in_para020_0 (b_step10_in_para020_0),
    .b_step10_in_para021_0 (b_step10_in_para021_0),
    .b_step10_in_para022_0 (b_step10_in_para022_0),
    .b_step10_in_para023_0 (b_step10_in_para023_0),
    .b_step10_in_para024_0 (b_step10_in_para024_0),
    .b_step10_in_para025_0 (b_step10_in_para025_0),
    .b_step10_in_para026_0 (b_step10_in_para026_0),
    .b_step10_in_para027_0 (b_step10_in_para027_0),
    .b_step10_in_para028_0 (b_step10_in_para028_0),
    .b_step10_in_para029_0 (b_step10_in_para029_0),
    .b_step10_in_para030_0 (b_step10_in_para030_0),
    .b_step10_in_para031_0 (b_step10_in_para031_0),
    .b_step10_in_para032_0 (b_step10_in_para032_0),
    .b_step10_in_para033_0 (b_step10_in_para033_0),
    .b_step10_in_para034_0 (b_step10_in_para034_0),
    .b_step10_in_para035_0 (b_step10_in_para035_0),
    .b_step10_in_para036_0 (b_step10_in_para036_0),
    .b_step10_in_para037_0 (b_step10_in_para037_0),
    .b_step10_in_para038_0 (b_step10_in_para038_0),
    .b_step10_in_para039_0 (b_step10_in_para039_0),
    .b_step10_in_para040_0 (b_step10_in_para040_0),
    .b_step10_in_para041_0 (b_step10_in_para041_0),
    .b_step10_in_para042_0 (b_step10_in_para042_0),
    .b_step10_in_para043_0 (b_step10_in_para043_0),
    .b_step10_in_para044_0 (b_step10_in_para044_0),
    .b_step10_in_para045_0 (b_step10_in_para045_0),
    .b_step10_in_para046_0 (b_step10_in_para046_0),
    .b_step10_in_para047_0 (b_step10_in_para047_0),
    .b_step10_in_para048_0 (b_step10_in_para048_0),
    .b_step10_in_para049_0 (b_step10_in_para049_0),
    .b_step10_in_para050_0 (b_step10_in_para050_0),
    .b_step10_in_para051_0 (b_step10_in_para051_0),
    .b_step10_in_para052_0 (b_step10_in_para052_0),
    .b_step10_in_para053_0 (b_step10_in_para053_0),
    .b_step10_in_para054_0 (b_step10_in_para054_0),
    .b_step10_in_para055_0 (b_step10_in_para055_0),
    .b_step10_in_para056_0 (b_step10_in_para056_0),
    .b_step10_in_para057_0 (b_step10_in_para057_0),
    .b_step10_in_para058_0 (b_step10_in_para058_0),
    .b_step10_in_para059_0 (b_step10_in_para059_0),
    .b_step10_in_para060_0 (b_step10_in_para060_0),
    .b_step10_in_para061_0 (b_step10_in_para061_0),
    .b_step10_in_para062_0 (b_step10_in_para062_0),
    .b_step10_in_para063_0 (b_step10_in_para063_0),
    .b_step10_in_para064_0 (b_step10_in_para064_0),
   
 
    .a_step10_out_para001_0 (a_step10_out_para001_0),
    .a_step10_out_para002_0 (a_step10_out_para002_0),
    .a_step10_out_para003_0 (a_step10_out_para003_0),
    .a_step10_out_para004_0 (a_step10_out_para004_0),
    .a_step10_out_para005_0 (a_step10_out_para005_0),
    .a_step10_out_para006_0 (a_step10_out_para006_0),
    .a_step10_out_para007_0 (a_step10_out_para007_0),
    .a_step10_out_para008_0 (a_step10_out_para008_0),
    .a_step10_out_para009_0 (a_step10_out_para009_0),
    .a_step10_out_para010_0 (a_step10_out_para010_0),
    .a_step10_out_para011_0 (a_step10_out_para011_0),
    .a_step10_out_para012_0 (a_step10_out_para012_0),
    .a_step10_out_para013_0 (a_step10_out_para013_0),
    .a_step10_out_para014_0 (a_step10_out_para014_0),
    .a_step10_out_para015_0 (a_step10_out_para015_0),
    .a_step10_out_para016_0 (a_step10_out_para016_0),
    .a_step10_out_para017_0 (a_step10_out_para017_0),
    .a_step10_out_para018_0 (a_step10_out_para018_0),
    .a_step10_out_para019_0 (a_step10_out_para019_0),
    .a_step10_out_para020_0 (a_step10_out_para020_0),
    .a_step10_out_para021_0 (a_step10_out_para021_0),
    .a_step10_out_para022_0 (a_step10_out_para022_0),
    .a_step10_out_para023_0 (a_step10_out_para023_0),
    .a_step10_out_para024_0 (a_step10_out_para024_0),
    .a_step10_out_para025_0 (a_step10_out_para025_0),
    .a_step10_out_para026_0 (a_step10_out_para026_0),
    .a_step10_out_para027_0 (a_step10_out_para027_0),
    .a_step10_out_para028_0 (a_step10_out_para028_0),
    .a_step10_out_para029_0 (a_step10_out_para029_0),
    .a_step10_out_para030_0 (a_step10_out_para030_0),
    .a_step10_out_para031_0 (a_step10_out_para031_0),
    .a_step10_out_para032_0 (a_step10_out_para032_0),
    .a_step10_out_para033_0 (a_step10_out_para033_0),
    .a_step10_out_para034_0 (a_step10_out_para034_0),
    .a_step10_out_para035_0 (a_step10_out_para035_0),
    .a_step10_out_para036_0 (a_step10_out_para036_0),
    .a_step10_out_para037_0 (a_step10_out_para037_0),
    .a_step10_out_para038_0 (a_step10_out_para038_0),
    .a_step10_out_para039_0 (a_step10_out_para039_0),
    .a_step10_out_para040_0 (a_step10_out_para040_0),
    .a_step10_out_para041_0 (a_step10_out_para041_0),
    .a_step10_out_para042_0 (a_step10_out_para042_0),
    .a_step10_out_para043_0 (a_step10_out_para043_0),
    .a_step10_out_para044_0 (a_step10_out_para044_0),
    .a_step10_out_para045_0 (a_step10_out_para045_0),
    .a_step10_out_para046_0 (a_step10_out_para046_0),
    .a_step10_out_para047_0 (a_step10_out_para047_0),
    .a_step10_out_para048_0 (a_step10_out_para048_0),
    .a_step10_out_para049_0 (a_step10_out_para049_0),
    .a_step10_out_para050_0 (a_step10_out_para050_0),
    .a_step10_out_para051_0 (a_step10_out_para051_0),
    .a_step10_out_para052_0 (a_step10_out_para052_0),
    .a_step10_out_para053_0 (a_step10_out_para053_0),
    .a_step10_out_para054_0 (a_step10_out_para054_0),
    .a_step10_out_para055_0 (a_step10_out_para055_0),
    .a_step10_out_para056_0 (a_step10_out_para056_0),
    .a_step10_out_para057_0 (a_step10_out_para057_0),
    .a_step10_out_para058_0 (a_step10_out_para058_0),
    .a_step10_out_para059_0 (a_step10_out_para059_0),
    .a_step10_out_para060_0 (a_step10_out_para060_0),
    .a_step10_out_para061_0 (a_step10_out_para061_0),
    .a_step10_out_para062_0 (a_step10_out_para062_0),
    .a_step10_out_para063_0 (a_step10_out_para063_0),
    .a_step10_out_para064_0 (a_step10_out_para064_0),
  
    .b_step10_out_para001_0 (b_step10_out_para001_0),
    .b_step10_out_para002_0 (b_step10_out_para002_0),
    .b_step10_out_para003_0 (b_step10_out_para003_0),
    .b_step10_out_para004_0 (b_step10_out_para004_0),
    .b_step10_out_para005_0 (b_step10_out_para005_0),
    .b_step10_out_para006_0 (b_step10_out_para006_0),
    .b_step10_out_para007_0 (b_step10_out_para007_0),
    .b_step10_out_para008_0 (b_step10_out_para008_0),
    .b_step10_out_para009_0 (b_step10_out_para009_0),
    .b_step10_out_para010_0 (b_step10_out_para010_0),
    .b_step10_out_para011_0 (b_step10_out_para011_0),
    .b_step10_out_para012_0 (b_step10_out_para012_0),
    .b_step10_out_para013_0 (b_step10_out_para013_0),
    .b_step10_out_para014_0 (b_step10_out_para014_0),
    .b_step10_out_para015_0 (b_step10_out_para015_0),
    .b_step10_out_para016_0 (b_step10_out_para016_0),
    .b_step10_out_para017_0 (b_step10_out_para017_0),
    .b_step10_out_para018_0 (b_step10_out_para018_0),
    .b_step10_out_para019_0 (b_step10_out_para019_0),
    .b_step10_out_para020_0 (b_step10_out_para020_0),
    .b_step10_out_para021_0 (b_step10_out_para021_0),
    .b_step10_out_para022_0 (b_step10_out_para022_0),
    .b_step10_out_para023_0 (b_step10_out_para023_0),
    .b_step10_out_para024_0 (b_step10_out_para024_0),
    .b_step10_out_para025_0 (b_step10_out_para025_0),
    .b_step10_out_para026_0 (b_step10_out_para026_0),
    .b_step10_out_para027_0 (b_step10_out_para027_0),
    .b_step10_out_para028_0 (b_step10_out_para028_0),
    .b_step10_out_para029_0 (b_step10_out_para029_0),
    .b_step10_out_para030_0 (b_step10_out_para030_0),
    .b_step10_out_para031_0 (b_step10_out_para031_0),
    .b_step10_out_para032_0 (b_step10_out_para032_0),
    .b_step10_out_para033_0 (b_step10_out_para033_0),
    .b_step10_out_para034_0 (b_step10_out_para034_0),
    .b_step10_out_para035_0 (b_step10_out_para035_0),
    .b_step10_out_para036_0 (b_step10_out_para036_0),
    .b_step10_out_para037_0 (b_step10_out_para037_0),
    .b_step10_out_para038_0 (b_step10_out_para038_0),
    .b_step10_out_para039_0 (b_step10_out_para039_0),
    .b_step10_out_para040_0 (b_step10_out_para040_0),
    .b_step10_out_para041_0 (b_step10_out_para041_0),
    .b_step10_out_para042_0 (b_step10_out_para042_0),
    .b_step10_out_para043_0 (b_step10_out_para043_0),
    .b_step10_out_para044_0 (b_step10_out_para044_0),
    .b_step10_out_para045_0 (b_step10_out_para045_0),
    .b_step10_out_para046_0 (b_step10_out_para046_0),
    .b_step10_out_para047_0 (b_step10_out_para047_0),
    .b_step10_out_para048_0 (b_step10_out_para048_0),
    .b_step10_out_para049_0 (b_step10_out_para049_0),
    .b_step10_out_para050_0 (b_step10_out_para050_0),
    .b_step10_out_para051_0 (b_step10_out_para051_0),
    .b_step10_out_para052_0 (b_step10_out_para052_0),
    .b_step10_out_para053_0 (b_step10_out_para053_0),
    .b_step10_out_para054_0 (b_step10_out_para054_0),
    .b_step10_out_para055_0 (b_step10_out_para055_0),
    .b_step10_out_para056_0 (b_step10_out_para056_0),
    .b_step10_out_para057_0 (b_step10_out_para057_0),
    .b_step10_out_para058_0 (b_step10_out_para058_0),
    .b_step10_out_para059_0 (b_step10_out_para059_0),
    .b_step10_out_para060_0 (b_step10_out_para060_0),
    .b_step10_out_para061_0 (b_step10_out_para061_0),
    .b_step10_out_para062_0 (b_step10_out_para062_0),
    .b_step10_out_para063_0 (b_step10_out_para063_0),
    .b_step10_out_para064_0 (b_step10_out_para064_0),
  
    .step10_done (step10_done)
);











//mode[1] & mode[0]

assign data_out_000 = (mode[1:0]==2'b11) ? a_step10_out_para001_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_00 : a_step5_in_para01_00;
assign data_out_001 = (mode[1:0]==2'b11) ? b_step10_out_para001_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_01 : a_step5_in_para01_01;
assign data_out_002 = (mode[1:0]==2'b11) ? a_step10_out_para002_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_02 : a_step5_in_para01_02;
assign data_out_003 = (mode[1:0]==2'b11) ? b_step10_out_para002_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_03 : a_step5_in_para01_03;
assign data_out_004 = (mode[1:0]==2'b11) ? a_step10_out_para003_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_04 : a_step5_in_para01_04;
assign data_out_005 = (mode[1:0]==2'b11) ? b_step10_out_para003_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_05 : a_step5_in_para01_05;
assign data_out_006 = (mode[1:0]==2'b11) ? a_step10_out_para004_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_06 : a_step5_in_para01_06;
assign data_out_007 = (mode[1:0]==2'b11) ? b_step10_out_para004_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_07 : a_step5_in_para01_07;
assign data_out_008 = (mode[1:0]==2'b11) ? a_step10_out_para005_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_08 : a_step5_in_para01_08;
assign data_out_009 = (mode[1:0]==2'b11) ? b_step10_out_para005_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_09 : a_step5_in_para01_09;
assign data_out_010 = (mode[1:0]==2'b11) ? a_step10_out_para006_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_10 : a_step5_in_para01_10;
assign data_out_011 = (mode[1:0]==2'b11) ? b_step10_out_para006_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_11 : a_step5_in_para01_11;
assign data_out_012 = (mode[1:0]==2'b11) ? a_step10_out_para007_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_12 : a_step5_in_para01_12;
assign data_out_013 = (mode[1:0]==2'b11) ? b_step10_out_para007_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_13 : a_step5_in_para01_13;
assign data_out_014 = (mode[1:0]==2'b11) ? a_step10_out_para008_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_14 : a_step5_in_para01_14;
assign data_out_015 = (mode[1:0]==2'b11) ? b_step10_out_para008_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_15 : a_step5_in_para01_15;

assign data_out_016 = (mode[1:0]==2'b11) ? a_step10_out_para009_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_16 : b_step5_in_para01_00;
assign data_out_017 = (mode[1:0]==2'b11) ? b_step10_out_para009_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_17 : b_step5_in_para01_01;
assign data_out_018 = (mode[1:0]==2'b11) ? a_step10_out_para010_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_18 : b_step5_in_para01_02;
assign data_out_019 = (mode[1:0]==2'b11) ? b_step10_out_para010_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_19 : b_step5_in_para01_03;
assign data_out_020 = (mode[1:0]==2'b11) ? a_step10_out_para011_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_20 : b_step5_in_para01_04;
assign data_out_021 = (mode[1:0]==2'b11) ? b_step10_out_para011_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_21 : b_step5_in_para01_05;
assign data_out_022 = (mode[1:0]==2'b11) ? a_step10_out_para012_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_22 : b_step5_in_para01_06;
assign data_out_023 = (mode[1:0]==2'b11) ? b_step10_out_para012_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_23 : b_step5_in_para01_07;
assign data_out_024 = (mode[1:0]==2'b11) ? a_step10_out_para013_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_24 : b_step5_in_para01_08;
assign data_out_025 = (mode[1:0]==2'b11) ? b_step10_out_para013_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_25 : b_step5_in_para01_09;
assign data_out_026 = (mode[1:0]==2'b11) ? a_step10_out_para014_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_26 : b_step5_in_para01_10;
assign data_out_027 = (mode[1:0]==2'b11) ? b_step10_out_para014_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_27 : b_step5_in_para01_11;
assign data_out_028 = (mode[1:0]==2'b11) ? a_step10_out_para015_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_28 : b_step5_in_para01_12;
assign data_out_029 = (mode[1:0]==2'b11) ? b_step10_out_para015_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_29 : b_step5_in_para01_13;
assign data_out_030 = (mode[1:0]==2'b11) ? a_step10_out_para016_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_30 : b_step5_in_para01_14;
assign data_out_031 = (mode[1:0]==2'b11) ? b_step10_out_para016_0 : (mode[1:0]==2'b10) ? a_step5_in_para01_31 : b_step5_in_para01_15;

assign data_out_032 = (mode[1:0]==2'b11) ? a_step10_out_para017_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_00 : a_step5_in_para01_16;
assign data_out_033 = (mode[1:0]==2'b11) ? b_step10_out_para017_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_01 : a_step5_in_para01_17;
assign data_out_034 = (mode[1:0]==2'b11) ? a_step10_out_para018_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_02 : a_step5_in_para01_18;
assign data_out_035 = (mode[1:0]==2'b11) ? b_step10_out_para018_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_03 : a_step5_in_para01_19;
assign data_out_036 = (mode[1:0]==2'b11) ? a_step10_out_para019_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_04 : a_step5_in_para01_20;
assign data_out_037 = (mode[1:0]==2'b11) ? b_step10_out_para019_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_05 : a_step5_in_para01_21;
assign data_out_038 = (mode[1:0]==2'b11) ? a_step10_out_para020_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_06 : a_step5_in_para01_22;
assign data_out_039 = (mode[1:0]==2'b11) ? b_step10_out_para020_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_07 : a_step5_in_para01_23;
assign data_out_040 = (mode[1:0]==2'b11) ? a_step10_out_para021_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_08 : a_step5_in_para01_24;
assign data_out_041 = (mode[1:0]==2'b11) ? b_step10_out_para021_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_09 : a_step5_in_para01_25;
assign data_out_042 = (mode[1:0]==2'b11) ? a_step10_out_para022_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_10 : a_step5_in_para01_26;
assign data_out_043 = (mode[1:0]==2'b11) ? b_step10_out_para022_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_11 : a_step5_in_para01_27;
assign data_out_044 = (mode[1:0]==2'b11) ? a_step10_out_para023_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_12 : a_step5_in_para01_28;
assign data_out_045 = (mode[1:0]==2'b11) ? b_step10_out_para023_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_13 : a_step5_in_para01_29;
assign data_out_046 = (mode[1:0]==2'b11) ? a_step10_out_para024_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_14 : a_step5_in_para01_30;
assign data_out_047 = (mode[1:0]==2'b11) ? b_step10_out_para024_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_15 : a_step5_in_para01_31;

assign data_out_048 = (mode[1:0]==2'b11) ? a_step10_out_para025_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_16 : b_step5_in_para01_16;
assign data_out_049 = (mode[1:0]==2'b11) ? b_step10_out_para025_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_17 : b_step5_in_para01_17;
assign data_out_050 = (mode[1:0]==2'b11) ? a_step10_out_para026_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_18 : b_step5_in_para01_18;
assign data_out_051 = (mode[1:0]==2'b11) ? b_step10_out_para026_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_19 : b_step5_in_para01_19;
assign data_out_052 = (mode[1:0]==2'b11) ? a_step10_out_para027_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_20 : b_step5_in_para01_20;
assign data_out_053 = (mode[1:0]==2'b11) ? b_step10_out_para027_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_21 : b_step5_in_para01_21;
assign data_out_054 = (mode[1:0]==2'b11) ? a_step10_out_para028_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_22 : b_step5_in_para01_22;
assign data_out_055 = (mode[1:0]==2'b11) ? b_step10_out_para028_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_23 : b_step5_in_para01_23;
assign data_out_056 = (mode[1:0]==2'b11) ? a_step10_out_para029_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_24 : b_step5_in_para01_24;
assign data_out_057 = (mode[1:0]==2'b11) ? b_step10_out_para029_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_25 : b_step5_in_para01_25;
assign data_out_058 = (mode[1:0]==2'b11) ? a_step10_out_para030_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_26 : b_step5_in_para01_26;
assign data_out_059 = (mode[1:0]==2'b11) ? b_step10_out_para030_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_27 : b_step5_in_para01_27;
assign data_out_060 = (mode[1:0]==2'b11) ? a_step10_out_para031_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_28 : b_step5_in_para01_28;
assign data_out_061 = (mode[1:0]==2'b11) ? b_step10_out_para031_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_29 : b_step5_in_para01_29;
assign data_out_062 = (mode[1:0]==2'b11) ? a_step10_out_para032_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_30 : b_step5_in_para01_30;
assign data_out_063 = (mode[1:0]==2'b11) ? b_step10_out_para032_0 : (mode[1:0]==2'b10) ? b_step5_in_para01_31 : b_step5_in_para01_31;



                                                         
assign data_out_064 = (mode[1:0]==2'b11) ? a_step10_out_para033_0 : 0;
assign data_out_065 = (mode[1:0]==2'b11) ? b_step10_out_para033_0 : 0;
assign data_out_066 = (mode[1:0]==2'b11) ? a_step10_out_para034_0 : 0;
assign data_out_067 = (mode[1:0]==2'b11) ? b_step10_out_para034_0 : 0;
assign data_out_068 = (mode[1:0]==2'b11) ? a_step10_out_para035_0 : 0;
assign data_out_069 = (mode[1:0]==2'b11) ? b_step10_out_para035_0 : 0;
assign data_out_070 = (mode[1:0]==2'b11) ? a_step10_out_para036_0 : 0;
assign data_out_071 = (mode[1:0]==2'b11) ? b_step10_out_para036_0 : 0;
assign data_out_072 = (mode[1:0]==2'b11) ? a_step10_out_para037_0 : 0;
assign data_out_073 = (mode[1:0]==2'b11) ? b_step10_out_para037_0 : 0;
assign data_out_074 = (mode[1:0]==2'b11) ? a_step10_out_para038_0 : 0;
assign data_out_075 = (mode[1:0]==2'b11) ? b_step10_out_para038_0 : 0;
assign data_out_076 = (mode[1:0]==2'b11) ? a_step10_out_para039_0 : 0;
assign data_out_077 = (mode[1:0]==2'b11) ? b_step10_out_para039_0 : 0;
assign data_out_078 = (mode[1:0]==2'b11) ? a_step10_out_para040_0 : 0;
assign data_out_079 = (mode[1:0]==2'b11) ? b_step10_out_para040_0 : 0;
assign data_out_080 = (mode[1:0]==2'b11) ? a_step10_out_para041_0 : 0;
assign data_out_081 = (mode[1:0]==2'b11) ? b_step10_out_para041_0 : 0;
assign data_out_082 = (mode[1:0]==2'b11) ? a_step10_out_para042_0 : 0;
assign data_out_083 = (mode[1:0]==2'b11) ? b_step10_out_para042_0 : 0;
assign data_out_084 = (mode[1:0]==2'b11) ? a_step10_out_para043_0 : 0;
assign data_out_085 = (mode[1:0]==2'b11) ? b_step10_out_para043_0 : 0;
assign data_out_086 = (mode[1:0]==2'b11) ? a_step10_out_para044_0 : 0;
assign data_out_087 = (mode[1:0]==2'b11) ? b_step10_out_para044_0 : 0;
assign data_out_088 = (mode[1:0]==2'b11) ? a_step10_out_para045_0 : 0;
assign data_out_089 = (mode[1:0]==2'b11) ? b_step10_out_para045_0 : 0;
assign data_out_090 = (mode[1:0]==2'b11) ? a_step10_out_para046_0 : 0;
assign data_out_091 = (mode[1:0]==2'b11) ? b_step10_out_para046_0 : 0;
assign data_out_092 = (mode[1:0]==2'b11) ? a_step10_out_para047_0 : 0;
assign data_out_093 = (mode[1:0]==2'b11) ? b_step10_out_para047_0 : 0;
assign data_out_094 = (mode[1:0]==2'b11) ? a_step10_out_para048_0 : 0;
assign data_out_095 = (mode[1:0]==2'b11) ? b_step10_out_para048_0 : 0;
                                                                    
assign data_out_096 = (mode[1:0]==2'b11) ? a_step10_out_para049_0 : 0;
assign data_out_097 = (mode[1:0]==2'b11) ? b_step10_out_para049_0 : 0;
assign data_out_098 = (mode[1:0]==2'b11) ? a_step10_out_para050_0 : 0;
assign data_out_099 = (mode[1:0]==2'b11) ? b_step10_out_para050_0 : 0;
assign data_out_100 = (mode[1:0]==2'b11) ? a_step10_out_para051_0 : 0;
assign data_out_101 = (mode[1:0]==2'b11) ? b_step10_out_para051_0 : 0;
assign data_out_102 = (mode[1:0]==2'b11) ? a_step10_out_para052_0 : 0;
assign data_out_103 = (mode[1:0]==2'b11) ? b_step10_out_para052_0 : 0;
assign data_out_104 = (mode[1:0]==2'b11) ? a_step10_out_para053_0 : 0;
assign data_out_105 = (mode[1:0]==2'b11) ? b_step10_out_para053_0 : 0;
assign data_out_106 = (mode[1:0]==2'b11) ? a_step10_out_para054_0 : 0;
assign data_out_107 = (mode[1:0]==2'b11) ? b_step10_out_para054_0 : 0;
assign data_out_108 = (mode[1:0]==2'b11) ? a_step10_out_para055_0 : 0;
assign data_out_109 = (mode[1:0]==2'b11) ? b_step10_out_para055_0 : 0;
assign data_out_110 = (mode[1:0]==2'b11) ? a_step10_out_para056_0 : 0;
assign data_out_111 = (mode[1:0]==2'b11) ? b_step10_out_para056_0 : 0;
                                                                    
assign data_out_112 = (mode[1:0]==2'b11) ? a_step10_out_para057_0 : 0;
assign data_out_113 = (mode[1:0]==2'b11) ? b_step10_out_para057_0 : 0;
assign data_out_114 = (mode[1:0]==2'b11) ? a_step10_out_para058_0 : 0;
assign data_out_115 = (mode[1:0]==2'b11) ? b_step10_out_para058_0 : 0;
assign data_out_116 = (mode[1:0]==2'b11) ? a_step10_out_para059_0 : 0;
assign data_out_117 = (mode[1:0]==2'b11) ? b_step10_out_para059_0 : 0;
assign data_out_118 = (mode[1:0]==2'b11) ? a_step10_out_para060_0 : 0;
assign data_out_119 = (mode[1:0]==2'b11) ? b_step10_out_para060_0 : 0;
assign data_out_120 = (mode[1:0]==2'b11) ? a_step10_out_para061_0 : 0;
assign data_out_121 = (mode[1:0]==2'b11) ? b_step10_out_para061_0 : 0;
assign data_out_122 = (mode[1:0]==2'b11) ? a_step10_out_para062_0 : 0;
assign data_out_123 = (mode[1:0]==2'b11) ? b_step10_out_para062_0 : 0;
assign data_out_124 = (mode[1:0]==2'b11) ? a_step10_out_para063_0 : 0;
assign data_out_125 = (mode[1:0]==2'b11) ? b_step10_out_para063_0 : 0;
assign data_out_126 = (mode[1:0]==2'b11) ? a_step10_out_para064_0 : 0;
assign data_out_127 = (mode[1:0]==2'b11) ? b_step10_out_para064_0 : 0;





endmodule