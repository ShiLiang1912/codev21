`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/09
Author   : XY
Function : 验证模乘器功能

功能初步测试正确    

	
*/

//module tb_mod_mul();



////parameter data_width = 9;

//reg                   clk        ;           
//reg                   rstn       ;        
//reg  [data_width-1:0] x_mul_in   ; 
//reg  [data_width-1:0] y_mul_in   ; 
//wire [data_width-1:0] z_mul_out  ;

////reg  [data_width-1:0] Mod_in     ; 

//reg  [data_width-1:0] x_add_in   ; 
//reg  [data_width-1:0] y_add_in   ; 
//wire [data_width-1:0] z_add_out  ;

//reg  [data_width-1:0] x_sub_in   ; 
//reg  [data_width-1:0] y_sub_in   ; 
//wire [data_width-1:0] z_sub_out  ;


//reg  [data_width-1:0] x_half_in   ; 
//wire [data_width-1:0] y_half_out  ;



//// 周期为10ns
//always #5 clk = ~clk;


//initial
//begin
//clk       = 1'b1   ;
//rstn      = 1'b0   ;
//x_mul_in  = 9'd0   ;
//y_mul_in  = 9'd0   ;
//Mod_in    = 9'd257 ;
//x_add_in  = 9'd0   ;
//y_add_in  = 9'd0   ;
//x_sub_in  = 9'd0   ;
//y_sub_in  = 9'd0   ;
//x_half_in = 9'd0   ;

//#15 
//rstn     = 1'd1    ;
//#5 
//x_mul_in = 9'd256  ;
//y_mul_in = 9'd2    ;

//x_add_in = 9'd256  ;
//y_add_in = 9'd256  ;

//x_sub_in = 9'd256  ;
//y_sub_in = 9'd255  ;

//x_half_in = 9'd25  ;


//#30 
//x_mul_in = 9'd256  ;
//y_mul_in = 9'd256  ;

//x_add_in = 9'd256  ;
//y_add_in = 9'd3    ;

//x_sub_in = 9'd254  ;
//y_sub_in = 9'd256  ;

//x_half_in = 9'd14  ;

//#200

//$finish;


//end



//mod_mul mod_mul(
//.clk       (clk       ),
//.rstn      (rstn      ),
//.x_mul_in  (x_mul_in  ), 
//.y_mul_in  (y_mul_in  ),
//.z_mul_out (z_mul_out )
//);
   


//mod_add mod_add(
//.x_add_in (x_add_in ),
//.y_add_in (y_add_in ),
//.Mod_in   (Mod_in   ),
//.z_add_out(z_add_out)
//);

//mod_sub mod_sub (
//.x_sub_in (x_sub_in ),
//.y_sub_in (y_sub_in ),
//.Mod_in   (Mod_in   ),
//.z_sub_out(z_sub_out)
//);


////mod_half mod_half (
////.x_half_in  (x_half_in ),
////.Mod_in     (Mod_in    ),
////.y_half_out (y_half_out)
////);
   


//endmodule





module tb_mod_mul();





reg                   clk        ;           
reg                   rstn       ;        
reg  [`DW-1:0] x_mul_in   ; 
reg  [`DW-1:0] y_mul_in   ; 
wire [`DW-1:0] z_mul_out  ;



reg  [`DW-1:0] x_add_in   ; 
reg  [`DW-1:0] y_add_in   ; 
wire [`DW-1:0] z_add_out  ;

reg  [`DW-1:0] x_sub_in   ; 
reg  [`DW-1:0] y_sub_in   ; 
wire [`DW-1:0] z_sub_out  ;


reg  [`DW-1:0] x_half_in   ; 
wire [`DW-1:0] y_half_out  ;



// 周期为10ns
always #5 clk = ~clk;


initial
begin
clk       <= 1'b1   ;
rstn      <= 1'b0   ;
x_mul_in  <= 9'd0   ;
y_mul_in  <= 9'd0   ;

x_add_in  <= 9'd0   ;
y_add_in  <= 9'd0   ;

x_sub_in  <= 9'd0   ;
y_sub_in  <= 9'd0   ;
x_half_in <=9'd0   ;

#15 
rstn     <= 1'd1    ;
#5 
x_mul_in <= 9'd256  ;
y_mul_in <= 9'd2    ;

x_add_in <= 9'd256  ;
y_add_in <= 9'd256  ;

x_sub_in <=9'd256  ;
y_sub_in <=9'd255  ;

x_half_in <=9'd25  ;


#30 
x_mul_in<=9'd256  ;
y_mul_in<=9'd256  ;

x_add_in <= 9'd256  ;
y_add_in <= 9'd3    ;

x_sub_in <=9'd254  ;
y_sub_in <=9'd256  ;

x_half_in <= 9'd14  ;

#200

$finish;


end



mod_mul mod_mul(
.clk       (clk       ),
.rstn      (rstn      ),
.x_mul_in  (x_mul_in  ), 
.y_mul_in  (y_mul_in  ),
.z_mul_out (z_mul_out )
);
   


mod_add mod_add(
.x_add_in (x_add_in ),
.y_add_in (y_add_in ),
.z_add_out(z_add_out)
);

mod_sub mod_sub (
.x_sub_in (x_sub_in ),
.y_sub_in (y_sub_in ),
.z_sub_out(z_sub_out)
);


//mod_half mod_half (
//.x_half_in  (x_half_in ),
//.Mod_in     (Mod_in    ),
//.y_half_out (y_half_out)
//);
   


endmodule