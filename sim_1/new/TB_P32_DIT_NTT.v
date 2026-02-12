`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/09
Author   : XY
Function : 验证32点NTT的功�?

功能初步测试正确    

	
*/

module TB_P32_DIT_NTT();


// 上支输入 a1,b1,a2,b2
reg  clk                 ;
reg  rstn                ;
reg SC_singal;
reg  [`DW-1:0] a_in_S1_1 ; // 上支输入 
reg  [`DW-1:0] b_in_S1_1 ;
reg  [`DW-1:0] a_in_S1_2 ;
reg  [`DW-1:0] b_in_S1_2 ;
reg  [`DW-1:0] a_in_S1_3 ;
reg  [`DW-1:0] b_in_S1_3 ;
reg  [`DW-1:0] a_in_S1_4 ;
reg  [`DW-1:0] b_in_S1_4 ;
reg  [`DW-1:0] a_in_S1_5 ;
reg  [`DW-1:0] b_in_S1_5 ;
reg  [`DW-1:0] a_in_S1_6 ;
reg  [`DW-1:0] b_in_S1_6 ;
reg  [`DW-1:0] a_in_S1_7 ;
reg  [`DW-1:0] b_in_S1_7 ;
reg  [`DW-1:0] a_in_S1_8 ;
reg  [`DW-1:0] b_in_S1_8 ;
reg  [`DW-1:0] a_in_S1_9 ;
reg  [`DW-1:0] b_in_S1_9 ;
reg  [`DW-1:0] a_in_S1_10;
reg  [`DW-1:0] b_in_S1_10;
reg  [`DW-1:0] a_in_S1_11;
reg  [`DW-1:0] b_in_S1_11;
reg  [`DW-1:0] a_in_S1_12;
reg  [`DW-1:0] b_in_S1_12;
reg  [`DW-1:0] a_in_S1_13;
reg  [`DW-1:0] b_in_S1_13;
reg  [`DW-1:0] a_in_S1_14;
reg  [`DW-1:0] b_in_S1_14;
reg  [`DW-1:0] a_in_S1_15;
reg  [`DW-1:0] b_in_S1_15;
reg  [`DW-1:0] a_in_S1_16;
reg  [`DW-1:0] b_in_S1_16;





// 下支输出先排完a，再排b
wire [`DW-1:0] a_out_S5_1  ;
wire [`DW-1:0] a_out_S5_2  ;
wire [`DW-1:0] a_out_S5_3  ;
wire [`DW-1:0] a_out_S5_4  ;
wire [`DW-1:0] a_out_S5_5  ;
wire [`DW-1:0] a_out_S5_6  ;
wire [`DW-1:0] a_out_S5_7  ;
wire [`DW-1:0] a_out_S5_8  ;
wire [`DW-1:0] a_out_S5_9  ;
wire [`DW-1:0] a_out_S5_10 ;
wire [`DW-1:0] a_out_S5_11 ;
wire [`DW-1:0] a_out_S5_12 ;
wire [`DW-1:0] a_out_S5_13 ;
wire [`DW-1:0] a_out_S5_14 ;
wire [`DW-1:0] a_out_S5_15 ;
wire [`DW-1:0] a_out_S5_16 ;
wire [`DW-1:0] b_out_S5_1  ;
wire [`DW-1:0] b_out_S5_2  ;
wire [`DW-1:0] b_out_S5_3  ;
wire [`DW-1:0] b_out_S5_4  ;
wire [`DW-1:0] b_out_S5_5  ;
wire [`DW-1:0] b_out_S5_6  ;
wire [`DW-1:0] b_out_S5_7  ;
wire [`DW-1:0] b_out_S5_8  ;
wire [`DW-1:0] b_out_S5_9  ;
wire [`DW-1:0] b_out_S5_10 ;
wire [`DW-1:0] b_out_S5_11 ;
wire [`DW-1:0] b_out_S5_12 ;
wire [`DW-1:0] b_out_S5_13 ;
wire [`DW-1:0] b_out_S5_14 ;
wire [`DW-1:0] b_out_S5_15 ;
wire [`DW-1:0] b_out_S5_16 ;

wire step_done;
wire step_done_backup;



















// 周期�?10ns
always #5 clk = ~clk;


initial
begin
clk          <= 1'b1   ;
rstn          <= 1'b0   ;
SC_singal<=1'b0   ;
a_in_S1_1  <=9'd0   ;
a_in_S1_2  <=9'd0   ;
a_in_S1_3  <=9'd0   ;
a_in_S1_4  <=9'd0   ;
a_in_S1_5  <=9'd0   ;
a_in_S1_6  <=9'd0   ;
a_in_S1_7  <=9'd0   ;
a_in_S1_8  <=9'd0   ;
a_in_S1_9  <=9'd0   ;
a_in_S1_10 <=9'd0   ;
a_in_S1_11 <=9'd0   ;
a_in_S1_12 <=9'd0   ;
a_in_S1_13 <=9'd0   ;
a_in_S1_14 <=9'd0   ;
a_in_S1_15 <=9'd0   ;
a_in_S1_16 <=9'd0   ;
b_in_S1_1  <=9'd0   ;
b_in_S1_2  <=9'd0   ;
b_in_S1_3  <=9'd0   ;
b_in_S1_4  <=9'd0   ;
b_in_S1_5  <=9'd0   ;
b_in_S1_6  <=9'd0   ;
b_in_S1_7  <=9'd0   ;
b_in_S1_8  <=9'd0   ;
b_in_S1_9  <=9'd0   ;
b_in_S1_10 <=9'd0   ;
b_in_S1_11 <=9'd0   ;
b_in_S1_12 <=9'd0   ;
b_in_S1_13 <=9'd0   ;
b_in_S1_14 <=9'd0   ;
b_in_S1_15 <=9'd0   ;
b_in_S1_16 <=9'd0   ;
#15 
rstn         <= 1'd1   ;
#5

a_in_S1_1    <= 9'd156  ;
b_in_S1_1    <= 9'd252  ;
a_in_S1_2    <= 9'd251  ;
b_in_S1_2    <= 9'd240  ;
a_in_S1_3    <= 9'd247  ;
b_in_S1_3    <= 9'd144  ;
a_in_S1_4    <= 9'd70   ;
b_in_S1_4    <= 9'd60   ;
a_in_S1_5    <= 9'd31   ;
b_in_S1_5    <= 9'd211  ;
a_in_S1_6    <= 9'd193  ;
b_in_S1_6    <= 9'd34   ;
a_in_S1_7    <= 9'd168  ;
b_in_S1_7    <= 9'd164  ;
a_in_S1_8    <= 9'd16   ;
b_in_S1_8    <= 9'd184  ;
a_in_S1_9    <= 9'd36   ;
b_in_S1_9    <= 9'd203  ;
a_in_S1_10   <= 9'd117  ;
b_in_S1_10   <= 9'd141  ;
a_in_S1_11   <= 9'd0    ;
b_in_S1_11   <= 9'd67   ;
a_in_S1_12   <= 9'd118  ;
b_in_S1_12   <= 9'd156  ;
a_in_S1_13   <= 9'd90   ;
b_in_S1_13   <= 9'd7    ;
a_in_S1_14   <= 9'd100  ;
b_in_S1_14   <= 9'd120  ;
a_in_S1_15   <= 9'd151  ;
b_in_S1_15   <= 9'd25   ;
a_in_S1_16   <= 9'd201  ;
b_in_S1_16   <= 9'd207  ;


#400
a_in_S1_1 <=9'd156  ;
b_in_S1_1 <=9'd36   ;
a_in_S1_2 <=9'd31   ;
b_in_S1_2 <=9'd90   ;
a_in_S1_3 <=9'd247  ;
b_in_S1_3 <=9'd0    ;
a_in_S1_4 <=9'd168  ;
b_in_S1_4 <=9'd151  ;
a_in_S1_5 <=9'd251  ;
b_in_S1_5 <=9'd117  ;
a_in_S1_6 <=9'd193  ;
b_in_S1_6 <=9'd100  ;
a_in_S1_7 <=9'd70   ;
b_in_S1_7 <=9'd118  ;
a_in_S1_8 <=9'd16   ;
b_in_S1_8 <=9'd201  ;
a_in_S1_9 <=9'd252  ;
b_in_S1_9 <=9'd203  ;
a_in_S1_10<=9'd211  ;
b_in_S1_10<=9'd7    ;
a_in_S1_11<=9'd144  ;
b_in_S1_11<=9'd67   ;
a_in_S1_12<=9'd164  ;
b_in_S1_12<=9'd25   ;
a_in_S1_13<=9'd240  ;
b_in_S1_13<=9'd141  ;
a_in_S1_14<=9'd34   ;
b_in_S1_14<=9'd120  ;
a_in_S1_15<=9'd60   ;
b_in_S1_15<=9'd156  ;
a_in_S1_16<=9'd184  ;
b_in_S1_16<=9'd207  ;


#800

$finish;


end






























P32_DIT_NTT P32_DIT_NTT(
.clk        (clk        ),
.rstn       (rstn       ),
.SC_singal(SC_singal),
.a_in_S1_1  (a_in_S1_1  ), // 上支输入 
.a_in_S1_2  (a_in_S1_2  ),
.a_in_S1_3  (a_in_S1_3  ),
.a_in_S1_4  (a_in_S1_4  ),
.a_in_S1_5  (a_in_S1_5  ),
.a_in_S1_6  (a_in_S1_6  ),
.a_in_S1_7  (a_in_S1_7  ),
.a_in_S1_8  (a_in_S1_8  ),
.a_in_S1_9  (a_in_S1_9  ),
.a_in_S1_10 (a_in_S1_10 ),
.a_in_S1_11 (a_in_S1_11 ),
.a_in_S1_12 (a_in_S1_12 ),
.a_in_S1_13 (a_in_S1_13 ),
.a_in_S1_14 (a_in_S1_14 ),
.a_in_S1_15 (a_in_S1_15 ),
.a_in_S1_16 (a_in_S1_16 ),
.b_in_S1_1  (b_in_S1_1  ), // 下支输入 
.b_in_S1_2  (b_in_S1_2  ),
.b_in_S1_3  (b_in_S1_3  ),
.b_in_S1_4  (b_in_S1_4  ),
.b_in_S1_5  (b_in_S1_5  ),
.b_in_S1_6  (b_in_S1_6  ),
.b_in_S1_7  (b_in_S1_7  ),
.b_in_S1_8  (b_in_S1_8  ),
.b_in_S1_9  (b_in_S1_9  ),
.b_in_S1_10 (b_in_S1_10 ),
.b_in_S1_11 (b_in_S1_11 ),
.b_in_S1_12 (b_in_S1_12 ),
.b_in_S1_13 (b_in_S1_13 ),
.b_in_S1_14 (b_in_S1_14 ),
.b_in_S1_15 (b_in_S1_15 ),
.b_in_S1_16 (b_in_S1_16 ),
.a_out_S5_1 (a_out_S5_1 ), // 上支输出
.a_out_S5_2 (a_out_S5_2 ),
.a_out_S5_3 (a_out_S5_3 ),
.a_out_S5_4 (a_out_S5_4 ),
.a_out_S5_5 (a_out_S5_5 ),
.a_out_S5_6 (a_out_S5_6 ),
.a_out_S5_7 (a_out_S5_7 ),
.a_out_S5_8 (a_out_S5_8 ),
.a_out_S5_9 (a_out_S5_9 ),
.a_out_S5_10(a_out_S5_10),
.a_out_S5_11(a_out_S5_11),
.a_out_S5_12(a_out_S5_12),
.a_out_S5_13(a_out_S5_13),
.a_out_S5_14(a_out_S5_14),
.a_out_S5_15(a_out_S5_15),
.a_out_S5_16(a_out_S5_16),
.b_out_S5_1 (b_out_S5_1 ), // 下支输出
.b_out_S5_2 (b_out_S5_2 ),
.b_out_S5_3 (b_out_S5_3 ),
.b_out_S5_4 (b_out_S5_4 ),
.b_out_S5_5 (b_out_S5_5 ),
.b_out_S5_6 (b_out_S5_6 ),
.b_out_S5_7 (b_out_S5_7 ),
.b_out_S5_8 (b_out_S5_8 ),
.b_out_S5_9 (b_out_S5_9 ),
.b_out_S5_10(b_out_S5_10),
.b_out_S5_11(b_out_S5_11),
.b_out_S5_12(b_out_S5_12),
.b_out_S5_13(b_out_S5_13),
.b_out_S5_14(b_out_S5_14),
.b_out_S5_15(b_out_S5_15),
.b_out_S5_16(b_out_S5_16),
.step_done(step_done),
.step_done_backup(step_done_backup)
);



























endmodule