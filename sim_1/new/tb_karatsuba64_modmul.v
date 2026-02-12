`timescale 1ns / 1ps
`include"Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 01:46:45 PM
// Design Name: 
// Module Name: tb_karatsuba64_modmul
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
module tb_karatsuba64_modmul();

//reg                   clk        ;           
//reg                   rstn       ;        
//reg  [`DW-1:0] x_mul_in   ; 
//reg  [`DW-1:0] y_mul_in   ; 
//wire [`DW-1:0] z_mul_out  ;



//reg  [`DW-1:0] x_add_in   ; 
//reg  [`DW-1:0] y_add_in   ; 
//wire [`DW-1:0] z_add_out  ;

//reg  [`DW-1:0] x_sub_in   ; 
//reg  [`DW-1:0] y_sub_in   ; 
//wire [`DW-1:0] z_sub_out  ;


//reg  [`DW-1:0] x_half_in   ; 
//wire [`DW-1:0] y_half_out  ;

reg                   clk        ;           
reg                   rstn       ;        
reg  [63:0] x_mul_in   ; 
reg  [63:0] y_mul_in   ; 
wire [63:0] z_mul_out  ;



//reg  [63:0] x_add_in   ; 
//reg  [63:0] y_add_in   ; 
//wire [63:0] z_add_out  ;

//reg  [63:0] x_sub_in   ; 
//reg  [63:0] y_sub_in   ; 
//wire [63:0] z_sub_out  ;


//reg  [63:0] x_half_in   ; 
//wire [63:0] y_half_out  ;

// 周期�?10ns
always #5 clk = ~clk;


initial
begin
clk            <= 1'b1   ;
rstn<= 1'b0   ;
x_mul_in<=9'd0   ;
y_mul_in<=9'd0   ;
//x_add_in<=9'd0   ;
//y_add_in<=9'd0   ;
//x_sub_in<=9'd0   ;
//y_sub_in<=9'd0   ;
//x_half_in<=9'd0   ;

#15 
rstn<=1'd1    ;
#5 
x_mul_in <=9'd256  ;
y_mul_in <=9'd2    ;
//x_add_in <=9'd256  ;
//y_add_in <=9'd256  ;
//x_sub_in <=9'd256  ;
//y_sub_in <=9'd255  ;
//x_half_in<= 9'd25  ;


#30 
x_mul_in<=9'd256  ;
y_mul_in<=9'd256  ;
//x_add_in<=9'd256  ;
//y_add_in<=9'd3    ;
//x_sub_in<=9'd254  ;
//y_sub_in<=9'd256  ;
//x_half_in<=9'd14  ;

#200

$finish;


end



karatsuba64_modmul karatsuba64_modmul(
.clk       (clk       ),
.rstn      (rstn      ),
.x_mul_in  (x_mul_in  ), 
.y_mul_in  (y_mul_in  ),
.z_mul_out (z_mul_out )
);
   


//mod_add mod_add(
//.x_add_in (x_add_in ),
//.y_add_in (y_add_in ),
//.z_add_out(z_add_out)
//);

//mod_sub mod_sub (
//.x_sub_in (x_sub_in ),
//.y_sub_in (y_sub_in ),
//.z_sub_out(z_sub_out)
//);


//mod_half mod_half (
//.x_half_in  (x_half_in ),
//.Mod_in     (Mod_in    ),
//.y_half_out (y_half_out)
//);
   


endmodule