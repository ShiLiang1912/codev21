

`timescale 1ns /1ns


/*

Date     : 2023/07/09
Author   : XY
Function : 验证模乘器功�?

功能初步测试正确    

	
*/

module Tb_DIF_BFU();



//parameter data_width = 9;
//parameter data_width = 36;

reg                   clk    ;           
reg                   rstn   ;        
//reg  [data_width-1:0] a_in   ;  
//reg  [data_width-1:0] b_in   ;
//reg  [data_width-1:0] Tw_in  ;
////reg  [data_width-1:0] Mod_in ;
//wire [data_width-1:0] a_out  ;
//wire [data_width-1:0] b_out  ;
reg SC_singal;

reg  [`DW-1:0] a_in   ;  
reg  [`DW-1:0] b_in   ;
reg  [`DW-1:0] Tw_in  ;
//reg  [`DW-1:0] Mod_in ;
wire [`DW-1:0] a_out  ;
wire [`DW-1:0] b_out  ;




// 周期�?10ns
always #5 clk = ~clk;


initial
begin
SC_singal<=0;
clk<=1'b1   ;
rstn<=1'b0   ;
//Mod_in    = 9'd257 ;
a_in<=9'd0   ;
b_in<=9'd0   ;
Tw_in<=9'd0   ;
#15 
rstn      <= 1'd1   ;
#5 
a_in<=9'd32   ;
b_in<=9'd45   ;
Tw_in<=9'd241   ;


#50 
a_in<=9'd123   ;
b_in<=9'd256   ;
Tw_in<=9'd128   ;

#200

$finish;


end

DIF_BFU  DIF_BFU(
.clk   (clk   ),
.rstn  (rstn  ),
.SC_singal (SC_singal), 
.a_in  (a_in  ),   // 上支输入
.b_in  (b_in  ),   // 下支输入
.Tw_in (Tw_in ),   // 旋转因子
//.Mod_in(Mod_in),   // 模数
.a_out (a_out ),
.b_out (b_out )

);




endmodule
