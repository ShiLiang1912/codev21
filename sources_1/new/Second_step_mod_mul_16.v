`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/14
Author   : XY
Function : 乘以旋转因子

*/

module Second_step_mod_mul_16(
input  wire clk                ,
input  wire rstn               ,
input  wire enable             ,
input  wire SC_singal        ,
input  wire [`DW-1:0] a_in_1   ,
input  wire [`DW-1:0] a_in_2   ,
input  wire [`DW-1:0] a_in_3   ,
input  wire [`DW-1:0] a_in_4   ,
input  wire [`DW-1:0] a_in_5   ,
input  wire [`DW-1:0] a_in_6   ,
input  wire [`DW-1:0] a_in_7   ,
input  wire [`DW-1:0] a_in_8   ,

input  wire [`DW-1:0] b_in_1   ,
input  wire [`DW-1:0] b_in_2   ,
input  wire [`DW-1:0] b_in_3   ,
input  wire [`DW-1:0] b_in_4   ,
input  wire [`DW-1:0] b_in_5   ,
input  wire [`DW-1:0] b_in_6   ,
input  wire [`DW-1:0] b_in_7   ,
input  wire [`DW-1:0] b_in_8   ,

input  wire [`DW-1:0] tw_w1  ,
input  wire [`DW-1:0] tw_w2  ,
input  wire [`DW-1:0] tw_w3  ,
input  wire [`DW-1:0] tw_w4  ,
input  wire [`DW-1:0] tw_w5  ,
input  wire [`DW-1:0] tw_w6  ,
input  wire [`DW-1:0] tw_w7  ,
input  wire [`DW-1:0] tw_w8  ,
input  wire [`DW-1:0] tw_w9  ,
input  wire [`DW-1:0] tw_w10  ,
input  wire [`DW-1:0] tw_w11  ,
input  wire [`DW-1:0] tw_w12  ,
input  wire [`DW-1:0] tw_w13  ,
input  wire [`DW-1:0] tw_w14  ,
input  wire [`DW-1:0] tw_w15  ,
input  wire [`DW-1:0] tw_w16  ,

output reg  [`DW-1:0] a_out_1  ,
output reg  [`DW-1:0] a_out_2  ,
output reg  [`DW-1:0] a_out_3  ,
output reg  [`DW-1:0] a_out_4  ,
output reg  [`DW-1:0] a_out_5  ,
output reg  [`DW-1:0] a_out_6  ,
output reg  [`DW-1:0] a_out_7  ,
output reg  [`DW-1:0] a_out_8  ,

output reg  [`DW-1:0] b_out_1  ,
output reg  [`DW-1:0] b_out_2  ,
output reg  [`DW-1:0] b_out_3  ,
output reg  [`DW-1:0] b_out_4  ,
output reg  [`DW-1:0] b_out_5  ,
output reg  [`DW-1:0] b_out_6  ,
output reg  [`DW-1:0] b_out_7  ,
output reg  [`DW-1:0] b_out_8  ,


output wire           step_done 

);

wire vld;
assign vld=enable;

//========================== 信号定义 ===========================


reg [`DW-1:0] a_in_1_r;
reg [`DW-1:0] a_in_2_r;
reg [`DW-1:0] a_in_3_r;
reg [`DW-1:0] a_in_4_r;
reg [`DW-1:0] a_in_5_r;
reg [`DW-1:0] a_in_6_r;
reg [`DW-1:0] a_in_7_r;
reg [`DW-1:0] a_in_8_r;


reg [`DW-1:0] b_in_1_r;
reg [`DW-1:0] b_in_2_r;
reg [`DW-1:0] b_in_3_r;
reg [`DW-1:0] b_in_4_r;
reg [`DW-1:0] b_in_5_r;
reg [`DW-1:0] b_in_6_r;
reg [`DW-1:0] b_in_7_r;
reg [`DW-1:0] b_in_8_r;


wire [`DW-1:0] a_out_1_w;
wire [`DW-1:0] a_out_2_w;
wire [`DW-1:0] a_out_3_w;
wire [`DW-1:0] a_out_4_w;
wire [`DW-1:0] a_out_5_w;
wire [`DW-1:0] a_out_6_w;
wire [`DW-1:0] a_out_7_w;
wire [`DW-1:0] a_out_8_w;


wire [`DW-1:0] b_out_1_w;
wire [`DW-1:0] b_out_2_w;
wire [`DW-1:0] b_out_3_w;
wire [`DW-1:0] b_out_4_w;
wire [`DW-1:0] b_out_5_w;
wire [`DW-1:0] b_out_6_w;
wire [`DW-1:0] b_out_7_w;
wire [`DW-1:0] b_out_8_w;




reg [`DW-1:0] Tw_w1  ;
reg [`DW-1:0] Tw_w2  ;
reg [`DW-1:0] Tw_w3  ;
reg [`DW-1:0] Tw_w4  ;
reg [`DW-1:0] Tw_w5  ;
reg [`DW-1:0] Tw_w6  ;
reg [`DW-1:0] Tw_w7  ;
reg [`DW-1:0] Tw_w8  ;
reg [`DW-1:0] Tw_w9  ;
reg [`DW-1:0] Tw_w10  ;
reg [`DW-1:0] Tw_w11  ;
reg [`DW-1:0] Tw_w12  ;
reg [`DW-1:0] Tw_w13  ;
reg [`DW-1:0] Tw_w14  ;
reg [`DW-1:0] Tw_w15  ;
reg [`DW-1:0] Tw_w16  ;




//reg [5:0] row_cnt;  
reg [1:0] row_cnt;  

reg enable_r1;
reg enable_r2; 
reg enable_r3;
reg enable_r4;
reg enable_r5;
reg enable_r6;
reg enable_r7;
reg enable_r8;
reg enable_r9;
reg enable_r10;
reg enable_r11;
reg enable_r12;

//assign step2_done = enable_r5;
//assign step_done = enable_r12;
assign step_done = enable_r6;
//========================== 控制逻辑 ===========================



always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
    begin
	  enable_r1 <= 0;
	  enable_r2 <= 0; 
	  enable_r3 <= 0;
	  enable_r4 <= 0; 
	  enable_r5 <= 0;
	  enable_r6 <= 0; 	  
	  enable_r7 <= 0; 
	  enable_r8 <= 0; 
	  enable_r9 <= 0;
	  enable_r10<= 0; 	  
	  enable_r11 <= 0; 
	  enable_r12 <= 0; 
	end
  else 
    begin
	  enable_r1 <= enable;
	  enable_r2 <= enable_r1; 
	  enable_r3 <= enable_r2;
	  enable_r4 <= enable_r3; 
	  enable_r5 <= enable_r4;
	  enable_r6 <= enable_r5; 	
	  enable_r7 <= enable_r6; 
	  enable_r8 <= enable_r7; 
	 enable_r9 <= enable_r8;
	  enable_r10 <= enable_r9; 	
	  enable_r11 <= enable_r10; 
	  enable_r12 <= enable_r11; 
	end
end



reg           turn_done ;

// 64个clk为一�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	row_cnt <= 0;  
  else if(turn_done == 1) 
	row_cnt <= 0;	
  else if(enable_r1 == 1) 
	row_cnt <= row_cnt + 1;	
  else
    row_cnt <= row_cnt;  
end


// 经过64个clk,�?个多项式完整的经过了�?�?32点DIT-NTT，一轮结�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
	turn_done <= 0;  
  else if(row_cnt == 3) 
	turn_done <= 1;	
  else 
	turn_done <= 0;	  
end




// 输入输出挡一�?
always@(posedge clk or negedge rstn)
begin
  if(!rstn) 
    begin
      a_in_1_r <= 0;   a_out_1 <= 0;   b_in_1_r <= 0;   b_out_1 <= 0;
      a_in_2_r <= 0;   a_out_2 <= 0;   b_in_2_r <= 0;   b_out_2 <= 0;
      a_in_3_r <= 0;   a_out_3 <= 0;   b_in_3_r <= 0;   b_out_3 <= 0;
      a_in_4_r <= 0;   a_out_4 <= 0;   b_in_4_r <= 0;   b_out_4 <= 0;
      a_in_5_r <= 0;   a_out_5 <= 0;   b_in_5_r <= 0;   b_out_5 <= 0;
      a_in_6_r <= 0;   a_out_6 <= 0;   b_in_6_r <= 0;   b_out_6 <= 0;
      a_in_7_r <= 0;   a_out_7 <= 0;   b_in_7_r <= 0;   b_out_7 <= 0;
      a_in_8_r <= 0;   a_out_8 <= 0;   b_in_8_r <= 0;   b_out_8 <= 0;
    
    end
  else if(vld)
    begin
      a_in_1_r <= a_in_1;   a_out_1 <= a_out_1_w;   b_in_1_r <= b_in_1;   b_out_1 <= b_out_1_w;
      a_in_2_r <= a_in_2;   a_out_2 <= a_out_2_w;   b_in_2_r <= b_in_2;   b_out_2 <= b_out_2_w;
      a_in_3_r <= a_in_3;   a_out_3 <= a_out_3_w;   b_in_3_r <= b_in_3;   b_out_3 <= b_out_3_w;
      a_in_4_r <= a_in_4;   a_out_4 <= a_out_4_w;   b_in_4_r <= b_in_4;   b_out_4 <= b_out_4_w;
      a_in_5_r <= a_in_5;   a_out_5 <= a_out_5_w;   b_in_5_r <= b_in_5;   b_out_5 <= b_out_5_w;
      a_in_6_r <= a_in_6;   a_out_6 <= a_out_6_w;   b_in_6_r <= b_in_6;   b_out_6 <= b_out_6_w;
      a_in_7_r <= a_in_7;   a_out_7 <= a_out_7_w;   b_in_7_r <= b_in_7;   b_out_7 <= b_out_7_w;
      a_in_8_r <= a_in_8;   a_out_8 <= a_out_8_w;   b_in_8_r <= b_in_8;   b_out_8 <= b_out_8_w;
     
    end 

end


always@(posedge clk or negedge rstn)
begin
  if(!rstn)
    begin
      Tw_w1 <= 0;       Tw_w2 <= 0;       Tw_w3 <= 0;       Tw_w4 <= 0;
      Tw_w5 <= 0;       Tw_w6 <= 0;       Tw_w7 <= 0;       Tw_w8 <= 0;
      Tw_w9 <= 0;       Tw_w10 <= 0;       Tw_w11 <= 0;       Tw_w12 <= 0;
      Tw_w13 <= 0;       Tw_w14 <= 0;       Tw_w15 <= 0;       Tw_w16 <= 0;
    
    end
  else if(vld)
    begin
      Tw_w1 <= tw_w1;       Tw_w2 <= tw_w2;       Tw_w3 <= tw_w3;       Tw_w4 <= tw_w4;
      Tw_w5 <= tw_w5;       Tw_w6 <= tw_w6;       Tw_w7 <= tw_w7;       Tw_w8 <= tw_w8;
      Tw_w9 <= tw_w9;       Tw_w10 <= tw_w10;       Tw_w11 <= tw_w11;       Tw_w12 <= tw_w12;
      Tw_w13 <= tw_w13;       Tw_w14 <= tw_w14;       Tw_w15 <= tw_w15;       Tw_w16 <= tw_w16;
      
    end

end





// �?32点NTT模块的输出数据与旋转因子进行模乘
// a路径: mod_mul_c0 ~ mod_mul_c31   // b路径: mod_mul_c32 ~ mod_mul_c63
SC_mod_mul mod_mul_c0 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_1_r ),.y_mul_in(Tw_w1  ),.z_mul_out(a_out_1_w ));
SC_mod_mul mod_mul_c1 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_2_r ),.y_mul_in(Tw_w2  ),.z_mul_out(a_out_2_w ));
SC_mod_mul mod_mul_c2 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_3_r ),.y_mul_in(Tw_w3  ),.z_mul_out(a_out_3_w ));
SC_mod_mul mod_mul_c3 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_4_r ),.y_mul_in(Tw_w4  ),.z_mul_out(a_out_4_w ));
SC_mod_mul mod_mul_c4 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_5_r ),.y_mul_in(Tw_w5  ),.z_mul_out(a_out_5_w ));
SC_mod_mul mod_mul_c5 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_6_r ),.y_mul_in(Tw_w6  ),.z_mul_out(a_out_6_w ));
SC_mod_mul mod_mul_c6 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_7_r ),.y_mul_in(Tw_w7  ),.z_mul_out(a_out_7_w ));
SC_mod_mul mod_mul_c7 (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(a_in_8_r ),.y_mul_in(Tw_w8  ),.z_mul_out(a_out_8_w ));

SC_mod_mul mod_mul_c8(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_1_r ),.y_mul_in(Tw_w9 ),.z_mul_out(b_out_1_w ));
SC_mod_mul mod_mul_c9(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_2_r ),.y_mul_in(Tw_w10 ),.z_mul_out(b_out_2_w ));
SC_mod_mul mod_mul_c10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_3_r ),.y_mul_in(Tw_w11 ),.z_mul_out(b_out_3_w ));
SC_mod_mul mod_mul_c11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_4_r ),.y_mul_in(Tw_w12 ),.z_mul_out(b_out_4_w ));
SC_mod_mul mod_mul_c12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_5_r ),.y_mul_in(Tw_w13 ),.z_mul_out(b_out_5_w ));
SC_mod_mul mod_mul_c13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_6_r ),.y_mul_in(Tw_w14 ),.z_mul_out(b_out_6_w ));
SC_mod_mul mod_mul_c14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_7_r ),.y_mul_in(Tw_w15 ),.z_mul_out(b_out_7_w ));
SC_mod_mul mod_mul_c15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(b_in_8_r ),.y_mul_in(Tw_w16 ),.z_mul_out(b_out_8_w ));





endmodule






