`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/09
Author   : XY
Function : 验证32点NTT的功能

功能初步测试正确    

	
*/

module TB_P16_DIF_NTT();


// 上支输入 a1,b1,a2,b2
reg  clk                 ;
reg  rstn                ;
reg  enable           ;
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






// 下支输出先排完a，再排b
wire [`DW-1:0] a_out_S4_1  ;
wire [`DW-1:0] a_out_S4_2  ;
wire [`DW-1:0] a_out_S4_3  ;
wire [`DW-1:0] a_out_S4_4  ;
wire [`DW-1:0] a_out_S4_5  ;
wire [`DW-1:0] a_out_S4_6  ;
wire [`DW-1:0] a_out_S4_7  ;
wire [`DW-1:0] a_out_S4_8  ;

wire [`DW-1:0] b_out_S4_1  ;
wire [`DW-1:0] b_out_S4_2  ;
wire [`DW-1:0] b_out_S4_3  ;
wire [`DW-1:0] b_out_S4_4  ;
wire [`DW-1:0] b_out_S4_5  ;
wire [`DW-1:0] b_out_S4_6  ;
wire [`DW-1:0] b_out_S4_7  ;
wire [`DW-1:0] b_out_S4_8  ;
wire step_done;






















// 周期为10ns
always #5 clk = ~clk;


initial
begin
clk         <= 1'b1   ;
rstn        <= 1'b0   ;
enable     <=1'b0    ;
a_in_S1_1<=9'd0   ;
a_in_S1_2<=9'd0   ;
a_in_S1_3<=9'd0   ;
a_in_S1_4<=9'd0   ;
a_in_S1_5<=9'd0   ;
a_in_S1_6<=9'd0   ;
a_in_S1_7<=9'd0   ;
a_in_S1_8<=9'd0   ;

b_in_S1_1    <= 9'd0   ;
b_in_S1_2    <= 9'd0   ;
b_in_S1_3    <= 9'd0   ;
b_in_S1_4    <= 9'd0   ;
b_in_S1_5    <= 9'd0   ;
b_in_S1_6    <= 9'd0   ;
b_in_S1_7    <= 9'd0   ;
b_in_S1_8    <= 9'd0   ;

#15 
rstn         <= 1'd1   ;

#5
enable    <=1'b1    ;
//a_in_S1_1    = 9'd156  ;
//b_in_S1_1    = 9'd252  ;
//a_in_S1_2    = 9'd251  ;
//b_in_S1_2    = 9'd240  ;
//a_in_S1_3    = 9'd247  ;
//b_in_S1_3    = 9'd144  ;
//a_in_S1_4    = 9'd70   ;
//b_in_S1_4    = 9'd60   ;
//a_in_S1_5    = 9'd31   ;
//b_in_S1_5    = 9'd211  ;
//a_in_S1_6    = 9'd193  ;
//b_in_S1_6    = 9'd34   ;
//a_in_S1_7    = 9'd168  ;
//b_in_S1_7    = 9'd164  ;
//a_in_S1_8    = 9'd16   ;
//b_in_S1_8    = 9'd184  ;

//a_in_S1_1    = 9'd0  ;
//b_in_S1_1    = 9'd8  ;
//a_in_S1_2    = 9'd4  ;
//b_in_S1_2    = 9'd12  ;
//a_in_S1_3    = 9'd2  ;
//b_in_S1_3    = 9'd10  ;
//a_in_S1_4    = 9'd6  ;
//b_in_S1_4    = 9'd14  ;
//a_in_S1_5    = 9'd1  ;
//b_in_S1_5    = 9'd9  ;
//a_in_S1_6    = 9'd5  ;
//b_in_S1_6    = 9'd13  ;
//a_in_S1_7    = 9'd3  ;
//b_in_S1_7    = 9'd11  ;
//a_in_S1_8    = 9'd7  ;
//b_in_S1_8    = 9'd15  ;



a_in_S1_1    <=9'd0  ;
b_in_S1_1    <=9'd8  ;
a_in_S1_2    <=9'd4  ;
b_in_S1_2    <=9'd12  ;
a_in_S1_3    <=9'd2  ;
b_in_S1_3    <=9'd10  ;
a_in_S1_4    <=9'd6  ;
b_in_S1_4    <=9'd14  ;
a_in_S1_5    <=9'd1  ;
b_in_S1_5    <=9'd9  ;
a_in_S1_6    <=9'd5  ;
b_in_S1_6    <=9'd13  ;
a_in_S1_7    <=9'd3  ;
b_in_S1_7    <=9'd11  ;
a_in_S1_8    <=9'd7  ;
b_in_S1_8    <=9'd15  ;


a_in_S1_1    <=9'd0  ;
a_in_S1_2    <=9'd1  ;
a_in_S1_3    <=9'd2  ;
a_in_S1_4    <=9'd3  ;
a_in_S1_5    <=9'd4  ;
a_in_S1_6    <=9'd5  ;
a_in_S1_7    <=9'd6  ;
a_in_S1_8    <=9'd7  ;


b_in_S1_1    <=9'd8  ;
b_in_S1_2    <=9'd9  ;
b_in_S1_3    <=9'd10  ;
b_in_S1_4    <=9'd11  ;
b_in_S1_5    <=9'd12  ;
b_in_S1_6    <=9'd13 ;
b_in_S1_7    <=9'd11  ;
b_in_S1_8    <=9'd15  ;


#400
a_in_S1_1   <= 9'd156  ;
b_in_S1_1   <= 9'd36   ;
a_in_S1_2   <= 9'd31   ;
b_in_S1_2   <= 9'd90   ;
a_in_S1_3   <= 9'd247  ;
b_in_S1_3   <= 9'd0    ;
a_in_S1_4   <= 9'd168  ;
b_in_S1_4   <= 9'd151  ;
a_in_S1_5   <= 9'd251  ;
b_in_S1_5   <= 9'd117  ;
a_in_S1_6   <= 9'd193  ;
b_in_S1_6   <= 9'd100  ;
a_in_S1_7   <= 9'd70   ;
b_in_S1_7   <= 9'd118  ;
a_in_S1_8   <= 9'd16   ;
b_in_S1_8   <= 9'd201  ;



#400

$finish;


end






























P16_DIF_NTT P16_DIF_NTT(
.clk        (clk        ),
.rstn       (rstn       ),
.enable  (enable   ),
.a_in_S1_1  (a_in_S1_1  ), // 上支输入 
.a_in_S1_2  (a_in_S1_2  ),
.a_in_S1_3  (a_in_S1_3  ),
.a_in_S1_4  (a_in_S1_4  ),
.a_in_S1_5  (a_in_S1_5  ),
.a_in_S1_6  (a_in_S1_6  ),
.a_in_S1_7  (a_in_S1_7  ),
.a_in_S1_8  (a_in_S1_8  ),

.b_in_S1_1  (b_in_S1_1  ), // 下支输入 
.b_in_S1_2  (b_in_S1_2  ),
.b_in_S1_3  (b_in_S1_3  ),
.b_in_S1_4  (b_in_S1_4  ),
.b_in_S1_5  (b_in_S1_5  ),
.b_in_S1_6  (b_in_S1_6  ),
.b_in_S1_7  (b_in_S1_7  ),
.b_in_S1_8  (b_in_S1_8  ),

.a_out_S4_1 (a_out_S4_1 ), // 上支输出
.a_out_S4_2 (a_out_S4_2 ),
.a_out_S4_3 (a_out_S4_3 ),
.a_out_S4_4 (a_out_S4_4 ),
.a_out_S4_5 (a_out_S4_5 ),
.a_out_S4_6 (a_out_S4_6 ),
.a_out_S4_7 (a_out_S4_7 ),
.a_out_S4_8 (a_out_S4_8 ),

.b_out_S4_1 (b_out_S4_1 ), // 下支输出
.b_out_S4_2 (b_out_S4_2 ),
.b_out_S4_3 (b_out_S4_3 ),
.b_out_S4_4 (b_out_S4_4 ),
.b_out_S4_5 (b_out_S4_5 ),
.b_out_S4_6 (b_out_S4_6 ),
.b_out_S4_7 (b_out_S4_7 ),
.b_out_S4_8 (b_out_S4_8 ),
.step_done    (step_done)
);



























endmodule

