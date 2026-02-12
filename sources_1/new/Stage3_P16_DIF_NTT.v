`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/14 22:45:01
// Design Name: 
// Module Name: Stage3_P16_DIF_NTT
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


module Stage3_P16_DIF_NTT(
    input  wire          clk,
    input  wire          rstn,
    input  wire NTT_mode_singal,
    input  wire SC_singal,
    input  wire          enable,
    input  wire [`DW-1:0] a_step7_in_para01_00,
    input  wire [`DW-1:0] a_step7_in_para01_01,
    input  wire [`DW-1:0] a_step7_in_para01_02,
    input  wire [`DW-1:0] a_step7_in_para01_03,
    input  wire [`DW-1:0] a_step7_in_para01_04,
    input  wire [`DW-1:0] a_step7_in_para01_05,
    input  wire [`DW-1:0] a_step7_in_para01_06,
    input  wire [`DW-1:0] a_step7_in_para01_07,
    input  wire [`DW-1:0] a_step7_in_para02_00,
    input  wire [`DW-1:0] a_step7_in_para02_01,
    input  wire [`DW-1:0] a_step7_in_para02_02,
    input  wire [`DW-1:0] a_step7_in_para02_03,
    input  wire [`DW-1:0] a_step7_in_para02_04,
    input  wire [`DW-1:0] a_step7_in_para02_05,
    input  wire [`DW-1:0] a_step7_in_para02_06,
    input  wire [`DW-1:0] a_step7_in_para02_07,
    input  wire [`DW-1:0] a_step7_in_para03_00,
    input  wire [`DW-1:0] a_step7_in_para03_01,
    input  wire [`DW-1:0] a_step7_in_para03_02,
    input  wire [`DW-1:0] a_step7_in_para03_03,
    input  wire [`DW-1:0] a_step7_in_para03_04,
    input  wire [`DW-1:0] a_step7_in_para03_05,
    input  wire [`DW-1:0] a_step7_in_para03_06,
    input  wire [`DW-1:0] a_step7_in_para03_07,
    input  wire [`DW-1:0] a_step7_in_para04_00,
    input  wire [`DW-1:0] a_step7_in_para04_01,
    input  wire [`DW-1:0] a_step7_in_para04_02,
    input  wire [`DW-1:0] a_step7_in_para04_03,
    input  wire [`DW-1:0] a_step7_in_para04_04,
    input  wire [`DW-1:0] a_step7_in_para04_05,
    input  wire [`DW-1:0] a_step7_in_para04_06,
    input  wire [`DW-1:0] a_step7_in_para04_07,

    input  wire [`DW-1:0] b_step7_in_para01_00,
    input  wire [`DW-1:0] b_step7_in_para01_01,
    input  wire [`DW-1:0] b_step7_in_para01_02,
    input  wire [`DW-1:0] b_step7_in_para01_03,
    input  wire [`DW-1:0] b_step7_in_para01_04,
    input  wire [`DW-1:0] b_step7_in_para01_05,
    input  wire [`DW-1:0] b_step7_in_para01_06,
    input  wire [`DW-1:0] b_step7_in_para01_07,
    input  wire [`DW-1:0] b_step7_in_para02_00,
    input  wire [`DW-1:0] b_step7_in_para02_01,
    input  wire [`DW-1:0] b_step7_in_para02_02,
    input  wire [`DW-1:0] b_step7_in_para02_03,
    input  wire [`DW-1:0] b_step7_in_para02_04,
    input  wire [`DW-1:0] b_step7_in_para02_05,
    input  wire [`DW-1:0] b_step7_in_para02_06,
    input  wire [`DW-1:0] b_step7_in_para02_07,
    input  wire [`DW-1:0] b_step7_in_para03_00,
    input  wire [`DW-1:0] b_step7_in_para03_01,
    input  wire [`DW-1:0] b_step7_in_para03_02,
    input  wire [`DW-1:0] b_step7_in_para03_03,
    input  wire [`DW-1:0] b_step7_in_para03_04,
    input  wire [`DW-1:0] b_step7_in_para03_05,
    input  wire [`DW-1:0] b_step7_in_para03_06,
    input  wire [`DW-1:0] b_step7_in_para03_07,
    input  wire [`DW-1:0] b_step7_in_para04_00,
    input  wire [`DW-1:0] b_step7_in_para04_01,
    input  wire [`DW-1:0] b_step7_in_para04_02,
    input  wire [`DW-1:0] b_step7_in_para04_03,
    input  wire [`DW-1:0] b_step7_in_para04_04,
    input  wire [`DW-1:0] b_step7_in_para04_05,
    input  wire [`DW-1:0] b_step7_in_para04_06,
    input  wire [`DW-1:0] b_step7_in_para04_07,
  
    output wire [`DW-1:0] a_step7_out_para01_00,
    output wire [`DW-1:0] a_step7_out_para01_01,
    output wire [`DW-1:0] a_step7_out_para01_02,
    output wire [`DW-1:0] a_step7_out_para01_03,
    output wire [`DW-1:0] a_step7_out_para01_04,
    output wire [`DW-1:0] a_step7_out_para01_05,
    output wire [`DW-1:0] a_step7_out_para01_06,
    output wire [`DW-1:0] a_step7_out_para01_07,
    output wire [`DW-1:0] a_step7_out_para02_00,
    output wire [`DW-1:0] a_step7_out_para02_01,
    output wire [`DW-1:0] a_step7_out_para02_02,
    output wire [`DW-1:0] a_step7_out_para02_03,
    output wire [`DW-1:0] a_step7_out_para02_04,
    output wire [`DW-1:0] a_step7_out_para02_05,
    output wire [`DW-1:0] a_step7_out_para02_06,
    output wire [`DW-1:0] a_step7_out_para02_07,
    output wire [`DW-1:0] a_step7_out_para03_00,
    output wire [`DW-1:0] a_step7_out_para03_01,
    output wire [`DW-1:0] a_step7_out_para03_02,
    output wire [`DW-1:0] a_step7_out_para03_03,
    output wire [`DW-1:0] a_step7_out_para03_04,
    output wire [`DW-1:0] a_step7_out_para03_05,
    output wire [`DW-1:0] a_step7_out_para03_06,
    output wire [`DW-1:0] a_step7_out_para03_07,
    output wire [`DW-1:0] a_step7_out_para04_00,
    output wire [`DW-1:0] a_step7_out_para04_01,
    output wire [`DW-1:0] a_step7_out_para04_02,
    output wire [`DW-1:0] a_step7_out_para04_03,
    output wire [`DW-1:0] a_step7_out_para04_04,
    output wire [`DW-1:0] a_step7_out_para04_05,
    output wire [`DW-1:0] a_step7_out_para04_06,
    output wire [`DW-1:0] a_step7_out_para04_07,
   
    output wire [`DW-1:0] b_step7_out_para01_00,
    output wire [`DW-1:0] b_step7_out_para01_01,
    output wire [`DW-1:0] b_step7_out_para01_02,
    output wire [`DW-1:0] b_step7_out_para01_03,
    output wire [`DW-1:0] b_step7_out_para01_04,
    output wire [`DW-1:0] b_step7_out_para01_05,
    output wire [`DW-1:0] b_step7_out_para01_06,
    output wire [`DW-1:0] b_step7_out_para01_07,
    output wire [`DW-1:0] b_step7_out_para02_00,
    output wire [`DW-1:0] b_step7_out_para02_01,
    output wire [`DW-1:0] b_step7_out_para02_02,
    output wire [`DW-1:0] b_step7_out_para02_03,
    output wire [`DW-1:0] b_step7_out_para02_04,
    output wire [`DW-1:0] b_step7_out_para02_05,
    output wire [`DW-1:0] b_step7_out_para02_06,
    output wire [`DW-1:0] b_step7_out_para02_07,
    output wire [`DW-1:0] b_step7_out_para03_00,
    output wire [`DW-1:0] b_step7_out_para03_01,
    output wire [`DW-1:0] b_step7_out_para03_02,
    output wire [`DW-1:0] b_step7_out_para03_03,
    output wire [`DW-1:0] b_step7_out_para03_04,
    output wire [`DW-1:0] b_step7_out_para03_05,
    output wire [`DW-1:0] b_step7_out_para03_06,
    output wire [`DW-1:0] b_step7_out_para03_07,
    output wire [`DW-1:0] b_step7_out_para04_00,
    output wire [`DW-1:0] b_step7_out_para04_01,
    output wire [`DW-1:0] b_step7_out_para04_02,
    output wire [`DW-1:0] b_step7_out_para04_03,
    output wire [`DW-1:0] b_step7_out_para04_04,
    output wire [`DW-1:0] b_step7_out_para04_05,
    output wire [`DW-1:0] b_step7_out_para04_06,
    output wire [`DW-1:0] b_step7_out_para04_07,
   
    output wire step7_done,
    output wire step7_done_backup
);





//3RD NTT
wire step7_done1, step7_done2, step7_done3, step7_done4, step7_done5, step7_done6, step7_done7, step7_done8;
wire step7_done9, step7_done10, step7_done11, step7_done12, step7_done13, step7_done14, step7_done15, step7_done16;
wire step7_done17, step7_done18, step7_done19, step7_done20, step7_done21, step7_done22, step7_done23, step7_done24; 
wire step7_done25, step7_done26, step7_done27, step7_done28, step7_done29, step7_done30, step7_done31, step7_done32; 

wire step7_done_backup1, step7_done_backup2, step7_done_backup3, step7_done_backup4, step7_done_backup5, step7_done_backup6;
wire step7_done_backup7, step7_done_backup8, step7_done_backup9, step7_done_backup10, step7_done_backup11, step7_done_backup12;
wire step7_done_backup13, step7_done_backup14, step7_done_backup15, step7_done_backup16, step7_done_backup17, step7_done_backup18;
wire step7_done_backup19, step7_done_backup20, step7_done_backup21, step7_done_backup22, step7_done_backup23, step7_done_backup24;
wire step7_done_backup25, step7_done_backup26, step7_done_backup27, step7_done_backup28, step7_done_backup29, step7_done_backup30;
wire step7_done_backup31, step7_done_backup32;

assign step7_done_backup = 
    step7_done_backup1  & step7_done_backup2  & step7_done_backup3  & 
    step7_done_backup4   ;

assign step7_done = 
    step7_done1  & step7_done2  & step7_done3  & 
    step7_done4   ;


P16_DIF_NTT Stage3_P16_DIF_NTT_para01(
  .clk        (clk              ),
  .rstn       (rstn             ),
  .NTT_mode_singal(NTT_mode_singal ),
  .SC_singal(SC_singal),
  .enable     (enable       ),
  .a_in_S1_1   (a_step7_in_para01_00),
  .a_in_S1_2   (a_step7_in_para01_01),
  .a_in_S1_3   (a_step7_in_para01_02),
  .a_in_S1_4   (a_step7_in_para01_03),
  .a_in_S1_5   (a_step7_in_para01_04),
  .a_in_S1_6   (a_step7_in_para01_05),
  .a_in_S1_7   (a_step7_in_para01_06),
  .a_in_S1_8   (a_step7_in_para01_07),
  .b_in_S1_1   (b_step7_in_para01_00),
  .b_in_S1_2   (b_step7_in_para01_01),
  .b_in_S1_3   (b_step7_in_para01_02),
  .b_in_S1_4   (b_step7_in_para01_03),
  .b_in_S1_5   (b_step7_in_para01_04),
  .b_in_S1_6   (b_step7_in_para01_05),
  .b_in_S1_7   (b_step7_in_para01_06),
  .b_in_S1_8   (b_step7_in_para01_07),
  .a_out_S4_1  (a_step7_out_para01_00),
  .a_out_S4_2  (a_step7_out_para01_01),
  .a_out_S4_3  (a_step7_out_para01_02),
  .a_out_S4_4  (a_step7_out_para01_03),
  .a_out_S4_5  (a_step7_out_para01_04),
  .a_out_S4_6  (a_step7_out_para01_05),
  .a_out_S4_7  (a_step7_out_para01_06),
  .a_out_S4_8  (a_step7_out_para01_07),
  .b_out_S4_1  (b_step7_out_para01_00),
  .b_out_S4_2  (b_step7_out_para01_01),
  .b_out_S4_3  (b_step7_out_para01_02),
  .b_out_S4_4  (b_step7_out_para01_03),
  .b_out_S4_5  (b_step7_out_para01_04),
  .b_out_S4_6  (b_step7_out_para01_05),
  .b_out_S4_7  (b_step7_out_para01_06),
  .b_out_S4_8  (b_step7_out_para01_07),
  .step_done (step7_done1     ),
  .step_done_backup (step7_done_backup1)
);

P16_DIF_NTT Stage3_P16_DIF_NTT_para02(
  .clk        (clk              ),
  .rstn       (rstn             ),
    .NTT_mode_singal(NTT_mode_singal ),
  .SC_singal(SC_singal),
  .enable     (enable       ),
  .a_in_S1_1   (a_step7_in_para02_00),
  .a_in_S1_2   (a_step7_in_para02_01),
  .a_in_S1_3   (a_step7_in_para02_02),
  .a_in_S1_4   (a_step7_in_para02_03),
  .a_in_S1_5   (a_step7_in_para02_04),
  .a_in_S1_6   (a_step7_in_para02_05),
  .a_in_S1_7   (a_step7_in_para02_06),
  .a_in_S1_8   (a_step7_in_para02_07),
  .b_in_S1_1   (b_step7_in_para02_00),
  .b_in_S1_2   (b_step7_in_para02_01),
  .b_in_S1_3   (b_step7_in_para02_02),
  .b_in_S1_4   (b_step7_in_para02_03),
  .b_in_S1_5   (b_step7_in_para02_04),
  .b_in_S1_6   (b_step7_in_para02_05),
  .b_in_S1_7   (b_step7_in_para02_06),
  .b_in_S1_8   (b_step7_in_para02_07),
  .a_out_S4_1  (a_step7_out_para02_00),
  .a_out_S4_2  (a_step7_out_para02_01),
  .a_out_S4_3  (a_step7_out_para02_02),
  .a_out_S4_4  (a_step7_out_para02_03),
  .a_out_S4_5  (a_step7_out_para02_04),
  .a_out_S4_6  (a_step7_out_para02_05),
  .a_out_S4_7  (a_step7_out_para02_06),
  .a_out_S4_8  (a_step7_out_para02_07),
  .b_out_S4_1  (b_step7_out_para02_00),
  .b_out_S4_2  (b_step7_out_para02_01),
  .b_out_S4_3  (b_step7_out_para02_02),
  .b_out_S4_4  (b_step7_out_para02_03),
  .b_out_S4_5  (b_step7_out_para02_04),
  .b_out_S4_6  (b_step7_out_para02_05),
  .b_out_S4_7  (b_step7_out_para02_06),
  .b_out_S4_8  (b_step7_out_para02_07),
  .step_done (step7_done2     ),
  .step_done_backup (step7_done_backup2)
);

P16_DIF_NTT Stage3_P16_DIF_NTT_para03(
  .clk        (clk              ),
  .rstn       (rstn             ),
   .NTT_mode_singal(NTT_mode_singal ),
  .SC_singal(SC_singal),
  .enable     (enable       ),
  .a_in_S1_1   (a_step7_in_para03_00),
  .a_in_S1_2   (a_step7_in_para03_01),
  .a_in_S1_3   (a_step7_in_para03_02),
  .a_in_S1_4   (a_step7_in_para03_03),
  .a_in_S1_5   (a_step7_in_para03_04),
  .a_in_S1_6   (a_step7_in_para03_05),
  .a_in_S1_7   (a_step7_in_para03_06),
  .a_in_S1_8   (a_step7_in_para03_07),
  .b_in_S1_1   (b_step7_in_para03_00),
  .b_in_S1_2   (b_step7_in_para03_01),
  .b_in_S1_3   (b_step7_in_para03_02),
  .b_in_S1_4   (b_step7_in_para03_03),
  .b_in_S1_5   (b_step7_in_para03_04),
  .b_in_S1_6   (b_step7_in_para03_05),
  .b_in_S1_7   (b_step7_in_para03_06),
  .b_in_S1_8   (b_step7_in_para03_07),
  .a_out_S4_1  (a_step7_out_para03_00),
  .a_out_S4_2  (a_step7_out_para03_01),
  .a_out_S4_3  (a_step7_out_para03_02),
  .a_out_S4_4  (a_step7_out_para03_03),
  .a_out_S4_5  (a_step7_out_para03_04),
  .a_out_S4_6  (a_step7_out_para03_05),
  .a_out_S4_7  (a_step7_out_para03_06),
  .a_out_S4_8  (a_step7_out_para03_07),
  .b_out_S4_1  (b_step7_out_para03_00),
  .b_out_S4_2  (b_step7_out_para03_01),
  .b_out_S4_3  (b_step7_out_para03_02),
  .b_out_S4_4  (b_step7_out_para03_03),
  .b_out_S4_5  (b_step7_out_para03_04),
  .b_out_S4_6  (b_step7_out_para03_05),
  .b_out_S4_7  (b_step7_out_para03_06),
  .b_out_S4_8  (b_step7_out_para03_07),
  .step_done (step7_done3     ),
  .step_done_backup (step7_done_backup3)
);
P16_DIF_NTT Stage3_P16_DIF_NTT_para04(
  .clk        (clk              ),
  .rstn       (rstn             ),
    .NTT_mode_singal(NTT_mode_singal ),
  .SC_singal(SC_singal),
  .enable     (enable       ),
  .a_in_S1_1   (a_step7_in_para04_00),
  .a_in_S1_2   (a_step7_in_para04_01),
  .a_in_S1_3   (a_step7_in_para04_02),
  .a_in_S1_4   (a_step7_in_para04_03),
  .a_in_S1_5   (a_step7_in_para04_04),
  .a_in_S1_6   (a_step7_in_para04_05),
  .a_in_S1_7   (a_step7_in_para04_06),
  .a_in_S1_8   (a_step7_in_para04_07),
  .b_in_S1_1   (b_step7_in_para04_00),
  .b_in_S1_2   (b_step7_in_para04_01),
  .b_in_S1_3   (b_step7_in_para04_02),
  .b_in_S1_4   (b_step7_in_para04_03),
  .b_in_S1_5   (b_step7_in_para04_04),
  .b_in_S1_6   (b_step7_in_para04_05),
  .b_in_S1_7   (b_step7_in_para04_06),
  .b_in_S1_8   (b_step7_in_para04_07),
  .a_out_S4_1  (a_step7_out_para04_00),
  .a_out_S4_2  (a_step7_out_para04_01),
  .a_out_S4_3  (a_step7_out_para04_02),
  .a_out_S4_4  (a_step7_out_para04_03),
  .a_out_S4_5  (a_step7_out_para04_04),
  .a_out_S4_6  (a_step7_out_para04_05),
  .a_out_S4_7  (a_step7_out_para04_06),
  .a_out_S4_8  (a_step7_out_para04_07),
  .b_out_S4_1  (b_step7_out_para04_00),
  .b_out_S4_2  (b_step7_out_para04_01),
  .b_out_S4_3  (b_step7_out_para04_02),
  .b_out_S4_4  (b_step7_out_para04_03),
  .b_out_S4_5  (b_step7_out_para04_04),
  .b_out_S4_6  (b_step7_out_para04_05),
  .b_out_S4_7  (b_step7_out_para04_06),
  .b_out_S4_8  (b_step7_out_para04_07),
  .step_done (step7_done4     ),
  .step_done_backup (step7_done_backup4)
);





endmodule
