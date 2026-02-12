`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 22:44:37
// Design Name: 
// Module Name: Stage2_Transpose
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Stage2_Transpose(
    input  wire          clk,
    input  wire          rstn,
    input  wire          stage2_wr_enable,
    input  wire [`DW-1:0] data_step6_in_para01_00,
    input  wire [`DW-1:0] data_step6_in_para01_01,
    input  wire [`DW-1:0] data_step6_in_para01_02,
    input  wire [`DW-1:0] data_step6_in_para01_03,
    input  wire [`DW-1:0] data_step6_in_para01_04,
    input  wire [`DW-1:0] data_step6_in_para01_05,
    input  wire [`DW-1:0] data_step6_in_para01_06,
    input  wire [`DW-1:0] data_step6_in_para01_07,
    input  wire [`DW-1:0] data_step6_in_para01_08,
    input  wire [`DW-1:0] data_step6_in_para01_09,
    input  wire [`DW-1:0] data_step6_in_para01_10,
    input  wire [`DW-1:0] data_step6_in_para01_11,
    input  wire [`DW-1:0] data_step6_in_para01_12,
    input  wire [`DW-1:0] data_step6_in_para01_13,
    input  wire [`DW-1:0] data_step6_in_para01_14,
    input  wire [`DW-1:0] data_step6_in_para01_15,
    input  wire [`DW-1:0] data_step6_in_para01_16,
    input  wire [`DW-1:0] data_step6_in_para01_17,
    input  wire [`DW-1:0] data_step6_in_para01_18,
    input  wire [`DW-1:0] data_step6_in_para01_19,
    input  wire [`DW-1:0] data_step6_in_para01_20,
    input  wire [`DW-1:0] data_step6_in_para01_21,
    input  wire [`DW-1:0] data_step6_in_para01_22,
    input  wire [`DW-1:0] data_step6_in_para01_23,
    input  wire [`DW-1:0] data_step6_in_para01_24,
    input  wire [`DW-1:0] data_step6_in_para01_25,
    input  wire [`DW-1:0] data_step6_in_para01_26,
    input  wire [`DW-1:0] data_step6_in_para01_27,
    input  wire [`DW-1:0] data_step6_in_para01_28,
    input  wire [`DW-1:0] data_step6_in_para01_29,
    input  wire [`DW-1:0] data_step6_in_para01_30,
    input  wire [`DW-1:0] data_step6_in_para01_31,
    input  wire [`DW-1:0] data_step6_in_para01_32,
    input  wire [`DW-1:0] data_step6_in_para01_33,
    input  wire [`DW-1:0] data_step6_in_para01_34,
    input  wire [`DW-1:0] data_step6_in_para01_35,
    input  wire [`DW-1:0] data_step6_in_para01_36,
    input  wire [`DW-1:0] data_step6_in_para01_37,
    input  wire [`DW-1:0] data_step6_in_para01_38,
    input  wire [`DW-1:0] data_step6_in_para01_39,
    input  wire [`DW-1:0] data_step6_in_para01_40,
    input  wire [`DW-1:0] data_step6_in_para01_41,
    input  wire [`DW-1:0] data_step6_in_para01_42,
    input  wire [`DW-1:0] data_step6_in_para01_43,
    input  wire [`DW-1:0] data_step6_in_para01_44,
    input  wire [`DW-1:0] data_step6_in_para01_45,
    input  wire [`DW-1:0] data_step6_in_para01_46,
    input  wire [`DW-1:0] data_step6_in_para01_47,
    input  wire [`DW-1:0] data_step6_in_para01_48,
    input  wire [`DW-1:0] data_step6_in_para01_49,
    input  wire [`DW-1:0] data_step6_in_para01_50,
    input  wire [`DW-1:0] data_step6_in_para01_51,
    input  wire [`DW-1:0] data_step6_in_para01_52,
    input  wire [`DW-1:0] data_step6_in_para01_53,
    input  wire [`DW-1:0] data_step6_in_para01_54,
    input  wire [`DW-1:0] data_step6_in_para01_55,
    input  wire [`DW-1:0] data_step6_in_para01_56,
    input  wire [`DW-1:0] data_step6_in_para01_57,
    input  wire [`DW-1:0] data_step6_in_para01_58,
    input  wire [`DW-1:0] data_step6_in_para01_59,
    input  wire [`DW-1:0] data_step6_in_para01_60,
    input  wire [`DW-1:0] data_step6_in_para01_61,
    input  wire [`DW-1:0] data_step6_in_para01_62,
    input  wire [`DW-1:0] data_step6_in_para01_63,
   
    output reg [`DW-1:0] data_step6_out_para01_00,
    output reg [`DW-1:0] data_step6_out_para01_01,
    output reg [`DW-1:0] data_step6_out_para01_02,
    output reg [`DW-1:0] data_step6_out_para01_03,
    output reg [`DW-1:0] data_step6_out_para01_04,
    output reg [`DW-1:0] data_step6_out_para01_05,
    output reg [`DW-1:0] data_step6_out_para01_06,
    output reg [`DW-1:0] data_step6_out_para01_07,
    output reg [`DW-1:0] data_step6_out_para01_08,
    output reg [`DW-1:0] data_step6_out_para01_09,
    output reg [`DW-1:0] data_step6_out_para01_10,
    output reg [`DW-1:0] data_step6_out_para01_11,
    output reg [`DW-1:0] data_step6_out_para01_12,
    output reg [`DW-1:0] data_step6_out_para01_13,
    output reg [`DW-1:0] data_step6_out_para01_14,
    output reg [`DW-1:0] data_step6_out_para01_15,
    output reg [`DW-1:0] data_step6_out_para02_00,
    output reg [`DW-1:0] data_step6_out_para02_01,
    output reg [`DW-1:0] data_step6_out_para02_02,
    output reg [`DW-1:0] data_step6_out_para02_03,
    output reg [`DW-1:0] data_step6_out_para02_04,
    output reg [`DW-1:0] data_step6_out_para02_05,
    output reg [`DW-1:0] data_step6_out_para02_06,
    output reg [`DW-1:0] data_step6_out_para02_07,
    output reg [`DW-1:0] data_step6_out_para02_08,
    output reg [`DW-1:0] data_step6_out_para02_09,
    output reg [`DW-1:0] data_step6_out_para02_10,
    output reg [`DW-1:0] data_step6_out_para02_11,
    output reg [`DW-1:0] data_step6_out_para02_12,
    output reg [`DW-1:0] data_step6_out_para02_13,
    output reg [`DW-1:0] data_step6_out_para02_14,
    output reg [`DW-1:0] data_step6_out_para02_15,
    output reg [`DW-1:0] data_step6_out_para03_00,
    output reg [`DW-1:0] data_step6_out_para03_01,
    output reg [`DW-1:0] data_step6_out_para03_02,
    output reg [`DW-1:0] data_step6_out_para03_03,
    output reg [`DW-1:0] data_step6_out_para03_04,
    output reg [`DW-1:0] data_step6_out_para03_05,
    output reg [`DW-1:0] data_step6_out_para03_06,
    output reg [`DW-1:0] data_step6_out_para03_07,
    output reg [`DW-1:0] data_step6_out_para03_08,
    output reg [`DW-1:0] data_step6_out_para03_09,
    output reg [`DW-1:0] data_step6_out_para03_10,
    output reg [`DW-1:0] data_step6_out_para03_11,
    output reg [`DW-1:0] data_step6_out_para03_12,
    output reg [`DW-1:0] data_step6_out_para03_13,
    output reg [`DW-1:0] data_step6_out_para03_14,
    output reg [`DW-1:0] data_step6_out_para03_15,
    output reg [`DW-1:0] data_step6_out_para04_00,
    output reg [`DW-1:0] data_step6_out_para04_01,
    output reg [`DW-1:0] data_step6_out_para04_02,
    output reg [`DW-1:0] data_step6_out_para04_03,
    output reg [`DW-1:0] data_step6_out_para04_04,
    output reg [`DW-1:0] data_step6_out_para04_05,
    output reg [`DW-1:0] data_step6_out_para04_06,
    output reg [`DW-1:0] data_step6_out_para04_07,
    output reg [`DW-1:0] data_step6_out_para04_08,
    output reg [`DW-1:0] data_step6_out_para04_09,
    output reg [`DW-1:0] data_step6_out_para04_10,
    output reg [`DW-1:0] data_step6_out_para04_11,
    output reg [`DW-1:0] data_step6_out_para04_12,
    output reg [`DW-1:0] data_step6_out_para04_13,
    output reg [`DW-1:0] data_step6_out_para04_14,
    output reg [`DW-1:0] data_step6_out_para04_15,
   
    output reg step6_done
);


    
                                                  

                                              
                                              
                                              
                                              
//step6 FOFo                                  
                                              
wire [`DW*64-1:0] fifo_001_step6_in_concat64; 
wire [`DW*64-1:0] fifo_002_step6_in_concat64; 
wire [`DW*64-1:0] fifo_003_step6_in_concat64; 
wire [`DW*64-1:0] fifo_004_step6_in_concat64; 
wire [`DW*64-1:0] fifo_005_step6_in_concat64; 
wire [`DW*64-1:0] fifo_006_step6_in_concat64; 
wire [`DW*64-1:0] fifo_007_step6_in_concat64; 
wire [`DW*64-1:0] fifo_008_step6_in_concat64; 
wire [`DW*64-1:0] fifo_009_step6_in_concat64; 
wire [`DW*64-1:0] fifo_010_step6_in_concat64; 
wire [`DW*64-1:0] fifo_011_step6_in_concat64; 
wire [`DW*64-1:0] fifo_012_step6_in_concat64; 
wire [`DW*64-1:0] fifo_013_step6_in_concat64; 
wire [`DW*64-1:0] fifo_014_step6_in_concat64; 
wire [`DW*64-1:0] fifo_015_step6_in_concat64; 
wire [`DW*64-1:0] fifo_016_step6_in_concat64; 

wire [`DW*4-1:0] fifo_001_step6_out_concat16;
wire [`DW*4-1:0] fifo_002_step6_out_concat16;
wire [`DW*4-1:0] fifo_003_step6_out_concat16;
wire [`DW*4-1:0] fifo_004_step6_out_concat16;
wire [`DW*4-1:0] fifo_005_step6_out_concat16;
wire [`DW*4-1:0] fifo_006_step6_out_concat16;
wire [`DW*4-1:0] fifo_007_step6_out_concat16;
wire [`DW*4-1:0] fifo_008_step6_out_concat16;
wire [`DW*4-1:0] fifo_009_step6_out_concat16;
wire [`DW*4-1:0] fifo_010_step6_out_concat16;
wire [`DW*4-1:0] fifo_011_step6_out_concat16;
wire [`DW*4-1:0] fifo_012_step6_out_concat16;
wire [`DW*4-1:0] fifo_013_step6_out_concat16;
wire [`DW*4-1:0] fifo_014_step6_out_concat16;
wire [`DW*4-1:0] fifo_015_step6_out_concat16;
wire [`DW*4-1:0] fifo_016_step6_out_concat16;


//transposition FIFO 

assign fifo_001_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_002_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_003_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_004_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_005_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_006_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_007_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_008_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_009_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_010_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_011_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_012_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_013_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_014_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_015_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};
assign fifo_016_step6_in_concat64 = {data_step6_in_para01_63, data_step6_in_para01_62, data_step6_in_para01_61, data_step6_in_para01_60, data_step6_in_para01_59, data_step6_in_para01_58, data_step6_in_para01_57, data_step6_in_para01_56, data_step6_in_para01_55, data_step6_in_para01_54, data_step6_in_para01_53, data_step6_in_para01_52, data_step6_in_para01_51, data_step6_in_para01_50, data_step6_in_para01_49, data_step6_in_para01_48, data_step6_in_para01_47, data_step6_in_para01_46, data_step6_in_para01_45, data_step6_in_para01_44, data_step6_in_para01_43, data_step6_in_para01_42, data_step6_in_para01_41, data_step6_in_para01_40, data_step6_in_para01_39, data_step6_in_para01_38, data_step6_in_para01_37, data_step6_in_para01_36, data_step6_in_para01_35, data_step6_in_para01_34, data_step6_in_para01_33, data_step6_in_para01_32, data_step6_in_para01_31, data_step6_in_para01_30, data_step6_in_para01_29, data_step6_in_para01_28, data_step6_in_para01_27, data_step6_in_para01_26, data_step6_in_para01_25, data_step6_in_para01_24, data_step6_in_para01_23, data_step6_in_para01_22, data_step6_in_para01_21, data_step6_in_para01_20, data_step6_in_para01_19, data_step6_in_para01_18, data_step6_in_para01_17, data_step6_in_para01_16, data_step6_in_para01_15, data_step6_in_para01_14, data_step6_in_para01_13, data_step6_in_para01_12, data_step6_in_para01_11, data_step6_in_para01_10, data_step6_in_para01_09, data_step6_in_para01_08, data_step6_in_para01_07, data_step6_in_para01_06, data_step6_in_para01_05, data_step6_in_para01_04, data_step6_in_para01_03, data_step6_in_para01_02, data_step6_in_para01_01, data_step6_in_para01_00};




//reg [3:0] stage2_wr_group_cnt; // 0~3, 控制当前写的 FIFO �? no use this signal
reg [15:0] stage2_wr_en;        // 64个FIFO写使�?


reg [8:0] stage2_write_cycle;   // 0~63
wire [3:0] stage2_write_group = stage2_write_cycle[8:5]; // 0~15 代表16�?
wire [4:0] stage2_write_phase = stage2_write_cycle[4:0]; // 每组4周期



always @(posedge clk or negedge rstn) begin
    if (!rstn)
        stage2_write_cycle <= 0;
    else if (stage2_wr_enable) // 外部写使�?
        stage2_write_cycle <= stage2_write_cycle + 1'b1;
end

// 写使能分组控�?
//integer i;
//always @(*) begin
    
//        stage2_wr_en =0;

//    // 假设�?0对应 FIFO0-15，组1对应 FIFO16-31，组2对应 FIFO32-47，组3对应 FIFO48-63
//    for (i=0; i<1; i=i+1) begin
//        stage2_wr_en[stage2_write_group+i] = stage2_wr_enable; 
//    end
//end

always @(*) begin
    stage2_wr_en = 16'b0;
    stage2_wr_en[stage2_write_group] = stage2_wr_enable;
end



//reg stage2_read_enable;
wire stage2_read_enable;
reg [15:0] stage2_rd_en;        // 64个FIFO读使�?

wire stage2_fifo_016_empty;
assign stage2_read_enable=!stage2_fifo_016_empty;


//always @(posedge clk or negedge rstn) begin
//    if (!rstn)
//        stage2_read_enable <= 0;
//    else if (stage2_write_cycle==9'd479) // 外部写使�?
//        stage2_read_enable <=  1'b1;
//        else
//         stage2_read_enable <=  stage2_read_enable;
//end



reg stage2_read_enable_d1;
reg stage2_read_enable_d2;
always@(posedge clk or negedge rstn) begin
    if (!rstn) begin
        stage2_read_enable_d1 <= 0;
        stage2_read_enable_d2 <= 0;
    end
    else begin
        stage2_read_enable_d1 <= stage2_read_enable;
        stage2_read_enable_d2 <= stage2_read_enable_d1;
    end
end

reg [8:0] stage2_read_cycle;    // 0~63
//wire [3:0] read_col = read_cycle[5:2];     // 0~15 读第几列
//wire [3:0] read_row = read_cycle[1:0];     // 0~3 读位�?(对应4次循�?)
wire [2:0] stage2_read_phase = stage2_read_cycle[6:4];     // 0~15 读第几列
wire [1:0] stage2_read_group = stage2_read_cycle[3:2];     // 0~3 读位�?(对应4次循�?)
//wire [3:0] stage2_read_fifo_rd_group = stage2_read_cycle[3:0];     // 0~3 读位�?(对应4次循�?)

always @(posedge clk or negedge rstn) begin
    if (!rstn)
        stage2_read_cycle <= 0;
    else if (stage2_read_enable) // 外部写使�?
        stage2_read_cycle <= stage2_read_cycle + 1'b1;
//        else
//         stage2_read_cycle <= 0;
end

//integer j;
//always @(*) begin
    
//        stage2_rd_en = 0;

//    // 假设�?0对应 FIFO0-15，组1对应 FIFO16-31，组2对应 FIFO32-47，组3对应 FIFO48-63
//    for (j=0; j<16; j=j+1) begin
//       stage2_rd_en[j ]  = stage2_read_enable; 
//    end
//end

//always @(*) begin

//    stage2_rd_en[15:0] = {16{stage2_read_enable}};
//end

always @(*) begin
    stage2_rd_en = stage2_read_enable ? 16'b1111_1111_1111_1111 : 16'b0;
end

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_001 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_001_step6_in_concat64),
    //.wr_en(fifo_01_wr_en),
    .wr_en(stage2_wr_en [0]),
    //.full(stage2_fifo_001_full),
    //.half_full(stage2_fifo_01_half_full),
    //.almost_full(stage2_fifo_001_almost_full),
    //.rd_en(fifo_01_rd_en),
    .rd_en(stage2_rd_en [0]),
    .rd_data(fifo_001_step6_out_concat16),
    .empty(stage2_fifo_001_empty)
    //.almost_empty(stage2_fifo_001_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_002 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_002_step6_in_concat64),
    //.wr_en(fifo_02_wr_en),
    .wr_en(stage2_wr_en [1]),
    //.full(stage2_fifo_002_full),
    //.half_full(stage2_fifo_02_half_full),
    //.almost_full(stage2_fifo_002_almost_full),
    //.rd_en(fifo_02_rd_en),
    .rd_en(stage2_rd_en [1]),
    .rd_data(fifo_002_step6_out_concat16),
    .empty(stage2_fifo_002_empty)
    //.almost_empty(stage2_fifo_002_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_003 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_003_step6_in_concat64),
    //.wr_en(fifo_03_wr_en),
    .wr_en(stage2_wr_en [2]),
    //.full(stage2_fifo_003_full),
    //.half_full(stage2_fifo_03_half_full),
    //.almost_full(stage2_fifo_003_almost_full),
    //.rd_en(fifo_03_rd_en),
    .rd_en(stage2_rd_en [2]),
    .rd_data(fifo_003_step6_out_concat16),
    .empty(stage2_fifo_003_empty)
    //.almost_empty(stage2_fifo_003_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_004 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_004_step6_in_concat64),
    //.wr_en(fifo_04_wr_en),
    .wr_en(stage2_wr_en [3]),
    //.full(stage2_fifo_004_full),
    //.half_full(stage2_fifo_04_half_full),
    //.almost_full(stage2_fifo_004_almost_full),
    //.rd_en(fifo_04_rd_en),
    .rd_en(stage2_rd_en [3]),
    .rd_data(fifo_004_step6_out_concat16),
    .empty(stage2_fifo_004_empty)
    //.almost_empty(stage2_fifo_004_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_005 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_005_step6_in_concat64),
    //.wr_en(fifo_05_wr_en),
    .wr_en(stage2_wr_en [4]),
    //.full(stage2_fifo_005_full),
    //.half_full(stage2_fifo_05_half_full),
    //.almost_full(stage2_fifo_005_almost_full),
    //.rd_en(fifo_05_rd_en),
    .rd_en(stage2_rd_en [4]),
    .rd_data(fifo_005_step6_out_concat16),
    .empty(stage2_fifo_005_empty)
    //.almost_empty(stage2_fifo_005_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_006 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_006_step6_in_concat64),
    //.wr_en(fifo_06_wr_en),
    .wr_en(stage2_wr_en [5]),
    //.full(stage2_fifo_006_full),
    //.half_full(stage2_fifo_06_half_full),
    //.almost_full(stage2_fifo_006_almost_full),
    //.rd_en(fifo_06_rd_en),
    .rd_en(stage2_rd_en [5]),
    .rd_data(fifo_006_step6_out_concat16),
    .empty(stage2_fifo_006_empty)
    //.almost_empty(stage2_fifo_006_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_007 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_007_step6_in_concat64),
    //.wr_en(fifo_07_wr_en),
    .wr_en(stage2_wr_en [6]),
    //.full(stage2_fifo_007_full),
    //.half_full(stage2_fifo_07_half_full),
    //.almost_full(stage2_fifo_007_almost_full),
    //.rd_en(fifo_07_rd_en),
    .rd_en(stage2_rd_en [6]),
    .rd_data(fifo_007_step6_out_concat16),
    .empty(stage2_fifo_007_empty)
    //.almost_empty(stage2_fifo_007_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_008 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_008_step6_in_concat64),
    //.wr_en(fifo_08_wr_en),
    .wr_en(stage2_wr_en [7]),
    //.full(stage2_fifo_008_full),
    //.half_full(stage2_fifo_08_half_full),
    //.almost_full(stage2_fifo_008_almost_full),
    //.rd_en(fifo_08_rd_en),
    .rd_en(stage2_rd_en [7]),
    .rd_data(fifo_008_step6_out_concat16),
    .empty(stage2_fifo_008_empty)
    //.almost_empty(stage2_fifo_008_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_009 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_009_step6_in_concat64),
    //.wr_en(fifo_09_wr_en),
    .wr_en(stage2_wr_en [8]),
    //.full(stage2_fifo_009_full),
    //.half_full(stage2_fifo_09_half_full),
    //.almost_full(stage2_fifo_009_almost_full),
    //.rd_en(fifo_09_rd_en),
    .rd_en(stage2_rd_en [8]),
    .rd_data(fifo_009_step6_out_concat16),
    .empty(stage2_fifo_009_empty)
    //.almost_empty(stage2_fifo_009_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_010 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_010_step6_in_concat64),
    //.wr_en(fifo_10_wr_en),
    .wr_en(stage2_wr_en [9]),
    //.full(stage2_fifo_010_full),
    //.half_full(stage2_fifo_10_half_full),
    //.almost_full(stage2_fifo_010_almost_full),
    //.rd_en(fifo_10_rd_en),
    .rd_en(stage2_rd_en [9]),
    .rd_data(fifo_010_step6_out_concat16),
    .empty(stage2_fifo_010_empty)
    //.almost_empty(stage2_fifo_010_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_011 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_011_step6_in_concat64),
    //.wr_en(fifo_11_wr_en),
    .wr_en(stage2_wr_en [10]),
    //.full(stage2_fifo_011_full),
    //.half_full(stage2_fifo_11_half_full),
    //.almost_full(stage2_fifo_011_almost_full),
    //.rd_en(fifo_11_rd_en),
    .rd_en(stage2_rd_en [10]),
    .rd_data(fifo_011_step6_out_concat16),
    .empty(stage2_fifo_011_empty)
    //.almost_empty(stage2_fifo_011_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_012 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_012_step6_in_concat64),
    //.wr_en(fifo_12_wr_en),
    .wr_en(stage2_wr_en [11]),
    //.full(stage2_fifo_012_full),
    //.half_full(stage2_fifo_12_half_full),
    //.almost_full(stage2_fifo_012_almost_full),
    //.rd_en(fifo_12_rd_en),
    .rd_en(stage2_rd_en [11]),
    .rd_data(fifo_012_step6_out_concat16),
    .empty(stage2_fifo_012_empty)
    //.almost_empty(stage2_fifo_012_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_013 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_013_step6_in_concat64),
    //.wr_en(fifo_13_wr_en),
    .wr_en(stage2_wr_en [12]),
    //.full(stage2_fifo_013_full),
    //.half_full(stage2_fifo_13_half_full),
    //.almost_full(stage2_fifo_013_almost_full),
    //.rd_en(fifo_13_rd_en),
    .rd_en(stage2_rd_en [12]),
    .rd_data(fifo_013_step6_out_concat16),
    .empty(stage2_fifo_013_empty)
    //.almost_empty(stage2_fifo_013_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_014 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_014_step6_in_concat64),
    //.wr_en(fifo_14_wr_en),
    .wr_en(stage2_wr_en [13]),
    //.full(stage2_fifo_014_full),
    //.half_full(stage2_fifo_14_half_full),
    //.almost_full(stage2_fifo_014_almost_full),
    //.rd_en(fifo_14_rd_en),
    .rd_en(stage2_rd_en [13]),
    .rd_data(fifo_014_step6_out_concat16),
    .empty(stage2_fifo_014_empty)
    //.almost_empty(stage2_fifo_014_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_015 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_015_step6_in_concat64),
    //.wr_en(fifo_15_wr_en),
    .wr_en(stage2_wr_en [14]),
    //.full(stage2_fifo_015_full),
    //.half_full(stage2_fifo_15_half_full),
    //.almost_full(stage2_fifo_015_almost_full),
    //.rd_en(fifo_15_rd_en),
    .rd_en(stage2_rd_en [14]),
    .rd_data(fifo_015_step6_out_concat16),
    .empty(stage2_fifo_015_empty)
    //.almost_empty(stage2_fifo_015_almost_empty)
);

sync_fifo_wr64x36_rd16x36_d16 Stage2_FIFO_016 (
    .clk(clk),
    .rst_n(rstn),
    .wr_data(fifo_016_step6_in_concat64),
    //.wr_en(fifo_16_wr_en),
    .wr_en(stage2_wr_en [15]),
    //.full(stage2_fifo_016_full),
    //.half_full(stage2_fifo_16_half_full),
    //.almost_full(stage2_fifo_016_almost_full),
    //.rd_en(fifo_16_rd_en),
    .rd_en(stage2_rd_en [15]),
    .rd_data(fifo_016_step6_out_concat16),
    .empty(stage2_fifo_016_empty)
    //.almost_empty(stage2_fifo_016_almost_empty)
);








 reg  stage2_FIFO_rd_data_split_group;
always @(posedge clk or negedge rstn) begin
    if (!rstn)
        stage2_FIFO_rd_data_split_group <= 0;
     else
        stage2_FIFO_rd_data_split_group <= 0;
end

always @(*) begin
    case (stage2_FIFO_rd_data_split_group) 
        1'b0:begin
       {data_step6_out_para04_00, data_step6_out_para03_00, data_step6_out_para02_00, data_step6_out_para01_00} = fifo_001_step6_out_concat16;
       {data_step6_out_para04_01, data_step6_out_para03_01, data_step6_out_para02_01, data_step6_out_para01_01} = fifo_002_step6_out_concat16;
       {data_step6_out_para04_02, data_step6_out_para03_02, data_step6_out_para02_02, data_step6_out_para01_02} = fifo_003_step6_out_concat16;
       {data_step6_out_para04_03, data_step6_out_para03_03, data_step6_out_para02_03, data_step6_out_para01_03} = fifo_004_step6_out_concat16;
       {data_step6_out_para04_04, data_step6_out_para03_04, data_step6_out_para02_04, data_step6_out_para01_04} = fifo_005_step6_out_concat16;
       {data_step6_out_para04_05, data_step6_out_para03_05, data_step6_out_para02_05, data_step6_out_para01_05} = fifo_006_step6_out_concat16;
       {data_step6_out_para04_06, data_step6_out_para03_06, data_step6_out_para02_06, data_step6_out_para01_06} = fifo_007_step6_out_concat16;
       {data_step6_out_para04_07, data_step6_out_para03_07, data_step6_out_para02_07, data_step6_out_para01_07} = fifo_008_step6_out_concat16;
       {data_step6_out_para04_08, data_step6_out_para03_08, data_step6_out_para02_08, data_step6_out_para01_08} = fifo_009_step6_out_concat16;
       {data_step6_out_para04_09, data_step6_out_para03_09, data_step6_out_para02_09, data_step6_out_para01_09} = fifo_010_step6_out_concat16;
       {data_step6_out_para04_10, data_step6_out_para03_10, data_step6_out_para02_10, data_step6_out_para01_10} = fifo_011_step6_out_concat16;
       {data_step6_out_para04_11, data_step6_out_para03_11, data_step6_out_para02_11, data_step6_out_para01_11} = fifo_012_step6_out_concat16;
       {data_step6_out_para04_12, data_step6_out_para03_12, data_step6_out_para02_12, data_step6_out_para01_12} = fifo_013_step6_out_concat16;
       {data_step6_out_para04_13, data_step6_out_para03_13, data_step6_out_para02_13, data_step6_out_para01_13} = fifo_014_step6_out_concat16;
       {data_step6_out_para04_14, data_step6_out_para03_14, data_step6_out_para02_14, data_step6_out_para01_14} = fifo_015_step6_out_concat16;
       {data_step6_out_para04_15, data_step6_out_para03_15, data_step6_out_para02_15, data_step6_out_para01_15} = fifo_016_step6_out_concat16;

        end
        
       default         begin
       {data_step6_out_para04_00, data_step6_out_para03_00, data_step6_out_para02_00, data_step6_out_para01_00} = fifo_001_step6_out_concat16;
       {data_step6_out_para04_01, data_step6_out_para03_01, data_step6_out_para02_01, data_step6_out_para01_01} = fifo_002_step6_out_concat16;
       {data_step6_out_para04_02, data_step6_out_para03_02, data_step6_out_para02_02, data_step6_out_para01_02} = fifo_003_step6_out_concat16;
       {data_step6_out_para04_03, data_step6_out_para03_03, data_step6_out_para02_03, data_step6_out_para01_03} = fifo_004_step6_out_concat16;
       {data_step6_out_para04_04, data_step6_out_para03_04, data_step6_out_para02_04, data_step6_out_para01_04} = fifo_005_step6_out_concat16;
       {data_step6_out_para04_05, data_step6_out_para03_05, data_step6_out_para02_05, data_step6_out_para01_05} = fifo_006_step6_out_concat16;
       {data_step6_out_para04_06, data_step6_out_para03_06, data_step6_out_para02_06, data_step6_out_para01_06} = fifo_007_step6_out_concat16;
       {data_step6_out_para04_07, data_step6_out_para03_07, data_step6_out_para02_07, data_step6_out_para01_07} = fifo_008_step6_out_concat16;
       {data_step6_out_para04_08, data_step6_out_para03_08, data_step6_out_para02_08, data_step6_out_para01_08} = fifo_009_step6_out_concat16;
       {data_step6_out_para04_09, data_step6_out_para03_09, data_step6_out_para02_09, data_step6_out_para01_09} = fifo_010_step6_out_concat16;
       {data_step6_out_para04_10, data_step6_out_para03_10, data_step6_out_para02_10, data_step6_out_para01_10} = fifo_011_step6_out_concat16;
       {data_step6_out_para04_11, data_step6_out_para03_11, data_step6_out_para02_11, data_step6_out_para01_11} = fifo_012_step6_out_concat16;
       {data_step6_out_para04_12, data_step6_out_para03_12, data_step6_out_para02_12, data_step6_out_para01_12} = fifo_013_step6_out_concat16;
       {data_step6_out_para04_13, data_step6_out_para03_13, data_step6_out_para02_13, data_step6_out_para01_13} = fifo_014_step6_out_concat16;
       {data_step6_out_para04_14, data_step6_out_para03_14, data_step6_out_para02_14, data_step6_out_para01_14} = fifo_015_step6_out_concat16;
       {data_step6_out_para04_15, data_step6_out_para03_15, data_step6_out_para02_15, data_step6_out_para01_15} = fifo_016_step6_out_concat16;

        end
        
         
        
       
        endcase
end





always @(posedge clk or negedge rstn) begin
    if (!rstn)
        step6_done <= 0;
     else
        step6_done <= stage2_read_enable_d1;
end

endmodule
