`timescale 1ns / 1ns
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/01/2025 09:43:47 PM
// Design Name: 
// Module Name: stage2_twiddle_modmul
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
//instance step_done=step5_en

module stage2_twiddle_modmul(
input wire  clk,
input wire rstn,
input wire enable,
input wire [1:0] parallel,
input  wire SC_singal        ,
//input wire [5:0] stage2_modmul_cnt,
output  wire [`DW-1:0] tw_modmul_w1  ,
output  wire [`DW-1:0] tw_modmul_w2  ,
output  wire [`DW-1:0] tw_modmul_w3  ,
output  wire [`DW-1:0] tw_modmul_w4  ,
output  wire [`DW-1:0] tw_modmul_w5  ,
output  wire [`DW-1:0] tw_modmul_w6  ,
output  wire [`DW-1:0] tw_modmul_w7  ,
output  wire [`DW-1:0] tw_modmul_w8  ,
output  wire [`DW-1:0] tw_modmul_w9  ,
output  wire [`DW-1:0] tw_modmul_w10  ,
output  wire [`DW-1:0] tw_modmul_w11  ,
output  wire [`DW-1:0] tw_modmul_w12  ,
output  wire [`DW-1:0] tw_modmul_w13  ,
output  wire [`DW-1:0] tw_modmul_w14  ,
output  wire [`DW-1:0] tw_modmul_w15  ,
output  wire [`DW-1:0] tw_modmul_w16  ,
output  wire [`DW-1:0] tw_modmul_w17  ,
output  wire [`DW-1:0] tw_modmul_w18  ,
output  wire [`DW-1:0] tw_modmul_w19  ,
output  wire [`DW-1:0] tw_modmul_w20  ,
output  wire [`DW-1:0] tw_modmul_w21  ,
output  wire [`DW-1:0] tw_modmul_w22  ,
output  wire [`DW-1:0] tw_modmul_w23  ,
output  wire [`DW-1:0] tw_modmul_w24  ,
output  wire [`DW-1:0] tw_modmul_w25  ,
output  wire [`DW-1:0] tw_modmul_w26  ,
output  wire [`DW-1:0] tw_modmul_w27  ,
output  wire [`DW-1:0] tw_modmul_w28  ,
output  wire [`DW-1:0] tw_modmul_w29  ,
output  wire [`DW-1:0] tw_modmul_w30  ,
output  wire [`DW-1:0] tw_modmul_w31  ,
output  wire [`DW-1:0] tw_modmul_w32  ,
output  wire [`DW-1:0] tw_modmul_w33  ,
output  wire [`DW-1:0] tw_modmul_w34  ,
output  wire [`DW-1:0] tw_modmul_w35  ,
output  wire [`DW-1:0] tw_modmul_w36  ,
output  wire [`DW-1:0] tw_modmul_w37  ,
output  wire [`DW-1:0] tw_modmul_w38  ,
output  wire [`DW-1:0] tw_modmul_w39  ,
output  wire [`DW-1:0] tw_modmul_w40  ,
output  wire [`DW-1:0] tw_modmul_w41  ,
output  wire [`DW-1:0] tw_modmul_w42  ,
output  wire [`DW-1:0] tw_modmul_w43  ,
output  wire [`DW-1:0] tw_modmul_w44  ,
output  wire [`DW-1:0] tw_modmul_w45  ,
output  wire [`DW-1:0] tw_modmul_w46  ,
output  wire [`DW-1:0] tw_modmul_w47  ,
output  wire [`DW-1:0] tw_modmul_w48  ,
output  wire [`DW-1:0] tw_modmul_w49  ,
output  wire [`DW-1:0] tw_modmul_w50  ,
output  wire [`DW-1:0] tw_modmul_w51  ,
output  wire [`DW-1:0] tw_modmul_w52  ,
output  wire [`DW-1:0] tw_modmul_w53  ,
output  wire [`DW-1:0] tw_modmul_w54  ,
output  wire [`DW-1:0] tw_modmul_w55  ,
output  wire [`DW-1:0] tw_modmul_w56  ,
output  wire [`DW-1:0] tw_modmul_w57  ,
output  wire [`DW-1:0] tw_modmul_w58  ,
output  wire [`DW-1:0] tw_modmul_w59  ,
output  wire [`DW-1:0] tw_modmul_w60  ,
output  wire [`DW-1:0] tw_modmul_w61  ,
output  wire [`DW-1:0] tw_modmul_w62  ,
output  wire [`DW-1:0] tw_modmul_w63  ,
output  wire [`DW-1:0] tw_modmul_w64  ,
output wire step_done,
output wire step_done_backup
    );
	
wire vld;
assign vld=enable;


reg [8:0] stage2_modmul_cnt;
always@(posedge clk or negedge rstn)begin
    if(!rstn)
    stage2_modmul_cnt<=9'b0;
    else if(enable)begin
    stage2_modmul_cnt<=stage2_modmul_cnt+1'b1;
    end
    else begin
    stage2_modmul_cnt<=9'b0;
    end
    end  




reg [8:0] stage2_modmul_cnt_d01;
reg [8:0] stage2_modmul_cnt_d02;
reg [8:0] stage2_modmul_cnt_d03;
reg [8:0] stage2_modmul_cnt_d04;
reg [8:0] stage2_modmul_cnt_d05;
reg [8:0] stage2_modmul_cnt_d06;
reg [8:0] stage2_modmul_cnt_d07;
reg [8:0] stage2_modmul_cnt_d08;
reg [8:0] stage2_modmul_cnt_d09;
reg [8:0] stage2_modmul_cnt_d10;
reg [8:0] stage2_modmul_cnt_d11;
reg [8:0] stage2_modmul_cnt_d12;
reg [8:0] stage2_modmul_cnt_d13;
reg [8:0] stage2_modmul_cnt_d14;
reg [8:0] stage2_modmul_cnt_d15;
reg [8:0] stage2_modmul_cnt_d16;
reg [8:0] stage2_modmul_cnt_d17;
reg [8:0] stage2_modmul_cnt_d18;
reg [8:0] stage2_modmul_cnt_d19;
reg [8:0] stage2_modmul_cnt_d20;
reg [8:0] stage2_modmul_cnt_d21;
reg [8:0] stage2_modmul_cnt_d22;
reg [8:0] stage2_modmul_cnt_d23;
reg [8:0] stage2_modmul_cnt_d24;
reg [8:0] stage2_modmul_cnt_d25;
reg [8:0] stage2_modmul_cnt_d26;
reg [8:0] stage2_modmul_cnt_d27;
reg [8:0] stage2_modmul_cnt_d28;
reg [8:0] stage2_modmul_cnt_d29;
reg [8:0] stage2_modmul_cnt_d30;
reg [8:0] stage2_modmul_cnt_d31;
reg [8:0] stage2_modmul_cnt_d32;
reg [8:0] stage2_modmul_cnt_d33;
reg [8:0] stage2_modmul_cnt_d34;
reg [8:0] stage2_modmul_cnt_d35;
reg [8:0] stage2_modmul_cnt_d36;
reg [8:0] stage2_modmul_cnt_d37;
reg [8:0] stage2_modmul_cnt_d38;
reg [8:0] stage2_modmul_cnt_d39;
reg [8:0] stage2_modmul_cnt_d40;
reg [8:0] stage2_modmul_cnt_d41;
reg [8:0] stage2_modmul_cnt_d42;

always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    stage2_modmul_cnt_d01 <= 9'd0;
    stage2_modmul_cnt_d02 <= 9'd0;
    stage2_modmul_cnt_d03 <= 9'd0;
    stage2_modmul_cnt_d04 <= 9'd0;
    stage2_modmul_cnt_d05 <= 9'd0;
    stage2_modmul_cnt_d06 <= 9'd0;
    stage2_modmul_cnt_d07 <= 9'd0;
    stage2_modmul_cnt_d08 <= 9'd0;
    stage2_modmul_cnt_d09 <= 9'd0;
    stage2_modmul_cnt_d10 <= 9'd0;
    stage2_modmul_cnt_d11 <= 9'd0;
    stage2_modmul_cnt_d12 <= 9'd0;
    stage2_modmul_cnt_d13 <= 9'd0;
    stage2_modmul_cnt_d14 <= 9'd0;
    stage2_modmul_cnt_d15 <= 9'd0;
    stage2_modmul_cnt_d16 <= 9'd0;
    stage2_modmul_cnt_d17 <= 9'd0;
    stage2_modmul_cnt_d18 <= 9'd0;
    stage2_modmul_cnt_d19 <= 9'd0;
    stage2_modmul_cnt_d20 <= 9'd0;
    stage2_modmul_cnt_d21 <= 9'd0;
    stage2_modmul_cnt_d22 <= 9'd0;
    stage2_modmul_cnt_d23 <= 9'd0;
    stage2_modmul_cnt_d24 <= 9'd0;
    stage2_modmul_cnt_d25 <= 9'd0;
    stage2_modmul_cnt_d26 <= 9'd0;
    stage2_modmul_cnt_d27 <= 9'd0;
    stage2_modmul_cnt_d28 <= 9'd0;
    stage2_modmul_cnt_d29 <= 9'd0;
    stage2_modmul_cnt_d30 <= 9'd0;
    stage2_modmul_cnt_d31 <= 9'd0;
    stage2_modmul_cnt_d32 <= 9'd0;
    stage2_modmul_cnt_d33 <= 9'd0;
    stage2_modmul_cnt_d34 <= 9'd0;
    stage2_modmul_cnt_d35 <= 9'd0;
    stage2_modmul_cnt_d36 <= 9'd0;
    stage2_modmul_cnt_d37 <= 9'd0;
    stage2_modmul_cnt_d38 <= 9'd0;
    stage2_modmul_cnt_d39 <= 9'd0;
    stage2_modmul_cnt_d40 <= 9'd0;
    stage2_modmul_cnt_d41 <= 9'd0;
    stage2_modmul_cnt_d42 <= 9'd0;
  end else begin
    stage2_modmul_cnt_d01 <= stage2_modmul_cnt;
    stage2_modmul_cnt_d02 <= stage2_modmul_cnt_d01;
    stage2_modmul_cnt_d03 <= stage2_modmul_cnt_d02;
    stage2_modmul_cnt_d04 <= stage2_modmul_cnt_d03;
    stage2_modmul_cnt_d05 <= stage2_modmul_cnt_d04;
    stage2_modmul_cnt_d06 <= stage2_modmul_cnt_d05;
    stage2_modmul_cnt_d07 <= stage2_modmul_cnt_d06;
    stage2_modmul_cnt_d08 <= stage2_modmul_cnt_d07;
    stage2_modmul_cnt_d09 <= stage2_modmul_cnt_d08;
    stage2_modmul_cnt_d10 <= stage2_modmul_cnt_d09;
    stage2_modmul_cnt_d11 <= stage2_modmul_cnt_d10;
    stage2_modmul_cnt_d12 <= stage2_modmul_cnt_d11;
    stage2_modmul_cnt_d13 <= stage2_modmul_cnt_d12;
    stage2_modmul_cnt_d14 <= stage2_modmul_cnt_d13;
    stage2_modmul_cnt_d15 <= stage2_modmul_cnt_d14;
    stage2_modmul_cnt_d16 <= stage2_modmul_cnt_d15;
    stage2_modmul_cnt_d17 <= stage2_modmul_cnt_d16;
    stage2_modmul_cnt_d18 <= stage2_modmul_cnt_d17;
    stage2_modmul_cnt_d19 <= stage2_modmul_cnt_d18;
    stage2_modmul_cnt_d20 <= stage2_modmul_cnt_d19;
    stage2_modmul_cnt_d21 <= stage2_modmul_cnt_d20;
    stage2_modmul_cnt_d22 <= stage2_modmul_cnt_d21;
    stage2_modmul_cnt_d23 <= stage2_modmul_cnt_d22;
    stage2_modmul_cnt_d24 <= stage2_modmul_cnt_d23;
    stage2_modmul_cnt_d25 <= stage2_modmul_cnt_d24;
    stage2_modmul_cnt_d26 <= stage2_modmul_cnt_d25;
    stage2_modmul_cnt_d27 <= stage2_modmul_cnt_d26;
    stage2_modmul_cnt_d28 <= stage2_modmul_cnt_d27;
    stage2_modmul_cnt_d29 <= stage2_modmul_cnt_d28;
    stage2_modmul_cnt_d30 <= stage2_modmul_cnt_d29;
    stage2_modmul_cnt_d31 <= stage2_modmul_cnt_d30;
    stage2_modmul_cnt_d32 <= stage2_modmul_cnt_d31;
    stage2_modmul_cnt_d33 <= stage2_modmul_cnt_d32;
    stage2_modmul_cnt_d34 <= stage2_modmul_cnt_d33;
    stage2_modmul_cnt_d35 <= stage2_modmul_cnt_d34;
    stage2_modmul_cnt_d36 <= stage2_modmul_cnt_d35;
    stage2_modmul_cnt_d37 <= stage2_modmul_cnt_d36;
    stage2_modmul_cnt_d38 <= stage2_modmul_cnt_d37;
    stage2_modmul_cnt_d39 <= stage2_modmul_cnt_d38;
    stage2_modmul_cnt_d40 <= stage2_modmul_cnt_d39;
    stage2_modmul_cnt_d41 <= stage2_modmul_cnt_d40;
    stage2_modmul_cnt_d42 <= stage2_modmul_cnt_d41;
  end
end

	
	
//wire [3:0] stage2_modmul_group = stage2_modmul_cnt_d42[6:3]; // 0~15 娴狅綀銆?16缂??
wire [3:0] stage2_modmul_group = stage2_modmul_cnt_d17[8:5]; // 0~15 娴狅綀銆?16缂??
wire [4:0] stage2_modmul_phase = stage2_modmul_cnt[4:0]; // 濮ｅ繒绮?4閸涖劍婀?



wire [`DW-1:0] tw_y_w01  ;
wire [`DW-1:0] tw_y_w02  ;
wire [`DW-1:0] tw_y_w03  ;
wire [`DW-1:0] tw_y_w04  ;
wire [`DW-1:0] tw_y_w05  ;
wire [`DW-1:0] tw_y_w06  ;
wire [`DW-1:0] tw_y_w07  ;
wire [`DW-1:0] tw_y_w08  ;
wire [`DW-1:0] tw_y_w09  ;
wire [`DW-1:0] tw_y_w10  ;
wire [`DW-1:0] tw_y_w11  ;
wire [`DW-1:0] tw_y_w12  ;
wire [`DW-1:0] tw_y_w13  ;
wire [`DW-1:0] tw_y_w14  ;
wire [`DW-1:0] tw_y_w15  ;
wire [`DW-1:0] tw_y_w16  ;
wire [`DW-1:0] tw_y_w17  ;
wire [`DW-1:0] tw_y_w18  ;
wire [`DW-1:0] tw_y_w19  ;
wire [`DW-1:0] tw_y_w20  ;
wire [`DW-1:0] tw_y_w21  ;
wire [`DW-1:0] tw_y_w22  ;
wire [`DW-1:0] tw_y_w23  ;
wire [`DW-1:0] tw_y_w24  ;
wire [`DW-1:0] tw_y_w25  ;
wire [`DW-1:0] tw_y_w26  ;
wire [`DW-1:0] tw_y_w27  ;
wire [`DW-1:0] tw_y_w28  ;
wire [`DW-1:0] tw_y_w29  ;
wire [`DW-1:0] tw_y_w30  ;
wire [`DW-1:0] tw_y_w31  ;
wire [`DW-1:0] tw_y_w32  ;
wire [`DW-1:0] tw_y_w33  ;
wire [`DW-1:0] tw_y_w34  ;
wire [`DW-1:0] tw_y_w35  ;
wire [`DW-1:0] tw_y_w36  ;
wire [`DW-1:0] tw_y_w37  ;
wire [`DW-1:0] tw_y_w38  ;
wire [`DW-1:0] tw_y_w39  ;
wire [`DW-1:0] tw_y_w40  ;
wire [`DW-1:0] tw_y_w41  ;
wire [`DW-1:0] tw_y_w42  ;
wire [`DW-1:0] tw_y_w43  ;
wire [`DW-1:0] tw_y_w44  ;
wire [`DW-1:0] tw_y_w45  ;
wire [`DW-1:0] tw_y_w46  ;
wire [`DW-1:0] tw_y_w47  ;
wire [`DW-1:0] tw_y_w48  ;
wire [`DW-1:0] tw_y_w49  ;
wire [`DW-1:0] tw_y_w50  ;
wire [`DW-1:0] tw_y_w51  ;
wire [`DW-1:0] tw_y_w52  ;
wire [`DW-1:0] tw_y_w53  ;
wire [`DW-1:0] tw_y_w54  ;
wire [`DW-1:0] tw_y_w55  ;
wire [`DW-1:0] tw_y_w56  ;
wire [`DW-1:0] tw_y_w57  ;
wire [`DW-1:0] tw_y_w58  ;
wire [`DW-1:0] tw_y_w59  ;
wire [`DW-1:0] tw_y_w60  ;
wire [`DW-1:0] tw_y_w61  ;
wire [`DW-1:0] tw_y_w62  ;
wire [`DW-1:0] tw_y_w63  ;
wire [`DW-1:0] tw_y_w64  ;





wire [`DW-1:0] tw_xy_w01  ;
wire [`DW-1:0] tw_xy_w02  ;
wire [`DW-1:0] tw_xy_w03  ;
wire [`DW-1:0] tw_xy_w04  ;
wire [`DW-1:0] tw_xy_w05  ;
wire [`DW-1:0] tw_xy_w06  ;
wire [`DW-1:0] tw_xy_w07  ;
wire [`DW-1:0] tw_xy_w08  ;
wire [`DW-1:0] tw_xy_w09  ;
wire [`DW-1:0] tw_xy_w10  ;
wire [`DW-1:0] tw_xy_w11  ;
wire [`DW-1:0] tw_xy_w12  ;
wire [`DW-1:0] tw_xy_w13  ;
wire [`DW-1:0] tw_xy_w14  ;
wire [`DW-1:0] tw_xy_w15  ;
wire [`DW-1:0] tw_xy_w16  ;
wire [`DW-1:0] tw_xy_w17  ;
wire [`DW-1:0] tw_xy_w18  ;
wire [`DW-1:0] tw_xy_w19  ;
wire [`DW-1:0] tw_xy_w20  ;
wire [`DW-1:0] tw_xy_w21  ;
wire [`DW-1:0] tw_xy_w22  ;
wire [`DW-1:0] tw_xy_w23  ;
wire [`DW-1:0] tw_xy_w24  ;
wire [`DW-1:0] tw_xy_w25  ;
wire [`DW-1:0] tw_xy_w26  ;
wire [`DW-1:0] tw_xy_w27  ;
wire [`DW-1:0] tw_xy_w28  ;
wire [`DW-1:0] tw_xy_w29  ;
wire [`DW-1:0] tw_xy_w30  ;
wire [`DW-1:0] tw_xy_w31  ;
wire [`DW-1:0] tw_xy_w32  ;
wire [`DW-1:0] tw_xy_w33  ;
wire [`DW-1:0] tw_xy_w34  ;
wire [`DW-1:0] tw_xy_w35  ;
wire [`DW-1:0] tw_xy_w36  ;
wire [`DW-1:0] tw_xy_w37  ;
wire [`DW-1:0] tw_xy_w38  ;
wire [`DW-1:0] tw_xy_w39  ;
wire [`DW-1:0] tw_xy_w40  ;
wire [`DW-1:0] tw_xy_w41  ;
wire [`DW-1:0] tw_xy_w42  ;
wire [`DW-1:0] tw_xy_w43  ;
wire [`DW-1:0] tw_xy_w44  ;
wire [`DW-1:0] tw_xy_w45  ;
wire [`DW-1:0] tw_xy_w46  ;
wire [`DW-1:0] tw_xy_w47  ;
wire [`DW-1:0] tw_xy_w48  ;
wire [`DW-1:0] tw_xy_w49  ;
wire [`DW-1:0] tw_xy_w50  ;
wire [`DW-1:0] tw_xy_w51  ;
wire [`DW-1:0] tw_xy_w52  ;
wire [`DW-1:0] tw_xy_w53  ;
wire [`DW-1:0] tw_xy_w54  ;
wire [`DW-1:0] tw_xy_w55  ;
wire [`DW-1:0] tw_xy_w56  ;
wire [`DW-1:0] tw_xy_w57  ;
wire [`DW-1:0] tw_xy_w58  ;
wire [`DW-1:0] tw_xy_w59  ;
wire [`DW-1:0] tw_xy_w60  ;
wire [`DW-1:0] tw_xy_w61  ;
wire [`DW-1:0] tw_xy_w62  ;
wire [`DW-1:0] tw_xy_w63  ;
wire [`DW-1:0] tw_xy_w64  ;


wire [`DW-1:0] tw_xy_w01_square;
wire [`DW-1:0] tw_xy_w01_fourthpower;
wire [`DW-1:0] tw_xy_w01_eighthpower;
wire [`DW-1:0] tw_xy_w02_square;
wire [`DW-1:0] tw_xy_w02_fourthpower;
wire [`DW-1:0] tw_xy_w02_eighthpower;
wire [`DW-1:0] tw_xy_w03_square;
wire [`DW-1:0] tw_xy_w03_fourthpower;
wire [`DW-1:0] tw_xy_w03_eighthpower;
wire [`DW-1:0] tw_xy_w04_square;
wire [`DW-1:0] tw_xy_w04_fourthpower;
wire [`DW-1:0] tw_xy_w04_eighthpower;
wire [`DW-1:0] tw_xy_w05_square;
wire [`DW-1:0] tw_xy_w05_fourthpower;
wire [`DW-1:0] tw_xy_w05_eighthpower;
wire [`DW-1:0] tw_xy_w06_square;
wire [`DW-1:0] tw_xy_w06_fourthpower;
wire [`DW-1:0] tw_xy_w06_eighthpower;
wire [`DW-1:0] tw_xy_w07_square;
wire [`DW-1:0] tw_xy_w07_fourthpower;
wire [`DW-1:0] tw_xy_w07_eighthpower;
wire [`DW-1:0] tw_xy_w08_square;
wire [`DW-1:0] tw_xy_w08_fourthpower;
wire [`DW-1:0] tw_xy_w08_eighthpower;
wire [`DW-1:0] tw_xy_w09_square;
wire [`DW-1:0] tw_xy_w09_fourthpower;
wire [`DW-1:0] tw_xy_w09_eighthpower;
wire [`DW-1:0] tw_xy_w10_square;
wire [`DW-1:0] tw_xy_w10_fourthpower;
wire [`DW-1:0] tw_xy_w10_eighthpower;
wire [`DW-1:0] tw_xy_w11_square;
wire [`DW-1:0] tw_xy_w11_fourthpower;
wire [`DW-1:0] tw_xy_w11_eighthpower;
wire [`DW-1:0] tw_xy_w12_square;
wire [`DW-1:0] tw_xy_w12_fourthpower;
wire [`DW-1:0] tw_xy_w12_eighthpower;
wire [`DW-1:0] tw_xy_w13_square;
wire [`DW-1:0] tw_xy_w13_fourthpower;
wire [`DW-1:0] tw_xy_w13_eighthpower;
wire [`DW-1:0] tw_xy_w14_square;
wire [`DW-1:0] tw_xy_w14_fourthpower;
wire [`DW-1:0] tw_xy_w14_eighthpower;
wire [`DW-1:0] tw_xy_w15_square;
wire [`DW-1:0] tw_xy_w15_fourthpower;
wire [`DW-1:0] tw_xy_w15_eighthpower;
wire [`DW-1:0] tw_xy_w16_square;
wire [`DW-1:0] tw_xy_w16_fourthpower;
wire [`DW-1:0] tw_xy_w16_eighthpower;
wire [`DW-1:0] tw_xy_w17_square;
wire [`DW-1:0] tw_xy_w17_fourthpower;
wire [`DW-1:0] tw_xy_w17_eighthpower;
wire [`DW-1:0] tw_xy_w18_square;
wire [`DW-1:0] tw_xy_w18_fourthpower;
wire [`DW-1:0] tw_xy_w18_eighthpower;
wire [`DW-1:0] tw_xy_w19_square;
wire [`DW-1:0] tw_xy_w19_fourthpower;
wire [`DW-1:0] tw_xy_w19_eighthpower;
wire [`DW-1:0] tw_xy_w20_square;
wire [`DW-1:0] tw_xy_w20_fourthpower;
wire [`DW-1:0] tw_xy_w20_eighthpower;
wire [`DW-1:0] tw_xy_w21_square;
wire [`DW-1:0] tw_xy_w21_fourthpower;
wire [`DW-1:0] tw_xy_w21_eighthpower;
wire [`DW-1:0] tw_xy_w22_square;
wire [`DW-1:0] tw_xy_w22_fourthpower;
wire [`DW-1:0] tw_xy_w22_eighthpower;
wire [`DW-1:0] tw_xy_w23_square;
wire [`DW-1:0] tw_xy_w23_fourthpower;
wire [`DW-1:0] tw_xy_w23_eighthpower;
wire [`DW-1:0] tw_xy_w24_square;
wire [`DW-1:0] tw_xy_w24_fourthpower;
wire [`DW-1:0] tw_xy_w24_eighthpower;
wire [`DW-1:0] tw_xy_w25_square;
wire [`DW-1:0] tw_xy_w25_fourthpower;
wire [`DW-1:0] tw_xy_w25_eighthpower;
wire [`DW-1:0] tw_xy_w26_square;
wire [`DW-1:0] tw_xy_w26_fourthpower;
wire [`DW-1:0] tw_xy_w26_eighthpower;
wire [`DW-1:0] tw_xy_w27_square;
wire [`DW-1:0] tw_xy_w27_fourthpower;
wire [`DW-1:0] tw_xy_w27_eighthpower;
wire [`DW-1:0] tw_xy_w28_square;
wire [`DW-1:0] tw_xy_w28_fourthpower;
wire [`DW-1:0] tw_xy_w28_eighthpower;
wire [`DW-1:0] tw_xy_w29_square;
wire [`DW-1:0] tw_xy_w29_fourthpower;
wire [`DW-1:0] tw_xy_w29_eighthpower;
wire [`DW-1:0] tw_xy_w30_square;
wire [`DW-1:0] tw_xy_w30_fourthpower;
wire [`DW-1:0] tw_xy_w30_eighthpower;
wire [`DW-1:0] tw_xy_w31_square;
wire [`DW-1:0] tw_xy_w31_fourthpower;
wire [`DW-1:0] tw_xy_w31_eighthpower;
wire [`DW-1:0] tw_xy_w32_square;
wire [`DW-1:0] tw_xy_w32_fourthpower;
wire [`DW-1:0] tw_xy_w32_eighthpower;
wire [`DW-1:0] tw_xy_w33_square;
wire [`DW-1:0] tw_xy_w33_fourthpower;
wire [`DW-1:0] tw_xy_w33_eighthpower;
wire [`DW-1:0] tw_xy_w34_square;
wire [`DW-1:0] tw_xy_w34_fourthpower;
wire [`DW-1:0] tw_xy_w34_eighthpower;
wire [`DW-1:0] tw_xy_w35_square;
wire [`DW-1:0] tw_xy_w35_fourthpower;
wire [`DW-1:0] tw_xy_w35_eighthpower;
wire [`DW-1:0] tw_xy_w36_square;
wire [`DW-1:0] tw_xy_w36_fourthpower;
wire [`DW-1:0] tw_xy_w36_eighthpower;
wire [`DW-1:0] tw_xy_w37_square;
wire [`DW-1:0] tw_xy_w37_fourthpower;
wire [`DW-1:0] tw_xy_w37_eighthpower;
wire [`DW-1:0] tw_xy_w38_square;
wire [`DW-1:0] tw_xy_w38_fourthpower;
wire [`DW-1:0] tw_xy_w38_eighthpower;
wire [`DW-1:0] tw_xy_w39_square;
wire [`DW-1:0] tw_xy_w39_fourthpower;
wire [`DW-1:0] tw_xy_w39_eighthpower;
wire [`DW-1:0] tw_xy_w40_square;
wire [`DW-1:0] tw_xy_w40_fourthpower;
wire [`DW-1:0] tw_xy_w40_eighthpower;
wire [`DW-1:0] tw_xy_w41_square;
wire [`DW-1:0] tw_xy_w41_fourthpower;
wire [`DW-1:0] tw_xy_w41_eighthpower;
wire [`DW-1:0] tw_xy_w42_square;
wire [`DW-1:0] tw_xy_w42_fourthpower;
wire [`DW-1:0] tw_xy_w42_eighthpower;
wire [`DW-1:0] tw_xy_w43_square;
wire [`DW-1:0] tw_xy_w43_fourthpower;
wire [`DW-1:0] tw_xy_w43_eighthpower;
wire [`DW-1:0] tw_xy_w44_square;
wire [`DW-1:0] tw_xy_w44_fourthpower;
wire [`DW-1:0] tw_xy_w44_eighthpower;
wire [`DW-1:0] tw_xy_w45_square;
wire [`DW-1:0] tw_xy_w45_fourthpower;
wire [`DW-1:0] tw_xy_w45_eighthpower;
wire [`DW-1:0] tw_xy_w46_square;
wire [`DW-1:0] tw_xy_w46_fourthpower;
wire [`DW-1:0] tw_xy_w46_eighthpower;
wire [`DW-1:0] tw_xy_w47_square;
wire [`DW-1:0] tw_xy_w47_fourthpower;
wire [`DW-1:0] tw_xy_w47_eighthpower;
wire [`DW-1:0] tw_xy_w48_square;
wire [`DW-1:0] tw_xy_w48_fourthpower;
wire [`DW-1:0] tw_xy_w48_eighthpower;
wire [`DW-1:0] tw_xy_w49_square;
wire [`DW-1:0] tw_xy_w49_fourthpower;
wire [`DW-1:0] tw_xy_w49_eighthpower;
wire [`DW-1:0] tw_xy_w50_square;
wire [`DW-1:0] tw_xy_w50_fourthpower;
wire [`DW-1:0] tw_xy_w50_eighthpower;
wire [`DW-1:0] tw_xy_w51_square;
wire [`DW-1:0] tw_xy_w51_fourthpower;
wire [`DW-1:0] tw_xy_w51_eighthpower;
wire [`DW-1:0] tw_xy_w52_square;
wire [`DW-1:0] tw_xy_w52_fourthpower;
wire [`DW-1:0] tw_xy_w52_eighthpower;
wire [`DW-1:0] tw_xy_w53_square;
wire [`DW-1:0] tw_xy_w53_fourthpower;
wire [`DW-1:0] tw_xy_w53_eighthpower;
wire [`DW-1:0] tw_xy_w54_square;
wire [`DW-1:0] tw_xy_w54_fourthpower;
wire [`DW-1:0] tw_xy_w54_eighthpower;
wire [`DW-1:0] tw_xy_w55_square;
wire [`DW-1:0] tw_xy_w55_fourthpower;
wire [`DW-1:0] tw_xy_w55_eighthpower;
wire [`DW-1:0] tw_xy_w56_square;
wire [`DW-1:0] tw_xy_w56_fourthpower;
wire [`DW-1:0] tw_xy_w56_eighthpower;
wire [`DW-1:0] tw_xy_w57_square;
wire [`DW-1:0] tw_xy_w57_fourthpower;
wire [`DW-1:0] tw_xy_w57_eighthpower;
wire [`DW-1:0] tw_xy_w58_square;
wire [`DW-1:0] tw_xy_w58_fourthpower;
wire [`DW-1:0] tw_xy_w58_eighthpower;
wire [`DW-1:0] tw_xy_w59_square;
wire [`DW-1:0] tw_xy_w59_fourthpower;
wire [`DW-1:0] tw_xy_w59_eighthpower;
wire [`DW-1:0] tw_xy_w60_square;
wire [`DW-1:0] tw_xy_w60_fourthpower;
wire [`DW-1:0] tw_xy_w60_eighthpower;
wire [`DW-1:0] tw_xy_w61_square;
wire [`DW-1:0] tw_xy_w61_fourthpower;
wire [`DW-1:0] tw_xy_w61_eighthpower;
wire [`DW-1:0] tw_xy_w62_square;
wire [`DW-1:0] tw_xy_w62_fourthpower;
wire [`DW-1:0] tw_xy_w62_eighthpower;
wire [`DW-1:0] tw_xy_w63_square;
wire [`DW-1:0] tw_xy_w63_fourthpower;
wire [`DW-1:0] tw_xy_w63_eighthpower;
wire [`DW-1:0] tw_xy_w64_square;
wire [`DW-1:0] tw_xy_w64_fourthpower;
wire [`DW-1:0] tw_xy_w64_eighthpower;

wire [`DW-1:0] mid01_tw_xy_w01;
wire [`DW-1:0] mid23_tw_xy_w01;
wire [`DW-1:0] mid01_tw_xy_w02;
wire [`DW-1:0] mid23_tw_xy_w02;
wire [`DW-1:0] mid01_tw_xy_w03;
wire [`DW-1:0] mid23_tw_xy_w03;
wire [`DW-1:0] mid01_tw_xy_w04;
wire [`DW-1:0] mid23_tw_xy_w04;
wire [`DW-1:0] mid01_tw_xy_w05;
wire [`DW-1:0] mid23_tw_xy_w05;
wire [`DW-1:0] mid01_tw_xy_w06;
wire [`DW-1:0] mid23_tw_xy_w06;
wire [`DW-1:0] mid01_tw_xy_w07;
wire [`DW-1:0] mid23_tw_xy_w07;
wire [`DW-1:0] mid01_tw_xy_w08;
wire [`DW-1:0] mid23_tw_xy_w08;
wire [`DW-1:0] mid01_tw_xy_w09;
wire [`DW-1:0] mid23_tw_xy_w09;
wire [`DW-1:0] mid01_tw_xy_w10;
wire [`DW-1:0] mid23_tw_xy_w10;
wire [`DW-1:0] mid01_tw_xy_w11;
wire [`DW-1:0] mid23_tw_xy_w11;
wire [`DW-1:0] mid01_tw_xy_w12;
wire [`DW-1:0] mid23_tw_xy_w12;
wire [`DW-1:0] mid01_tw_xy_w13;
wire [`DW-1:0] mid23_tw_xy_w13;
wire [`DW-1:0] mid01_tw_xy_w14;
wire [`DW-1:0] mid23_tw_xy_w14;
wire [`DW-1:0] mid01_tw_xy_w15;
wire [`DW-1:0] mid23_tw_xy_w15;
wire [`DW-1:0] mid01_tw_xy_w16;
wire [`DW-1:0] mid23_tw_xy_w16;
wire [`DW-1:0] mid01_tw_xy_w17;
wire [`DW-1:0] mid23_tw_xy_w17;
wire [`DW-1:0] mid01_tw_xy_w18;
wire [`DW-1:0] mid23_tw_xy_w18;
wire [`DW-1:0] mid01_tw_xy_w19;
wire [`DW-1:0] mid23_tw_xy_w19;
wire [`DW-1:0] mid01_tw_xy_w20;
wire [`DW-1:0] mid23_tw_xy_w20;
wire [`DW-1:0] mid01_tw_xy_w21;
wire [`DW-1:0] mid23_tw_xy_w21;
wire [`DW-1:0] mid01_tw_xy_w22;
wire [`DW-1:0] mid23_tw_xy_w22;
wire [`DW-1:0] mid01_tw_xy_w23;
wire [`DW-1:0] mid23_tw_xy_w23;
wire [`DW-1:0] mid01_tw_xy_w24;
wire [`DW-1:0] mid23_tw_xy_w24;
wire [`DW-1:0] mid01_tw_xy_w25;
wire [`DW-1:0] mid23_tw_xy_w25;
wire [`DW-1:0] mid01_tw_xy_w26;
wire [`DW-1:0] mid23_tw_xy_w26;
wire [`DW-1:0] mid01_tw_xy_w27;
wire [`DW-1:0] mid23_tw_xy_w27;
wire [`DW-1:0] mid01_tw_xy_w28;
wire [`DW-1:0] mid23_tw_xy_w28;
wire [`DW-1:0] mid01_tw_xy_w29;
wire [`DW-1:0] mid23_tw_xy_w29;
wire [`DW-1:0] mid01_tw_xy_w30;
wire [`DW-1:0] mid23_tw_xy_w30;
wire [`DW-1:0] mid01_tw_xy_w31;
wire [`DW-1:0] mid23_tw_xy_w31;
wire [`DW-1:0] mid01_tw_xy_w32;
wire [`DW-1:0] mid23_tw_xy_w32;
wire [`DW-1:0] mid01_tw_xy_w33;
wire [`DW-1:0] mid23_tw_xy_w33;
wire [`DW-1:0] mid01_tw_xy_w34;
wire [`DW-1:0] mid23_tw_xy_w34;
wire [`DW-1:0] mid01_tw_xy_w35;
wire [`DW-1:0] mid23_tw_xy_w35;
wire [`DW-1:0] mid01_tw_xy_w36;
wire [`DW-1:0] mid23_tw_xy_w36;
wire [`DW-1:0] mid01_tw_xy_w37;
wire [`DW-1:0] mid23_tw_xy_w37;
wire [`DW-1:0] mid01_tw_xy_w38;
wire [`DW-1:0] mid23_tw_xy_w38;
wire [`DW-1:0] mid01_tw_xy_w39;
wire [`DW-1:0] mid23_tw_xy_w39;
wire [`DW-1:0] mid01_tw_xy_w40;
wire [`DW-1:0] mid23_tw_xy_w40;
wire [`DW-1:0] mid01_tw_xy_w41;
wire [`DW-1:0] mid23_tw_xy_w41;
wire [`DW-1:0] mid01_tw_xy_w42;
wire [`DW-1:0] mid23_tw_xy_w42;
wire [`DW-1:0] mid01_tw_xy_w43;
wire [`DW-1:0] mid23_tw_xy_w43;
wire [`DW-1:0] mid01_tw_xy_w44;
wire [`DW-1:0] mid23_tw_xy_w44;
wire [`DW-1:0] mid01_tw_xy_w45;
wire [`DW-1:0] mid23_tw_xy_w45;
wire [`DW-1:0] mid01_tw_xy_w46;
wire [`DW-1:0] mid23_tw_xy_w46;
wire [`DW-1:0] mid01_tw_xy_w47;
wire [`DW-1:0] mid23_tw_xy_w47;
wire [`DW-1:0] mid01_tw_xy_w48;
wire [`DW-1:0] mid23_tw_xy_w48;
wire [`DW-1:0] mid01_tw_xy_w49;
wire [`DW-1:0] mid23_tw_xy_w49;
wire [`DW-1:0] mid01_tw_xy_w50;
wire [`DW-1:0] mid23_tw_xy_w50;
wire [`DW-1:0] mid01_tw_xy_w51;
wire [`DW-1:0] mid23_tw_xy_w51;
wire [`DW-1:0] mid01_tw_xy_w52;
wire [`DW-1:0] mid23_tw_xy_w52;
wire [`DW-1:0] mid01_tw_xy_w53;
wire [`DW-1:0] mid23_tw_xy_w53;
wire [`DW-1:0] mid01_tw_xy_w54;
wire [`DW-1:0] mid23_tw_xy_w54;
wire [`DW-1:0] mid01_tw_xy_w55;
wire [`DW-1:0] mid23_tw_xy_w55;
wire [`DW-1:0] mid01_tw_xy_w56;
wire [`DW-1:0] mid23_tw_xy_w56;
wire [`DW-1:0] mid01_tw_xy_w57;
wire [`DW-1:0] mid23_tw_xy_w57;
wire [`DW-1:0] mid01_tw_xy_w58;
wire [`DW-1:0] mid23_tw_xy_w58;
wire [`DW-1:0] mid01_tw_xy_w59;
wire [`DW-1:0] mid23_tw_xy_w59;
wire [`DW-1:0] mid01_tw_xy_w60;
wire [`DW-1:0] mid23_tw_xy_w60;
wire [`DW-1:0] mid01_tw_xy_w61;
wire [`DW-1:0] mid23_tw_xy_w61;
wire [`DW-1:0] mid01_tw_xy_w62;
wire [`DW-1:0] mid23_tw_xy_w62;
wire [`DW-1:0] mid01_tw_xy_w63;
wire [`DW-1:0] mid23_tw_xy_w63;
wire [`DW-1:0] mid01_tw_xy_w64;
wire [`DW-1:0] mid23_tw_xy_w64;




reg step_done_r01;
reg step_done_r02;
reg step_done_r03;
reg step_done_r04;
reg step_done_r05;
reg step_done_r06;
reg step_done_r07;
reg step_done_r08;
reg step_done_r09;
reg step_done_r10;
reg step_done_r11;
reg step_done_r12;
reg step_done_r13;
reg step_done_r14;
reg step_done_r15;
reg step_done_r16;
reg step_done_r17;
reg step_done_r18;
reg step_done_r19;
reg step_done_r20;
reg step_done_r21;
reg step_done_r22;
reg step_done_r23;
reg step_done_r24;
reg step_done_r25;
reg step_done_r26;
reg step_done_r27;
reg step_done_r28;
reg step_done_r29;
reg step_done_r30;
reg step_done_r31;
reg step_done_r32;
reg step_done_r33;
reg step_done_r34;
reg step_done_r35;
reg step_done_r36;
reg step_done_r37;
reg step_done_r38;
reg step_done_r39;
reg step_done_r40;
reg step_done_r41;
reg step_done_r42;
reg step_done_r43;
reg step_done_r44;
reg step_done_r45;
reg step_done_r46;
reg step_done_r47;
reg step_done_r48;
reg step_done_r49;
reg step_done_r50;
reg step_done_r51;
reg step_done_r52;
reg step_done_r53;
reg step_done_r54;
reg step_done_r55;
reg step_done_r56;
reg step_done_r57;
reg step_done_r58;
reg step_done_r59;
reg step_done_r60;
reg step_done_r61;
reg step_done_r62;
reg step_done_r63;
reg step_done_r64;
reg step_done_r65;
reg step_done_r66;
reg step_done_r67;
reg step_done_r68;
reg step_done_r69;
reg step_done_r70;
reg step_done_r71;
reg step_done_r72;


always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        step_done_r01 <= 1'b0;
        step_done_r02 <= 1'b0;
        step_done_r03 <= 1'b0;
        step_done_r04 <= 1'b0;
        step_done_r05 <= 1'b0;
        step_done_r06 <= 1'b0;
        step_done_r07 <= 1'b0;
        step_done_r08 <= 1'b0;
        step_done_r09 <= 1'b0;
        step_done_r10 <= 1'b0;
        step_done_r11 <= 1'b0;
        step_done_r12 <= 1'b0;
        step_done_r13 <= 1'b0;
        step_done_r14 <= 1'b0;
        step_done_r15 <= 1'b0;
        step_done_r16 <= 1'b0;
        step_done_r17 <= 1'b0;
        step_done_r18 <= 1'b0;
        step_done_r19 <= 1'b0;
        step_done_r20 <= 1'b0;
        step_done_r21 <= 1'b0;
        step_done_r22 <= 1'b0;
        step_done_r23 <= 1'b0;
        step_done_r24 <= 1'b0;
        step_done_r25 <= 1'b0;
        step_done_r26 <= 1'b0;
        step_done_r27 <= 1'b0;
        step_done_r28 <= 1'b0;
        step_done_r29 <= 1'b0;
        step_done_r30 <= 1'b0;
        step_done_r31 <= 1'b0;
        step_done_r32 <= 1'b0;
        step_done_r33 <= 1'b0;
        step_done_r34 <= 1'b0;
        step_done_r35 <= 1'b0;
        step_done_r36 <= 1'b0;
        step_done_r37 <= 1'b0;
        step_done_r38 <= 1'b0;
        step_done_r39 <= 1'b0;
        step_done_r40 <= 1'b0;
        step_done_r41 <= 1'b0;
        step_done_r42 <= 1'b0;
        step_done_r43 <= 1'b0;
        step_done_r44 <= 1'b0;
        step_done_r45 <= 1'b0;
        step_done_r46 <= 1'b0;
        step_done_r47 <= 1'b0;
        step_done_r48 <= 1'b0;
        step_done_r49 <= 1'b0;
        step_done_r50 <= 1'b0;
        step_done_r51 <= 1'b0;
        step_done_r52 <= 1'b0;
        step_done_r53 <= 1'b0;
        step_done_r54 <= 1'b0;
        step_done_r55 <= 1'b0;
        step_done_r56 <= 1'b0;
        step_done_r57 <= 1'b0;
        step_done_r58 <= 1'b0;
        step_done_r59 <= 1'b0;
        step_done_r60 <= 1'b0;
        step_done_r61 <= 1'b0;
        step_done_r62 <= 1'b0;
        step_done_r63 <= 1'b0;
        step_done_r64 <= 1'b0;
        step_done_r65 <= 1'b0;
        step_done_r66 <= 1'b0;
        step_done_r67 <= 1'b0;
        step_done_r68 <= 1'b0;
        step_done_r69 <= 1'b0;
        step_done_r60 <= 1'b0;
        step_done_r71 <= 1'b0;
        step_done_r72 <= 1'b0;

    end else begin
        step_done_r01 <= enable;
        step_done_r02 <= step_done_r01;
        step_done_r03 <= step_done_r02;
        step_done_r04 <= step_done_r03;
        step_done_r05 <= step_done_r04;
        step_done_r06 <= step_done_r05;
        step_done_r07 <= step_done_r06;
        step_done_r08 <= step_done_r07;
        step_done_r09 <= step_done_r08;
        step_done_r10 <= step_done_r09;
        step_done_r11 <= step_done_r10;
        step_done_r12 <= step_done_r11;
        step_done_r13 <= step_done_r12;
        step_done_r14 <= step_done_r13;
        step_done_r15 <= step_done_r14;
        step_done_r16 <= step_done_r15;
        step_done_r17 <= step_done_r16;
        step_done_r18 <= step_done_r17;
        step_done_r19 <= step_done_r18;
        step_done_r20 <= step_done_r19;
        step_done_r21 <= step_done_r20;
        step_done_r22 <= step_done_r21;
        step_done_r23 <= step_done_r22;
        step_done_r24 <= step_done_r23;
        step_done_r25 <= step_done_r24;
        step_done_r26 <= step_done_r25;
        step_done_r27 <= step_done_r26;
        step_done_r28 <= step_done_r27;
        step_done_r29 <= step_done_r28;
        step_done_r30 <= step_done_r29;
        step_done_r31 <= step_done_r30;
        step_done_r32 <= step_done_r31;
        step_done_r33 <= step_done_r32;
        step_done_r34 <= step_done_r33;
        step_done_r35 <= step_done_r34;
        step_done_r36 <= step_done_r35;
        step_done_r37 <= step_done_r36;
        step_done_r38 <= step_done_r37;
        step_done_r39 <= step_done_r38;
        step_done_r40 <= step_done_r39;
        step_done_r41 <= step_done_r40;
        step_done_r42 <= step_done_r41;
        step_done_r43 <= step_done_r42;
        step_done_r44 <= step_done_r43;
        step_done_r45 <= step_done_r44;
        step_done_r46 <= step_done_r45;
        step_done_r47 <= step_done_r46;
        step_done_r48 <= step_done_r47;
        step_done_r49 <= step_done_r48;
        step_done_r50 <= step_done_r49;
        step_done_r51 <= step_done_r50;
        step_done_r52 <= step_done_r51;
        step_done_r53 <= step_done_r52;
        step_done_r54 <= step_done_r53;
        step_done_r55 <= step_done_r54;
        step_done_r56 <= step_done_r55;
        step_done_r57 <= step_done_r56;
        step_done_r58 <= step_done_r57;
        step_done_r59 <= step_done_r58;
        step_done_r60 <= step_done_r59;
        step_done_r61 <= step_done_r60;
        step_done_r62 <= step_done_r61;
        step_done_r63 <= step_done_r62;
        step_done_r64 <= step_done_r63;
        step_done_r65 <= step_done_r64;
        step_done_r66 <= step_done_r65;
        step_done_r67 <= step_done_r66;
        step_done_r68 <= step_done_r67;
        step_done_r69 <= step_done_r68;
        step_done_r70 <= step_done_r69;
        step_done_r71 <= step_done_r70;
        step_done_r72 <= step_done_r71;
        

    end
end

//assign step_done = step_done_r23; // 鍙牴鎹渶姹備慨鏀硅緭鍑哄欢杩熺骇
//assign step_done = step_done_r61; // 鍙?

//assign step_done_backup = step_done_r59; // 鍙?

assign step_done = step_done_r25; // 鍙?

assign step_done_backup = step_done_r24; // 鍙?
wire [`DW-1:0] stage2_tw_x_rd_data;
wire [`DW*64-1:0] stage2_tw_y_rd_data;


wire [4:0]stage2_rom_tw_x_addr;
assign stage2_rom_tw_x_addr=stage2_modmul_phase;
wire stage2_rom_tw_y_addr;
assign stage2_rom_tw_y_addr=1'b0;




////65536 NTT/INTT  DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(36),
    .DATA_DEPTH(32)
) stage2_ram_tw_x_w36_d32  (
    .clka(clk),
    .ena(enable),
    .wea(1'b0),   // 运行时只读
    .addra(stage2_rom_tw_x_addr),
    .dina(36'd0),
    .douta(stage2_tw_x_rd_data)
);
//65536 NTT/INTT   DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(2304),
    .DATA_DEPTH(2)
) stage2_ram_tw_y_w64x36_d1  (
    .clka(clk),
    .ena(enable),
    .wea(1'b0),   // 运行时只读
    .addra(stage2_rom_tw_y_addr),
    .dina(2304'd0),
    .douta(stage2_tw_y_rd_data)
);
//////65536 NTT/INTT  DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(45),
//    .DATA_DEPTH(32)
//) stage2_ram_tw_x_w45_d32  (
//    .clka(clk),
//    .ena(enable),
//    .wea(1'b0),   // 运行时只读
//    .addra(stage2_rom_tw_x_addr),
//    .dina(45'd0),
//    .douta(stage2_tw_x_rd_data)
//);

//////65536 NTT /INTT  DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(2880),
//    .DATA_DEPTH(2)
//) stage2_ram_tw_y_w64x45_d1  (
//    .clka(clk),
//    .ena(enable),
//    .wea(1'b0),   // 运行时只读
//    .addra(stage2_rom_tw_y_addr),
//    .dina(2880'd0),
//    .douta(stage2_tw_y_rd_data)
//);




assign {tw_y_w01, tw_y_w02, tw_y_w03, tw_y_w04, tw_y_w05, tw_y_w06, tw_y_w07, tw_y_w08, tw_y_w09, tw_y_w10, tw_y_w11, tw_y_w12, tw_y_w13, tw_y_w14, tw_y_w15, tw_y_w16, tw_y_w17, tw_y_w18, tw_y_w19, tw_y_w20, tw_y_w21, tw_y_w22, tw_y_w23, tw_y_w24, tw_y_w25, tw_y_w26, tw_y_w27, tw_y_w28, tw_y_w29, tw_y_w30, tw_y_w31, tw_y_w32, tw_y_w33, tw_y_w34, tw_y_w35, tw_y_w36, tw_y_w37, tw_y_w38, tw_y_w39, tw_y_w40, tw_y_w41, tw_y_w42, tw_y_w43, tw_y_w44, tw_y_w45, tw_y_w46, tw_y_w47, tw_y_w48, tw_y_w49, tw_y_w50, tw_y_w51, tw_y_w52, tw_y_w53, tw_y_w54, tw_y_w55, tw_y_w56, tw_y_w57, tw_y_w58, tw_y_w59, tw_y_w60, tw_y_w61, tw_y_w62, tw_y_w63, tw_y_w64}= stage2_tw_y_rd_data;

SC_mod_mul mod_mul_1(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w01),.z_mul_out(tw_xy_w01));
SC_mod_mul mod_mul_2(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w02),.z_mul_out(tw_xy_w02));
SC_mod_mul mod_mul_3(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w03),.z_mul_out(tw_xy_w03));
SC_mod_mul mod_mul_4(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w04),.z_mul_out(tw_xy_w04));
SC_mod_mul mod_mul_5(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w05),.z_mul_out(tw_xy_w05));
SC_mod_mul mod_mul_6(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w06),.z_mul_out(tw_xy_w06));
SC_mod_mul mod_mul_7(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w07),.z_mul_out(tw_xy_w07));
SC_mod_mul mod_mul_8(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w08),.z_mul_out(tw_xy_w08));
SC_mod_mul mod_mul_9(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w09),.z_mul_out(tw_xy_w09));
SC_mod_mul mod_mul_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w10),.z_mul_out(tw_xy_w10));
SC_mod_mul mod_mul_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w11),.z_mul_out(tw_xy_w11));
SC_mod_mul mod_mul_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w12),.z_mul_out(tw_xy_w12));
SC_mod_mul mod_mul_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w13),.z_mul_out(tw_xy_w13));
SC_mod_mul mod_mul_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w14),.z_mul_out(tw_xy_w14));
SC_mod_mul mod_mul_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w15),.z_mul_out(tw_xy_w15));
SC_mod_mul mod_mul_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w16),.z_mul_out(tw_xy_w16));
SC_mod_mul mod_mul_17(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w17),.z_mul_out(tw_xy_w17));
SC_mod_mul mod_mul_18(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w18),.z_mul_out(tw_xy_w18));
SC_mod_mul mod_mul_19(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w19),.z_mul_out(tw_xy_w19));
SC_mod_mul mod_mul_20(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w20),.z_mul_out(tw_xy_w20));
SC_mod_mul mod_mul_21(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w21),.z_mul_out(tw_xy_w21));
SC_mod_mul mod_mul_22(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w22),.z_mul_out(tw_xy_w22));
SC_mod_mul mod_mul_23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w23),.z_mul_out(tw_xy_w23));
SC_mod_mul mod_mul_24(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w24),.z_mul_out(tw_xy_w24));
SC_mod_mul mod_mul_25(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w25),.z_mul_out(tw_xy_w25));
SC_mod_mul mod_mul_26(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w26),.z_mul_out(tw_xy_w26));
SC_mod_mul mod_mul_27(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w27),.z_mul_out(tw_xy_w27));
SC_mod_mul mod_mul_28(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w28),.z_mul_out(tw_xy_w28));
SC_mod_mul mod_mul_29(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w29),.z_mul_out(tw_xy_w29));
SC_mod_mul mod_mul_30(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w30),.z_mul_out(tw_xy_w30));
SC_mod_mul mod_mul_31(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w31),.z_mul_out(tw_xy_w31));
SC_mod_mul mod_mul_32(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w32),.z_mul_out(tw_xy_w32));
SC_mod_mul mod_mul_33(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w33),.z_mul_out(tw_xy_w33));
SC_mod_mul mod_mul_34(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w34),.z_mul_out(tw_xy_w34));
SC_mod_mul mod_mul_35(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w35),.z_mul_out(tw_xy_w35));
SC_mod_mul mod_mul_36(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w36),.z_mul_out(tw_xy_w36));
SC_mod_mul mod_mul_37(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w37),.z_mul_out(tw_xy_w37));
SC_mod_mul mod_mul_38(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w38),.z_mul_out(tw_xy_w38));
SC_mod_mul mod_mul_39(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w39),.z_mul_out(tw_xy_w39));
SC_mod_mul mod_mul_40(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w40),.z_mul_out(tw_xy_w40));
SC_mod_mul mod_mul_41(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w41),.z_mul_out(tw_xy_w41));
SC_mod_mul mod_mul_42(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w42),.z_mul_out(tw_xy_w42));
SC_mod_mul mod_mul_43(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w43),.z_mul_out(tw_xy_w43));
SC_mod_mul mod_mul_44(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w44),.z_mul_out(tw_xy_w44));
SC_mod_mul mod_mul_45(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w45),.z_mul_out(tw_xy_w45));
SC_mod_mul mod_mul_46(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w46),.z_mul_out(tw_xy_w46));
SC_mod_mul mod_mul_47(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w47),.z_mul_out(tw_xy_w47));
SC_mod_mul mod_mul_48(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w48),.z_mul_out(tw_xy_w48));
SC_mod_mul mod_mul_49(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w49),.z_mul_out(tw_xy_w49));
SC_mod_mul mod_mul_50(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w50),.z_mul_out(tw_xy_w50));
SC_mod_mul mod_mul_51(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w51),.z_mul_out(tw_xy_w51));
SC_mod_mul mod_mul_52(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w52),.z_mul_out(tw_xy_w52));
SC_mod_mul mod_mul_53(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w53),.z_mul_out(tw_xy_w53));
SC_mod_mul mod_mul_54(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w54),.z_mul_out(tw_xy_w54));
SC_mod_mul mod_mul_55(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w55),.z_mul_out(tw_xy_w55));
SC_mod_mul mod_mul_56(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w56),.z_mul_out(tw_xy_w56));
SC_mod_mul mod_mul_57(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w57),.z_mul_out(tw_xy_w57));
SC_mod_mul mod_mul_58(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w58),.z_mul_out(tw_xy_w58));
SC_mod_mul mod_mul_59(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w59),.z_mul_out(tw_xy_w59));
SC_mod_mul mod_mul_60(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w60),.z_mul_out(tw_xy_w60));
SC_mod_mul mod_mul_61(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w61),.z_mul_out(tw_xy_w61));
SC_mod_mul mod_mul_62(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w62),.z_mul_out(tw_xy_w62));
SC_mod_mul mod_mul_63(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w63),.z_mul_out(tw_xy_w63));
SC_mod_mul mod_mul_64(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage2_tw_x_rd_data),.y_mul_in(tw_y_w64),.z_mul_out(tw_xy_w64));


/*
mod_mul mod_mul_1_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01),.y_mul_in(tw_xy_w01),.z_mul_out(tw_xy_w01_square));
mod_mul mod_mul_1_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01_square),.y_mul_in(tw_xy_w01_square),.z_mul_out(tw_xy_w01_fourthpower));
mod_mul mod_mul_1_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01_fourthpower),.y_mul_in(tw_xy_w01_fourthpower),.z_mul_out(tw_xy_w01_eighthpower));

*/

SC_mod_mul mod_mul_1_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01),.y_mul_in(tw_xy_w01),.z_mul_out(tw_xy_w01_square));
SC_mod_mul mod_mul_1_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01_square),.y_mul_in(tw_xy_w01_square),.z_mul_out(tw_xy_w01_fourthpower));
SC_mod_mul mod_mul_1_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01_fourthpower),.y_mul_in(tw_xy_w01_fourthpower),.z_mul_out(tw_xy_w01_eighthpower));
SC_mod_mul mod_mul_2_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w02),.y_mul_in(tw_xy_w02),.z_mul_out(tw_xy_w02_square));
SC_mod_mul mod_mul_2_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w02_square),.y_mul_in(tw_xy_w02_square),.z_mul_out(tw_xy_w02_fourthpower));
SC_mod_mul mod_mul_2_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w02_fourthpower),.y_mul_in(tw_xy_w02_fourthpower),.z_mul_out(tw_xy_w02_eighthpower));
SC_mod_mul mod_mul_3_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w03),.y_mul_in(tw_xy_w03),.z_mul_out(tw_xy_w03_square));
SC_mod_mul mod_mul_3_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w03_square),.y_mul_in(tw_xy_w03_square),.z_mul_out(tw_xy_w03_fourthpower));
SC_mod_mul mod_mul_3_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w03_fourthpower),.y_mul_in(tw_xy_w03_fourthpower),.z_mul_out(tw_xy_w03_eighthpower));
SC_mod_mul mod_mul_4_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w04),.y_mul_in(tw_xy_w04),.z_mul_out(tw_xy_w04_square));
SC_mod_mul mod_mul_4_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w04_square),.y_mul_in(tw_xy_w04_square),.z_mul_out(tw_xy_w04_fourthpower));
SC_mod_mul mod_mul_4_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w04_fourthpower),.y_mul_in(tw_xy_w04_fourthpower),.z_mul_out(tw_xy_w04_eighthpower));
SC_mod_mul mod_mul_5_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w05),.y_mul_in(tw_xy_w05),.z_mul_out(tw_xy_w05_square));
SC_mod_mul mod_mul_5_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w05_square),.y_mul_in(tw_xy_w05_square),.z_mul_out(tw_xy_w05_fourthpower));
SC_mod_mul mod_mul_5_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w05_fourthpower),.y_mul_in(tw_xy_w05_fourthpower),.z_mul_out(tw_xy_w05_eighthpower));
SC_mod_mul mod_mul_6_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w06),.y_mul_in(tw_xy_w06),.z_mul_out(tw_xy_w06_square));
SC_mod_mul mod_mul_6_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w06_square),.y_mul_in(tw_xy_w06_square),.z_mul_out(tw_xy_w06_fourthpower));
SC_mod_mul mod_mul_6_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w06_fourthpower),.y_mul_in(tw_xy_w06_fourthpower),.z_mul_out(tw_xy_w06_eighthpower));
SC_mod_mul mod_mul_7_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w07),.y_mul_in(tw_xy_w07),.z_mul_out(tw_xy_w07_square));
SC_mod_mul mod_mul_7_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w07_square),.y_mul_in(tw_xy_w07_square),.z_mul_out(tw_xy_w07_fourthpower));
SC_mod_mul mod_mul_7_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w07_fourthpower),.y_mul_in(tw_xy_w07_fourthpower),.z_mul_out(tw_xy_w07_eighthpower));
SC_mod_mul mod_mul_8_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w08),.y_mul_in(tw_xy_w08),.z_mul_out(tw_xy_w08_square));
SC_mod_mul mod_mul_8_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w08_square),.y_mul_in(tw_xy_w08_square),.z_mul_out(tw_xy_w08_fourthpower));
SC_mod_mul mod_mul_8_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w08_fourthpower),.y_mul_in(tw_xy_w08_fourthpower),.z_mul_out(tw_xy_w08_eighthpower));
SC_mod_mul mod_mul_9_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w09),.y_mul_in(tw_xy_w09),.z_mul_out(tw_xy_w09_square));
SC_mod_mul mod_mul_9_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w09_square),.y_mul_in(tw_xy_w09_square),.z_mul_out(tw_xy_w09_fourthpower));
SC_mod_mul mod_mul_9_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w09_fourthpower),.y_mul_in(tw_xy_w09_fourthpower),.z_mul_out(tw_xy_w09_eighthpower));
SC_mod_mul mod_mul_10_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w10),.y_mul_in(tw_xy_w10),.z_mul_out(tw_xy_w10_square));
SC_mod_mul mod_mul_10_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w10_square),.y_mul_in(tw_xy_w10_square),.z_mul_out(tw_xy_w10_fourthpower));
SC_mod_mul mod_mul_10_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w10_fourthpower),.y_mul_in(tw_xy_w10_fourthpower),.z_mul_out(tw_xy_w10_eighthpower));
SC_mod_mul mod_mul_11_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w11),.y_mul_in(tw_xy_w11),.z_mul_out(tw_xy_w11_square));
SC_mod_mul mod_mul_11_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w11_square),.y_mul_in(tw_xy_w11_square),.z_mul_out(tw_xy_w11_fourthpower));
SC_mod_mul mod_mul_11_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w11_fourthpower),.y_mul_in(tw_xy_w11_fourthpower),.z_mul_out(tw_xy_w11_eighthpower));
SC_mod_mul mod_mul_12_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w12),.y_mul_in(tw_xy_w12),.z_mul_out(tw_xy_w12_square));
SC_mod_mul mod_mul_12_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w12_square),.y_mul_in(tw_xy_w12_square),.z_mul_out(tw_xy_w12_fourthpower));
SC_mod_mul mod_mul_12_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w12_fourthpower),.y_mul_in(tw_xy_w12_fourthpower),.z_mul_out(tw_xy_w12_eighthpower));
SC_mod_mul mod_mul_13_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w13),.y_mul_in(tw_xy_w13),.z_mul_out(tw_xy_w13_square));
SC_mod_mul mod_mul_13_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w13_square),.y_mul_in(tw_xy_w13_square),.z_mul_out(tw_xy_w13_fourthpower));
SC_mod_mul mod_mul_13_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w13_fourthpower),.y_mul_in(tw_xy_w13_fourthpower),.z_mul_out(tw_xy_w13_eighthpower));
SC_mod_mul mod_mul_14_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w14),.y_mul_in(tw_xy_w14),.z_mul_out(tw_xy_w14_square));
SC_mod_mul mod_mul_14_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w14_square),.y_mul_in(tw_xy_w14_square),.z_mul_out(tw_xy_w14_fourthpower));
SC_mod_mul mod_mul_14_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w14_fourthpower),.y_mul_in(tw_xy_w14_fourthpower),.z_mul_out(tw_xy_w14_eighthpower));
SC_mod_mul mod_mul_15_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w15),.y_mul_in(tw_xy_w15),.z_mul_out(tw_xy_w15_square));
SC_mod_mul mod_mul_15_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w15_square),.y_mul_in(tw_xy_w15_square),.z_mul_out(tw_xy_w15_fourthpower));
SC_mod_mul mod_mul_15_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w15_fourthpower),.y_mul_in(tw_xy_w15_fourthpower),.z_mul_out(tw_xy_w15_eighthpower));
SC_mod_mul mod_mul_16_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w16),.y_mul_in(tw_xy_w16),.z_mul_out(tw_xy_w16_square));
SC_mod_mul mod_mul_16_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w16_square),.y_mul_in(tw_xy_w16_square),.z_mul_out(tw_xy_w16_fourthpower));
SC_mod_mul mod_mul_16_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w16_fourthpower),.y_mul_in(tw_xy_w16_fourthpower),.z_mul_out(tw_xy_w16_eighthpower));
SC_mod_mul mod_mul_17_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w17),.y_mul_in(tw_xy_w17),.z_mul_out(tw_xy_w17_square));
SC_mod_mul mod_mul_17_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w17_square),.y_mul_in(tw_xy_w17_square),.z_mul_out(tw_xy_w17_fourthpower));
SC_mod_mul mod_mul_17_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w17_fourthpower),.y_mul_in(tw_xy_w17_fourthpower),.z_mul_out(tw_xy_w17_eighthpower));
SC_mod_mul mod_mul_18_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w18),.y_mul_in(tw_xy_w18),.z_mul_out(tw_xy_w18_square));
SC_mod_mul mod_mul_18_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w18_square),.y_mul_in(tw_xy_w18_square),.z_mul_out(tw_xy_w18_fourthpower));
SC_mod_mul mod_mul_18_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w18_fourthpower),.y_mul_in(tw_xy_w18_fourthpower),.z_mul_out(tw_xy_w18_eighthpower));
SC_mod_mul mod_mul_19_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w19),.y_mul_in(tw_xy_w19),.z_mul_out(tw_xy_w19_square));
SC_mod_mul mod_mul_19_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w19_square),.y_mul_in(tw_xy_w19_square),.z_mul_out(tw_xy_w19_fourthpower));
SC_mod_mul mod_mul_19_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w19_fourthpower),.y_mul_in(tw_xy_w19_fourthpower),.z_mul_out(tw_xy_w19_eighthpower));
SC_mod_mul mod_mul_20_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w20),.y_mul_in(tw_xy_w20),.z_mul_out(tw_xy_w20_square));
SC_mod_mul mod_mul_20_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w20_square),.y_mul_in(tw_xy_w20_square),.z_mul_out(tw_xy_w20_fourthpower));
SC_mod_mul mod_mul_20_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w20_fourthpower),.y_mul_in(tw_xy_w20_fourthpower),.z_mul_out(tw_xy_w20_eighthpower));
SC_mod_mul mod_mul_21_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w21),.y_mul_in(tw_xy_w21),.z_mul_out(tw_xy_w21_square));
SC_mod_mul mod_mul_21_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w21_square),.y_mul_in(tw_xy_w21_square),.z_mul_out(tw_xy_w21_fourthpower));
SC_mod_mul mod_mul_21_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w21_fourthpower),.y_mul_in(tw_xy_w21_fourthpower),.z_mul_out(tw_xy_w21_eighthpower));
SC_mod_mul mod_mul_22_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w22),.y_mul_in(tw_xy_w22),.z_mul_out(tw_xy_w22_square));
SC_mod_mul mod_mul_22_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w22_square),.y_mul_in(tw_xy_w22_square),.z_mul_out(tw_xy_w22_fourthpower));
SC_mod_mul mod_mul_22_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w22_fourthpower),.y_mul_in(tw_xy_w22_fourthpower),.z_mul_out(tw_xy_w22_eighthpower));
SC_mod_mul mod_mul_23_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w23),.y_mul_in(tw_xy_w23),.z_mul_out(tw_xy_w23_square));
SC_mod_mul mod_mul_23_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w23_square),.y_mul_in(tw_xy_w23_square),.z_mul_out(tw_xy_w23_fourthpower));
SC_mod_mul mod_mul_23_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w23_fourthpower),.y_mul_in(tw_xy_w23_fourthpower),.z_mul_out(tw_xy_w23_eighthpower));
SC_mod_mul mod_mul_24_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w24),.y_mul_in(tw_xy_w24),.z_mul_out(tw_xy_w24_square));
SC_mod_mul mod_mul_24_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w24_square),.y_mul_in(tw_xy_w24_square),.z_mul_out(tw_xy_w24_fourthpower));
SC_mod_mul mod_mul_24_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w24_fourthpower),.y_mul_in(tw_xy_w24_fourthpower),.z_mul_out(tw_xy_w24_eighthpower));
SC_mod_mul mod_mul_25_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w25),.y_mul_in(tw_xy_w25),.z_mul_out(tw_xy_w25_square));
SC_mod_mul mod_mul_25_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w25_square),.y_mul_in(tw_xy_w25_square),.z_mul_out(tw_xy_w25_fourthpower));
SC_mod_mul mod_mul_25_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w25_fourthpower),.y_mul_in(tw_xy_w25_fourthpower),.z_mul_out(tw_xy_w25_eighthpower));
SC_mod_mul mod_mul_26_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w26),.y_mul_in(tw_xy_w26),.z_mul_out(tw_xy_w26_square));
SC_mod_mul mod_mul_26_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w26_square),.y_mul_in(tw_xy_w26_square),.z_mul_out(tw_xy_w26_fourthpower));
SC_mod_mul mod_mul_26_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w26_fourthpower),.y_mul_in(tw_xy_w26_fourthpower),.z_mul_out(tw_xy_w26_eighthpower));
SC_mod_mul mod_mul_27_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w27),.y_mul_in(tw_xy_w27),.z_mul_out(tw_xy_w27_square));
SC_mod_mul mod_mul_27_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w27_square),.y_mul_in(tw_xy_w27_square),.z_mul_out(tw_xy_w27_fourthpower));
SC_mod_mul mod_mul_27_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w27_fourthpower),.y_mul_in(tw_xy_w27_fourthpower),.z_mul_out(tw_xy_w27_eighthpower));
SC_mod_mul mod_mul_28_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w28),.y_mul_in(tw_xy_w28),.z_mul_out(tw_xy_w28_square));
SC_mod_mul mod_mul_28_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w28_square),.y_mul_in(tw_xy_w28_square),.z_mul_out(tw_xy_w28_fourthpower));
SC_mod_mul mod_mul_28_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w28_fourthpower),.y_mul_in(tw_xy_w28_fourthpower),.z_mul_out(tw_xy_w28_eighthpower));
SC_mod_mul mod_mul_29_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w29),.y_mul_in(tw_xy_w29),.z_mul_out(tw_xy_w29_square));
SC_mod_mul mod_mul_29_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w29_square),.y_mul_in(tw_xy_w29_square),.z_mul_out(tw_xy_w29_fourthpower));
SC_mod_mul mod_mul_29_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w29_fourthpower),.y_mul_in(tw_xy_w29_fourthpower),.z_mul_out(tw_xy_w29_eighthpower));
SC_mod_mul mod_mul_30_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w30),.y_mul_in(tw_xy_w30),.z_mul_out(tw_xy_w30_square));
SC_mod_mul mod_mul_30_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w30_square),.y_mul_in(tw_xy_w30_square),.z_mul_out(tw_xy_w30_fourthpower));
SC_mod_mul mod_mul_30_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w30_fourthpower),.y_mul_in(tw_xy_w30_fourthpower),.z_mul_out(tw_xy_w30_eighthpower));
SC_mod_mul mod_mul_31_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w31),.y_mul_in(tw_xy_w31),.z_mul_out(tw_xy_w31_square));
SC_mod_mul mod_mul_31_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w31_square),.y_mul_in(tw_xy_w31_square),.z_mul_out(tw_xy_w31_fourthpower));
SC_mod_mul mod_mul_31_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w31_fourthpower),.y_mul_in(tw_xy_w31_fourthpower),.z_mul_out(tw_xy_w31_eighthpower));
SC_mod_mul mod_mul_32_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w32),.y_mul_in(tw_xy_w32),.z_mul_out(tw_xy_w32_square));
SC_mod_mul mod_mul_32_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w32_square),.y_mul_in(tw_xy_w32_square),.z_mul_out(tw_xy_w32_fourthpower));
SC_mod_mul mod_mul_32_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w32_fourthpower),.y_mul_in(tw_xy_w32_fourthpower),.z_mul_out(tw_xy_w32_eighthpower));
SC_mod_mul mod_mul_33_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w33),.y_mul_in(tw_xy_w33),.z_mul_out(tw_xy_w33_square));
SC_mod_mul mod_mul_33_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w33_square),.y_mul_in(tw_xy_w33_square),.z_mul_out(tw_xy_w33_fourthpower));
SC_mod_mul mod_mul_33_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w33_fourthpower),.y_mul_in(tw_xy_w33_fourthpower),.z_mul_out(tw_xy_w33_eighthpower));
SC_mod_mul mod_mul_34_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w34),.y_mul_in(tw_xy_w34),.z_mul_out(tw_xy_w34_square));
SC_mod_mul mod_mul_34_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w34_square),.y_mul_in(tw_xy_w34_square),.z_mul_out(tw_xy_w34_fourthpower));
SC_mod_mul mod_mul_34_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w34_fourthpower),.y_mul_in(tw_xy_w34_fourthpower),.z_mul_out(tw_xy_w34_eighthpower));
SC_mod_mul mod_mul_35_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w35),.y_mul_in(tw_xy_w35),.z_mul_out(tw_xy_w35_square));
SC_mod_mul mod_mul_35_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w35_square),.y_mul_in(tw_xy_w35_square),.z_mul_out(tw_xy_w35_fourthpower));
SC_mod_mul mod_mul_35_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w35_fourthpower),.y_mul_in(tw_xy_w35_fourthpower),.z_mul_out(tw_xy_w35_eighthpower));
SC_mod_mul mod_mul_36_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w36),.y_mul_in(tw_xy_w36),.z_mul_out(tw_xy_w36_square));
SC_mod_mul mod_mul_36_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w36_square),.y_mul_in(tw_xy_w36_square),.z_mul_out(tw_xy_w36_fourthpower));
SC_mod_mul mod_mul_36_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w36_fourthpower),.y_mul_in(tw_xy_w36_fourthpower),.z_mul_out(tw_xy_w36_eighthpower));
SC_mod_mul mod_mul_37_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w37),.y_mul_in(tw_xy_w37),.z_mul_out(tw_xy_w37_square));
SC_mod_mul mod_mul_37_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w37_square),.y_mul_in(tw_xy_w37_square),.z_mul_out(tw_xy_w37_fourthpower));
SC_mod_mul mod_mul_37_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w37_fourthpower),.y_mul_in(tw_xy_w37_fourthpower),.z_mul_out(tw_xy_w37_eighthpower));
SC_mod_mul mod_mul_38_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w38),.y_mul_in(tw_xy_w38),.z_mul_out(tw_xy_w38_square));
SC_mod_mul mod_mul_38_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w38_square),.y_mul_in(tw_xy_w38_square),.z_mul_out(tw_xy_w38_fourthpower));
SC_mod_mul mod_mul_38_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w38_fourthpower),.y_mul_in(tw_xy_w38_fourthpower),.z_mul_out(tw_xy_w38_eighthpower));
SC_mod_mul mod_mul_39_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w39),.y_mul_in(tw_xy_w39),.z_mul_out(tw_xy_w39_square));
SC_mod_mul mod_mul_39_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w39_square),.y_mul_in(tw_xy_w39_square),.z_mul_out(tw_xy_w39_fourthpower));
SC_mod_mul mod_mul_39_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w39_fourthpower),.y_mul_in(tw_xy_w39_fourthpower),.z_mul_out(tw_xy_w39_eighthpower));
SC_mod_mul mod_mul_40_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w40),.y_mul_in(tw_xy_w40),.z_mul_out(tw_xy_w40_square));
SC_mod_mul mod_mul_40_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w40_square),.y_mul_in(tw_xy_w40_square),.z_mul_out(tw_xy_w40_fourthpower));
SC_mod_mul mod_mul_40_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w40_fourthpower),.y_mul_in(tw_xy_w40_fourthpower),.z_mul_out(tw_xy_w40_eighthpower));
SC_mod_mul mod_mul_41_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w41),.y_mul_in(tw_xy_w41),.z_mul_out(tw_xy_w41_square));
SC_mod_mul mod_mul_41_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w41_square),.y_mul_in(tw_xy_w41_square),.z_mul_out(tw_xy_w41_fourthpower));
SC_mod_mul mod_mul_41_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w41_fourthpower),.y_mul_in(tw_xy_w41_fourthpower),.z_mul_out(tw_xy_w41_eighthpower));
SC_mod_mul mod_mul_42_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w42),.y_mul_in(tw_xy_w42),.z_mul_out(tw_xy_w42_square));
SC_mod_mul mod_mul_42_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w42_square),.y_mul_in(tw_xy_w42_square),.z_mul_out(tw_xy_w42_fourthpower));
SC_mod_mul mod_mul_42_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w42_fourthpower),.y_mul_in(tw_xy_w42_fourthpower),.z_mul_out(tw_xy_w42_eighthpower));
SC_mod_mul mod_mul_43_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w43),.y_mul_in(tw_xy_w43),.z_mul_out(tw_xy_w43_square));
SC_mod_mul mod_mul_43_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w43_square),.y_mul_in(tw_xy_w43_square),.z_mul_out(tw_xy_w43_fourthpower));
SC_mod_mul mod_mul_43_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w43_fourthpower),.y_mul_in(tw_xy_w43_fourthpower),.z_mul_out(tw_xy_w43_eighthpower));
SC_mod_mul mod_mul_44_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w44),.y_mul_in(tw_xy_w44),.z_mul_out(tw_xy_w44_square));
SC_mod_mul mod_mul_44_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w44_square),.y_mul_in(tw_xy_w44_square),.z_mul_out(tw_xy_w44_fourthpower));
SC_mod_mul mod_mul_44_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w44_fourthpower),.y_mul_in(tw_xy_w44_fourthpower),.z_mul_out(tw_xy_w44_eighthpower));
SC_mod_mul mod_mul_45_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w45),.y_mul_in(tw_xy_w45),.z_mul_out(tw_xy_w45_square));
SC_mod_mul mod_mul_45_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w45_square),.y_mul_in(tw_xy_w45_square),.z_mul_out(tw_xy_w45_fourthpower));
SC_mod_mul mod_mul_45_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w45_fourthpower),.y_mul_in(tw_xy_w45_fourthpower),.z_mul_out(tw_xy_w45_eighthpower));
SC_mod_mul mod_mul_46_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w46),.y_mul_in(tw_xy_w46),.z_mul_out(tw_xy_w46_square));
SC_mod_mul mod_mul_46_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w46_square),.y_mul_in(tw_xy_w46_square),.z_mul_out(tw_xy_w46_fourthpower));
SC_mod_mul mod_mul_46_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w46_fourthpower),.y_mul_in(tw_xy_w46_fourthpower),.z_mul_out(tw_xy_w46_eighthpower));
SC_mod_mul mod_mul_47_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w47),.y_mul_in(tw_xy_w47),.z_mul_out(tw_xy_w47_square));
SC_mod_mul mod_mul_47_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w47_square),.y_mul_in(tw_xy_w47_square),.z_mul_out(tw_xy_w47_fourthpower));
SC_mod_mul mod_mul_47_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w47_fourthpower),.y_mul_in(tw_xy_w47_fourthpower),.z_mul_out(tw_xy_w47_eighthpower));
SC_mod_mul mod_mul_48_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w48),.y_mul_in(tw_xy_w48),.z_mul_out(tw_xy_w48_square));
SC_mod_mul mod_mul_48_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w48_square),.y_mul_in(tw_xy_w48_square),.z_mul_out(tw_xy_w48_fourthpower));
SC_mod_mul mod_mul_48_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w48_fourthpower),.y_mul_in(tw_xy_w48_fourthpower),.z_mul_out(tw_xy_w48_eighthpower));
SC_mod_mul mod_mul_49_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w49),.y_mul_in(tw_xy_w49),.z_mul_out(tw_xy_w49_square));
SC_mod_mul mod_mul_49_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w49_square),.y_mul_in(tw_xy_w49_square),.z_mul_out(tw_xy_w49_fourthpower));
SC_mod_mul mod_mul_49_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w49_fourthpower),.y_mul_in(tw_xy_w49_fourthpower),.z_mul_out(tw_xy_w49_eighthpower));
SC_mod_mul mod_mul_50_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w50),.y_mul_in(tw_xy_w50),.z_mul_out(tw_xy_w50_square));
SC_mod_mul mod_mul_50_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w50_square),.y_mul_in(tw_xy_w50_square),.z_mul_out(tw_xy_w50_fourthpower));
SC_mod_mul mod_mul_50_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w50_fourthpower),.y_mul_in(tw_xy_w50_fourthpower),.z_mul_out(tw_xy_w50_eighthpower));
SC_mod_mul mod_mul_51_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w51),.y_mul_in(tw_xy_w51),.z_mul_out(tw_xy_w51_square));
SC_mod_mul mod_mul_51_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w51_square),.y_mul_in(tw_xy_w51_square),.z_mul_out(tw_xy_w51_fourthpower));
SC_mod_mul mod_mul_51_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w51_fourthpower),.y_mul_in(tw_xy_w51_fourthpower),.z_mul_out(tw_xy_w51_eighthpower));
SC_mod_mul mod_mul_52_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w52),.y_mul_in(tw_xy_w52),.z_mul_out(tw_xy_w52_square));
SC_mod_mul mod_mul_52_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w52_square),.y_mul_in(tw_xy_w52_square),.z_mul_out(tw_xy_w52_fourthpower));
SC_mod_mul mod_mul_52_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w52_fourthpower),.y_mul_in(tw_xy_w52_fourthpower),.z_mul_out(tw_xy_w52_eighthpower));
SC_mod_mul mod_mul_53_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w53),.y_mul_in(tw_xy_w53),.z_mul_out(tw_xy_w53_square));
SC_mod_mul mod_mul_53_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w53_square),.y_mul_in(tw_xy_w53_square),.z_mul_out(tw_xy_w53_fourthpower));
SC_mod_mul mod_mul_53_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w53_fourthpower),.y_mul_in(tw_xy_w53_fourthpower),.z_mul_out(tw_xy_w53_eighthpower));
SC_mod_mul mod_mul_54_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w54),.y_mul_in(tw_xy_w54),.z_mul_out(tw_xy_w54_square));
SC_mod_mul mod_mul_54_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w54_square),.y_mul_in(tw_xy_w54_square),.z_mul_out(tw_xy_w54_fourthpower));
SC_mod_mul mod_mul_54_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w54_fourthpower),.y_mul_in(tw_xy_w54_fourthpower),.z_mul_out(tw_xy_w54_eighthpower));
SC_mod_mul mod_mul_55_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w55),.y_mul_in(tw_xy_w55),.z_mul_out(tw_xy_w55_square));
SC_mod_mul mod_mul_55_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w55_square),.y_mul_in(tw_xy_w55_square),.z_mul_out(tw_xy_w55_fourthpower));
SC_mod_mul mod_mul_55_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w55_fourthpower),.y_mul_in(tw_xy_w55_fourthpower),.z_mul_out(tw_xy_w55_eighthpower));
SC_mod_mul mod_mul_56_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w56),.y_mul_in(tw_xy_w56),.z_mul_out(tw_xy_w56_square));
SC_mod_mul mod_mul_56_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w56_square),.y_mul_in(tw_xy_w56_square),.z_mul_out(tw_xy_w56_fourthpower));
SC_mod_mul mod_mul_56_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w56_fourthpower),.y_mul_in(tw_xy_w56_fourthpower),.z_mul_out(tw_xy_w56_eighthpower));
SC_mod_mul mod_mul_57_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w57),.y_mul_in(tw_xy_w57),.z_mul_out(tw_xy_w57_square));
SC_mod_mul mod_mul_57_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w57_square),.y_mul_in(tw_xy_w57_square),.z_mul_out(tw_xy_w57_fourthpower));
SC_mod_mul mod_mul_57_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w57_fourthpower),.y_mul_in(tw_xy_w57_fourthpower),.z_mul_out(tw_xy_w57_eighthpower));
SC_mod_mul mod_mul_58_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w58),.y_mul_in(tw_xy_w58),.z_mul_out(tw_xy_w58_square));
SC_mod_mul mod_mul_58_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w58_square),.y_mul_in(tw_xy_w58_square),.z_mul_out(tw_xy_w58_fourthpower));
SC_mod_mul mod_mul_58_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w58_fourthpower),.y_mul_in(tw_xy_w58_fourthpower),.z_mul_out(tw_xy_w58_eighthpower));
SC_mod_mul mod_mul_59_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w59),.y_mul_in(tw_xy_w59),.z_mul_out(tw_xy_w59_square));
SC_mod_mul mod_mul_59_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w59_square),.y_mul_in(tw_xy_w59_square),.z_mul_out(tw_xy_w59_fourthpower));
SC_mod_mul mod_mul_59_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w59_fourthpower),.y_mul_in(tw_xy_w59_fourthpower),.z_mul_out(tw_xy_w59_eighthpower));
SC_mod_mul mod_mul_60_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w60),.y_mul_in(tw_xy_w60),.z_mul_out(tw_xy_w60_square));
SC_mod_mul mod_mul_60_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w60_square),.y_mul_in(tw_xy_w60_square),.z_mul_out(tw_xy_w60_fourthpower));
SC_mod_mul mod_mul_60_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w60_fourthpower),.y_mul_in(tw_xy_w60_fourthpower),.z_mul_out(tw_xy_w60_eighthpower));
SC_mod_mul mod_mul_61_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w61),.y_mul_in(tw_xy_w61),.z_mul_out(tw_xy_w61_square));
SC_mod_mul mod_mul_61_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w61_square),.y_mul_in(tw_xy_w61_square),.z_mul_out(tw_xy_w61_fourthpower));
SC_mod_mul mod_mul_61_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w61_fourthpower),.y_mul_in(tw_xy_w61_fourthpower),.z_mul_out(tw_xy_w61_eighthpower));
SC_mod_mul mod_mul_62_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w62),.y_mul_in(tw_xy_w62),.z_mul_out(tw_xy_w62_square));
SC_mod_mul mod_mul_62_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w62_square),.y_mul_in(tw_xy_w62_square),.z_mul_out(tw_xy_w62_fourthpower));
SC_mod_mul mod_mul_62_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w62_fourthpower),.y_mul_in(tw_xy_w62_fourthpower),.z_mul_out(tw_xy_w62_eighthpower));
SC_mod_mul mod_mul_63_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w63),.y_mul_in(tw_xy_w63),.z_mul_out(tw_xy_w63_square));
SC_mod_mul mod_mul_63_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w63_square),.y_mul_in(tw_xy_w63_square),.z_mul_out(tw_xy_w63_fourthpower));
SC_mod_mul mod_mul_63_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w63_fourthpower),.y_mul_in(tw_xy_w63_fourthpower),.z_mul_out(tw_xy_w63_eighthpower));
SC_mod_mul mod_mul_64_square  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w64),.y_mul_in(tw_xy_w64),.z_mul_out(tw_xy_w64_square));
SC_mod_mul mod_mul_64_fourthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w64_square),.y_mul_in(tw_xy_w64_square),.z_mul_out(tw_xy_w64_fourthpower));
SC_mod_mul mod_mul_64_eighthpower  (.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w64_fourthpower),.y_mul_in(tw_xy_w64_fourthpower),.z_mul_out(tw_xy_w64_eighthpower));


/*
// ------------------------------
// tw_xy_w01: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w01_pipe [1:30];
wire [`DW-1:0] tw_xy_w01_final;
integer tw_xy_w01_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w01_i = 1; tw_xy_w01_i <= 30; tw_xy_w01_i = tw_xy_w01_i + 1) begin
            tw_xy_w01_pipe[tw_xy_w01_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w01_pipe[1] <= tw_xy_w01;
        for (tw_xy_w01_i = 2; tw_xy_w01_i <= 30; tw_xy_w01_i = tw_xy_w01_i + 1) begin
            tw_xy_w01_pipe[tw_xy_w01_i] <= tw_xy_w01_pipe[tw_xy_w01_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w01_final = tw_xy_w01_pipe[30];

// ------------------------------
// tw_xy_w01_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w01_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w01_square_final;
integer tw_xy_w01_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w01_square_i = 1; tw_xy_w01_square_i <= 20; tw_xy_w01_square_i = tw_xy_w01_square_i + 1) begin
            tw_xy_w01_square_pipe[tw_xy_w01_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w01_square_pipe[1] <= tw_xy_w01_square;
        for (tw_xy_w01_square_i = 2; tw_xy_w01_square_i <= 20; tw_xy_w01_square_i = tw_xy_w01_square_i + 1) begin
            tw_xy_w01_square_pipe[tw_xy_w01_square_i] <= tw_xy_w01_square_pipe[tw_xy_w01_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w01_square_final = tw_xy_w01_square_pipe[20];

// ------------------------------
// tw_xy_w01_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w01_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w01_fourthpower_final;
integer tw_xy_w01_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w01_fourthpower_i = 1; tw_xy_w01_fourthpower_i <= 10; tw_xy_w01_fourthpower_i = tw_xy_w01_fourthpower_i + 1) begin
            tw_xy_w01_fourthpower_pipe[tw_xy_w01_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w01_fourthpower_pipe[1] <= tw_xy_w01_fourthpower;
        for (tw_xy_w01_fourthpower_i = 2; tw_xy_w01_fourthpower_i <= 10; tw_xy_w01_fourthpower_i = tw_xy_w01_fourthpower_i + 1) begin
            tw_xy_w01_fourthpower_pipe[tw_xy_w01_fourthpower_i] <= tw_xy_w01_fourthpower_pipe[tw_xy_w01_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w01_fourthpower_final = tw_xy_w01_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w02: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w02_pipe [1:30];
wire [`DW-1:0] tw_xy_w02_final;
integer tw_xy_w02_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w02_i = 1; tw_xy_w02_i <= 30; tw_xy_w02_i = tw_xy_w02_i + 1) begin
            tw_xy_w02_pipe[tw_xy_w02_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w02_pipe[1] <= tw_xy_w02;
        for (tw_xy_w02_i = 2; tw_xy_w02_i <= 30; tw_xy_w02_i = tw_xy_w02_i + 1) begin
            tw_xy_w02_pipe[tw_xy_w02_i] <= tw_xy_w02_pipe[tw_xy_w02_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w02_final = tw_xy_w02_pipe[30];

// ------------------------------
// tw_xy_w02_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w02_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w02_square_final;
integer tw_xy_w02_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w02_square_i = 1; tw_xy_w02_square_i <= 20; tw_xy_w02_square_i = tw_xy_w02_square_i + 1) begin
            tw_xy_w02_square_pipe[tw_xy_w02_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w02_square_pipe[1] <= tw_xy_w02_square;
        for (tw_xy_w02_square_i = 2; tw_xy_w02_square_i <= 20; tw_xy_w02_square_i = tw_xy_w02_square_i + 1) begin
            tw_xy_w02_square_pipe[tw_xy_w02_square_i] <= tw_xy_w02_square_pipe[tw_xy_w02_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w02_square_final = tw_xy_w02_square_pipe[20];

// ------------------------------
// tw_xy_w02_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w02_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w02_fourthpower_final;
integer tw_xy_w02_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w02_fourthpower_i = 1; tw_xy_w02_fourthpower_i <= 10; tw_xy_w02_fourthpower_i = tw_xy_w02_fourthpower_i + 1) begin
            tw_xy_w02_fourthpower_pipe[tw_xy_w02_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w02_fourthpower_pipe[1] <= tw_xy_w02_fourthpower;
        for (tw_xy_w02_fourthpower_i = 2; tw_xy_w02_fourthpower_i <= 10; tw_xy_w02_fourthpower_i = tw_xy_w02_fourthpower_i + 1) begin
            tw_xy_w02_fourthpower_pipe[tw_xy_w02_fourthpower_i] <= tw_xy_w02_fourthpower_pipe[tw_xy_w02_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w02_fourthpower_final = tw_xy_w02_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w03: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w03_pipe [1:30];
wire [`DW-1:0] tw_xy_w03_final;
integer tw_xy_w03_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w03_i = 1; tw_xy_w03_i <= 30; tw_xy_w03_i = tw_xy_w03_i + 1) begin
            tw_xy_w03_pipe[tw_xy_w03_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w03_pipe[1] <= tw_xy_w03;
        for (tw_xy_w03_i = 2; tw_xy_w03_i <= 30; tw_xy_w03_i = tw_xy_w03_i + 1) begin
            tw_xy_w03_pipe[tw_xy_w03_i] <= tw_xy_w03_pipe[tw_xy_w03_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w03_final = tw_xy_w03_pipe[30];

// ------------------------------
// tw_xy_w03_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w03_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w03_square_final;
integer tw_xy_w03_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w03_square_i = 1; tw_xy_w03_square_i <= 20; tw_xy_w03_square_i = tw_xy_w03_square_i + 1) begin
            tw_xy_w03_square_pipe[tw_xy_w03_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w03_square_pipe[1] <= tw_xy_w03_square;
        for (tw_xy_w03_square_i = 2; tw_xy_w03_square_i <= 20; tw_xy_w03_square_i = tw_xy_w03_square_i + 1) begin
            tw_xy_w03_square_pipe[tw_xy_w03_square_i] <= tw_xy_w03_square_pipe[tw_xy_w03_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w03_square_final = tw_xy_w03_square_pipe[20];

// ------------------------------
// tw_xy_w03_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w03_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w03_fourthpower_final;
integer tw_xy_w03_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w03_fourthpower_i = 1; tw_xy_w03_fourthpower_i <= 10; tw_xy_w03_fourthpower_i = tw_xy_w03_fourthpower_i + 1) begin
            tw_xy_w03_fourthpower_pipe[tw_xy_w03_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w03_fourthpower_pipe[1] <= tw_xy_w03_fourthpower;
        for (tw_xy_w03_fourthpower_i = 2; tw_xy_w03_fourthpower_i <= 10; tw_xy_w03_fourthpower_i = tw_xy_w03_fourthpower_i + 1) begin
            tw_xy_w03_fourthpower_pipe[tw_xy_w03_fourthpower_i] <= tw_xy_w03_fourthpower_pipe[tw_xy_w03_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w03_fourthpower_final = tw_xy_w03_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w04: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w04_pipe [1:30];
wire [`DW-1:0] tw_xy_w04_final;
integer tw_xy_w04_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w04_i = 1; tw_xy_w04_i <= 30; tw_xy_w04_i = tw_xy_w04_i + 1) begin
            tw_xy_w04_pipe[tw_xy_w04_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w04_pipe[1] <= tw_xy_w04;
        for (tw_xy_w04_i = 2; tw_xy_w04_i <= 30; tw_xy_w04_i = tw_xy_w04_i + 1) begin
            tw_xy_w04_pipe[tw_xy_w04_i] <= tw_xy_w04_pipe[tw_xy_w04_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w04_final = tw_xy_w04_pipe[30];

// ------------------------------
// tw_xy_w04_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w04_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w04_square_final;
integer tw_xy_w04_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w04_square_i = 1; tw_xy_w04_square_i <= 20; tw_xy_w04_square_i = tw_xy_w04_square_i + 1) begin
            tw_xy_w04_square_pipe[tw_xy_w04_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w04_square_pipe[1] <= tw_xy_w04_square;
        for (tw_xy_w04_square_i = 2; tw_xy_w04_square_i <= 20; tw_xy_w04_square_i = tw_xy_w04_square_i + 1) begin
            tw_xy_w04_square_pipe[tw_xy_w04_square_i] <= tw_xy_w04_square_pipe[tw_xy_w04_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w04_square_final = tw_xy_w04_square_pipe[20];

// ------------------------------
// tw_xy_w04_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w04_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w04_fourthpower_final;
integer tw_xy_w04_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w04_fourthpower_i = 1; tw_xy_w04_fourthpower_i <= 10; tw_xy_w04_fourthpower_i = tw_xy_w04_fourthpower_i + 1) begin
            tw_xy_w04_fourthpower_pipe[tw_xy_w04_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w04_fourthpower_pipe[1] <= tw_xy_w04_fourthpower;
        for (tw_xy_w04_fourthpower_i = 2; tw_xy_w04_fourthpower_i <= 10; tw_xy_w04_fourthpower_i = tw_xy_w04_fourthpower_i + 1) begin
            tw_xy_w04_fourthpower_pipe[tw_xy_w04_fourthpower_i] <= tw_xy_w04_fourthpower_pipe[tw_xy_w04_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w04_fourthpower_final = tw_xy_w04_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w05: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w05_pipe [1:30];
wire [`DW-1:0] tw_xy_w05_final;
integer tw_xy_w05_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w05_i = 1; tw_xy_w05_i <= 30; tw_xy_w05_i = tw_xy_w05_i + 1) begin
            tw_xy_w05_pipe[tw_xy_w05_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w05_pipe[1] <= tw_xy_w05;
        for (tw_xy_w05_i = 2; tw_xy_w05_i <= 30; tw_xy_w05_i = tw_xy_w05_i + 1) begin
            tw_xy_w05_pipe[tw_xy_w05_i] <= tw_xy_w05_pipe[tw_xy_w05_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w05_final = tw_xy_w05_pipe[30];

// ------------------------------
// tw_xy_w05_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w05_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w05_square_final;
integer tw_xy_w05_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w05_square_i = 1; tw_xy_w05_square_i <= 20; tw_xy_w05_square_i = tw_xy_w05_square_i + 1) begin
            tw_xy_w05_square_pipe[tw_xy_w05_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w05_square_pipe[1] <= tw_xy_w05_square;
        for (tw_xy_w05_square_i = 2; tw_xy_w05_square_i <= 20; tw_xy_w05_square_i = tw_xy_w05_square_i + 1) begin
            tw_xy_w05_square_pipe[tw_xy_w05_square_i] <= tw_xy_w05_square_pipe[tw_xy_w05_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w05_square_final = tw_xy_w05_square_pipe[20];

// ------------------------------
// tw_xy_w05_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w05_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w05_fourthpower_final;
integer tw_xy_w05_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w05_fourthpower_i = 1; tw_xy_w05_fourthpower_i <= 10; tw_xy_w05_fourthpower_i = tw_xy_w05_fourthpower_i + 1) begin
            tw_xy_w05_fourthpower_pipe[tw_xy_w05_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w05_fourthpower_pipe[1] <= tw_xy_w05_fourthpower;
        for (tw_xy_w05_fourthpower_i = 2; tw_xy_w05_fourthpower_i <= 10; tw_xy_w05_fourthpower_i = tw_xy_w05_fourthpower_i + 1) begin
            tw_xy_w05_fourthpower_pipe[tw_xy_w05_fourthpower_i] <= tw_xy_w05_fourthpower_pipe[tw_xy_w05_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w05_fourthpower_final = tw_xy_w05_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w06: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w06_pipe [1:30];
wire [`DW-1:0] tw_xy_w06_final;
integer tw_xy_w06_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w06_i = 1; tw_xy_w06_i <= 30; tw_xy_w06_i = tw_xy_w06_i + 1) begin
            tw_xy_w06_pipe[tw_xy_w06_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w06_pipe[1] <= tw_xy_w06;
        for (tw_xy_w06_i = 2; tw_xy_w06_i <= 30; tw_xy_w06_i = tw_xy_w06_i + 1) begin
            tw_xy_w06_pipe[tw_xy_w06_i] <= tw_xy_w06_pipe[tw_xy_w06_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w06_final = tw_xy_w06_pipe[30];

// ------------------------------
// tw_xy_w06_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w06_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w06_square_final;
integer tw_xy_w06_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w06_square_i = 1; tw_xy_w06_square_i <= 20; tw_xy_w06_square_i = tw_xy_w06_square_i + 1) begin
            tw_xy_w06_square_pipe[tw_xy_w06_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w06_square_pipe[1] <= tw_xy_w06_square;
        for (tw_xy_w06_square_i = 2; tw_xy_w06_square_i <= 20; tw_xy_w06_square_i = tw_xy_w06_square_i + 1) begin
            tw_xy_w06_square_pipe[tw_xy_w06_square_i] <= tw_xy_w06_square_pipe[tw_xy_w06_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w06_square_final = tw_xy_w06_square_pipe[20];

// ------------------------------
// tw_xy_w06_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w06_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w06_fourthpower_final;
integer tw_xy_w06_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w06_fourthpower_i = 1; tw_xy_w06_fourthpower_i <= 10; tw_xy_w06_fourthpower_i = tw_xy_w06_fourthpower_i + 1) begin
            tw_xy_w06_fourthpower_pipe[tw_xy_w06_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w06_fourthpower_pipe[1] <= tw_xy_w06_fourthpower;
        for (tw_xy_w06_fourthpower_i = 2; tw_xy_w06_fourthpower_i <= 10; tw_xy_w06_fourthpower_i = tw_xy_w06_fourthpower_i + 1) begin
            tw_xy_w06_fourthpower_pipe[tw_xy_w06_fourthpower_i] <= tw_xy_w06_fourthpower_pipe[tw_xy_w06_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w06_fourthpower_final = tw_xy_w06_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w07: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w07_pipe [1:30];
wire [`DW-1:0] tw_xy_w07_final;
integer tw_xy_w07_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w07_i = 1; tw_xy_w07_i <= 30; tw_xy_w07_i = tw_xy_w07_i + 1) begin
            tw_xy_w07_pipe[tw_xy_w07_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w07_pipe[1] <= tw_xy_w07;
        for (tw_xy_w07_i = 2; tw_xy_w07_i <= 30; tw_xy_w07_i = tw_xy_w07_i + 1) begin
            tw_xy_w07_pipe[tw_xy_w07_i] <= tw_xy_w07_pipe[tw_xy_w07_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w07_final = tw_xy_w07_pipe[30];

// ------------------------------
// tw_xy_w07_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w07_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w07_square_final;
integer tw_xy_w07_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w07_square_i = 1; tw_xy_w07_square_i <= 20; tw_xy_w07_square_i = tw_xy_w07_square_i + 1) begin
            tw_xy_w07_square_pipe[tw_xy_w07_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w07_square_pipe[1] <= tw_xy_w07_square;
        for (tw_xy_w07_square_i = 2; tw_xy_w07_square_i <= 20; tw_xy_w07_square_i = tw_xy_w07_square_i + 1) begin
            tw_xy_w07_square_pipe[tw_xy_w07_square_i] <= tw_xy_w07_square_pipe[tw_xy_w07_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w07_square_final = tw_xy_w07_square_pipe[20];

// ------------------------------
// tw_xy_w07_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w07_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w07_fourthpower_final;
integer tw_xy_w07_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w07_fourthpower_i = 1; tw_xy_w07_fourthpower_i <= 10; tw_xy_w07_fourthpower_i = tw_xy_w07_fourthpower_i + 1) begin
            tw_xy_w07_fourthpower_pipe[tw_xy_w07_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w07_fourthpower_pipe[1] <= tw_xy_w07_fourthpower;
        for (tw_xy_w07_fourthpower_i = 2; tw_xy_w07_fourthpower_i <= 10; tw_xy_w07_fourthpower_i = tw_xy_w07_fourthpower_i + 1) begin
            tw_xy_w07_fourthpower_pipe[tw_xy_w07_fourthpower_i] <= tw_xy_w07_fourthpower_pipe[tw_xy_w07_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w07_fourthpower_final = tw_xy_w07_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w08: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w08_pipe [1:30];
wire [`DW-1:0] tw_xy_w08_final;
integer tw_xy_w08_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w08_i = 1; tw_xy_w08_i <= 30; tw_xy_w08_i = tw_xy_w08_i + 1) begin
            tw_xy_w08_pipe[tw_xy_w08_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w08_pipe[1] <= tw_xy_w08;
        for (tw_xy_w08_i = 2; tw_xy_w08_i <= 30; tw_xy_w08_i = tw_xy_w08_i + 1) begin
            tw_xy_w08_pipe[tw_xy_w08_i] <= tw_xy_w08_pipe[tw_xy_w08_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w08_final = tw_xy_w08_pipe[30];

// ------------------------------
// tw_xy_w08_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w08_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w08_square_final;
integer tw_xy_w08_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w08_square_i = 1; tw_xy_w08_square_i <= 20; tw_xy_w08_square_i = tw_xy_w08_square_i + 1) begin
            tw_xy_w08_square_pipe[tw_xy_w08_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w08_square_pipe[1] <= tw_xy_w08_square;
        for (tw_xy_w08_square_i = 2; tw_xy_w08_square_i <= 20; tw_xy_w08_square_i = tw_xy_w08_square_i + 1) begin
            tw_xy_w08_square_pipe[tw_xy_w08_square_i] <= tw_xy_w08_square_pipe[tw_xy_w08_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w08_square_final = tw_xy_w08_square_pipe[20];

// ------------------------------
// tw_xy_w08_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w08_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w08_fourthpower_final;
integer tw_xy_w08_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w08_fourthpower_i = 1; tw_xy_w08_fourthpower_i <= 10; tw_xy_w08_fourthpower_i = tw_xy_w08_fourthpower_i + 1) begin
            tw_xy_w08_fourthpower_pipe[tw_xy_w08_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w08_fourthpower_pipe[1] <= tw_xy_w08_fourthpower;
        for (tw_xy_w08_fourthpower_i = 2; tw_xy_w08_fourthpower_i <= 10; tw_xy_w08_fourthpower_i = tw_xy_w08_fourthpower_i + 1) begin
            tw_xy_w08_fourthpower_pipe[tw_xy_w08_fourthpower_i] <= tw_xy_w08_fourthpower_pipe[tw_xy_w08_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w08_fourthpower_final = tw_xy_w08_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w09: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w09_pipe [1:30];
wire [`DW-1:0] tw_xy_w09_final;
integer tw_xy_w09_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w09_i = 1; tw_xy_w09_i <= 30; tw_xy_w09_i = tw_xy_w09_i + 1) begin
            tw_xy_w09_pipe[tw_xy_w09_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w09_pipe[1] <= tw_xy_w09;
        for (tw_xy_w09_i = 2; tw_xy_w09_i <= 30; tw_xy_w09_i = tw_xy_w09_i + 1) begin
            tw_xy_w09_pipe[tw_xy_w09_i] <= tw_xy_w09_pipe[tw_xy_w09_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w09_final = tw_xy_w09_pipe[30];

// ------------------------------
// tw_xy_w09_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w09_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w09_square_final;
integer tw_xy_w09_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w09_square_i = 1; tw_xy_w09_square_i <= 20; tw_xy_w09_square_i = tw_xy_w09_square_i + 1) begin
            tw_xy_w09_square_pipe[tw_xy_w09_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w09_square_pipe[1] <= tw_xy_w09_square;
        for (tw_xy_w09_square_i = 2; tw_xy_w09_square_i <= 20; tw_xy_w09_square_i = tw_xy_w09_square_i + 1) begin
            tw_xy_w09_square_pipe[tw_xy_w09_square_i] <= tw_xy_w09_square_pipe[tw_xy_w09_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w09_square_final = tw_xy_w09_square_pipe[20];

// ------------------------------
// tw_xy_w09_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w09_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w09_fourthpower_final;
integer tw_xy_w09_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w09_fourthpower_i = 1; tw_xy_w09_fourthpower_i <= 10; tw_xy_w09_fourthpower_i = tw_xy_w09_fourthpower_i + 1) begin
            tw_xy_w09_fourthpower_pipe[tw_xy_w09_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w09_fourthpower_pipe[1] <= tw_xy_w09_fourthpower;
        for (tw_xy_w09_fourthpower_i = 2; tw_xy_w09_fourthpower_i <= 10; tw_xy_w09_fourthpower_i = tw_xy_w09_fourthpower_i + 1) begin
            tw_xy_w09_fourthpower_pipe[tw_xy_w09_fourthpower_i] <= tw_xy_w09_fourthpower_pipe[tw_xy_w09_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w09_fourthpower_final = tw_xy_w09_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w10: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w10_pipe [1:30];
wire [`DW-1:0] tw_xy_w10_final;
integer tw_xy_w10_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w10_i = 1; tw_xy_w10_i <= 30; tw_xy_w10_i = tw_xy_w10_i + 1) begin
            tw_xy_w10_pipe[tw_xy_w10_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w10_pipe[1] <= tw_xy_w10;
        for (tw_xy_w10_i = 2; tw_xy_w10_i <= 30; tw_xy_w10_i = tw_xy_w10_i + 1) begin
            tw_xy_w10_pipe[tw_xy_w10_i] <= tw_xy_w10_pipe[tw_xy_w10_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w10_final = tw_xy_w10_pipe[30];

// ------------------------------
// tw_xy_w10_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w10_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w10_square_final;
integer tw_xy_w10_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w10_square_i = 1; tw_xy_w10_square_i <= 20; tw_xy_w10_square_i = tw_xy_w10_square_i + 1) begin
            tw_xy_w10_square_pipe[tw_xy_w10_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w10_square_pipe[1] <= tw_xy_w10_square;
        for (tw_xy_w10_square_i = 2; tw_xy_w10_square_i <= 20; tw_xy_w10_square_i = tw_xy_w10_square_i + 1) begin
            tw_xy_w10_square_pipe[tw_xy_w10_square_i] <= tw_xy_w10_square_pipe[tw_xy_w10_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w10_square_final = tw_xy_w10_square_pipe[20];

// ------------------------------
// tw_xy_w10_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w10_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w10_fourthpower_final;
integer tw_xy_w10_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w10_fourthpower_i = 1; tw_xy_w10_fourthpower_i <= 10; tw_xy_w10_fourthpower_i = tw_xy_w10_fourthpower_i + 1) begin
            tw_xy_w10_fourthpower_pipe[tw_xy_w10_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w10_fourthpower_pipe[1] <= tw_xy_w10_fourthpower;
        for (tw_xy_w10_fourthpower_i = 2; tw_xy_w10_fourthpower_i <= 10; tw_xy_w10_fourthpower_i = tw_xy_w10_fourthpower_i + 1) begin
            tw_xy_w10_fourthpower_pipe[tw_xy_w10_fourthpower_i] <= tw_xy_w10_fourthpower_pipe[tw_xy_w10_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w10_fourthpower_final = tw_xy_w10_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w11: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w11_pipe [1:30];
wire [`DW-1:0] tw_xy_w11_final;
integer tw_xy_w11_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w11_i = 1; tw_xy_w11_i <= 30; tw_xy_w11_i = tw_xy_w11_i + 1) begin
            tw_xy_w11_pipe[tw_xy_w11_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w11_pipe[1] <= tw_xy_w11;
        for (tw_xy_w11_i = 2; tw_xy_w11_i <= 30; tw_xy_w11_i = tw_xy_w11_i + 1) begin
            tw_xy_w11_pipe[tw_xy_w11_i] <= tw_xy_w11_pipe[tw_xy_w11_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w11_final = tw_xy_w11_pipe[30];

// ------------------------------
// tw_xy_w11_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w11_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w11_square_final;
integer tw_xy_w11_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w11_square_i = 1; tw_xy_w11_square_i <= 20; tw_xy_w11_square_i = tw_xy_w11_square_i + 1) begin
            tw_xy_w11_square_pipe[tw_xy_w11_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w11_square_pipe[1] <= tw_xy_w11_square;
        for (tw_xy_w11_square_i = 2; tw_xy_w11_square_i <= 20; tw_xy_w11_square_i = tw_xy_w11_square_i + 1) begin
            tw_xy_w11_square_pipe[tw_xy_w11_square_i] <= tw_xy_w11_square_pipe[tw_xy_w11_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w11_square_final = tw_xy_w11_square_pipe[20];

// ------------------------------
// tw_xy_w11_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w11_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w11_fourthpower_final;
integer tw_xy_w11_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w11_fourthpower_i = 1; tw_xy_w11_fourthpower_i <= 10; tw_xy_w11_fourthpower_i = tw_xy_w11_fourthpower_i + 1) begin
            tw_xy_w11_fourthpower_pipe[tw_xy_w11_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w11_fourthpower_pipe[1] <= tw_xy_w11_fourthpower;
        for (tw_xy_w11_fourthpower_i = 2; tw_xy_w11_fourthpower_i <= 10; tw_xy_w11_fourthpower_i = tw_xy_w11_fourthpower_i + 1) begin
            tw_xy_w11_fourthpower_pipe[tw_xy_w11_fourthpower_i] <= tw_xy_w11_fourthpower_pipe[tw_xy_w11_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w11_fourthpower_final = tw_xy_w11_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w12: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w12_pipe [1:30];
wire [`DW-1:0] tw_xy_w12_final;
integer tw_xy_w12_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w12_i = 1; tw_xy_w12_i <= 30; tw_xy_w12_i = tw_xy_w12_i + 1) begin
            tw_xy_w12_pipe[tw_xy_w12_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w12_pipe[1] <= tw_xy_w12;
        for (tw_xy_w12_i = 2; tw_xy_w12_i <= 30; tw_xy_w12_i = tw_xy_w12_i + 1) begin
            tw_xy_w12_pipe[tw_xy_w12_i] <= tw_xy_w12_pipe[tw_xy_w12_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w12_final = tw_xy_w12_pipe[30];

// ------------------------------
// tw_xy_w12_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w12_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w12_square_final;
integer tw_xy_w12_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w12_square_i = 1; tw_xy_w12_square_i <= 20; tw_xy_w12_square_i = tw_xy_w12_square_i + 1) begin
            tw_xy_w12_square_pipe[tw_xy_w12_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w12_square_pipe[1] <= tw_xy_w12_square;
        for (tw_xy_w12_square_i = 2; tw_xy_w12_square_i <= 20; tw_xy_w12_square_i = tw_xy_w12_square_i + 1) begin
            tw_xy_w12_square_pipe[tw_xy_w12_square_i] <= tw_xy_w12_square_pipe[tw_xy_w12_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w12_square_final = tw_xy_w12_square_pipe[20];

// ------------------------------
// tw_xy_w12_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w12_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w12_fourthpower_final;
integer tw_xy_w12_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w12_fourthpower_i = 1; tw_xy_w12_fourthpower_i <= 10; tw_xy_w12_fourthpower_i = tw_xy_w12_fourthpower_i + 1) begin
            tw_xy_w12_fourthpower_pipe[tw_xy_w12_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w12_fourthpower_pipe[1] <= tw_xy_w12_fourthpower;
        for (tw_xy_w12_fourthpower_i = 2; tw_xy_w12_fourthpower_i <= 10; tw_xy_w12_fourthpower_i = tw_xy_w12_fourthpower_i + 1) begin
            tw_xy_w12_fourthpower_pipe[tw_xy_w12_fourthpower_i] <= tw_xy_w12_fourthpower_pipe[tw_xy_w12_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w12_fourthpower_final = tw_xy_w12_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w13: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w13_pipe [1:30];
wire [`DW-1:0] tw_xy_w13_final;
integer tw_xy_w13_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w13_i = 1; tw_xy_w13_i <= 30; tw_xy_w13_i = tw_xy_w13_i + 1) begin
            tw_xy_w13_pipe[tw_xy_w13_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w13_pipe[1] <= tw_xy_w13;
        for (tw_xy_w13_i = 2; tw_xy_w13_i <= 30; tw_xy_w13_i = tw_xy_w13_i + 1) begin
            tw_xy_w13_pipe[tw_xy_w13_i] <= tw_xy_w13_pipe[tw_xy_w13_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w13_final = tw_xy_w13_pipe[30];

// ------------------------------
// tw_xy_w13_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w13_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w13_square_final;
integer tw_xy_w13_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w13_square_i = 1; tw_xy_w13_square_i <= 20; tw_xy_w13_square_i = tw_xy_w13_square_i + 1) begin
            tw_xy_w13_square_pipe[tw_xy_w13_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w13_square_pipe[1] <= tw_xy_w13_square;
        for (tw_xy_w13_square_i = 2; tw_xy_w13_square_i <= 20; tw_xy_w13_square_i = tw_xy_w13_square_i + 1) begin
            tw_xy_w13_square_pipe[tw_xy_w13_square_i] <= tw_xy_w13_square_pipe[tw_xy_w13_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w13_square_final = tw_xy_w13_square_pipe[20];

// ------------------------------
// tw_xy_w13_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w13_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w13_fourthpower_final;
integer tw_xy_w13_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w13_fourthpower_i = 1; tw_xy_w13_fourthpower_i <= 10; tw_xy_w13_fourthpower_i = tw_xy_w13_fourthpower_i + 1) begin
            tw_xy_w13_fourthpower_pipe[tw_xy_w13_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w13_fourthpower_pipe[1] <= tw_xy_w13_fourthpower;
        for (tw_xy_w13_fourthpower_i = 2; tw_xy_w13_fourthpower_i <= 10; tw_xy_w13_fourthpower_i = tw_xy_w13_fourthpower_i + 1) begin
            tw_xy_w13_fourthpower_pipe[tw_xy_w13_fourthpower_i] <= tw_xy_w13_fourthpower_pipe[tw_xy_w13_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w13_fourthpower_final = tw_xy_w13_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w14: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w14_pipe [1:30];
wire [`DW-1:0] tw_xy_w14_final;
integer tw_xy_w14_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w14_i = 1; tw_xy_w14_i <= 30; tw_xy_w14_i = tw_xy_w14_i + 1) begin
            tw_xy_w14_pipe[tw_xy_w14_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w14_pipe[1] <= tw_xy_w14;
        for (tw_xy_w14_i = 2; tw_xy_w14_i <= 30; tw_xy_w14_i = tw_xy_w14_i + 1) begin
            tw_xy_w14_pipe[tw_xy_w14_i] <= tw_xy_w14_pipe[tw_xy_w14_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w14_final = tw_xy_w14_pipe[30];

// ------------------------------
// tw_xy_w14_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w14_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w14_square_final;
integer tw_xy_w14_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w14_square_i = 1; tw_xy_w14_square_i <= 20; tw_xy_w14_square_i = tw_xy_w14_square_i + 1) begin
            tw_xy_w14_square_pipe[tw_xy_w14_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w14_square_pipe[1] <= tw_xy_w14_square;
        for (tw_xy_w14_square_i = 2; tw_xy_w14_square_i <= 20; tw_xy_w14_square_i = tw_xy_w14_square_i + 1) begin
            tw_xy_w14_square_pipe[tw_xy_w14_square_i] <= tw_xy_w14_square_pipe[tw_xy_w14_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w14_square_final = tw_xy_w14_square_pipe[20];

// ------------------------------
// tw_xy_w14_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w14_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w14_fourthpower_final;
integer tw_xy_w14_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w14_fourthpower_i = 1; tw_xy_w14_fourthpower_i <= 10; tw_xy_w14_fourthpower_i = tw_xy_w14_fourthpower_i + 1) begin
            tw_xy_w14_fourthpower_pipe[tw_xy_w14_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w14_fourthpower_pipe[1] <= tw_xy_w14_fourthpower;
        for (tw_xy_w14_fourthpower_i = 2; tw_xy_w14_fourthpower_i <= 10; tw_xy_w14_fourthpower_i = tw_xy_w14_fourthpower_i + 1) begin
            tw_xy_w14_fourthpower_pipe[tw_xy_w14_fourthpower_i] <= tw_xy_w14_fourthpower_pipe[tw_xy_w14_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w14_fourthpower_final = tw_xy_w14_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w15: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w15_pipe [1:30];
wire [`DW-1:0] tw_xy_w15_final;
integer tw_xy_w15_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w15_i = 1; tw_xy_w15_i <= 30; tw_xy_w15_i = tw_xy_w15_i + 1) begin
            tw_xy_w15_pipe[tw_xy_w15_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w15_pipe[1] <= tw_xy_w15;
        for (tw_xy_w15_i = 2; tw_xy_w15_i <= 30; tw_xy_w15_i = tw_xy_w15_i + 1) begin
            tw_xy_w15_pipe[tw_xy_w15_i] <= tw_xy_w15_pipe[tw_xy_w15_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w15_final = tw_xy_w15_pipe[30];

// ------------------------------
// tw_xy_w15_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w15_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w15_square_final;
integer tw_xy_w15_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w15_square_i = 1; tw_xy_w15_square_i <= 20; tw_xy_w15_square_i = tw_xy_w15_square_i + 1) begin
            tw_xy_w15_square_pipe[tw_xy_w15_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w15_square_pipe[1] <= tw_xy_w15_square;
        for (tw_xy_w15_square_i = 2; tw_xy_w15_square_i <= 20; tw_xy_w15_square_i = tw_xy_w15_square_i + 1) begin
            tw_xy_w15_square_pipe[tw_xy_w15_square_i] <= tw_xy_w15_square_pipe[tw_xy_w15_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w15_square_final = tw_xy_w15_square_pipe[20];

// ------------------------------
// tw_xy_w15_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w15_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w15_fourthpower_final;
integer tw_xy_w15_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w15_fourthpower_i = 1; tw_xy_w15_fourthpower_i <= 10; tw_xy_w15_fourthpower_i = tw_xy_w15_fourthpower_i + 1) begin
            tw_xy_w15_fourthpower_pipe[tw_xy_w15_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w15_fourthpower_pipe[1] <= tw_xy_w15_fourthpower;
        for (tw_xy_w15_fourthpower_i = 2; tw_xy_w15_fourthpower_i <= 10; tw_xy_w15_fourthpower_i = tw_xy_w15_fourthpower_i + 1) begin
            tw_xy_w15_fourthpower_pipe[tw_xy_w15_fourthpower_i] <= tw_xy_w15_fourthpower_pipe[tw_xy_w15_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w15_fourthpower_final = tw_xy_w15_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w16: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w16_pipe [1:30];
wire [`DW-1:0] tw_xy_w16_final;
integer tw_xy_w16_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w16_i = 1; tw_xy_w16_i <= 30; tw_xy_w16_i = tw_xy_w16_i + 1) begin
            tw_xy_w16_pipe[tw_xy_w16_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w16_pipe[1] <= tw_xy_w16;
        for (tw_xy_w16_i = 2; tw_xy_w16_i <= 30; tw_xy_w16_i = tw_xy_w16_i + 1) begin
            tw_xy_w16_pipe[tw_xy_w16_i] <= tw_xy_w16_pipe[tw_xy_w16_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w16_final = tw_xy_w16_pipe[30];

// ------------------------------
// tw_xy_w16_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w16_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w16_square_final;
integer tw_xy_w16_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w16_square_i = 1; tw_xy_w16_square_i <= 20; tw_xy_w16_square_i = tw_xy_w16_square_i + 1) begin
            tw_xy_w16_square_pipe[tw_xy_w16_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w16_square_pipe[1] <= tw_xy_w16_square;
        for (tw_xy_w16_square_i = 2; tw_xy_w16_square_i <= 20; tw_xy_w16_square_i = tw_xy_w16_square_i + 1) begin
            tw_xy_w16_square_pipe[tw_xy_w16_square_i] <= tw_xy_w16_square_pipe[tw_xy_w16_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w16_square_final = tw_xy_w16_square_pipe[20];

// ------------------------------
// tw_xy_w16_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w16_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w16_fourthpower_final;
integer tw_xy_w16_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w16_fourthpower_i = 1; tw_xy_w16_fourthpower_i <= 10; tw_xy_w16_fourthpower_i = tw_xy_w16_fourthpower_i + 1) begin
            tw_xy_w16_fourthpower_pipe[tw_xy_w16_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w16_fourthpower_pipe[1] <= tw_xy_w16_fourthpower;
        for (tw_xy_w16_fourthpower_i = 2; tw_xy_w16_fourthpower_i <= 10; tw_xy_w16_fourthpower_i = tw_xy_w16_fourthpower_i + 1) begin
            tw_xy_w16_fourthpower_pipe[tw_xy_w16_fourthpower_i] <= tw_xy_w16_fourthpower_pipe[tw_xy_w16_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w16_fourthpower_final = tw_xy_w16_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w17: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w17_pipe [1:30];
wire [`DW-1:0] tw_xy_w17_final;
integer tw_xy_w17_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w17_i = 1; tw_xy_w17_i <= 30; tw_xy_w17_i = tw_xy_w17_i + 1) begin
            tw_xy_w17_pipe[tw_xy_w17_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w17_pipe[1] <= tw_xy_w17;
        for (tw_xy_w17_i = 2; tw_xy_w17_i <= 30; tw_xy_w17_i = tw_xy_w17_i + 1) begin
            tw_xy_w17_pipe[tw_xy_w17_i] <= tw_xy_w17_pipe[tw_xy_w17_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w17_final = tw_xy_w17_pipe[30];

// ------------------------------
// tw_xy_w17_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w17_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w17_square_final;
integer tw_xy_w17_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w17_square_i = 1; tw_xy_w17_square_i <= 20; tw_xy_w17_square_i = tw_xy_w17_square_i + 1) begin
            tw_xy_w17_square_pipe[tw_xy_w17_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w17_square_pipe[1] <= tw_xy_w17_square;
        for (tw_xy_w17_square_i = 2; tw_xy_w17_square_i <= 20; tw_xy_w17_square_i = tw_xy_w17_square_i + 1) begin
            tw_xy_w17_square_pipe[tw_xy_w17_square_i] <= tw_xy_w17_square_pipe[tw_xy_w17_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w17_square_final = tw_xy_w17_square_pipe[20];

// ------------------------------
// tw_xy_w17_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w17_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w17_fourthpower_final;
integer tw_xy_w17_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w17_fourthpower_i = 1; tw_xy_w17_fourthpower_i <= 10; tw_xy_w17_fourthpower_i = tw_xy_w17_fourthpower_i + 1) begin
            tw_xy_w17_fourthpower_pipe[tw_xy_w17_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w17_fourthpower_pipe[1] <= tw_xy_w17_fourthpower;
        for (tw_xy_w17_fourthpower_i = 2; tw_xy_w17_fourthpower_i <= 10; tw_xy_w17_fourthpower_i = tw_xy_w17_fourthpower_i + 1) begin
            tw_xy_w17_fourthpower_pipe[tw_xy_w17_fourthpower_i] <= tw_xy_w17_fourthpower_pipe[tw_xy_w17_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w17_fourthpower_final = tw_xy_w17_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w18: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w18_pipe [1:30];
wire [`DW-1:0] tw_xy_w18_final;
integer tw_xy_w18_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w18_i = 1; tw_xy_w18_i <= 30; tw_xy_w18_i = tw_xy_w18_i + 1) begin
            tw_xy_w18_pipe[tw_xy_w18_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w18_pipe[1] <= tw_xy_w18;
        for (tw_xy_w18_i = 2; tw_xy_w18_i <= 30; tw_xy_w18_i = tw_xy_w18_i + 1) begin
            tw_xy_w18_pipe[tw_xy_w18_i] <= tw_xy_w18_pipe[tw_xy_w18_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w18_final = tw_xy_w18_pipe[30];

// ------------------------------
// tw_xy_w18_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w18_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w18_square_final;
integer tw_xy_w18_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w18_square_i = 1; tw_xy_w18_square_i <= 20; tw_xy_w18_square_i = tw_xy_w18_square_i + 1) begin
            tw_xy_w18_square_pipe[tw_xy_w18_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w18_square_pipe[1] <= tw_xy_w18_square;
        for (tw_xy_w18_square_i = 2; tw_xy_w18_square_i <= 20; tw_xy_w18_square_i = tw_xy_w18_square_i + 1) begin
            tw_xy_w18_square_pipe[tw_xy_w18_square_i] <= tw_xy_w18_square_pipe[tw_xy_w18_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w18_square_final = tw_xy_w18_square_pipe[20];

// ------------------------------
// tw_xy_w18_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w18_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w18_fourthpower_final;
integer tw_xy_w18_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w18_fourthpower_i = 1; tw_xy_w18_fourthpower_i <= 10; tw_xy_w18_fourthpower_i = tw_xy_w18_fourthpower_i + 1) begin
            tw_xy_w18_fourthpower_pipe[tw_xy_w18_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w18_fourthpower_pipe[1] <= tw_xy_w18_fourthpower;
        for (tw_xy_w18_fourthpower_i = 2; tw_xy_w18_fourthpower_i <= 10; tw_xy_w18_fourthpower_i = tw_xy_w18_fourthpower_i + 1) begin
            tw_xy_w18_fourthpower_pipe[tw_xy_w18_fourthpower_i] <= tw_xy_w18_fourthpower_pipe[tw_xy_w18_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w18_fourthpower_final = tw_xy_w18_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w19: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w19_pipe [1:30];
wire [`DW-1:0] tw_xy_w19_final;
integer tw_xy_w19_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w19_i = 1; tw_xy_w19_i <= 30; tw_xy_w19_i = tw_xy_w19_i + 1) begin
            tw_xy_w19_pipe[tw_xy_w19_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w19_pipe[1] <= tw_xy_w19;
        for (tw_xy_w19_i = 2; tw_xy_w19_i <= 30; tw_xy_w19_i = tw_xy_w19_i + 1) begin
            tw_xy_w19_pipe[tw_xy_w19_i] <= tw_xy_w19_pipe[tw_xy_w19_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w19_final = tw_xy_w19_pipe[30];

// ------------------------------
// tw_xy_w19_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w19_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w19_square_final;
integer tw_xy_w19_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w19_square_i = 1; tw_xy_w19_square_i <= 20; tw_xy_w19_square_i = tw_xy_w19_square_i + 1) begin
            tw_xy_w19_square_pipe[tw_xy_w19_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w19_square_pipe[1] <= tw_xy_w19_square;
        for (tw_xy_w19_square_i = 2; tw_xy_w19_square_i <= 20; tw_xy_w19_square_i = tw_xy_w19_square_i + 1) begin
            tw_xy_w19_square_pipe[tw_xy_w19_square_i] <= tw_xy_w19_square_pipe[tw_xy_w19_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w19_square_final = tw_xy_w19_square_pipe[20];

// ------------------------------
// tw_xy_w19_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w19_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w19_fourthpower_final;
integer tw_xy_w19_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w19_fourthpower_i = 1; tw_xy_w19_fourthpower_i <= 10; tw_xy_w19_fourthpower_i = tw_xy_w19_fourthpower_i + 1) begin
            tw_xy_w19_fourthpower_pipe[tw_xy_w19_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w19_fourthpower_pipe[1] <= tw_xy_w19_fourthpower;
        for (tw_xy_w19_fourthpower_i = 2; tw_xy_w19_fourthpower_i <= 10; tw_xy_w19_fourthpower_i = tw_xy_w19_fourthpower_i + 1) begin
            tw_xy_w19_fourthpower_pipe[tw_xy_w19_fourthpower_i] <= tw_xy_w19_fourthpower_pipe[tw_xy_w19_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w19_fourthpower_final = tw_xy_w19_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w20: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w20_pipe [1:30];
wire [`DW-1:0] tw_xy_w20_final;
integer tw_xy_w20_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w20_i = 1; tw_xy_w20_i <= 30; tw_xy_w20_i = tw_xy_w20_i + 1) begin
            tw_xy_w20_pipe[tw_xy_w20_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w20_pipe[1] <= tw_xy_w20;
        for (tw_xy_w20_i = 2; tw_xy_w20_i <= 30; tw_xy_w20_i = tw_xy_w20_i + 1) begin
            tw_xy_w20_pipe[tw_xy_w20_i] <= tw_xy_w20_pipe[tw_xy_w20_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w20_final = tw_xy_w20_pipe[30];

// ------------------------------
// tw_xy_w20_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w20_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w20_square_final;
integer tw_xy_w20_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w20_square_i = 1; tw_xy_w20_square_i <= 20; tw_xy_w20_square_i = tw_xy_w20_square_i + 1) begin
            tw_xy_w20_square_pipe[tw_xy_w20_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w20_square_pipe[1] <= tw_xy_w20_square;
        for (tw_xy_w20_square_i = 2; tw_xy_w20_square_i <= 20; tw_xy_w20_square_i = tw_xy_w20_square_i + 1) begin
            tw_xy_w20_square_pipe[tw_xy_w20_square_i] <= tw_xy_w20_square_pipe[tw_xy_w20_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w20_square_final = tw_xy_w20_square_pipe[20];

// ------------------------------
// tw_xy_w20_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w20_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w20_fourthpower_final;
integer tw_xy_w20_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w20_fourthpower_i = 1; tw_xy_w20_fourthpower_i <= 10; tw_xy_w20_fourthpower_i = tw_xy_w20_fourthpower_i + 1) begin
            tw_xy_w20_fourthpower_pipe[tw_xy_w20_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w20_fourthpower_pipe[1] <= tw_xy_w20_fourthpower;
        for (tw_xy_w20_fourthpower_i = 2; tw_xy_w20_fourthpower_i <= 10; tw_xy_w20_fourthpower_i = tw_xy_w20_fourthpower_i + 1) begin
            tw_xy_w20_fourthpower_pipe[tw_xy_w20_fourthpower_i] <= tw_xy_w20_fourthpower_pipe[tw_xy_w20_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w20_fourthpower_final = tw_xy_w20_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w21: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w21_pipe [1:30];
wire [`DW-1:0] tw_xy_w21_final;
integer tw_xy_w21_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w21_i = 1; tw_xy_w21_i <= 30; tw_xy_w21_i = tw_xy_w21_i + 1) begin
            tw_xy_w21_pipe[tw_xy_w21_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w21_pipe[1] <= tw_xy_w21;
        for (tw_xy_w21_i = 2; tw_xy_w21_i <= 30; tw_xy_w21_i = tw_xy_w21_i + 1) begin
            tw_xy_w21_pipe[tw_xy_w21_i] <= tw_xy_w21_pipe[tw_xy_w21_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w21_final = tw_xy_w21_pipe[30];

// ------------------------------
// tw_xy_w21_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w21_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w21_square_final;
integer tw_xy_w21_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w21_square_i = 1; tw_xy_w21_square_i <= 20; tw_xy_w21_square_i = tw_xy_w21_square_i + 1) begin
            tw_xy_w21_square_pipe[tw_xy_w21_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w21_square_pipe[1] <= tw_xy_w21_square;
        for (tw_xy_w21_square_i = 2; tw_xy_w21_square_i <= 20; tw_xy_w21_square_i = tw_xy_w21_square_i + 1) begin
            tw_xy_w21_square_pipe[tw_xy_w21_square_i] <= tw_xy_w21_square_pipe[tw_xy_w21_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w21_square_final = tw_xy_w21_square_pipe[20];

// ------------------------------
// tw_xy_w21_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w21_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w21_fourthpower_final;
integer tw_xy_w21_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w21_fourthpower_i = 1; tw_xy_w21_fourthpower_i <= 10; tw_xy_w21_fourthpower_i = tw_xy_w21_fourthpower_i + 1) begin
            tw_xy_w21_fourthpower_pipe[tw_xy_w21_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w21_fourthpower_pipe[1] <= tw_xy_w21_fourthpower;
        for (tw_xy_w21_fourthpower_i = 2; tw_xy_w21_fourthpower_i <= 10; tw_xy_w21_fourthpower_i = tw_xy_w21_fourthpower_i + 1) begin
            tw_xy_w21_fourthpower_pipe[tw_xy_w21_fourthpower_i] <= tw_xy_w21_fourthpower_pipe[tw_xy_w21_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w21_fourthpower_final = tw_xy_w21_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w22: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w22_pipe [1:30];
wire [`DW-1:0] tw_xy_w22_final;
integer tw_xy_w22_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w22_i = 1; tw_xy_w22_i <= 30; tw_xy_w22_i = tw_xy_w22_i + 1) begin
            tw_xy_w22_pipe[tw_xy_w22_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w22_pipe[1] <= tw_xy_w22;
        for (tw_xy_w22_i = 2; tw_xy_w22_i <= 30; tw_xy_w22_i = tw_xy_w22_i + 1) begin
            tw_xy_w22_pipe[tw_xy_w22_i] <= tw_xy_w22_pipe[tw_xy_w22_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w22_final = tw_xy_w22_pipe[30];

// ------------------------------
// tw_xy_w22_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w22_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w22_square_final;
integer tw_xy_w22_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w22_square_i = 1; tw_xy_w22_square_i <= 20; tw_xy_w22_square_i = tw_xy_w22_square_i + 1) begin
            tw_xy_w22_square_pipe[tw_xy_w22_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w22_square_pipe[1] <= tw_xy_w22_square;
        for (tw_xy_w22_square_i = 2; tw_xy_w22_square_i <= 20; tw_xy_w22_square_i = tw_xy_w22_square_i + 1) begin
            tw_xy_w22_square_pipe[tw_xy_w22_square_i] <= tw_xy_w22_square_pipe[tw_xy_w22_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w22_square_final = tw_xy_w22_square_pipe[20];

// ------------------------------
// tw_xy_w22_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w22_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w22_fourthpower_final;
integer tw_xy_w22_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w22_fourthpower_i = 1; tw_xy_w22_fourthpower_i <= 10; tw_xy_w22_fourthpower_i = tw_xy_w22_fourthpower_i + 1) begin
            tw_xy_w22_fourthpower_pipe[tw_xy_w22_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w22_fourthpower_pipe[1] <= tw_xy_w22_fourthpower;
        for (tw_xy_w22_fourthpower_i = 2; tw_xy_w22_fourthpower_i <= 10; tw_xy_w22_fourthpower_i = tw_xy_w22_fourthpower_i + 1) begin
            tw_xy_w22_fourthpower_pipe[tw_xy_w22_fourthpower_i] <= tw_xy_w22_fourthpower_pipe[tw_xy_w22_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w22_fourthpower_final = tw_xy_w22_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w23: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w23_pipe [1:30];
wire [`DW-1:0] tw_xy_w23_final;
integer tw_xy_w23_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w23_i = 1; tw_xy_w23_i <= 30; tw_xy_w23_i = tw_xy_w23_i + 1) begin
            tw_xy_w23_pipe[tw_xy_w23_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w23_pipe[1] <= tw_xy_w23;
        for (tw_xy_w23_i = 2; tw_xy_w23_i <= 30; tw_xy_w23_i = tw_xy_w23_i + 1) begin
            tw_xy_w23_pipe[tw_xy_w23_i] <= tw_xy_w23_pipe[tw_xy_w23_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w23_final = tw_xy_w23_pipe[30];

// ------------------------------
// tw_xy_w23_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w23_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w23_square_final;
integer tw_xy_w23_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w23_square_i = 1; tw_xy_w23_square_i <= 20; tw_xy_w23_square_i = tw_xy_w23_square_i + 1) begin
            tw_xy_w23_square_pipe[tw_xy_w23_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w23_square_pipe[1] <= tw_xy_w23_square;
        for (tw_xy_w23_square_i = 2; tw_xy_w23_square_i <= 20; tw_xy_w23_square_i = tw_xy_w23_square_i + 1) begin
            tw_xy_w23_square_pipe[tw_xy_w23_square_i] <= tw_xy_w23_square_pipe[tw_xy_w23_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w23_square_final = tw_xy_w23_square_pipe[20];

// ------------------------------
// tw_xy_w23_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w23_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w23_fourthpower_final;
integer tw_xy_w23_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w23_fourthpower_i = 1; tw_xy_w23_fourthpower_i <= 10; tw_xy_w23_fourthpower_i = tw_xy_w23_fourthpower_i + 1) begin
            tw_xy_w23_fourthpower_pipe[tw_xy_w23_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w23_fourthpower_pipe[1] <= tw_xy_w23_fourthpower;
        for (tw_xy_w23_fourthpower_i = 2; tw_xy_w23_fourthpower_i <= 10; tw_xy_w23_fourthpower_i = tw_xy_w23_fourthpower_i + 1) begin
            tw_xy_w23_fourthpower_pipe[tw_xy_w23_fourthpower_i] <= tw_xy_w23_fourthpower_pipe[tw_xy_w23_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w23_fourthpower_final = tw_xy_w23_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w24: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w24_pipe [1:30];
wire [`DW-1:0] tw_xy_w24_final;
integer tw_xy_w24_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w24_i = 1; tw_xy_w24_i <= 30; tw_xy_w24_i = tw_xy_w24_i + 1) begin
            tw_xy_w24_pipe[tw_xy_w24_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w24_pipe[1] <= tw_xy_w24;
        for (tw_xy_w24_i = 2; tw_xy_w24_i <= 30; tw_xy_w24_i = tw_xy_w24_i + 1) begin
            tw_xy_w24_pipe[tw_xy_w24_i] <= tw_xy_w24_pipe[tw_xy_w24_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w24_final = tw_xy_w24_pipe[30];

// ------------------------------
// tw_xy_w24_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w24_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w24_square_final;
integer tw_xy_w24_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w24_square_i = 1; tw_xy_w24_square_i <= 20; tw_xy_w24_square_i = tw_xy_w24_square_i + 1) begin
            tw_xy_w24_square_pipe[tw_xy_w24_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w24_square_pipe[1] <= tw_xy_w24_square;
        for (tw_xy_w24_square_i = 2; tw_xy_w24_square_i <= 20; tw_xy_w24_square_i = tw_xy_w24_square_i + 1) begin
            tw_xy_w24_square_pipe[tw_xy_w24_square_i] <= tw_xy_w24_square_pipe[tw_xy_w24_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w24_square_final = tw_xy_w24_square_pipe[20];

// ------------------------------
// tw_xy_w24_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w24_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w24_fourthpower_final;
integer tw_xy_w24_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w24_fourthpower_i = 1; tw_xy_w24_fourthpower_i <= 10; tw_xy_w24_fourthpower_i = tw_xy_w24_fourthpower_i + 1) begin
            tw_xy_w24_fourthpower_pipe[tw_xy_w24_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w24_fourthpower_pipe[1] <= tw_xy_w24_fourthpower;
        for (tw_xy_w24_fourthpower_i = 2; tw_xy_w24_fourthpower_i <= 10; tw_xy_w24_fourthpower_i = tw_xy_w24_fourthpower_i + 1) begin
            tw_xy_w24_fourthpower_pipe[tw_xy_w24_fourthpower_i] <= tw_xy_w24_fourthpower_pipe[tw_xy_w24_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w24_fourthpower_final = tw_xy_w24_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w25: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w25_pipe [1:30];
wire [`DW-1:0] tw_xy_w25_final;
integer tw_xy_w25_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w25_i = 1; tw_xy_w25_i <= 30; tw_xy_w25_i = tw_xy_w25_i + 1) begin
            tw_xy_w25_pipe[tw_xy_w25_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w25_pipe[1] <= tw_xy_w25;
        for (tw_xy_w25_i = 2; tw_xy_w25_i <= 30; tw_xy_w25_i = tw_xy_w25_i + 1) begin
            tw_xy_w25_pipe[tw_xy_w25_i] <= tw_xy_w25_pipe[tw_xy_w25_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w25_final = tw_xy_w25_pipe[30];

// ------------------------------
// tw_xy_w25_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w25_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w25_square_final;
integer tw_xy_w25_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w25_square_i = 1; tw_xy_w25_square_i <= 20; tw_xy_w25_square_i = tw_xy_w25_square_i + 1) begin
            tw_xy_w25_square_pipe[tw_xy_w25_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w25_square_pipe[1] <= tw_xy_w25_square;
        for (tw_xy_w25_square_i = 2; tw_xy_w25_square_i <= 20; tw_xy_w25_square_i = tw_xy_w25_square_i + 1) begin
            tw_xy_w25_square_pipe[tw_xy_w25_square_i] <= tw_xy_w25_square_pipe[tw_xy_w25_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w25_square_final = tw_xy_w25_square_pipe[20];

// ------------------------------
// tw_xy_w25_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w25_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w25_fourthpower_final;
integer tw_xy_w25_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w25_fourthpower_i = 1; tw_xy_w25_fourthpower_i <= 10; tw_xy_w25_fourthpower_i = tw_xy_w25_fourthpower_i + 1) begin
            tw_xy_w25_fourthpower_pipe[tw_xy_w25_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w25_fourthpower_pipe[1] <= tw_xy_w25_fourthpower;
        for (tw_xy_w25_fourthpower_i = 2; tw_xy_w25_fourthpower_i <= 10; tw_xy_w25_fourthpower_i = tw_xy_w25_fourthpower_i + 1) begin
            tw_xy_w25_fourthpower_pipe[tw_xy_w25_fourthpower_i] <= tw_xy_w25_fourthpower_pipe[tw_xy_w25_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w25_fourthpower_final = tw_xy_w25_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w26: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w26_pipe [1:30];
wire [`DW-1:0] tw_xy_w26_final;
integer tw_xy_w26_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w26_i = 1; tw_xy_w26_i <= 30; tw_xy_w26_i = tw_xy_w26_i + 1) begin
            tw_xy_w26_pipe[tw_xy_w26_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w26_pipe[1] <= tw_xy_w26;
        for (tw_xy_w26_i = 2; tw_xy_w26_i <= 30; tw_xy_w26_i = tw_xy_w26_i + 1) begin
            tw_xy_w26_pipe[tw_xy_w26_i] <= tw_xy_w26_pipe[tw_xy_w26_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w26_final = tw_xy_w26_pipe[30];

// ------------------------------
// tw_xy_w26_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w26_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w26_square_final;
integer tw_xy_w26_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w26_square_i = 1; tw_xy_w26_square_i <= 20; tw_xy_w26_square_i = tw_xy_w26_square_i + 1) begin
            tw_xy_w26_square_pipe[tw_xy_w26_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w26_square_pipe[1] <= tw_xy_w26_square;
        for (tw_xy_w26_square_i = 2; tw_xy_w26_square_i <= 20; tw_xy_w26_square_i = tw_xy_w26_square_i + 1) begin
            tw_xy_w26_square_pipe[tw_xy_w26_square_i] <= tw_xy_w26_square_pipe[tw_xy_w26_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w26_square_final = tw_xy_w26_square_pipe[20];

// ------------------------------
// tw_xy_w26_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w26_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w26_fourthpower_final;
integer tw_xy_w26_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w26_fourthpower_i = 1; tw_xy_w26_fourthpower_i <= 10; tw_xy_w26_fourthpower_i = tw_xy_w26_fourthpower_i + 1) begin
            tw_xy_w26_fourthpower_pipe[tw_xy_w26_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w26_fourthpower_pipe[1] <= tw_xy_w26_fourthpower;
        for (tw_xy_w26_fourthpower_i = 2; tw_xy_w26_fourthpower_i <= 10; tw_xy_w26_fourthpower_i = tw_xy_w26_fourthpower_i + 1) begin
            tw_xy_w26_fourthpower_pipe[tw_xy_w26_fourthpower_i] <= tw_xy_w26_fourthpower_pipe[tw_xy_w26_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w26_fourthpower_final = tw_xy_w26_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w27: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w27_pipe [1:30];
wire [`DW-1:0] tw_xy_w27_final;
integer tw_xy_w27_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w27_i = 1; tw_xy_w27_i <= 30; tw_xy_w27_i = tw_xy_w27_i + 1) begin
            tw_xy_w27_pipe[tw_xy_w27_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w27_pipe[1] <= tw_xy_w27;
        for (tw_xy_w27_i = 2; tw_xy_w27_i <= 30; tw_xy_w27_i = tw_xy_w27_i + 1) begin
            tw_xy_w27_pipe[tw_xy_w27_i] <= tw_xy_w27_pipe[tw_xy_w27_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w27_final = tw_xy_w27_pipe[30];

// ------------------------------
// tw_xy_w27_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w27_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w27_square_final;
integer tw_xy_w27_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w27_square_i = 1; tw_xy_w27_square_i <= 20; tw_xy_w27_square_i = tw_xy_w27_square_i + 1) begin
            tw_xy_w27_square_pipe[tw_xy_w27_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w27_square_pipe[1] <= tw_xy_w27_square;
        for (tw_xy_w27_square_i = 2; tw_xy_w27_square_i <= 20; tw_xy_w27_square_i = tw_xy_w27_square_i + 1) begin
            tw_xy_w27_square_pipe[tw_xy_w27_square_i] <= tw_xy_w27_square_pipe[tw_xy_w27_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w27_square_final = tw_xy_w27_square_pipe[20];

// ------------------------------
// tw_xy_w27_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w27_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w27_fourthpower_final;
integer tw_xy_w27_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w27_fourthpower_i = 1; tw_xy_w27_fourthpower_i <= 10; tw_xy_w27_fourthpower_i = tw_xy_w27_fourthpower_i + 1) begin
            tw_xy_w27_fourthpower_pipe[tw_xy_w27_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w27_fourthpower_pipe[1] <= tw_xy_w27_fourthpower;
        for (tw_xy_w27_fourthpower_i = 2; tw_xy_w27_fourthpower_i <= 10; tw_xy_w27_fourthpower_i = tw_xy_w27_fourthpower_i + 1) begin
            tw_xy_w27_fourthpower_pipe[tw_xy_w27_fourthpower_i] <= tw_xy_w27_fourthpower_pipe[tw_xy_w27_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w27_fourthpower_final = tw_xy_w27_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w28: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w28_pipe [1:30];
wire [`DW-1:0] tw_xy_w28_final;
integer tw_xy_w28_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w28_i = 1; tw_xy_w28_i <= 30; tw_xy_w28_i = tw_xy_w28_i + 1) begin
            tw_xy_w28_pipe[tw_xy_w28_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w28_pipe[1] <= tw_xy_w28;
        for (tw_xy_w28_i = 2; tw_xy_w28_i <= 30; tw_xy_w28_i = tw_xy_w28_i + 1) begin
            tw_xy_w28_pipe[tw_xy_w28_i] <= tw_xy_w28_pipe[tw_xy_w28_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w28_final = tw_xy_w28_pipe[30];

// ------------------------------
// tw_xy_w28_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w28_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w28_square_final;
integer tw_xy_w28_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w28_square_i = 1; tw_xy_w28_square_i <= 20; tw_xy_w28_square_i = tw_xy_w28_square_i + 1) begin
            tw_xy_w28_square_pipe[tw_xy_w28_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w28_square_pipe[1] <= tw_xy_w28_square;
        for (tw_xy_w28_square_i = 2; tw_xy_w28_square_i <= 20; tw_xy_w28_square_i = tw_xy_w28_square_i + 1) begin
            tw_xy_w28_square_pipe[tw_xy_w28_square_i] <= tw_xy_w28_square_pipe[tw_xy_w28_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w28_square_final = tw_xy_w28_square_pipe[20];

// ------------------------------
// tw_xy_w28_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w28_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w28_fourthpower_final;
integer tw_xy_w28_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w28_fourthpower_i = 1; tw_xy_w28_fourthpower_i <= 10; tw_xy_w28_fourthpower_i = tw_xy_w28_fourthpower_i + 1) begin
            tw_xy_w28_fourthpower_pipe[tw_xy_w28_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w28_fourthpower_pipe[1] <= tw_xy_w28_fourthpower;
        for (tw_xy_w28_fourthpower_i = 2; tw_xy_w28_fourthpower_i <= 10; tw_xy_w28_fourthpower_i = tw_xy_w28_fourthpower_i + 1) begin
            tw_xy_w28_fourthpower_pipe[tw_xy_w28_fourthpower_i] <= tw_xy_w28_fourthpower_pipe[tw_xy_w28_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w28_fourthpower_final = tw_xy_w28_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w29: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w29_pipe [1:30];
wire [`DW-1:0] tw_xy_w29_final;
integer tw_xy_w29_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w29_i = 1; tw_xy_w29_i <= 30; tw_xy_w29_i = tw_xy_w29_i + 1) begin
            tw_xy_w29_pipe[tw_xy_w29_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w29_pipe[1] <= tw_xy_w29;
        for (tw_xy_w29_i = 2; tw_xy_w29_i <= 30; tw_xy_w29_i = tw_xy_w29_i + 1) begin
            tw_xy_w29_pipe[tw_xy_w29_i] <= tw_xy_w29_pipe[tw_xy_w29_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w29_final = tw_xy_w29_pipe[30];

// ------------------------------
// tw_xy_w29_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w29_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w29_square_final;
integer tw_xy_w29_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w29_square_i = 1; tw_xy_w29_square_i <= 20; tw_xy_w29_square_i = tw_xy_w29_square_i + 1) begin
            tw_xy_w29_square_pipe[tw_xy_w29_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w29_square_pipe[1] <= tw_xy_w29_square;
        for (tw_xy_w29_square_i = 2; tw_xy_w29_square_i <= 20; tw_xy_w29_square_i = tw_xy_w29_square_i + 1) begin
            tw_xy_w29_square_pipe[tw_xy_w29_square_i] <= tw_xy_w29_square_pipe[tw_xy_w29_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w29_square_final = tw_xy_w29_square_pipe[20];

// ------------------------------
// tw_xy_w29_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w29_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w29_fourthpower_final;
integer tw_xy_w29_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w29_fourthpower_i = 1; tw_xy_w29_fourthpower_i <= 10; tw_xy_w29_fourthpower_i = tw_xy_w29_fourthpower_i + 1) begin
            tw_xy_w29_fourthpower_pipe[tw_xy_w29_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w29_fourthpower_pipe[1] <= tw_xy_w29_fourthpower;
        for (tw_xy_w29_fourthpower_i = 2; tw_xy_w29_fourthpower_i <= 10; tw_xy_w29_fourthpower_i = tw_xy_w29_fourthpower_i + 1) begin
            tw_xy_w29_fourthpower_pipe[tw_xy_w29_fourthpower_i] <= tw_xy_w29_fourthpower_pipe[tw_xy_w29_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w29_fourthpower_final = tw_xy_w29_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w30: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w30_pipe [1:30];
wire [`DW-1:0] tw_xy_w30_final;
integer tw_xy_w30_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w30_i = 1; tw_xy_w30_i <= 30; tw_xy_w30_i = tw_xy_w30_i + 1) begin
            tw_xy_w30_pipe[tw_xy_w30_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w30_pipe[1] <= tw_xy_w30;
        for (tw_xy_w30_i = 2; tw_xy_w30_i <= 30; tw_xy_w30_i = tw_xy_w30_i + 1) begin
            tw_xy_w30_pipe[tw_xy_w30_i] <= tw_xy_w30_pipe[tw_xy_w30_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w30_final = tw_xy_w30_pipe[30];

// ------------------------------
// tw_xy_w30_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w30_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w30_square_final;
integer tw_xy_w30_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w30_square_i = 1; tw_xy_w30_square_i <= 20; tw_xy_w30_square_i = tw_xy_w30_square_i + 1) begin
            tw_xy_w30_square_pipe[tw_xy_w30_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w30_square_pipe[1] <= tw_xy_w30_square;
        for (tw_xy_w30_square_i = 2; tw_xy_w30_square_i <= 20; tw_xy_w30_square_i = tw_xy_w30_square_i + 1) begin
            tw_xy_w30_square_pipe[tw_xy_w30_square_i] <= tw_xy_w30_square_pipe[tw_xy_w30_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w30_square_final = tw_xy_w30_square_pipe[20];

// ------------------------------
// tw_xy_w30_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w30_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w30_fourthpower_final;
integer tw_xy_w30_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w30_fourthpower_i = 1; tw_xy_w30_fourthpower_i <= 10; tw_xy_w30_fourthpower_i = tw_xy_w30_fourthpower_i + 1) begin
            tw_xy_w30_fourthpower_pipe[tw_xy_w30_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w30_fourthpower_pipe[1] <= tw_xy_w30_fourthpower;
        for (tw_xy_w30_fourthpower_i = 2; tw_xy_w30_fourthpower_i <= 10; tw_xy_w30_fourthpower_i = tw_xy_w30_fourthpower_i + 1) begin
            tw_xy_w30_fourthpower_pipe[tw_xy_w30_fourthpower_i] <= tw_xy_w30_fourthpower_pipe[tw_xy_w30_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w30_fourthpower_final = tw_xy_w30_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w31: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w31_pipe [1:30];
wire [`DW-1:0] tw_xy_w31_final;
integer tw_xy_w31_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w31_i = 1; tw_xy_w31_i <= 30; tw_xy_w31_i = tw_xy_w31_i + 1) begin
            tw_xy_w31_pipe[tw_xy_w31_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w31_pipe[1] <= tw_xy_w31;
        for (tw_xy_w31_i = 2; tw_xy_w31_i <= 30; tw_xy_w31_i = tw_xy_w31_i + 1) begin
            tw_xy_w31_pipe[tw_xy_w31_i] <= tw_xy_w31_pipe[tw_xy_w31_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w31_final = tw_xy_w31_pipe[30];

// ------------------------------
// tw_xy_w31_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w31_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w31_square_final;
integer tw_xy_w31_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w31_square_i = 1; tw_xy_w31_square_i <= 20; tw_xy_w31_square_i = tw_xy_w31_square_i + 1) begin
            tw_xy_w31_square_pipe[tw_xy_w31_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w31_square_pipe[1] <= tw_xy_w31_square;
        for (tw_xy_w31_square_i = 2; tw_xy_w31_square_i <= 20; tw_xy_w31_square_i = tw_xy_w31_square_i + 1) begin
            tw_xy_w31_square_pipe[tw_xy_w31_square_i] <= tw_xy_w31_square_pipe[tw_xy_w31_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w31_square_final = tw_xy_w31_square_pipe[20];

// ------------------------------
// tw_xy_w31_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w31_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w31_fourthpower_final;
integer tw_xy_w31_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w31_fourthpower_i = 1; tw_xy_w31_fourthpower_i <= 10; tw_xy_w31_fourthpower_i = tw_xy_w31_fourthpower_i + 1) begin
            tw_xy_w31_fourthpower_pipe[tw_xy_w31_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w31_fourthpower_pipe[1] <= tw_xy_w31_fourthpower;
        for (tw_xy_w31_fourthpower_i = 2; tw_xy_w31_fourthpower_i <= 10; tw_xy_w31_fourthpower_i = tw_xy_w31_fourthpower_i + 1) begin
            tw_xy_w31_fourthpower_pipe[tw_xy_w31_fourthpower_i] <= tw_xy_w31_fourthpower_pipe[tw_xy_w31_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w31_fourthpower_final = tw_xy_w31_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w32: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w32_pipe [1:30];
wire [`DW-1:0] tw_xy_w32_final;
integer tw_xy_w32_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w32_i = 1; tw_xy_w32_i <= 30; tw_xy_w32_i = tw_xy_w32_i + 1) begin
            tw_xy_w32_pipe[tw_xy_w32_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w32_pipe[1] <= tw_xy_w32;
        for (tw_xy_w32_i = 2; tw_xy_w32_i <= 30; tw_xy_w32_i = tw_xy_w32_i + 1) begin
            tw_xy_w32_pipe[tw_xy_w32_i] <= tw_xy_w32_pipe[tw_xy_w32_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w32_final = tw_xy_w32_pipe[30];

// ------------------------------
// tw_xy_w32_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w32_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w32_square_final;
integer tw_xy_w32_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w32_square_i = 1; tw_xy_w32_square_i <= 20; tw_xy_w32_square_i = tw_xy_w32_square_i + 1) begin
            tw_xy_w32_square_pipe[tw_xy_w32_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w32_square_pipe[1] <= tw_xy_w32_square;
        for (tw_xy_w32_square_i = 2; tw_xy_w32_square_i <= 20; tw_xy_w32_square_i = tw_xy_w32_square_i + 1) begin
            tw_xy_w32_square_pipe[tw_xy_w32_square_i] <= tw_xy_w32_square_pipe[tw_xy_w32_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w32_square_final = tw_xy_w32_square_pipe[20];

// ------------------------------
// tw_xy_w32_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w32_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w32_fourthpower_final;
integer tw_xy_w32_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w32_fourthpower_i = 1; tw_xy_w32_fourthpower_i <= 10; tw_xy_w32_fourthpower_i = tw_xy_w32_fourthpower_i + 1) begin
            tw_xy_w32_fourthpower_pipe[tw_xy_w32_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w32_fourthpower_pipe[1] <= tw_xy_w32_fourthpower;
        for (tw_xy_w32_fourthpower_i = 2; tw_xy_w32_fourthpower_i <= 10; tw_xy_w32_fourthpower_i = tw_xy_w32_fourthpower_i + 1) begin
            tw_xy_w32_fourthpower_pipe[tw_xy_w32_fourthpower_i] <= tw_xy_w32_fourthpower_pipe[tw_xy_w32_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w32_fourthpower_final = tw_xy_w32_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w33: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w33_pipe [1:30];
wire [`DW-1:0] tw_xy_w33_final;
integer tw_xy_w33_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w33_i = 1; tw_xy_w33_i <= 30; tw_xy_w33_i = tw_xy_w33_i + 1) begin
            tw_xy_w33_pipe[tw_xy_w33_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w33_pipe[1] <= tw_xy_w33;
        for (tw_xy_w33_i = 2; tw_xy_w33_i <= 30; tw_xy_w33_i = tw_xy_w33_i + 1) begin
            tw_xy_w33_pipe[tw_xy_w33_i] <= tw_xy_w33_pipe[tw_xy_w33_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w33_final = tw_xy_w33_pipe[30];

// ------------------------------
// tw_xy_w33_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w33_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w33_square_final;
integer tw_xy_w33_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w33_square_i = 1; tw_xy_w33_square_i <= 20; tw_xy_w33_square_i = tw_xy_w33_square_i + 1) begin
            tw_xy_w33_square_pipe[tw_xy_w33_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w33_square_pipe[1] <= tw_xy_w33_square;
        for (tw_xy_w33_square_i = 2; tw_xy_w33_square_i <= 20; tw_xy_w33_square_i = tw_xy_w33_square_i + 1) begin
            tw_xy_w33_square_pipe[tw_xy_w33_square_i] <= tw_xy_w33_square_pipe[tw_xy_w33_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w33_square_final = tw_xy_w33_square_pipe[20];

// ------------------------------
// tw_xy_w33_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w33_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w33_fourthpower_final;
integer tw_xy_w33_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w33_fourthpower_i = 1; tw_xy_w33_fourthpower_i <= 10; tw_xy_w33_fourthpower_i = tw_xy_w33_fourthpower_i + 1) begin
            tw_xy_w33_fourthpower_pipe[tw_xy_w33_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w33_fourthpower_pipe[1] <= tw_xy_w33_fourthpower;
        for (tw_xy_w33_fourthpower_i = 2; tw_xy_w33_fourthpower_i <= 10; tw_xy_w33_fourthpower_i = tw_xy_w33_fourthpower_i + 1) begin
            tw_xy_w33_fourthpower_pipe[tw_xy_w33_fourthpower_i] <= tw_xy_w33_fourthpower_pipe[tw_xy_w33_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w33_fourthpower_final = tw_xy_w33_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w34: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w34_pipe [1:30];
wire [`DW-1:0] tw_xy_w34_final;
integer tw_xy_w34_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w34_i = 1; tw_xy_w34_i <= 30; tw_xy_w34_i = tw_xy_w34_i + 1) begin
            tw_xy_w34_pipe[tw_xy_w34_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w34_pipe[1] <= tw_xy_w34;
        for (tw_xy_w34_i = 2; tw_xy_w34_i <= 30; tw_xy_w34_i = tw_xy_w34_i + 1) begin
            tw_xy_w34_pipe[tw_xy_w34_i] <= tw_xy_w34_pipe[tw_xy_w34_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w34_final = tw_xy_w34_pipe[30];

// ------------------------------
// tw_xy_w34_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w34_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w34_square_final;
integer tw_xy_w34_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w34_square_i = 1; tw_xy_w34_square_i <= 20; tw_xy_w34_square_i = tw_xy_w34_square_i + 1) begin
            tw_xy_w34_square_pipe[tw_xy_w34_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w34_square_pipe[1] <= tw_xy_w34_square;
        for (tw_xy_w34_square_i = 2; tw_xy_w34_square_i <= 20; tw_xy_w34_square_i = tw_xy_w34_square_i + 1) begin
            tw_xy_w34_square_pipe[tw_xy_w34_square_i] <= tw_xy_w34_square_pipe[tw_xy_w34_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w34_square_final = tw_xy_w34_square_pipe[20];

// ------------------------------
// tw_xy_w34_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w34_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w34_fourthpower_final;
integer tw_xy_w34_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w34_fourthpower_i = 1; tw_xy_w34_fourthpower_i <= 10; tw_xy_w34_fourthpower_i = tw_xy_w34_fourthpower_i + 1) begin
            tw_xy_w34_fourthpower_pipe[tw_xy_w34_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w34_fourthpower_pipe[1] <= tw_xy_w34_fourthpower;
        for (tw_xy_w34_fourthpower_i = 2; tw_xy_w34_fourthpower_i <= 10; tw_xy_w34_fourthpower_i = tw_xy_w34_fourthpower_i + 1) begin
            tw_xy_w34_fourthpower_pipe[tw_xy_w34_fourthpower_i] <= tw_xy_w34_fourthpower_pipe[tw_xy_w34_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w34_fourthpower_final = tw_xy_w34_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w35: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w35_pipe [1:30];
wire [`DW-1:0] tw_xy_w35_final;
integer tw_xy_w35_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w35_i = 1; tw_xy_w35_i <= 30; tw_xy_w35_i = tw_xy_w35_i + 1) begin
            tw_xy_w35_pipe[tw_xy_w35_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w35_pipe[1] <= tw_xy_w35;
        for (tw_xy_w35_i = 2; tw_xy_w35_i <= 30; tw_xy_w35_i = tw_xy_w35_i + 1) begin
            tw_xy_w35_pipe[tw_xy_w35_i] <= tw_xy_w35_pipe[tw_xy_w35_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w35_final = tw_xy_w35_pipe[30];

// ------------------------------
// tw_xy_w35_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w35_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w35_square_final;
integer tw_xy_w35_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w35_square_i = 1; tw_xy_w35_square_i <= 20; tw_xy_w35_square_i = tw_xy_w35_square_i + 1) begin
            tw_xy_w35_square_pipe[tw_xy_w35_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w35_square_pipe[1] <= tw_xy_w35_square;
        for (tw_xy_w35_square_i = 2; tw_xy_w35_square_i <= 20; tw_xy_w35_square_i = tw_xy_w35_square_i + 1) begin
            tw_xy_w35_square_pipe[tw_xy_w35_square_i] <= tw_xy_w35_square_pipe[tw_xy_w35_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w35_square_final = tw_xy_w35_square_pipe[20];

// ------------------------------
// tw_xy_w35_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w35_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w35_fourthpower_final;
integer tw_xy_w35_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w35_fourthpower_i = 1; tw_xy_w35_fourthpower_i <= 10; tw_xy_w35_fourthpower_i = tw_xy_w35_fourthpower_i + 1) begin
            tw_xy_w35_fourthpower_pipe[tw_xy_w35_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w35_fourthpower_pipe[1] <= tw_xy_w35_fourthpower;
        for (tw_xy_w35_fourthpower_i = 2; tw_xy_w35_fourthpower_i <= 10; tw_xy_w35_fourthpower_i = tw_xy_w35_fourthpower_i + 1) begin
            tw_xy_w35_fourthpower_pipe[tw_xy_w35_fourthpower_i] <= tw_xy_w35_fourthpower_pipe[tw_xy_w35_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w35_fourthpower_final = tw_xy_w35_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w36: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w36_pipe [1:30];
wire [`DW-1:0] tw_xy_w36_final;
integer tw_xy_w36_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w36_i = 1; tw_xy_w36_i <= 30; tw_xy_w36_i = tw_xy_w36_i + 1) begin
            tw_xy_w36_pipe[tw_xy_w36_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w36_pipe[1] <= tw_xy_w36;
        for (tw_xy_w36_i = 2; tw_xy_w36_i <= 30; tw_xy_w36_i = tw_xy_w36_i + 1) begin
            tw_xy_w36_pipe[tw_xy_w36_i] <= tw_xy_w36_pipe[tw_xy_w36_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w36_final = tw_xy_w36_pipe[30];

// ------------------------------
// tw_xy_w36_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w36_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w36_square_final;
integer tw_xy_w36_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w36_square_i = 1; tw_xy_w36_square_i <= 20; tw_xy_w36_square_i = tw_xy_w36_square_i + 1) begin
            tw_xy_w36_square_pipe[tw_xy_w36_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w36_square_pipe[1] <= tw_xy_w36_square;
        for (tw_xy_w36_square_i = 2; tw_xy_w36_square_i <= 20; tw_xy_w36_square_i = tw_xy_w36_square_i + 1) begin
            tw_xy_w36_square_pipe[tw_xy_w36_square_i] <= tw_xy_w36_square_pipe[tw_xy_w36_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w36_square_final = tw_xy_w36_square_pipe[20];

// ------------------------------
// tw_xy_w36_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w36_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w36_fourthpower_final;
integer tw_xy_w36_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w36_fourthpower_i = 1; tw_xy_w36_fourthpower_i <= 10; tw_xy_w36_fourthpower_i = tw_xy_w36_fourthpower_i + 1) begin
            tw_xy_w36_fourthpower_pipe[tw_xy_w36_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w36_fourthpower_pipe[1] <= tw_xy_w36_fourthpower;
        for (tw_xy_w36_fourthpower_i = 2; tw_xy_w36_fourthpower_i <= 10; tw_xy_w36_fourthpower_i = tw_xy_w36_fourthpower_i + 1) begin
            tw_xy_w36_fourthpower_pipe[tw_xy_w36_fourthpower_i] <= tw_xy_w36_fourthpower_pipe[tw_xy_w36_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w36_fourthpower_final = tw_xy_w36_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w37: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w37_pipe [1:30];
wire [`DW-1:0] tw_xy_w37_final;
integer tw_xy_w37_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w37_i = 1; tw_xy_w37_i <= 30; tw_xy_w37_i = tw_xy_w37_i + 1) begin
            tw_xy_w37_pipe[tw_xy_w37_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w37_pipe[1] <= tw_xy_w37;
        for (tw_xy_w37_i = 2; tw_xy_w37_i <= 30; tw_xy_w37_i = tw_xy_w37_i + 1) begin
            tw_xy_w37_pipe[tw_xy_w37_i] <= tw_xy_w37_pipe[tw_xy_w37_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w37_final = tw_xy_w37_pipe[30];

// ------------------------------
// tw_xy_w37_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w37_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w37_square_final;
integer tw_xy_w37_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w37_square_i = 1; tw_xy_w37_square_i <= 20; tw_xy_w37_square_i = tw_xy_w37_square_i + 1) begin
            tw_xy_w37_square_pipe[tw_xy_w37_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w37_square_pipe[1] <= tw_xy_w37_square;
        for (tw_xy_w37_square_i = 2; tw_xy_w37_square_i <= 20; tw_xy_w37_square_i = tw_xy_w37_square_i + 1) begin
            tw_xy_w37_square_pipe[tw_xy_w37_square_i] <= tw_xy_w37_square_pipe[tw_xy_w37_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w37_square_final = tw_xy_w37_square_pipe[20];

// ------------------------------
// tw_xy_w37_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w37_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w37_fourthpower_final;
integer tw_xy_w37_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w37_fourthpower_i = 1; tw_xy_w37_fourthpower_i <= 10; tw_xy_w37_fourthpower_i = tw_xy_w37_fourthpower_i + 1) begin
            tw_xy_w37_fourthpower_pipe[tw_xy_w37_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w37_fourthpower_pipe[1] <= tw_xy_w37_fourthpower;
        for (tw_xy_w37_fourthpower_i = 2; tw_xy_w37_fourthpower_i <= 10; tw_xy_w37_fourthpower_i = tw_xy_w37_fourthpower_i + 1) begin
            tw_xy_w37_fourthpower_pipe[tw_xy_w37_fourthpower_i] <= tw_xy_w37_fourthpower_pipe[tw_xy_w37_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w37_fourthpower_final = tw_xy_w37_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w38: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w38_pipe [1:30];
wire [`DW-1:0] tw_xy_w38_final;
integer tw_xy_w38_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w38_i = 1; tw_xy_w38_i <= 30; tw_xy_w38_i = tw_xy_w38_i + 1) begin
            tw_xy_w38_pipe[tw_xy_w38_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w38_pipe[1] <= tw_xy_w38;
        for (tw_xy_w38_i = 2; tw_xy_w38_i <= 30; tw_xy_w38_i = tw_xy_w38_i + 1) begin
            tw_xy_w38_pipe[tw_xy_w38_i] <= tw_xy_w38_pipe[tw_xy_w38_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w38_final = tw_xy_w38_pipe[30];

// ------------------------------
// tw_xy_w38_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w38_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w38_square_final;
integer tw_xy_w38_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w38_square_i = 1; tw_xy_w38_square_i <= 20; tw_xy_w38_square_i = tw_xy_w38_square_i + 1) begin
            tw_xy_w38_square_pipe[tw_xy_w38_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w38_square_pipe[1] <= tw_xy_w38_square;
        for (tw_xy_w38_square_i = 2; tw_xy_w38_square_i <= 20; tw_xy_w38_square_i = tw_xy_w38_square_i + 1) begin
            tw_xy_w38_square_pipe[tw_xy_w38_square_i] <= tw_xy_w38_square_pipe[tw_xy_w38_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w38_square_final = tw_xy_w38_square_pipe[20];

// ------------------------------
// tw_xy_w38_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w38_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w38_fourthpower_final;
integer tw_xy_w38_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w38_fourthpower_i = 1; tw_xy_w38_fourthpower_i <= 10; tw_xy_w38_fourthpower_i = tw_xy_w38_fourthpower_i + 1) begin
            tw_xy_w38_fourthpower_pipe[tw_xy_w38_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w38_fourthpower_pipe[1] <= tw_xy_w38_fourthpower;
        for (tw_xy_w38_fourthpower_i = 2; tw_xy_w38_fourthpower_i <= 10; tw_xy_w38_fourthpower_i = tw_xy_w38_fourthpower_i + 1) begin
            tw_xy_w38_fourthpower_pipe[tw_xy_w38_fourthpower_i] <= tw_xy_w38_fourthpower_pipe[tw_xy_w38_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w38_fourthpower_final = tw_xy_w38_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w39: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w39_pipe [1:30];
wire [`DW-1:0] tw_xy_w39_final;
integer tw_xy_w39_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w39_i = 1; tw_xy_w39_i <= 30; tw_xy_w39_i = tw_xy_w39_i + 1) begin
            tw_xy_w39_pipe[tw_xy_w39_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w39_pipe[1] <= tw_xy_w39;
        for (tw_xy_w39_i = 2; tw_xy_w39_i <= 30; tw_xy_w39_i = tw_xy_w39_i + 1) begin
            tw_xy_w39_pipe[tw_xy_w39_i] <= tw_xy_w39_pipe[tw_xy_w39_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w39_final = tw_xy_w39_pipe[30];

// ------------------------------
// tw_xy_w39_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w39_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w39_square_final;
integer tw_xy_w39_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w39_square_i = 1; tw_xy_w39_square_i <= 20; tw_xy_w39_square_i = tw_xy_w39_square_i + 1) begin
            tw_xy_w39_square_pipe[tw_xy_w39_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w39_square_pipe[1] <= tw_xy_w39_square;
        for (tw_xy_w39_square_i = 2; tw_xy_w39_square_i <= 20; tw_xy_w39_square_i = tw_xy_w39_square_i + 1) begin
            tw_xy_w39_square_pipe[tw_xy_w39_square_i] <= tw_xy_w39_square_pipe[tw_xy_w39_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w39_square_final = tw_xy_w39_square_pipe[20];

// ------------------------------
// tw_xy_w39_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w39_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w39_fourthpower_final;
integer tw_xy_w39_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w39_fourthpower_i = 1; tw_xy_w39_fourthpower_i <= 10; tw_xy_w39_fourthpower_i = tw_xy_w39_fourthpower_i + 1) begin
            tw_xy_w39_fourthpower_pipe[tw_xy_w39_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w39_fourthpower_pipe[1] <= tw_xy_w39_fourthpower;
        for (tw_xy_w39_fourthpower_i = 2; tw_xy_w39_fourthpower_i <= 10; tw_xy_w39_fourthpower_i = tw_xy_w39_fourthpower_i + 1) begin
            tw_xy_w39_fourthpower_pipe[tw_xy_w39_fourthpower_i] <= tw_xy_w39_fourthpower_pipe[tw_xy_w39_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w39_fourthpower_final = tw_xy_w39_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w40: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w40_pipe [1:30];
wire [`DW-1:0] tw_xy_w40_final;
integer tw_xy_w40_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w40_i = 1; tw_xy_w40_i <= 30; tw_xy_w40_i = tw_xy_w40_i + 1) begin
            tw_xy_w40_pipe[tw_xy_w40_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w40_pipe[1] <= tw_xy_w40;
        for (tw_xy_w40_i = 2; tw_xy_w40_i <= 30; tw_xy_w40_i = tw_xy_w40_i + 1) begin
            tw_xy_w40_pipe[tw_xy_w40_i] <= tw_xy_w40_pipe[tw_xy_w40_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w40_final = tw_xy_w40_pipe[30];

// ------------------------------
// tw_xy_w40_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w40_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w40_square_final;
integer tw_xy_w40_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w40_square_i = 1; tw_xy_w40_square_i <= 20; tw_xy_w40_square_i = tw_xy_w40_square_i + 1) begin
            tw_xy_w40_square_pipe[tw_xy_w40_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w40_square_pipe[1] <= tw_xy_w40_square;
        for (tw_xy_w40_square_i = 2; tw_xy_w40_square_i <= 20; tw_xy_w40_square_i = tw_xy_w40_square_i + 1) begin
            tw_xy_w40_square_pipe[tw_xy_w40_square_i] <= tw_xy_w40_square_pipe[tw_xy_w40_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w40_square_final = tw_xy_w40_square_pipe[20];

// ------------------------------
// tw_xy_w40_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w40_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w40_fourthpower_final;
integer tw_xy_w40_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w40_fourthpower_i = 1; tw_xy_w40_fourthpower_i <= 10; tw_xy_w40_fourthpower_i = tw_xy_w40_fourthpower_i + 1) begin
            tw_xy_w40_fourthpower_pipe[tw_xy_w40_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w40_fourthpower_pipe[1] <= tw_xy_w40_fourthpower;
        for (tw_xy_w40_fourthpower_i = 2; tw_xy_w40_fourthpower_i <= 10; tw_xy_w40_fourthpower_i = tw_xy_w40_fourthpower_i + 1) begin
            tw_xy_w40_fourthpower_pipe[tw_xy_w40_fourthpower_i] <= tw_xy_w40_fourthpower_pipe[tw_xy_w40_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w40_fourthpower_final = tw_xy_w40_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w41: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w41_pipe [1:30];
wire [`DW-1:0] tw_xy_w41_final;
integer tw_xy_w41_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w41_i = 1; tw_xy_w41_i <= 30; tw_xy_w41_i = tw_xy_w41_i + 1) begin
            tw_xy_w41_pipe[tw_xy_w41_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w41_pipe[1] <= tw_xy_w41;
        for (tw_xy_w41_i = 2; tw_xy_w41_i <= 30; tw_xy_w41_i = tw_xy_w41_i + 1) begin
            tw_xy_w41_pipe[tw_xy_w41_i] <= tw_xy_w41_pipe[tw_xy_w41_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w41_final = tw_xy_w41_pipe[30];

// ------------------------------
// tw_xy_w41_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w41_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w41_square_final;
integer tw_xy_w41_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w41_square_i = 1; tw_xy_w41_square_i <= 20; tw_xy_w41_square_i = tw_xy_w41_square_i + 1) begin
            tw_xy_w41_square_pipe[tw_xy_w41_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w41_square_pipe[1] <= tw_xy_w41_square;
        for (tw_xy_w41_square_i = 2; tw_xy_w41_square_i <= 20; tw_xy_w41_square_i = tw_xy_w41_square_i + 1) begin
            tw_xy_w41_square_pipe[tw_xy_w41_square_i] <= tw_xy_w41_square_pipe[tw_xy_w41_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w41_square_final = tw_xy_w41_square_pipe[20];

// ------------------------------
// tw_xy_w41_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w41_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w41_fourthpower_final;
integer tw_xy_w41_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w41_fourthpower_i = 1; tw_xy_w41_fourthpower_i <= 10; tw_xy_w41_fourthpower_i = tw_xy_w41_fourthpower_i + 1) begin
            tw_xy_w41_fourthpower_pipe[tw_xy_w41_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w41_fourthpower_pipe[1] <= tw_xy_w41_fourthpower;
        for (tw_xy_w41_fourthpower_i = 2; tw_xy_w41_fourthpower_i <= 10; tw_xy_w41_fourthpower_i = tw_xy_w41_fourthpower_i + 1) begin
            tw_xy_w41_fourthpower_pipe[tw_xy_w41_fourthpower_i] <= tw_xy_w41_fourthpower_pipe[tw_xy_w41_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w41_fourthpower_final = tw_xy_w41_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w42: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w42_pipe [1:30];
wire [`DW-1:0] tw_xy_w42_final;
integer tw_xy_w42_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w42_i = 1; tw_xy_w42_i <= 30; tw_xy_w42_i = tw_xy_w42_i + 1) begin
            tw_xy_w42_pipe[tw_xy_w42_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w42_pipe[1] <= tw_xy_w42;
        for (tw_xy_w42_i = 2; tw_xy_w42_i <= 30; tw_xy_w42_i = tw_xy_w42_i + 1) begin
            tw_xy_w42_pipe[tw_xy_w42_i] <= tw_xy_w42_pipe[tw_xy_w42_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w42_final = tw_xy_w42_pipe[30];

// ------------------------------
// tw_xy_w42_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w42_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w42_square_final;
integer tw_xy_w42_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w42_square_i = 1; tw_xy_w42_square_i <= 20; tw_xy_w42_square_i = tw_xy_w42_square_i + 1) begin
            tw_xy_w42_square_pipe[tw_xy_w42_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w42_square_pipe[1] <= tw_xy_w42_square;
        for (tw_xy_w42_square_i = 2; tw_xy_w42_square_i <= 20; tw_xy_w42_square_i = tw_xy_w42_square_i + 1) begin
            tw_xy_w42_square_pipe[tw_xy_w42_square_i] <= tw_xy_w42_square_pipe[tw_xy_w42_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w42_square_final = tw_xy_w42_square_pipe[20];

// ------------------------------
// tw_xy_w42_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w42_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w42_fourthpower_final;
integer tw_xy_w42_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w42_fourthpower_i = 1; tw_xy_w42_fourthpower_i <= 10; tw_xy_w42_fourthpower_i = tw_xy_w42_fourthpower_i + 1) begin
            tw_xy_w42_fourthpower_pipe[tw_xy_w42_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w42_fourthpower_pipe[1] <= tw_xy_w42_fourthpower;
        for (tw_xy_w42_fourthpower_i = 2; tw_xy_w42_fourthpower_i <= 10; tw_xy_w42_fourthpower_i = tw_xy_w42_fourthpower_i + 1) begin
            tw_xy_w42_fourthpower_pipe[tw_xy_w42_fourthpower_i] <= tw_xy_w42_fourthpower_pipe[tw_xy_w42_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w42_fourthpower_final = tw_xy_w42_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w43: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w43_pipe [1:30];
wire [`DW-1:0] tw_xy_w43_final;
integer tw_xy_w43_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w43_i = 1; tw_xy_w43_i <= 30; tw_xy_w43_i = tw_xy_w43_i + 1) begin
            tw_xy_w43_pipe[tw_xy_w43_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w43_pipe[1] <= tw_xy_w43;
        for (tw_xy_w43_i = 2; tw_xy_w43_i <= 30; tw_xy_w43_i = tw_xy_w43_i + 1) begin
            tw_xy_w43_pipe[tw_xy_w43_i] <= tw_xy_w43_pipe[tw_xy_w43_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w43_final = tw_xy_w43_pipe[30];

// ------------------------------
// tw_xy_w43_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w43_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w43_square_final;
integer tw_xy_w43_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w43_square_i = 1; tw_xy_w43_square_i <= 20; tw_xy_w43_square_i = tw_xy_w43_square_i + 1) begin
            tw_xy_w43_square_pipe[tw_xy_w43_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w43_square_pipe[1] <= tw_xy_w43_square;
        for (tw_xy_w43_square_i = 2; tw_xy_w43_square_i <= 20; tw_xy_w43_square_i = tw_xy_w43_square_i + 1) begin
            tw_xy_w43_square_pipe[tw_xy_w43_square_i] <= tw_xy_w43_square_pipe[tw_xy_w43_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w43_square_final = tw_xy_w43_square_pipe[20];

// ------------------------------
// tw_xy_w43_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w43_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w43_fourthpower_final;
integer tw_xy_w43_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w43_fourthpower_i = 1; tw_xy_w43_fourthpower_i <= 10; tw_xy_w43_fourthpower_i = tw_xy_w43_fourthpower_i + 1) begin
            tw_xy_w43_fourthpower_pipe[tw_xy_w43_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w43_fourthpower_pipe[1] <= tw_xy_w43_fourthpower;
        for (tw_xy_w43_fourthpower_i = 2; tw_xy_w43_fourthpower_i <= 10; tw_xy_w43_fourthpower_i = tw_xy_w43_fourthpower_i + 1) begin
            tw_xy_w43_fourthpower_pipe[tw_xy_w43_fourthpower_i] <= tw_xy_w43_fourthpower_pipe[tw_xy_w43_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w43_fourthpower_final = tw_xy_w43_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w44: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w44_pipe [1:30];
wire [`DW-1:0] tw_xy_w44_final;
integer tw_xy_w44_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w44_i = 1; tw_xy_w44_i <= 30; tw_xy_w44_i = tw_xy_w44_i + 1) begin
            tw_xy_w44_pipe[tw_xy_w44_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w44_pipe[1] <= tw_xy_w44;
        for (tw_xy_w44_i = 2; tw_xy_w44_i <= 30; tw_xy_w44_i = tw_xy_w44_i + 1) begin
            tw_xy_w44_pipe[tw_xy_w44_i] <= tw_xy_w44_pipe[tw_xy_w44_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w44_final = tw_xy_w44_pipe[30];

// ------------------------------
// tw_xy_w44_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w44_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w44_square_final;
integer tw_xy_w44_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w44_square_i = 1; tw_xy_w44_square_i <= 20; tw_xy_w44_square_i = tw_xy_w44_square_i + 1) begin
            tw_xy_w44_square_pipe[tw_xy_w44_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w44_square_pipe[1] <= tw_xy_w44_square;
        for (tw_xy_w44_square_i = 2; tw_xy_w44_square_i <= 20; tw_xy_w44_square_i = tw_xy_w44_square_i + 1) begin
            tw_xy_w44_square_pipe[tw_xy_w44_square_i] <= tw_xy_w44_square_pipe[tw_xy_w44_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w44_square_final = tw_xy_w44_square_pipe[20];

// ------------------------------
// tw_xy_w44_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w44_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w44_fourthpower_final;
integer tw_xy_w44_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w44_fourthpower_i = 1; tw_xy_w44_fourthpower_i <= 10; tw_xy_w44_fourthpower_i = tw_xy_w44_fourthpower_i + 1) begin
            tw_xy_w44_fourthpower_pipe[tw_xy_w44_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w44_fourthpower_pipe[1] <= tw_xy_w44_fourthpower;
        for (tw_xy_w44_fourthpower_i = 2; tw_xy_w44_fourthpower_i <= 10; tw_xy_w44_fourthpower_i = tw_xy_w44_fourthpower_i + 1) begin
            tw_xy_w44_fourthpower_pipe[tw_xy_w44_fourthpower_i] <= tw_xy_w44_fourthpower_pipe[tw_xy_w44_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w44_fourthpower_final = tw_xy_w44_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w45: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w45_pipe [1:30];
wire [`DW-1:0] tw_xy_w45_final;
integer tw_xy_w45_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w45_i = 1; tw_xy_w45_i <= 30; tw_xy_w45_i = tw_xy_w45_i + 1) begin
            tw_xy_w45_pipe[tw_xy_w45_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w45_pipe[1] <= tw_xy_w45;
        for (tw_xy_w45_i = 2; tw_xy_w45_i <= 30; tw_xy_w45_i = tw_xy_w45_i + 1) begin
            tw_xy_w45_pipe[tw_xy_w45_i] <= tw_xy_w45_pipe[tw_xy_w45_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w45_final = tw_xy_w45_pipe[30];

// ------------------------------
// tw_xy_w45_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w45_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w45_square_final;
integer tw_xy_w45_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w45_square_i = 1; tw_xy_w45_square_i <= 20; tw_xy_w45_square_i = tw_xy_w45_square_i + 1) begin
            tw_xy_w45_square_pipe[tw_xy_w45_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w45_square_pipe[1] <= tw_xy_w45_square;
        for (tw_xy_w45_square_i = 2; tw_xy_w45_square_i <= 20; tw_xy_w45_square_i = tw_xy_w45_square_i + 1) begin
            tw_xy_w45_square_pipe[tw_xy_w45_square_i] <= tw_xy_w45_square_pipe[tw_xy_w45_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w45_square_final = tw_xy_w45_square_pipe[20];

// ------------------------------
// tw_xy_w45_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w45_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w45_fourthpower_final;
integer tw_xy_w45_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w45_fourthpower_i = 1; tw_xy_w45_fourthpower_i <= 10; tw_xy_w45_fourthpower_i = tw_xy_w45_fourthpower_i + 1) begin
            tw_xy_w45_fourthpower_pipe[tw_xy_w45_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w45_fourthpower_pipe[1] <= tw_xy_w45_fourthpower;
        for (tw_xy_w45_fourthpower_i = 2; tw_xy_w45_fourthpower_i <= 10; tw_xy_w45_fourthpower_i = tw_xy_w45_fourthpower_i + 1) begin
            tw_xy_w45_fourthpower_pipe[tw_xy_w45_fourthpower_i] <= tw_xy_w45_fourthpower_pipe[tw_xy_w45_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w45_fourthpower_final = tw_xy_w45_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w46: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w46_pipe [1:30];
wire [`DW-1:0] tw_xy_w46_final;
integer tw_xy_w46_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w46_i = 1; tw_xy_w46_i <= 30; tw_xy_w46_i = tw_xy_w46_i + 1) begin
            tw_xy_w46_pipe[tw_xy_w46_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w46_pipe[1] <= tw_xy_w46;
        for (tw_xy_w46_i = 2; tw_xy_w46_i <= 30; tw_xy_w46_i = tw_xy_w46_i + 1) begin
            tw_xy_w46_pipe[tw_xy_w46_i] <= tw_xy_w46_pipe[tw_xy_w46_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w46_final = tw_xy_w46_pipe[30];

// ------------------------------
// tw_xy_w46_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w46_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w46_square_final;
integer tw_xy_w46_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w46_square_i = 1; tw_xy_w46_square_i <= 20; tw_xy_w46_square_i = tw_xy_w46_square_i + 1) begin
            tw_xy_w46_square_pipe[tw_xy_w46_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w46_square_pipe[1] <= tw_xy_w46_square;
        for (tw_xy_w46_square_i = 2; tw_xy_w46_square_i <= 20; tw_xy_w46_square_i = tw_xy_w46_square_i + 1) begin
            tw_xy_w46_square_pipe[tw_xy_w46_square_i] <= tw_xy_w46_square_pipe[tw_xy_w46_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w46_square_final = tw_xy_w46_square_pipe[20];

// ------------------------------
// tw_xy_w46_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w46_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w46_fourthpower_final;
integer tw_xy_w46_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w46_fourthpower_i = 1; tw_xy_w46_fourthpower_i <= 10; tw_xy_w46_fourthpower_i = tw_xy_w46_fourthpower_i + 1) begin
            tw_xy_w46_fourthpower_pipe[tw_xy_w46_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w46_fourthpower_pipe[1] <= tw_xy_w46_fourthpower;
        for (tw_xy_w46_fourthpower_i = 2; tw_xy_w46_fourthpower_i <= 10; tw_xy_w46_fourthpower_i = tw_xy_w46_fourthpower_i + 1) begin
            tw_xy_w46_fourthpower_pipe[tw_xy_w46_fourthpower_i] <= tw_xy_w46_fourthpower_pipe[tw_xy_w46_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w46_fourthpower_final = tw_xy_w46_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w47: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w47_pipe [1:30];
wire [`DW-1:0] tw_xy_w47_final;
integer tw_xy_w47_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w47_i = 1; tw_xy_w47_i <= 30; tw_xy_w47_i = tw_xy_w47_i + 1) begin
            tw_xy_w47_pipe[tw_xy_w47_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w47_pipe[1] <= tw_xy_w47;
        for (tw_xy_w47_i = 2; tw_xy_w47_i <= 30; tw_xy_w47_i = tw_xy_w47_i + 1) begin
            tw_xy_w47_pipe[tw_xy_w47_i] <= tw_xy_w47_pipe[tw_xy_w47_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w47_final = tw_xy_w47_pipe[30];

// ------------------------------
// tw_xy_w47_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w47_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w47_square_final;
integer tw_xy_w47_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w47_square_i = 1; tw_xy_w47_square_i <= 20; tw_xy_w47_square_i = tw_xy_w47_square_i + 1) begin
            tw_xy_w47_square_pipe[tw_xy_w47_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w47_square_pipe[1] <= tw_xy_w47_square;
        for (tw_xy_w47_square_i = 2; tw_xy_w47_square_i <= 20; tw_xy_w47_square_i = tw_xy_w47_square_i + 1) begin
            tw_xy_w47_square_pipe[tw_xy_w47_square_i] <= tw_xy_w47_square_pipe[tw_xy_w47_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w47_square_final = tw_xy_w47_square_pipe[20];

// ------------------------------
// tw_xy_w47_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w47_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w47_fourthpower_final;
integer tw_xy_w47_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w47_fourthpower_i = 1; tw_xy_w47_fourthpower_i <= 10; tw_xy_w47_fourthpower_i = tw_xy_w47_fourthpower_i + 1) begin
            tw_xy_w47_fourthpower_pipe[tw_xy_w47_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w47_fourthpower_pipe[1] <= tw_xy_w47_fourthpower;
        for (tw_xy_w47_fourthpower_i = 2; tw_xy_w47_fourthpower_i <= 10; tw_xy_w47_fourthpower_i = tw_xy_w47_fourthpower_i + 1) begin
            tw_xy_w47_fourthpower_pipe[tw_xy_w47_fourthpower_i] <= tw_xy_w47_fourthpower_pipe[tw_xy_w47_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w47_fourthpower_final = tw_xy_w47_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w48: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w48_pipe [1:30];
wire [`DW-1:0] tw_xy_w48_final;
integer tw_xy_w48_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w48_i = 1; tw_xy_w48_i <= 30; tw_xy_w48_i = tw_xy_w48_i + 1) begin
            tw_xy_w48_pipe[tw_xy_w48_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w48_pipe[1] <= tw_xy_w48;
        for (tw_xy_w48_i = 2; tw_xy_w48_i <= 30; tw_xy_w48_i = tw_xy_w48_i + 1) begin
            tw_xy_w48_pipe[tw_xy_w48_i] <= tw_xy_w48_pipe[tw_xy_w48_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w48_final = tw_xy_w48_pipe[30];

// ------------------------------
// tw_xy_w48_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w48_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w48_square_final;
integer tw_xy_w48_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w48_square_i = 1; tw_xy_w48_square_i <= 20; tw_xy_w48_square_i = tw_xy_w48_square_i + 1) begin
            tw_xy_w48_square_pipe[tw_xy_w48_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w48_square_pipe[1] <= tw_xy_w48_square;
        for (tw_xy_w48_square_i = 2; tw_xy_w48_square_i <= 20; tw_xy_w48_square_i = tw_xy_w48_square_i + 1) begin
            tw_xy_w48_square_pipe[tw_xy_w48_square_i] <= tw_xy_w48_square_pipe[tw_xy_w48_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w48_square_final = tw_xy_w48_square_pipe[20];

// ------------------------------
// tw_xy_w48_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w48_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w48_fourthpower_final;
integer tw_xy_w48_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w48_fourthpower_i = 1; tw_xy_w48_fourthpower_i <= 10; tw_xy_w48_fourthpower_i = tw_xy_w48_fourthpower_i + 1) begin
            tw_xy_w48_fourthpower_pipe[tw_xy_w48_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w48_fourthpower_pipe[1] <= tw_xy_w48_fourthpower;
        for (tw_xy_w48_fourthpower_i = 2; tw_xy_w48_fourthpower_i <= 10; tw_xy_w48_fourthpower_i = tw_xy_w48_fourthpower_i + 1) begin
            tw_xy_w48_fourthpower_pipe[tw_xy_w48_fourthpower_i] <= tw_xy_w48_fourthpower_pipe[tw_xy_w48_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w48_fourthpower_final = tw_xy_w48_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w49: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w49_pipe [1:30];
wire [`DW-1:0] tw_xy_w49_final;
integer tw_xy_w49_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w49_i = 1; tw_xy_w49_i <= 30; tw_xy_w49_i = tw_xy_w49_i + 1) begin
            tw_xy_w49_pipe[tw_xy_w49_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w49_pipe[1] <= tw_xy_w49;
        for (tw_xy_w49_i = 2; tw_xy_w49_i <= 30; tw_xy_w49_i = tw_xy_w49_i + 1) begin
            tw_xy_w49_pipe[tw_xy_w49_i] <= tw_xy_w49_pipe[tw_xy_w49_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w49_final = tw_xy_w49_pipe[30];

// ------------------------------
// tw_xy_w49_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w49_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w49_square_final;
integer tw_xy_w49_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w49_square_i = 1; tw_xy_w49_square_i <= 20; tw_xy_w49_square_i = tw_xy_w49_square_i + 1) begin
            tw_xy_w49_square_pipe[tw_xy_w49_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w49_square_pipe[1] <= tw_xy_w49_square;
        for (tw_xy_w49_square_i = 2; tw_xy_w49_square_i <= 20; tw_xy_w49_square_i = tw_xy_w49_square_i + 1) begin
            tw_xy_w49_square_pipe[tw_xy_w49_square_i] <= tw_xy_w49_square_pipe[tw_xy_w49_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w49_square_final = tw_xy_w49_square_pipe[20];

// ------------------------------
// tw_xy_w49_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w49_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w49_fourthpower_final;
integer tw_xy_w49_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w49_fourthpower_i = 1; tw_xy_w49_fourthpower_i <= 10; tw_xy_w49_fourthpower_i = tw_xy_w49_fourthpower_i + 1) begin
            tw_xy_w49_fourthpower_pipe[tw_xy_w49_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w49_fourthpower_pipe[1] <= tw_xy_w49_fourthpower;
        for (tw_xy_w49_fourthpower_i = 2; tw_xy_w49_fourthpower_i <= 10; tw_xy_w49_fourthpower_i = tw_xy_w49_fourthpower_i + 1) begin
            tw_xy_w49_fourthpower_pipe[tw_xy_w49_fourthpower_i] <= tw_xy_w49_fourthpower_pipe[tw_xy_w49_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w49_fourthpower_final = tw_xy_w49_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w50: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w50_pipe [1:30];
wire [`DW-1:0] tw_xy_w50_final;
integer tw_xy_w50_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w50_i = 1; tw_xy_w50_i <= 30; tw_xy_w50_i = tw_xy_w50_i + 1) begin
            tw_xy_w50_pipe[tw_xy_w50_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w50_pipe[1] <= tw_xy_w50;
        for (tw_xy_w50_i = 2; tw_xy_w50_i <= 30; tw_xy_w50_i = tw_xy_w50_i + 1) begin
            tw_xy_w50_pipe[tw_xy_w50_i] <= tw_xy_w50_pipe[tw_xy_w50_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w50_final = tw_xy_w50_pipe[30];

// ------------------------------
// tw_xy_w50_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w50_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w50_square_final;
integer tw_xy_w50_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w50_square_i = 1; tw_xy_w50_square_i <= 20; tw_xy_w50_square_i = tw_xy_w50_square_i + 1) begin
            tw_xy_w50_square_pipe[tw_xy_w50_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w50_square_pipe[1] <= tw_xy_w50_square;
        for (tw_xy_w50_square_i = 2; tw_xy_w50_square_i <= 20; tw_xy_w50_square_i = tw_xy_w50_square_i + 1) begin
            tw_xy_w50_square_pipe[tw_xy_w50_square_i] <= tw_xy_w50_square_pipe[tw_xy_w50_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w50_square_final = tw_xy_w50_square_pipe[20];

// ------------------------------
// tw_xy_w50_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w50_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w50_fourthpower_final;
integer tw_xy_w50_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w50_fourthpower_i = 1; tw_xy_w50_fourthpower_i <= 10; tw_xy_w50_fourthpower_i = tw_xy_w50_fourthpower_i + 1) begin
            tw_xy_w50_fourthpower_pipe[tw_xy_w50_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w50_fourthpower_pipe[1] <= tw_xy_w50_fourthpower;
        for (tw_xy_w50_fourthpower_i = 2; tw_xy_w50_fourthpower_i <= 10; tw_xy_w50_fourthpower_i = tw_xy_w50_fourthpower_i + 1) begin
            tw_xy_w50_fourthpower_pipe[tw_xy_w50_fourthpower_i] <= tw_xy_w50_fourthpower_pipe[tw_xy_w50_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w50_fourthpower_final = tw_xy_w50_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w51: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w51_pipe [1:30];
wire [`DW-1:0] tw_xy_w51_final;
integer tw_xy_w51_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w51_i = 1; tw_xy_w51_i <= 30; tw_xy_w51_i = tw_xy_w51_i + 1) begin
            tw_xy_w51_pipe[tw_xy_w51_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w51_pipe[1] <= tw_xy_w51;
        for (tw_xy_w51_i = 2; tw_xy_w51_i <= 30; tw_xy_w51_i = tw_xy_w51_i + 1) begin
            tw_xy_w51_pipe[tw_xy_w51_i] <= tw_xy_w51_pipe[tw_xy_w51_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w51_final = tw_xy_w51_pipe[30];

// ------------------------------
// tw_xy_w51_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w51_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w51_square_final;
integer tw_xy_w51_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w51_square_i = 1; tw_xy_w51_square_i <= 20; tw_xy_w51_square_i = tw_xy_w51_square_i + 1) begin
            tw_xy_w51_square_pipe[tw_xy_w51_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w51_square_pipe[1] <= tw_xy_w51_square;
        for (tw_xy_w51_square_i = 2; tw_xy_w51_square_i <= 20; tw_xy_w51_square_i = tw_xy_w51_square_i + 1) begin
            tw_xy_w51_square_pipe[tw_xy_w51_square_i] <= tw_xy_w51_square_pipe[tw_xy_w51_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w51_square_final = tw_xy_w51_square_pipe[20];

// ------------------------------
// tw_xy_w51_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w51_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w51_fourthpower_final;
integer tw_xy_w51_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w51_fourthpower_i = 1; tw_xy_w51_fourthpower_i <= 10; tw_xy_w51_fourthpower_i = tw_xy_w51_fourthpower_i + 1) begin
            tw_xy_w51_fourthpower_pipe[tw_xy_w51_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w51_fourthpower_pipe[1] <= tw_xy_w51_fourthpower;
        for (tw_xy_w51_fourthpower_i = 2; tw_xy_w51_fourthpower_i <= 10; tw_xy_w51_fourthpower_i = tw_xy_w51_fourthpower_i + 1) begin
            tw_xy_w51_fourthpower_pipe[tw_xy_w51_fourthpower_i] <= tw_xy_w51_fourthpower_pipe[tw_xy_w51_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w51_fourthpower_final = tw_xy_w51_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w52: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w52_pipe [1:30];
wire [`DW-1:0] tw_xy_w52_final;
integer tw_xy_w52_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w52_i = 1; tw_xy_w52_i <= 30; tw_xy_w52_i = tw_xy_w52_i + 1) begin
            tw_xy_w52_pipe[tw_xy_w52_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w52_pipe[1] <= tw_xy_w52;
        for (tw_xy_w52_i = 2; tw_xy_w52_i <= 30; tw_xy_w52_i = tw_xy_w52_i + 1) begin
            tw_xy_w52_pipe[tw_xy_w52_i] <= tw_xy_w52_pipe[tw_xy_w52_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w52_final = tw_xy_w52_pipe[30];

// ------------------------------
// tw_xy_w52_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w52_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w52_square_final;
integer tw_xy_w52_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w52_square_i = 1; tw_xy_w52_square_i <= 20; tw_xy_w52_square_i = tw_xy_w52_square_i + 1) begin
            tw_xy_w52_square_pipe[tw_xy_w52_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w52_square_pipe[1] <= tw_xy_w52_square;
        for (tw_xy_w52_square_i = 2; tw_xy_w52_square_i <= 20; tw_xy_w52_square_i = tw_xy_w52_square_i + 1) begin
            tw_xy_w52_square_pipe[tw_xy_w52_square_i] <= tw_xy_w52_square_pipe[tw_xy_w52_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w52_square_final = tw_xy_w52_square_pipe[20];

// ------------------------------
// tw_xy_w52_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w52_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w52_fourthpower_final;
integer tw_xy_w52_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w52_fourthpower_i = 1; tw_xy_w52_fourthpower_i <= 10; tw_xy_w52_fourthpower_i = tw_xy_w52_fourthpower_i + 1) begin
            tw_xy_w52_fourthpower_pipe[tw_xy_w52_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w52_fourthpower_pipe[1] <= tw_xy_w52_fourthpower;
        for (tw_xy_w52_fourthpower_i = 2; tw_xy_w52_fourthpower_i <= 10; tw_xy_w52_fourthpower_i = tw_xy_w52_fourthpower_i + 1) begin
            tw_xy_w52_fourthpower_pipe[tw_xy_w52_fourthpower_i] <= tw_xy_w52_fourthpower_pipe[tw_xy_w52_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w52_fourthpower_final = tw_xy_w52_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w53: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w53_pipe [1:30];
wire [`DW-1:0] tw_xy_w53_final;
integer tw_xy_w53_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w53_i = 1; tw_xy_w53_i <= 30; tw_xy_w53_i = tw_xy_w53_i + 1) begin
            tw_xy_w53_pipe[tw_xy_w53_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w53_pipe[1] <= tw_xy_w53;
        for (tw_xy_w53_i = 2; tw_xy_w53_i <= 30; tw_xy_w53_i = tw_xy_w53_i + 1) begin
            tw_xy_w53_pipe[tw_xy_w53_i] <= tw_xy_w53_pipe[tw_xy_w53_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w53_final = tw_xy_w53_pipe[30];

// ------------------------------
// tw_xy_w53_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w53_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w53_square_final;
integer tw_xy_w53_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w53_square_i = 1; tw_xy_w53_square_i <= 20; tw_xy_w53_square_i = tw_xy_w53_square_i + 1) begin
            tw_xy_w53_square_pipe[tw_xy_w53_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w53_square_pipe[1] <= tw_xy_w53_square;
        for (tw_xy_w53_square_i = 2; tw_xy_w53_square_i <= 20; tw_xy_w53_square_i = tw_xy_w53_square_i + 1) begin
            tw_xy_w53_square_pipe[tw_xy_w53_square_i] <= tw_xy_w53_square_pipe[tw_xy_w53_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w53_square_final = tw_xy_w53_square_pipe[20];

// ------------------------------
// tw_xy_w53_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w53_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w53_fourthpower_final;
integer tw_xy_w53_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w53_fourthpower_i = 1; tw_xy_w53_fourthpower_i <= 10; tw_xy_w53_fourthpower_i = tw_xy_w53_fourthpower_i + 1) begin
            tw_xy_w53_fourthpower_pipe[tw_xy_w53_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w53_fourthpower_pipe[1] <= tw_xy_w53_fourthpower;
        for (tw_xy_w53_fourthpower_i = 2; tw_xy_w53_fourthpower_i <= 10; tw_xy_w53_fourthpower_i = tw_xy_w53_fourthpower_i + 1) begin
            tw_xy_w53_fourthpower_pipe[tw_xy_w53_fourthpower_i] <= tw_xy_w53_fourthpower_pipe[tw_xy_w53_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w53_fourthpower_final = tw_xy_w53_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w54: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w54_pipe [1:30];
wire [`DW-1:0] tw_xy_w54_final;
integer tw_xy_w54_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w54_i = 1; tw_xy_w54_i <= 30; tw_xy_w54_i = tw_xy_w54_i + 1) begin
            tw_xy_w54_pipe[tw_xy_w54_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w54_pipe[1] <= tw_xy_w54;
        for (tw_xy_w54_i = 2; tw_xy_w54_i <= 30; tw_xy_w54_i = tw_xy_w54_i + 1) begin
            tw_xy_w54_pipe[tw_xy_w54_i] <= tw_xy_w54_pipe[tw_xy_w54_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w54_final = tw_xy_w54_pipe[30];

// ------------------------------
// tw_xy_w54_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w54_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w54_square_final;
integer tw_xy_w54_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w54_square_i = 1; tw_xy_w54_square_i <= 20; tw_xy_w54_square_i = tw_xy_w54_square_i + 1) begin
            tw_xy_w54_square_pipe[tw_xy_w54_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w54_square_pipe[1] <= tw_xy_w54_square;
        for (tw_xy_w54_square_i = 2; tw_xy_w54_square_i <= 20; tw_xy_w54_square_i = tw_xy_w54_square_i + 1) begin
            tw_xy_w54_square_pipe[tw_xy_w54_square_i] <= tw_xy_w54_square_pipe[tw_xy_w54_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w54_square_final = tw_xy_w54_square_pipe[20];

// ------------------------------
// tw_xy_w54_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w54_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w54_fourthpower_final;
integer tw_xy_w54_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w54_fourthpower_i = 1; tw_xy_w54_fourthpower_i <= 10; tw_xy_w54_fourthpower_i = tw_xy_w54_fourthpower_i + 1) begin
            tw_xy_w54_fourthpower_pipe[tw_xy_w54_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w54_fourthpower_pipe[1] <= tw_xy_w54_fourthpower;
        for (tw_xy_w54_fourthpower_i = 2; tw_xy_w54_fourthpower_i <= 10; tw_xy_w54_fourthpower_i = tw_xy_w54_fourthpower_i + 1) begin
            tw_xy_w54_fourthpower_pipe[tw_xy_w54_fourthpower_i] <= tw_xy_w54_fourthpower_pipe[tw_xy_w54_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w54_fourthpower_final = tw_xy_w54_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w55: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w55_pipe [1:30];
wire [`DW-1:0] tw_xy_w55_final;
integer tw_xy_w55_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w55_i = 1; tw_xy_w55_i <= 30; tw_xy_w55_i = tw_xy_w55_i + 1) begin
            tw_xy_w55_pipe[tw_xy_w55_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w55_pipe[1] <= tw_xy_w55;
        for (tw_xy_w55_i = 2; tw_xy_w55_i <= 30; tw_xy_w55_i = tw_xy_w55_i + 1) begin
            tw_xy_w55_pipe[tw_xy_w55_i] <= tw_xy_w55_pipe[tw_xy_w55_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w55_final = tw_xy_w55_pipe[30];

// ------------------------------
// tw_xy_w55_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w55_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w55_square_final;
integer tw_xy_w55_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w55_square_i = 1; tw_xy_w55_square_i <= 20; tw_xy_w55_square_i = tw_xy_w55_square_i + 1) begin
            tw_xy_w55_square_pipe[tw_xy_w55_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w55_square_pipe[1] <= tw_xy_w55_square;
        for (tw_xy_w55_square_i = 2; tw_xy_w55_square_i <= 20; tw_xy_w55_square_i = tw_xy_w55_square_i + 1) begin
            tw_xy_w55_square_pipe[tw_xy_w55_square_i] <= tw_xy_w55_square_pipe[tw_xy_w55_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w55_square_final = tw_xy_w55_square_pipe[20];

// ------------------------------
// tw_xy_w55_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w55_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w55_fourthpower_final;
integer tw_xy_w55_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w55_fourthpower_i = 1; tw_xy_w55_fourthpower_i <= 10; tw_xy_w55_fourthpower_i = tw_xy_w55_fourthpower_i + 1) begin
            tw_xy_w55_fourthpower_pipe[tw_xy_w55_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w55_fourthpower_pipe[1] <= tw_xy_w55_fourthpower;
        for (tw_xy_w55_fourthpower_i = 2; tw_xy_w55_fourthpower_i <= 10; tw_xy_w55_fourthpower_i = tw_xy_w55_fourthpower_i + 1) begin
            tw_xy_w55_fourthpower_pipe[tw_xy_w55_fourthpower_i] <= tw_xy_w55_fourthpower_pipe[tw_xy_w55_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w55_fourthpower_final = tw_xy_w55_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w56: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w56_pipe [1:30];
wire [`DW-1:0] tw_xy_w56_final;
integer tw_xy_w56_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w56_i = 1; tw_xy_w56_i <= 30; tw_xy_w56_i = tw_xy_w56_i + 1) begin
            tw_xy_w56_pipe[tw_xy_w56_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w56_pipe[1] <= tw_xy_w56;
        for (tw_xy_w56_i = 2; tw_xy_w56_i <= 30; tw_xy_w56_i = tw_xy_w56_i + 1) begin
            tw_xy_w56_pipe[tw_xy_w56_i] <= tw_xy_w56_pipe[tw_xy_w56_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w56_final = tw_xy_w56_pipe[30];

// ------------------------------
// tw_xy_w56_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w56_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w56_square_final;
integer tw_xy_w56_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w56_square_i = 1; tw_xy_w56_square_i <= 20; tw_xy_w56_square_i = tw_xy_w56_square_i + 1) begin
            tw_xy_w56_square_pipe[tw_xy_w56_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w56_square_pipe[1] <= tw_xy_w56_square;
        for (tw_xy_w56_square_i = 2; tw_xy_w56_square_i <= 20; tw_xy_w56_square_i = tw_xy_w56_square_i + 1) begin
            tw_xy_w56_square_pipe[tw_xy_w56_square_i] <= tw_xy_w56_square_pipe[tw_xy_w56_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w56_square_final = tw_xy_w56_square_pipe[20];

// ------------------------------
// tw_xy_w56_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w56_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w56_fourthpower_final;
integer tw_xy_w56_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w56_fourthpower_i = 1; tw_xy_w56_fourthpower_i <= 10; tw_xy_w56_fourthpower_i = tw_xy_w56_fourthpower_i + 1) begin
            tw_xy_w56_fourthpower_pipe[tw_xy_w56_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w56_fourthpower_pipe[1] <= tw_xy_w56_fourthpower;
        for (tw_xy_w56_fourthpower_i = 2; tw_xy_w56_fourthpower_i <= 10; tw_xy_w56_fourthpower_i = tw_xy_w56_fourthpower_i + 1) begin
            tw_xy_w56_fourthpower_pipe[tw_xy_w56_fourthpower_i] <= tw_xy_w56_fourthpower_pipe[tw_xy_w56_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w56_fourthpower_final = tw_xy_w56_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w57: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w57_pipe [1:30];
wire [`DW-1:0] tw_xy_w57_final;
integer tw_xy_w57_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w57_i = 1; tw_xy_w57_i <= 30; tw_xy_w57_i = tw_xy_w57_i + 1) begin
            tw_xy_w57_pipe[tw_xy_w57_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w57_pipe[1] <= tw_xy_w57;
        for (tw_xy_w57_i = 2; tw_xy_w57_i <= 30; tw_xy_w57_i = tw_xy_w57_i + 1) begin
            tw_xy_w57_pipe[tw_xy_w57_i] <= tw_xy_w57_pipe[tw_xy_w57_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w57_final = tw_xy_w57_pipe[30];

// ------------------------------
// tw_xy_w57_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w57_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w57_square_final;
integer tw_xy_w57_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w57_square_i = 1; tw_xy_w57_square_i <= 20; tw_xy_w57_square_i = tw_xy_w57_square_i + 1) begin
            tw_xy_w57_square_pipe[tw_xy_w57_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w57_square_pipe[1] <= tw_xy_w57_square;
        for (tw_xy_w57_square_i = 2; tw_xy_w57_square_i <= 20; tw_xy_w57_square_i = tw_xy_w57_square_i + 1) begin
            tw_xy_w57_square_pipe[tw_xy_w57_square_i] <= tw_xy_w57_square_pipe[tw_xy_w57_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w57_square_final = tw_xy_w57_square_pipe[20];

// ------------------------------
// tw_xy_w57_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w57_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w57_fourthpower_final;
integer tw_xy_w57_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w57_fourthpower_i = 1; tw_xy_w57_fourthpower_i <= 10; tw_xy_w57_fourthpower_i = tw_xy_w57_fourthpower_i + 1) begin
            tw_xy_w57_fourthpower_pipe[tw_xy_w57_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w57_fourthpower_pipe[1] <= tw_xy_w57_fourthpower;
        for (tw_xy_w57_fourthpower_i = 2; tw_xy_w57_fourthpower_i <= 10; tw_xy_w57_fourthpower_i = tw_xy_w57_fourthpower_i + 1) begin
            tw_xy_w57_fourthpower_pipe[tw_xy_w57_fourthpower_i] <= tw_xy_w57_fourthpower_pipe[tw_xy_w57_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w57_fourthpower_final = tw_xy_w57_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w58: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w58_pipe [1:30];
wire [`DW-1:0] tw_xy_w58_final;
integer tw_xy_w58_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w58_i = 1; tw_xy_w58_i <= 30; tw_xy_w58_i = tw_xy_w58_i + 1) begin
            tw_xy_w58_pipe[tw_xy_w58_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w58_pipe[1] <= tw_xy_w58;
        for (tw_xy_w58_i = 2; tw_xy_w58_i <= 30; tw_xy_w58_i = tw_xy_w58_i + 1) begin
            tw_xy_w58_pipe[tw_xy_w58_i] <= tw_xy_w58_pipe[tw_xy_w58_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w58_final = tw_xy_w58_pipe[30];

// ------------------------------
// tw_xy_w58_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w58_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w58_square_final;
integer tw_xy_w58_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w58_square_i = 1; tw_xy_w58_square_i <= 20; tw_xy_w58_square_i = tw_xy_w58_square_i + 1) begin
            tw_xy_w58_square_pipe[tw_xy_w58_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w58_square_pipe[1] <= tw_xy_w58_square;
        for (tw_xy_w58_square_i = 2; tw_xy_w58_square_i <= 20; tw_xy_w58_square_i = tw_xy_w58_square_i + 1) begin
            tw_xy_w58_square_pipe[tw_xy_w58_square_i] <= tw_xy_w58_square_pipe[tw_xy_w58_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w58_square_final = tw_xy_w58_square_pipe[20];

// ------------------------------
// tw_xy_w58_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w58_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w58_fourthpower_final;
integer tw_xy_w58_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w58_fourthpower_i = 1; tw_xy_w58_fourthpower_i <= 10; tw_xy_w58_fourthpower_i = tw_xy_w58_fourthpower_i + 1) begin
            tw_xy_w58_fourthpower_pipe[tw_xy_w58_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w58_fourthpower_pipe[1] <= tw_xy_w58_fourthpower;
        for (tw_xy_w58_fourthpower_i = 2; tw_xy_w58_fourthpower_i <= 10; tw_xy_w58_fourthpower_i = tw_xy_w58_fourthpower_i + 1) begin
            tw_xy_w58_fourthpower_pipe[tw_xy_w58_fourthpower_i] <= tw_xy_w58_fourthpower_pipe[tw_xy_w58_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w58_fourthpower_final = tw_xy_w58_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w59: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w59_pipe [1:30];
wire [`DW-1:0] tw_xy_w59_final;
integer tw_xy_w59_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w59_i = 1; tw_xy_w59_i <= 30; tw_xy_w59_i = tw_xy_w59_i + 1) begin
            tw_xy_w59_pipe[tw_xy_w59_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w59_pipe[1] <= tw_xy_w59;
        for (tw_xy_w59_i = 2; tw_xy_w59_i <= 30; tw_xy_w59_i = tw_xy_w59_i + 1) begin
            tw_xy_w59_pipe[tw_xy_w59_i] <= tw_xy_w59_pipe[tw_xy_w59_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w59_final = tw_xy_w59_pipe[30];

// ------------------------------
// tw_xy_w59_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w59_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w59_square_final;
integer tw_xy_w59_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w59_square_i = 1; tw_xy_w59_square_i <= 20; tw_xy_w59_square_i = tw_xy_w59_square_i + 1) begin
            tw_xy_w59_square_pipe[tw_xy_w59_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w59_square_pipe[1] <= tw_xy_w59_square;
        for (tw_xy_w59_square_i = 2; tw_xy_w59_square_i <= 20; tw_xy_w59_square_i = tw_xy_w59_square_i + 1) begin
            tw_xy_w59_square_pipe[tw_xy_w59_square_i] <= tw_xy_w59_square_pipe[tw_xy_w59_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w59_square_final = tw_xy_w59_square_pipe[20];

// ------------------------------
// tw_xy_w59_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w59_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w59_fourthpower_final;
integer tw_xy_w59_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w59_fourthpower_i = 1; tw_xy_w59_fourthpower_i <= 10; tw_xy_w59_fourthpower_i = tw_xy_w59_fourthpower_i + 1) begin
            tw_xy_w59_fourthpower_pipe[tw_xy_w59_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w59_fourthpower_pipe[1] <= tw_xy_w59_fourthpower;
        for (tw_xy_w59_fourthpower_i = 2; tw_xy_w59_fourthpower_i <= 10; tw_xy_w59_fourthpower_i = tw_xy_w59_fourthpower_i + 1) begin
            tw_xy_w59_fourthpower_pipe[tw_xy_w59_fourthpower_i] <= tw_xy_w59_fourthpower_pipe[tw_xy_w59_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w59_fourthpower_final = tw_xy_w59_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w60: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w60_pipe [1:30];
wire [`DW-1:0] tw_xy_w60_final;
integer tw_xy_w60_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w60_i = 1; tw_xy_w60_i <= 30; tw_xy_w60_i = tw_xy_w60_i + 1) begin
            tw_xy_w60_pipe[tw_xy_w60_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w60_pipe[1] <= tw_xy_w60;
        for (tw_xy_w60_i = 2; tw_xy_w60_i <= 30; tw_xy_w60_i = tw_xy_w60_i + 1) begin
            tw_xy_w60_pipe[tw_xy_w60_i] <= tw_xy_w60_pipe[tw_xy_w60_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w60_final = tw_xy_w60_pipe[30];

// ------------------------------
// tw_xy_w60_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w60_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w60_square_final;
integer tw_xy_w60_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w60_square_i = 1; tw_xy_w60_square_i <= 20; tw_xy_w60_square_i = tw_xy_w60_square_i + 1) begin
            tw_xy_w60_square_pipe[tw_xy_w60_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w60_square_pipe[1] <= tw_xy_w60_square;
        for (tw_xy_w60_square_i = 2; tw_xy_w60_square_i <= 20; tw_xy_w60_square_i = tw_xy_w60_square_i + 1) begin
            tw_xy_w60_square_pipe[tw_xy_w60_square_i] <= tw_xy_w60_square_pipe[tw_xy_w60_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w60_square_final = tw_xy_w60_square_pipe[20];

// ------------------------------
// tw_xy_w60_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w60_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w60_fourthpower_final;
integer tw_xy_w60_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w60_fourthpower_i = 1; tw_xy_w60_fourthpower_i <= 10; tw_xy_w60_fourthpower_i = tw_xy_w60_fourthpower_i + 1) begin
            tw_xy_w60_fourthpower_pipe[tw_xy_w60_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w60_fourthpower_pipe[1] <= tw_xy_w60_fourthpower;
        for (tw_xy_w60_fourthpower_i = 2; tw_xy_w60_fourthpower_i <= 10; tw_xy_w60_fourthpower_i = tw_xy_w60_fourthpower_i + 1) begin
            tw_xy_w60_fourthpower_pipe[tw_xy_w60_fourthpower_i] <= tw_xy_w60_fourthpower_pipe[tw_xy_w60_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w60_fourthpower_final = tw_xy_w60_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w61: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w61_pipe [1:30];
wire [`DW-1:0] tw_xy_w61_final;
integer tw_xy_w61_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w61_i = 1; tw_xy_w61_i <= 30; tw_xy_w61_i = tw_xy_w61_i + 1) begin
            tw_xy_w61_pipe[tw_xy_w61_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w61_pipe[1] <= tw_xy_w61;
        for (tw_xy_w61_i = 2; tw_xy_w61_i <= 30; tw_xy_w61_i = tw_xy_w61_i + 1) begin
            tw_xy_w61_pipe[tw_xy_w61_i] <= tw_xy_w61_pipe[tw_xy_w61_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w61_final = tw_xy_w61_pipe[30];

// ------------------------------
// tw_xy_w61_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w61_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w61_square_final;
integer tw_xy_w61_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w61_square_i = 1; tw_xy_w61_square_i <= 20; tw_xy_w61_square_i = tw_xy_w61_square_i + 1) begin
            tw_xy_w61_square_pipe[tw_xy_w61_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w61_square_pipe[1] <= tw_xy_w61_square;
        for (tw_xy_w61_square_i = 2; tw_xy_w61_square_i <= 20; tw_xy_w61_square_i = tw_xy_w61_square_i + 1) begin
            tw_xy_w61_square_pipe[tw_xy_w61_square_i] <= tw_xy_w61_square_pipe[tw_xy_w61_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w61_square_final = tw_xy_w61_square_pipe[20];

// ------------------------------
// tw_xy_w61_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w61_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w61_fourthpower_final;
integer tw_xy_w61_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w61_fourthpower_i = 1; tw_xy_w61_fourthpower_i <= 10; tw_xy_w61_fourthpower_i = tw_xy_w61_fourthpower_i + 1) begin
            tw_xy_w61_fourthpower_pipe[tw_xy_w61_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w61_fourthpower_pipe[1] <= tw_xy_w61_fourthpower;
        for (tw_xy_w61_fourthpower_i = 2; tw_xy_w61_fourthpower_i <= 10; tw_xy_w61_fourthpower_i = tw_xy_w61_fourthpower_i + 1) begin
            tw_xy_w61_fourthpower_pipe[tw_xy_w61_fourthpower_i] <= tw_xy_w61_fourthpower_pipe[tw_xy_w61_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w61_fourthpower_final = tw_xy_w61_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w62: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w62_pipe [1:30];
wire [`DW-1:0] tw_xy_w62_final;
integer tw_xy_w62_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w62_i = 1; tw_xy_w62_i <= 30; tw_xy_w62_i = tw_xy_w62_i + 1) begin
            tw_xy_w62_pipe[tw_xy_w62_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w62_pipe[1] <= tw_xy_w62;
        for (tw_xy_w62_i = 2; tw_xy_w62_i <= 30; tw_xy_w62_i = tw_xy_w62_i + 1) begin
            tw_xy_w62_pipe[tw_xy_w62_i] <= tw_xy_w62_pipe[tw_xy_w62_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w62_final = tw_xy_w62_pipe[30];

// ------------------------------
// tw_xy_w62_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w62_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w62_square_final;
integer tw_xy_w62_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w62_square_i = 1; tw_xy_w62_square_i <= 20; tw_xy_w62_square_i = tw_xy_w62_square_i + 1) begin
            tw_xy_w62_square_pipe[tw_xy_w62_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w62_square_pipe[1] <= tw_xy_w62_square;
        for (tw_xy_w62_square_i = 2; tw_xy_w62_square_i <= 20; tw_xy_w62_square_i = tw_xy_w62_square_i + 1) begin
            tw_xy_w62_square_pipe[tw_xy_w62_square_i] <= tw_xy_w62_square_pipe[tw_xy_w62_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w62_square_final = tw_xy_w62_square_pipe[20];

// ------------------------------
// tw_xy_w62_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w62_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w62_fourthpower_final;
integer tw_xy_w62_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w62_fourthpower_i = 1; tw_xy_w62_fourthpower_i <= 10; tw_xy_w62_fourthpower_i = tw_xy_w62_fourthpower_i + 1) begin
            tw_xy_w62_fourthpower_pipe[tw_xy_w62_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w62_fourthpower_pipe[1] <= tw_xy_w62_fourthpower;
        for (tw_xy_w62_fourthpower_i = 2; tw_xy_w62_fourthpower_i <= 10; tw_xy_w62_fourthpower_i = tw_xy_w62_fourthpower_i + 1) begin
            tw_xy_w62_fourthpower_pipe[tw_xy_w62_fourthpower_i] <= tw_xy_w62_fourthpower_pipe[tw_xy_w62_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w62_fourthpower_final = tw_xy_w62_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w63: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w63_pipe [1:30];
wire [`DW-1:0] tw_xy_w63_final;
integer tw_xy_w63_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w63_i = 1; tw_xy_w63_i <= 30; tw_xy_w63_i = tw_xy_w63_i + 1) begin
            tw_xy_w63_pipe[tw_xy_w63_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w63_pipe[1] <= tw_xy_w63;
        for (tw_xy_w63_i = 2; tw_xy_w63_i <= 30; tw_xy_w63_i = tw_xy_w63_i + 1) begin
            tw_xy_w63_pipe[tw_xy_w63_i] <= tw_xy_w63_pipe[tw_xy_w63_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w63_final = tw_xy_w63_pipe[30];

// ------------------------------
// tw_xy_w63_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w63_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w63_square_final;
integer tw_xy_w63_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w63_square_i = 1; tw_xy_w63_square_i <= 20; tw_xy_w63_square_i = tw_xy_w63_square_i + 1) begin
            tw_xy_w63_square_pipe[tw_xy_w63_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w63_square_pipe[1] <= tw_xy_w63_square;
        for (tw_xy_w63_square_i = 2; tw_xy_w63_square_i <= 20; tw_xy_w63_square_i = tw_xy_w63_square_i + 1) begin
            tw_xy_w63_square_pipe[tw_xy_w63_square_i] <= tw_xy_w63_square_pipe[tw_xy_w63_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w63_square_final = tw_xy_w63_square_pipe[20];

// ------------------------------
// tw_xy_w63_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w63_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w63_fourthpower_final;
integer tw_xy_w63_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w63_fourthpower_i = 1; tw_xy_w63_fourthpower_i <= 10; tw_xy_w63_fourthpower_i = tw_xy_w63_fourthpower_i + 1) begin
            tw_xy_w63_fourthpower_pipe[tw_xy_w63_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w63_fourthpower_pipe[1] <= tw_xy_w63_fourthpower;
        for (tw_xy_w63_fourthpower_i = 2; tw_xy_w63_fourthpower_i <= 10; tw_xy_w63_fourthpower_i = tw_xy_w63_fourthpower_i + 1) begin
            tw_xy_w63_fourthpower_pipe[tw_xy_w63_fourthpower_i] <= tw_xy_w63_fourthpower_pipe[tw_xy_w63_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w63_fourthpower_final = tw_xy_w63_fourthpower_pipe[10];

// ------------------------------
// tw_xy_w64: depth=30 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w64_pipe [1:30];
wire [`DW-1:0] tw_xy_w64_final;
integer tw_xy_w64_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w64_i = 1; tw_xy_w64_i <= 30; tw_xy_w64_i = tw_xy_w64_i + 1) begin
            tw_xy_w64_pipe[tw_xy_w64_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w64_pipe[1] <= tw_xy_w64;
        for (tw_xy_w64_i = 2; tw_xy_w64_i <= 30; tw_xy_w64_i = tw_xy_w64_i + 1) begin
            tw_xy_w64_pipe[tw_xy_w64_i] <= tw_xy_w64_pipe[tw_xy_w64_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w64_final = tw_xy_w64_pipe[30];

// ------------------------------
// tw_xy_w64_square: depth=20 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w64_square_pipe [1:20];
wire [`DW-1:0] tw_xy_w64_square_final;
integer tw_xy_w64_square_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w64_square_i = 1; tw_xy_w64_square_i <= 20; tw_xy_w64_square_i = tw_xy_w64_square_i + 1) begin
            tw_xy_w64_square_pipe[tw_xy_w64_square_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w64_square_pipe[1] <= tw_xy_w64_square;
        for (tw_xy_w64_square_i = 2; tw_xy_w64_square_i <= 20; tw_xy_w64_square_i = tw_xy_w64_square_i + 1) begin
            tw_xy_w64_square_pipe[tw_xy_w64_square_i] <= tw_xy_w64_square_pipe[tw_xy_w64_square_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w64_square_final = tw_xy_w64_square_pipe[20];

// ------------------------------
// tw_xy_w64_fourthpower: depth=10 (shift when vld=1, hold when vld=0)
// ------------------------------
reg  [`DW-1:0] tw_xy_w64_fourthpower_pipe [1:10];
wire [`DW-1:0] tw_xy_w64_fourthpower_final;
integer tw_xy_w64_fourthpower_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (tw_xy_w64_fourthpower_i = 1; tw_xy_w64_fourthpower_i <= 10; tw_xy_w64_fourthpower_i = tw_xy_w64_fourthpower_i + 1) begin
            tw_xy_w64_fourthpower_pipe[tw_xy_w64_fourthpower_i] <= {(`DW){1'b0}};
        end
    end else if (vld) begin
        tw_xy_w64_fourthpower_pipe[1] <= tw_xy_w64_fourthpower;
        for (tw_xy_w64_fourthpower_i = 2; tw_xy_w64_fourthpower_i <= 10; tw_xy_w64_fourthpower_i = tw_xy_w64_fourthpower_i + 1) begin
            tw_xy_w64_fourthpower_pipe[tw_xy_w64_fourthpower_i] <= tw_xy_w64_fourthpower_pipe[tw_xy_w64_fourthpower_i-1];
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

assign tw_xy_w64_fourthpower_final = tw_xy_w64_fourthpower_pipe[10];

*/


reg [`DW-1:0] tw_xy_w01_d1, tw_xy_w01_d2, tw_xy_w01_d3, tw_xy_w01_d4, tw_xy_w01_d5, tw_xy_w01_d6, tw_xy_w01_d7, tw_xy_w01_d8, tw_xy_w01_d9, tw_xy_w01_d10, tw_xy_w01_d11, tw_xy_w01_d12;
wire [`DW-1:0] tw_xy_w01_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w01_d1 <= {(`DW){1'b0}};
        tw_xy_w01_d2 <= {(`DW){1'b0}};
        tw_xy_w01_d3 <= {(`DW){1'b0}};
        tw_xy_w01_d4 <= {(`DW){1'b0}};
        tw_xy_w01_d5 <= {(`DW){1'b0}};
        tw_xy_w01_d6 <= {(`DW){1'b0}};
        tw_xy_w01_d7 <= {(`DW){1'b0}};
        tw_xy_w01_d8 <= {(`DW){1'b0}};
        tw_xy_w01_d9 <= {(`DW){1'b0}};
        tw_xy_w01_d10 <= {(`DW){1'b0}};
        tw_xy_w01_d11 <= {(`DW){1'b0}};
        tw_xy_w01_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w01_d1 <= tw_xy_w01;
        tw_xy_w01_d2 <= tw_xy_w01_d1;
        tw_xy_w01_d3 <= tw_xy_w01_d2;
        tw_xy_w01_d4 <= tw_xy_w01_d3;
        tw_xy_w01_d5 <= tw_xy_w01_d4;
        tw_xy_w01_d6 <= tw_xy_w01_d5;
        tw_xy_w01_d7 <= tw_xy_w01_d6;
        tw_xy_w01_d8 <= tw_xy_w01_d7;
        tw_xy_w01_d9 <= tw_xy_w01_d8;
        tw_xy_w01_d10 <= tw_xy_w01_d9;
        tw_xy_w01_d11 <= tw_xy_w01_d10;
        tw_xy_w01_d12 <= tw_xy_w01_d11;
    end
end

assign tw_xy_w01_final = tw_xy_w01_d12;

reg [`DW-1:0] tw_xy_w01_square_d1, tw_xy_w01_square_d2, tw_xy_w01_square_d3, tw_xy_w01_square_d4, tw_xy_w01_square_d5, tw_xy_w01_square_d6, tw_xy_w01_square_d7, tw_xy_w01_square_d8;
wire [`DW-1:0] tw_xy_w01_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w01_square_d1 <= {(`DW){1'b0}};
        tw_xy_w01_square_d2 <= {(`DW){1'b0}};
        tw_xy_w01_square_d3 <= {(`DW){1'b0}};
        tw_xy_w01_square_d4 <= {(`DW){1'b0}};
        tw_xy_w01_square_d5 <= {(`DW){1'b0}};
        tw_xy_w01_square_d6 <= {(`DW){1'b0}};
        tw_xy_w01_square_d7 <= {(`DW){1'b0}};
        tw_xy_w01_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w01_square_d1 <= tw_xy_w01_square;
        tw_xy_w01_square_d2 <= tw_xy_w01_square_d1;
        tw_xy_w01_square_d3 <= tw_xy_w01_square_d2;
        tw_xy_w01_square_d4 <= tw_xy_w01_square_d3;
        tw_xy_w01_square_d5 <= tw_xy_w01_square_d4;
        tw_xy_w01_square_d6 <= tw_xy_w01_square_d5;
        tw_xy_w01_square_d7 <= tw_xy_w01_square_d6;
        tw_xy_w01_square_d8 <= tw_xy_w01_square_d7;
    end
end

assign tw_xy_w01_square_final = tw_xy_w01_square_d8;

reg [`DW-1:0] tw_xy_w01_fourthpower_d1, tw_xy_w01_fourthpower_d2, tw_xy_w01_fourthpower_d3, tw_xy_w01_fourthpower_d4;
wire [`DW-1:0] tw_xy_w01_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w01_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w01_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w01_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w01_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w01_fourthpower_d1 <= tw_xy_w01_fourthpower;
        tw_xy_w01_fourthpower_d2 <= tw_xy_w01_fourthpower_d1;
        tw_xy_w01_fourthpower_d3 <= tw_xy_w01_fourthpower_d2;
        tw_xy_w01_fourthpower_d4 <= tw_xy_w01_fourthpower_d3;
    end
end

assign tw_xy_w01_fourthpower_final = tw_xy_w01_fourthpower_d4;

reg [`DW-1:0] tw_xy_w02_d1, tw_xy_w02_d2, tw_xy_w02_d3, tw_xy_w02_d4, tw_xy_w02_d5, tw_xy_w02_d6, tw_xy_w02_d7, tw_xy_w02_d8, tw_xy_w02_d9, tw_xy_w02_d10, tw_xy_w02_d11, tw_xy_w02_d12;
wire [`DW-1:0] tw_xy_w02_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w02_d1 <= {(`DW){1'b0}};
        tw_xy_w02_d2 <= {(`DW){1'b0}};
        tw_xy_w02_d3 <= {(`DW){1'b0}};
        tw_xy_w02_d4 <= {(`DW){1'b0}};
        tw_xy_w02_d5 <= {(`DW){1'b0}};
        tw_xy_w02_d6 <= {(`DW){1'b0}};
        tw_xy_w02_d7 <= {(`DW){1'b0}};
        tw_xy_w02_d8 <= {(`DW){1'b0}};
        tw_xy_w02_d9 <= {(`DW){1'b0}};
        tw_xy_w02_d10 <= {(`DW){1'b0}};
        tw_xy_w02_d11 <= {(`DW){1'b0}};
        tw_xy_w02_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w02_d1 <= tw_xy_w02;
        tw_xy_w02_d2 <= tw_xy_w02_d1;
        tw_xy_w02_d3 <= tw_xy_w02_d2;
        tw_xy_w02_d4 <= tw_xy_w02_d3;
        tw_xy_w02_d5 <= tw_xy_w02_d4;
        tw_xy_w02_d6 <= tw_xy_w02_d5;
        tw_xy_w02_d7 <= tw_xy_w02_d6;
        tw_xy_w02_d8 <= tw_xy_w02_d7;
        tw_xy_w02_d9 <= tw_xy_w02_d8;
        tw_xy_w02_d10 <= tw_xy_w02_d9;
        tw_xy_w02_d11 <= tw_xy_w02_d10;
        tw_xy_w02_d12 <= tw_xy_w02_d11;
    end
end

assign tw_xy_w02_final = tw_xy_w02_d12;

reg [`DW-1:0] tw_xy_w02_square_d1, tw_xy_w02_square_d2, tw_xy_w02_square_d3, tw_xy_w02_square_d4, tw_xy_w02_square_d5, tw_xy_w02_square_d6, tw_xy_w02_square_d7, tw_xy_w02_square_d8;
wire [`DW-1:0] tw_xy_w02_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w02_square_d1 <= {(`DW){1'b0}};
        tw_xy_w02_square_d2 <= {(`DW){1'b0}};
        tw_xy_w02_square_d3 <= {(`DW){1'b0}};
        tw_xy_w02_square_d4 <= {(`DW){1'b0}};
        tw_xy_w02_square_d5 <= {(`DW){1'b0}};
        tw_xy_w02_square_d6 <= {(`DW){1'b0}};
        tw_xy_w02_square_d7 <= {(`DW){1'b0}};
        tw_xy_w02_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w02_square_d1 <= tw_xy_w02_square;
        tw_xy_w02_square_d2 <= tw_xy_w02_square_d1;
        tw_xy_w02_square_d3 <= tw_xy_w02_square_d2;
        tw_xy_w02_square_d4 <= tw_xy_w02_square_d3;
        tw_xy_w02_square_d5 <= tw_xy_w02_square_d4;
        tw_xy_w02_square_d6 <= tw_xy_w02_square_d5;
        tw_xy_w02_square_d7 <= tw_xy_w02_square_d6;
        tw_xy_w02_square_d8 <= tw_xy_w02_square_d7;
    end
end

assign tw_xy_w02_square_final = tw_xy_w02_square_d8;

reg [`DW-1:0] tw_xy_w02_fourthpower_d1, tw_xy_w02_fourthpower_d2, tw_xy_w02_fourthpower_d3, tw_xy_w02_fourthpower_d4;
wire [`DW-1:0] tw_xy_w02_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w02_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w02_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w02_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w02_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w02_fourthpower_d1 <= tw_xy_w02_fourthpower;
        tw_xy_w02_fourthpower_d2 <= tw_xy_w02_fourthpower_d1;
        tw_xy_w02_fourthpower_d3 <= tw_xy_w02_fourthpower_d2;
        tw_xy_w02_fourthpower_d4 <= tw_xy_w02_fourthpower_d3;
    end
end

assign tw_xy_w02_fourthpower_final = tw_xy_w02_fourthpower_d4;

reg [`DW-1:0] tw_xy_w03_d1, tw_xy_w03_d2, tw_xy_w03_d3, tw_xy_w03_d4, tw_xy_w03_d5, tw_xy_w03_d6, tw_xy_w03_d7, tw_xy_w03_d8, tw_xy_w03_d9, tw_xy_w03_d10, tw_xy_w03_d11, tw_xy_w03_d12;
wire [`DW-1:0] tw_xy_w03_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w03_d1 <= {(`DW){1'b0}};
        tw_xy_w03_d2 <= {(`DW){1'b0}};
        tw_xy_w03_d3 <= {(`DW){1'b0}};
        tw_xy_w03_d4 <= {(`DW){1'b0}};
        tw_xy_w03_d5 <= {(`DW){1'b0}};
        tw_xy_w03_d6 <= {(`DW){1'b0}};
        tw_xy_w03_d7 <= {(`DW){1'b0}};
        tw_xy_w03_d8 <= {(`DW){1'b0}};
        tw_xy_w03_d9 <= {(`DW){1'b0}};
        tw_xy_w03_d10 <= {(`DW){1'b0}};
        tw_xy_w03_d11 <= {(`DW){1'b0}};
        tw_xy_w03_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w03_d1 <= tw_xy_w03;
        tw_xy_w03_d2 <= tw_xy_w03_d1;
        tw_xy_w03_d3 <= tw_xy_w03_d2;
        tw_xy_w03_d4 <= tw_xy_w03_d3;
        tw_xy_w03_d5 <= tw_xy_w03_d4;
        tw_xy_w03_d6 <= tw_xy_w03_d5;
        tw_xy_w03_d7 <= tw_xy_w03_d6;
        tw_xy_w03_d8 <= tw_xy_w03_d7;
        tw_xy_w03_d9 <= tw_xy_w03_d8;
        tw_xy_w03_d10 <= tw_xy_w03_d9;
        tw_xy_w03_d11 <= tw_xy_w03_d10;
        tw_xy_w03_d12 <= tw_xy_w03_d11;
    end
end

assign tw_xy_w03_final = tw_xy_w03_d12;

reg [`DW-1:0] tw_xy_w03_square_d1, tw_xy_w03_square_d2, tw_xy_w03_square_d3, tw_xy_w03_square_d4, tw_xy_w03_square_d5, tw_xy_w03_square_d6, tw_xy_w03_square_d7, tw_xy_w03_square_d8;
wire [`DW-1:0] tw_xy_w03_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w03_square_d1 <= {(`DW){1'b0}};
        tw_xy_w03_square_d2 <= {(`DW){1'b0}};
        tw_xy_w03_square_d3 <= {(`DW){1'b0}};
        tw_xy_w03_square_d4 <= {(`DW){1'b0}};
        tw_xy_w03_square_d5 <= {(`DW){1'b0}};
        tw_xy_w03_square_d6 <= {(`DW){1'b0}};
        tw_xy_w03_square_d7 <= {(`DW){1'b0}};
        tw_xy_w03_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w03_square_d1 <= tw_xy_w03_square;
        tw_xy_w03_square_d2 <= tw_xy_w03_square_d1;
        tw_xy_w03_square_d3 <= tw_xy_w03_square_d2;
        tw_xy_w03_square_d4 <= tw_xy_w03_square_d3;
        tw_xy_w03_square_d5 <= tw_xy_w03_square_d4;
        tw_xy_w03_square_d6 <= tw_xy_w03_square_d5;
        tw_xy_w03_square_d7 <= tw_xy_w03_square_d6;
        tw_xy_w03_square_d8 <= tw_xy_w03_square_d7;
    end
end

assign tw_xy_w03_square_final = tw_xy_w03_square_d8;

reg [`DW-1:0] tw_xy_w03_fourthpower_d1, tw_xy_w03_fourthpower_d2, tw_xy_w03_fourthpower_d3, tw_xy_w03_fourthpower_d4;
wire [`DW-1:0] tw_xy_w03_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w03_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w03_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w03_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w03_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w03_fourthpower_d1 <= tw_xy_w03_fourthpower;
        tw_xy_w03_fourthpower_d2 <= tw_xy_w03_fourthpower_d1;
        tw_xy_w03_fourthpower_d3 <= tw_xy_w03_fourthpower_d2;
        tw_xy_w03_fourthpower_d4 <= tw_xy_w03_fourthpower_d3;
    end
end

assign tw_xy_w03_fourthpower_final = tw_xy_w03_fourthpower_d4;

reg [`DW-1:0] tw_xy_w04_d1, tw_xy_w04_d2, tw_xy_w04_d3, tw_xy_w04_d4, tw_xy_w04_d5, tw_xy_w04_d6, tw_xy_w04_d7, tw_xy_w04_d8, tw_xy_w04_d9, tw_xy_w04_d10, tw_xy_w04_d11, tw_xy_w04_d12;
wire [`DW-1:0] tw_xy_w04_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w04_d1 <= {(`DW){1'b0}};
        tw_xy_w04_d2 <= {(`DW){1'b0}};
        tw_xy_w04_d3 <= {(`DW){1'b0}};
        tw_xy_w04_d4 <= {(`DW){1'b0}};
        tw_xy_w04_d5 <= {(`DW){1'b0}};
        tw_xy_w04_d6 <= {(`DW){1'b0}};
        tw_xy_w04_d7 <= {(`DW){1'b0}};
        tw_xy_w04_d8 <= {(`DW){1'b0}};
        tw_xy_w04_d9 <= {(`DW){1'b0}};
        tw_xy_w04_d10 <= {(`DW){1'b0}};
        tw_xy_w04_d11 <= {(`DW){1'b0}};
        tw_xy_w04_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w04_d1 <= tw_xy_w04;
        tw_xy_w04_d2 <= tw_xy_w04_d1;
        tw_xy_w04_d3 <= tw_xy_w04_d2;
        tw_xy_w04_d4 <= tw_xy_w04_d3;
        tw_xy_w04_d5 <= tw_xy_w04_d4;
        tw_xy_w04_d6 <= tw_xy_w04_d5;
        tw_xy_w04_d7 <= tw_xy_w04_d6;
        tw_xy_w04_d8 <= tw_xy_w04_d7;
        tw_xy_w04_d9 <= tw_xy_w04_d8;
        tw_xy_w04_d10 <= tw_xy_w04_d9;
        tw_xy_w04_d11 <= tw_xy_w04_d10;
        tw_xy_w04_d12 <= tw_xy_w04_d11;
    end
end

assign tw_xy_w04_final = tw_xy_w04_d12;

reg [`DW-1:0] tw_xy_w04_square_d1, tw_xy_w04_square_d2, tw_xy_w04_square_d3, tw_xy_w04_square_d4, tw_xy_w04_square_d5, tw_xy_w04_square_d6, tw_xy_w04_square_d7, tw_xy_w04_square_d8;
wire [`DW-1:0] tw_xy_w04_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w04_square_d1 <= {(`DW){1'b0}};
        tw_xy_w04_square_d2 <= {(`DW){1'b0}};
        tw_xy_w04_square_d3 <= {(`DW){1'b0}};
        tw_xy_w04_square_d4 <= {(`DW){1'b0}};
        tw_xy_w04_square_d5 <= {(`DW){1'b0}};
        tw_xy_w04_square_d6 <= {(`DW){1'b0}};
        tw_xy_w04_square_d7 <= {(`DW){1'b0}};
        tw_xy_w04_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w04_square_d1 <= tw_xy_w04_square;
        tw_xy_w04_square_d2 <= tw_xy_w04_square_d1;
        tw_xy_w04_square_d3 <= tw_xy_w04_square_d2;
        tw_xy_w04_square_d4 <= tw_xy_w04_square_d3;
        tw_xy_w04_square_d5 <= tw_xy_w04_square_d4;
        tw_xy_w04_square_d6 <= tw_xy_w04_square_d5;
        tw_xy_w04_square_d7 <= tw_xy_w04_square_d6;
        tw_xy_w04_square_d8 <= tw_xy_w04_square_d7;
    end
end

assign tw_xy_w04_square_final = tw_xy_w04_square_d8;

reg [`DW-1:0] tw_xy_w04_fourthpower_d1, tw_xy_w04_fourthpower_d2, tw_xy_w04_fourthpower_d3, tw_xy_w04_fourthpower_d4;
wire [`DW-1:0] tw_xy_w04_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w04_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w04_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w04_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w04_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w04_fourthpower_d1 <= tw_xy_w04_fourthpower;
        tw_xy_w04_fourthpower_d2 <= tw_xy_w04_fourthpower_d1;
        tw_xy_w04_fourthpower_d3 <= tw_xy_w04_fourthpower_d2;
        tw_xy_w04_fourthpower_d4 <= tw_xy_w04_fourthpower_d3;
    end
end

assign tw_xy_w04_fourthpower_final = tw_xy_w04_fourthpower_d4;

reg [`DW-1:0] tw_xy_w05_d1, tw_xy_w05_d2, tw_xy_w05_d3, tw_xy_w05_d4, tw_xy_w05_d5, tw_xy_w05_d6, tw_xy_w05_d7, tw_xy_w05_d8, tw_xy_w05_d9, tw_xy_w05_d10, tw_xy_w05_d11, tw_xy_w05_d12;
wire [`DW-1:0] tw_xy_w05_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w05_d1 <= {(`DW){1'b0}};
        tw_xy_w05_d2 <= {(`DW){1'b0}};
        tw_xy_w05_d3 <= {(`DW){1'b0}};
        tw_xy_w05_d4 <= {(`DW){1'b0}};
        tw_xy_w05_d5 <= {(`DW){1'b0}};
        tw_xy_w05_d6 <= {(`DW){1'b0}};
        tw_xy_w05_d7 <= {(`DW){1'b0}};
        tw_xy_w05_d8 <= {(`DW){1'b0}};
        tw_xy_w05_d9 <= {(`DW){1'b0}};
        tw_xy_w05_d10 <= {(`DW){1'b0}};
        tw_xy_w05_d11 <= {(`DW){1'b0}};
        tw_xy_w05_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w05_d1 <= tw_xy_w05;
        tw_xy_w05_d2 <= tw_xy_w05_d1;
        tw_xy_w05_d3 <= tw_xy_w05_d2;
        tw_xy_w05_d4 <= tw_xy_w05_d3;
        tw_xy_w05_d5 <= tw_xy_w05_d4;
        tw_xy_w05_d6 <= tw_xy_w05_d5;
        tw_xy_w05_d7 <= tw_xy_w05_d6;
        tw_xy_w05_d8 <= tw_xy_w05_d7;
        tw_xy_w05_d9 <= tw_xy_w05_d8;
        tw_xy_w05_d10 <= tw_xy_w05_d9;
        tw_xy_w05_d11 <= tw_xy_w05_d10;
        tw_xy_w05_d12 <= tw_xy_w05_d11;
    end
end

assign tw_xy_w05_final = tw_xy_w05_d12;

reg [`DW-1:0] tw_xy_w05_square_d1, tw_xy_w05_square_d2, tw_xy_w05_square_d3, tw_xy_w05_square_d4, tw_xy_w05_square_d5, tw_xy_w05_square_d6, tw_xy_w05_square_d7, tw_xy_w05_square_d8;
wire [`DW-1:0] tw_xy_w05_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w05_square_d1 <= {(`DW){1'b0}};
        tw_xy_w05_square_d2 <= {(`DW){1'b0}};
        tw_xy_w05_square_d3 <= {(`DW){1'b0}};
        tw_xy_w05_square_d4 <= {(`DW){1'b0}};
        tw_xy_w05_square_d5 <= {(`DW){1'b0}};
        tw_xy_w05_square_d6 <= {(`DW){1'b0}};
        tw_xy_w05_square_d7 <= {(`DW){1'b0}};
        tw_xy_w05_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w05_square_d1 <= tw_xy_w05_square;
        tw_xy_w05_square_d2 <= tw_xy_w05_square_d1;
        tw_xy_w05_square_d3 <= tw_xy_w05_square_d2;
        tw_xy_w05_square_d4 <= tw_xy_w05_square_d3;
        tw_xy_w05_square_d5 <= tw_xy_w05_square_d4;
        tw_xy_w05_square_d6 <= tw_xy_w05_square_d5;
        tw_xy_w05_square_d7 <= tw_xy_w05_square_d6;
        tw_xy_w05_square_d8 <= tw_xy_w05_square_d7;
    end
end

assign tw_xy_w05_square_final = tw_xy_w05_square_d8;

reg [`DW-1:0] tw_xy_w05_fourthpower_d1, tw_xy_w05_fourthpower_d2, tw_xy_w05_fourthpower_d3, tw_xy_w05_fourthpower_d4;
wire [`DW-1:0] tw_xy_w05_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w05_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w05_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w05_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w05_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w05_fourthpower_d1 <= tw_xy_w05_fourthpower;
        tw_xy_w05_fourthpower_d2 <= tw_xy_w05_fourthpower_d1;
        tw_xy_w05_fourthpower_d3 <= tw_xy_w05_fourthpower_d2;
        tw_xy_w05_fourthpower_d4 <= tw_xy_w05_fourthpower_d3;
    end
end

assign tw_xy_w05_fourthpower_final = tw_xy_w05_fourthpower_d4;

reg [`DW-1:0] tw_xy_w06_d1, tw_xy_w06_d2, tw_xy_w06_d3, tw_xy_w06_d4, tw_xy_w06_d5, tw_xy_w06_d6, tw_xy_w06_d7, tw_xy_w06_d8, tw_xy_w06_d9, tw_xy_w06_d10, tw_xy_w06_d11, tw_xy_w06_d12;
wire [`DW-1:0] tw_xy_w06_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w06_d1 <= {(`DW){1'b0}};
        tw_xy_w06_d2 <= {(`DW){1'b0}};
        tw_xy_w06_d3 <= {(`DW){1'b0}};
        tw_xy_w06_d4 <= {(`DW){1'b0}};
        tw_xy_w06_d5 <= {(`DW){1'b0}};
        tw_xy_w06_d6 <= {(`DW){1'b0}};
        tw_xy_w06_d7 <= {(`DW){1'b0}};
        tw_xy_w06_d8 <= {(`DW){1'b0}};
        tw_xy_w06_d9 <= {(`DW){1'b0}};
        tw_xy_w06_d10 <= {(`DW){1'b0}};
        tw_xy_w06_d11 <= {(`DW){1'b0}};
        tw_xy_w06_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w06_d1 <= tw_xy_w06;
        tw_xy_w06_d2 <= tw_xy_w06_d1;
        tw_xy_w06_d3 <= tw_xy_w06_d2;
        tw_xy_w06_d4 <= tw_xy_w06_d3;
        tw_xy_w06_d5 <= tw_xy_w06_d4;
        tw_xy_w06_d6 <= tw_xy_w06_d5;
        tw_xy_w06_d7 <= tw_xy_w06_d6;
        tw_xy_w06_d8 <= tw_xy_w06_d7;
        tw_xy_w06_d9 <= tw_xy_w06_d8;
        tw_xy_w06_d10 <= tw_xy_w06_d9;
        tw_xy_w06_d11 <= tw_xy_w06_d10;
        tw_xy_w06_d12 <= tw_xy_w06_d11;
    end
end

assign tw_xy_w06_final = tw_xy_w06_d12;

reg [`DW-1:0] tw_xy_w06_square_d1, tw_xy_w06_square_d2, tw_xy_w06_square_d3, tw_xy_w06_square_d4, tw_xy_w06_square_d5, tw_xy_w06_square_d6, tw_xy_w06_square_d7, tw_xy_w06_square_d8;
wire [`DW-1:0] tw_xy_w06_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w06_square_d1 <= {(`DW){1'b0}};
        tw_xy_w06_square_d2 <= {(`DW){1'b0}};
        tw_xy_w06_square_d3 <= {(`DW){1'b0}};
        tw_xy_w06_square_d4 <= {(`DW){1'b0}};
        tw_xy_w06_square_d5 <= {(`DW){1'b0}};
        tw_xy_w06_square_d6 <= {(`DW){1'b0}};
        tw_xy_w06_square_d7 <= {(`DW){1'b0}};
        tw_xy_w06_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w06_square_d1 <= tw_xy_w06_square;
        tw_xy_w06_square_d2 <= tw_xy_w06_square_d1;
        tw_xy_w06_square_d3 <= tw_xy_w06_square_d2;
        tw_xy_w06_square_d4 <= tw_xy_w06_square_d3;
        tw_xy_w06_square_d5 <= tw_xy_w06_square_d4;
        tw_xy_w06_square_d6 <= tw_xy_w06_square_d5;
        tw_xy_w06_square_d7 <= tw_xy_w06_square_d6;
        tw_xy_w06_square_d8 <= tw_xy_w06_square_d7;
    end
end

assign tw_xy_w06_square_final = tw_xy_w06_square_d8;

reg [`DW-1:0] tw_xy_w06_fourthpower_d1, tw_xy_w06_fourthpower_d2, tw_xy_w06_fourthpower_d3, tw_xy_w06_fourthpower_d4;
wire [`DW-1:0] tw_xy_w06_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w06_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w06_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w06_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w06_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w06_fourthpower_d1 <= tw_xy_w06_fourthpower;
        tw_xy_w06_fourthpower_d2 <= tw_xy_w06_fourthpower_d1;
        tw_xy_w06_fourthpower_d3 <= tw_xy_w06_fourthpower_d2;
        tw_xy_w06_fourthpower_d4 <= tw_xy_w06_fourthpower_d3;
    end
end

assign tw_xy_w06_fourthpower_final = tw_xy_w06_fourthpower_d4;

reg [`DW-1:0] tw_xy_w07_d1, tw_xy_w07_d2, tw_xy_w07_d3, tw_xy_w07_d4, tw_xy_w07_d5, tw_xy_w07_d6, tw_xy_w07_d7, tw_xy_w07_d8, tw_xy_w07_d9, tw_xy_w07_d10, tw_xy_w07_d11, tw_xy_w07_d12;
wire [`DW-1:0] tw_xy_w07_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w07_d1 <= {(`DW){1'b0}};
        tw_xy_w07_d2 <= {(`DW){1'b0}};
        tw_xy_w07_d3 <= {(`DW){1'b0}};
        tw_xy_w07_d4 <= {(`DW){1'b0}};
        tw_xy_w07_d5 <= {(`DW){1'b0}};
        tw_xy_w07_d6 <= {(`DW){1'b0}};
        tw_xy_w07_d7 <= {(`DW){1'b0}};
        tw_xy_w07_d8 <= {(`DW){1'b0}};
        tw_xy_w07_d9 <= {(`DW){1'b0}};
        tw_xy_w07_d10 <= {(`DW){1'b0}};
        tw_xy_w07_d11 <= {(`DW){1'b0}};
        tw_xy_w07_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w07_d1 <= tw_xy_w07;
        tw_xy_w07_d2 <= tw_xy_w07_d1;
        tw_xy_w07_d3 <= tw_xy_w07_d2;
        tw_xy_w07_d4 <= tw_xy_w07_d3;
        tw_xy_w07_d5 <= tw_xy_w07_d4;
        tw_xy_w07_d6 <= tw_xy_w07_d5;
        tw_xy_w07_d7 <= tw_xy_w07_d6;
        tw_xy_w07_d8 <= tw_xy_w07_d7;
        tw_xy_w07_d9 <= tw_xy_w07_d8;
        tw_xy_w07_d10 <= tw_xy_w07_d9;
        tw_xy_w07_d11 <= tw_xy_w07_d10;
        tw_xy_w07_d12 <= tw_xy_w07_d11;
    end
end

assign tw_xy_w07_final = tw_xy_w07_d12;

reg [`DW-1:0] tw_xy_w07_square_d1, tw_xy_w07_square_d2, tw_xy_w07_square_d3, tw_xy_w07_square_d4, tw_xy_w07_square_d5, tw_xy_w07_square_d6, tw_xy_w07_square_d7, tw_xy_w07_square_d8;
wire [`DW-1:0] tw_xy_w07_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w07_square_d1 <= {(`DW){1'b0}};
        tw_xy_w07_square_d2 <= {(`DW){1'b0}};
        tw_xy_w07_square_d3 <= {(`DW){1'b0}};
        tw_xy_w07_square_d4 <= {(`DW){1'b0}};
        tw_xy_w07_square_d5 <= {(`DW){1'b0}};
        tw_xy_w07_square_d6 <= {(`DW){1'b0}};
        tw_xy_w07_square_d7 <= {(`DW){1'b0}};
        tw_xy_w07_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w07_square_d1 <= tw_xy_w07_square;
        tw_xy_w07_square_d2 <= tw_xy_w07_square_d1;
        tw_xy_w07_square_d3 <= tw_xy_w07_square_d2;
        tw_xy_w07_square_d4 <= tw_xy_w07_square_d3;
        tw_xy_w07_square_d5 <= tw_xy_w07_square_d4;
        tw_xy_w07_square_d6 <= tw_xy_w07_square_d5;
        tw_xy_w07_square_d7 <= tw_xy_w07_square_d6;
        tw_xy_w07_square_d8 <= tw_xy_w07_square_d7;
    end
end

assign tw_xy_w07_square_final = tw_xy_w07_square_d8;

reg [`DW-1:0] tw_xy_w07_fourthpower_d1, tw_xy_w07_fourthpower_d2, tw_xy_w07_fourthpower_d3, tw_xy_w07_fourthpower_d4;
wire [`DW-1:0] tw_xy_w07_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w07_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w07_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w07_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w07_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w07_fourthpower_d1 <= tw_xy_w07_fourthpower;
        tw_xy_w07_fourthpower_d2 <= tw_xy_w07_fourthpower_d1;
        tw_xy_w07_fourthpower_d3 <= tw_xy_w07_fourthpower_d2;
        tw_xy_w07_fourthpower_d4 <= tw_xy_w07_fourthpower_d3;
    end
end

assign tw_xy_w07_fourthpower_final = tw_xy_w07_fourthpower_d4;

reg [`DW-1:0] tw_xy_w08_d1, tw_xy_w08_d2, tw_xy_w08_d3, tw_xy_w08_d4, tw_xy_w08_d5, tw_xy_w08_d6, tw_xy_w08_d7, tw_xy_w08_d8, tw_xy_w08_d9, tw_xy_w08_d10, tw_xy_w08_d11, tw_xy_w08_d12;
wire [`DW-1:0] tw_xy_w08_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w08_d1 <= {(`DW){1'b0}};
        tw_xy_w08_d2 <= {(`DW){1'b0}};
        tw_xy_w08_d3 <= {(`DW){1'b0}};
        tw_xy_w08_d4 <= {(`DW){1'b0}};
        tw_xy_w08_d5 <= {(`DW){1'b0}};
        tw_xy_w08_d6 <= {(`DW){1'b0}};
        tw_xy_w08_d7 <= {(`DW){1'b0}};
        tw_xy_w08_d8 <= {(`DW){1'b0}};
        tw_xy_w08_d9 <= {(`DW){1'b0}};
        tw_xy_w08_d10 <= {(`DW){1'b0}};
        tw_xy_w08_d11 <= {(`DW){1'b0}};
        tw_xy_w08_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w08_d1 <= tw_xy_w08;
        tw_xy_w08_d2 <= tw_xy_w08_d1;
        tw_xy_w08_d3 <= tw_xy_w08_d2;
        tw_xy_w08_d4 <= tw_xy_w08_d3;
        tw_xy_w08_d5 <= tw_xy_w08_d4;
        tw_xy_w08_d6 <= tw_xy_w08_d5;
        tw_xy_w08_d7 <= tw_xy_w08_d6;
        tw_xy_w08_d8 <= tw_xy_w08_d7;
        tw_xy_w08_d9 <= tw_xy_w08_d8;
        tw_xy_w08_d10 <= tw_xy_w08_d9;
        tw_xy_w08_d11 <= tw_xy_w08_d10;
        tw_xy_w08_d12 <= tw_xy_w08_d11;
    end
end

assign tw_xy_w08_final = tw_xy_w08_d12;

reg [`DW-1:0] tw_xy_w08_square_d1, tw_xy_w08_square_d2, tw_xy_w08_square_d3, tw_xy_w08_square_d4, tw_xy_w08_square_d5, tw_xy_w08_square_d6, tw_xy_w08_square_d7, tw_xy_w08_square_d8;
wire [`DW-1:0] tw_xy_w08_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w08_square_d1 <= {(`DW){1'b0}};
        tw_xy_w08_square_d2 <= {(`DW){1'b0}};
        tw_xy_w08_square_d3 <= {(`DW){1'b0}};
        tw_xy_w08_square_d4 <= {(`DW){1'b0}};
        tw_xy_w08_square_d5 <= {(`DW){1'b0}};
        tw_xy_w08_square_d6 <= {(`DW){1'b0}};
        tw_xy_w08_square_d7 <= {(`DW){1'b0}};
        tw_xy_w08_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w08_square_d1 <= tw_xy_w08_square;
        tw_xy_w08_square_d2 <= tw_xy_w08_square_d1;
        tw_xy_w08_square_d3 <= tw_xy_w08_square_d2;
        tw_xy_w08_square_d4 <= tw_xy_w08_square_d3;
        tw_xy_w08_square_d5 <= tw_xy_w08_square_d4;
        tw_xy_w08_square_d6 <= tw_xy_w08_square_d5;
        tw_xy_w08_square_d7 <= tw_xy_w08_square_d6;
        tw_xy_w08_square_d8 <= tw_xy_w08_square_d7;
    end
end

assign tw_xy_w08_square_final = tw_xy_w08_square_d8;

reg [`DW-1:0] tw_xy_w08_fourthpower_d1, tw_xy_w08_fourthpower_d2, tw_xy_w08_fourthpower_d3, tw_xy_w08_fourthpower_d4;
wire [`DW-1:0] tw_xy_w08_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w08_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w08_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w08_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w08_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w08_fourthpower_d1 <= tw_xy_w08_fourthpower;
        tw_xy_w08_fourthpower_d2 <= tw_xy_w08_fourthpower_d1;
        tw_xy_w08_fourthpower_d3 <= tw_xy_w08_fourthpower_d2;
        tw_xy_w08_fourthpower_d4 <= tw_xy_w08_fourthpower_d3;
    end
end

assign tw_xy_w08_fourthpower_final = tw_xy_w08_fourthpower_d4;

reg [`DW-1:0] tw_xy_w09_d1, tw_xy_w09_d2, tw_xy_w09_d3, tw_xy_w09_d4, tw_xy_w09_d5, tw_xy_w09_d6, tw_xy_w09_d7, tw_xy_w09_d8, tw_xy_w09_d9, tw_xy_w09_d10, tw_xy_w09_d11, tw_xy_w09_d12;
wire [`DW-1:0] tw_xy_w09_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w09_d1 <= {(`DW){1'b0}};
        tw_xy_w09_d2 <= {(`DW){1'b0}};
        tw_xy_w09_d3 <= {(`DW){1'b0}};
        tw_xy_w09_d4 <= {(`DW){1'b0}};
        tw_xy_w09_d5 <= {(`DW){1'b0}};
        tw_xy_w09_d6 <= {(`DW){1'b0}};
        tw_xy_w09_d7 <= {(`DW){1'b0}};
        tw_xy_w09_d8 <= {(`DW){1'b0}};
        tw_xy_w09_d9 <= {(`DW){1'b0}};
        tw_xy_w09_d10 <= {(`DW){1'b0}};
        tw_xy_w09_d11 <= {(`DW){1'b0}};
        tw_xy_w09_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w09_d1 <= tw_xy_w09;
        tw_xy_w09_d2 <= tw_xy_w09_d1;
        tw_xy_w09_d3 <= tw_xy_w09_d2;
        tw_xy_w09_d4 <= tw_xy_w09_d3;
        tw_xy_w09_d5 <= tw_xy_w09_d4;
        tw_xy_w09_d6 <= tw_xy_w09_d5;
        tw_xy_w09_d7 <= tw_xy_w09_d6;
        tw_xy_w09_d8 <= tw_xy_w09_d7;
        tw_xy_w09_d9 <= tw_xy_w09_d8;
        tw_xy_w09_d10 <= tw_xy_w09_d9;
        tw_xy_w09_d11 <= tw_xy_w09_d10;
        tw_xy_w09_d12 <= tw_xy_w09_d11;
    end
end

assign tw_xy_w09_final = tw_xy_w09_d12;

reg [`DW-1:0] tw_xy_w09_square_d1, tw_xy_w09_square_d2, tw_xy_w09_square_d3, tw_xy_w09_square_d4, tw_xy_w09_square_d5, tw_xy_w09_square_d6, tw_xy_w09_square_d7, tw_xy_w09_square_d8;
wire [`DW-1:0] tw_xy_w09_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w09_square_d1 <= {(`DW){1'b0}};
        tw_xy_w09_square_d2 <= {(`DW){1'b0}};
        tw_xy_w09_square_d3 <= {(`DW){1'b0}};
        tw_xy_w09_square_d4 <= {(`DW){1'b0}};
        tw_xy_w09_square_d5 <= {(`DW){1'b0}};
        tw_xy_w09_square_d6 <= {(`DW){1'b0}};
        tw_xy_w09_square_d7 <= {(`DW){1'b0}};
        tw_xy_w09_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w09_square_d1 <= tw_xy_w09_square;
        tw_xy_w09_square_d2 <= tw_xy_w09_square_d1;
        tw_xy_w09_square_d3 <= tw_xy_w09_square_d2;
        tw_xy_w09_square_d4 <= tw_xy_w09_square_d3;
        tw_xy_w09_square_d5 <= tw_xy_w09_square_d4;
        tw_xy_w09_square_d6 <= tw_xy_w09_square_d5;
        tw_xy_w09_square_d7 <= tw_xy_w09_square_d6;
        tw_xy_w09_square_d8 <= tw_xy_w09_square_d7;
    end
end

assign tw_xy_w09_square_final = tw_xy_w09_square_d8;

reg [`DW-1:0] tw_xy_w09_fourthpower_d1, tw_xy_w09_fourthpower_d2, tw_xy_w09_fourthpower_d3, tw_xy_w09_fourthpower_d4;
wire [`DW-1:0] tw_xy_w09_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w09_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w09_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w09_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w09_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w09_fourthpower_d1 <= tw_xy_w09_fourthpower;
        tw_xy_w09_fourthpower_d2 <= tw_xy_w09_fourthpower_d1;
        tw_xy_w09_fourthpower_d3 <= tw_xy_w09_fourthpower_d2;
        tw_xy_w09_fourthpower_d4 <= tw_xy_w09_fourthpower_d3;
    end
end

assign tw_xy_w09_fourthpower_final = tw_xy_w09_fourthpower_d4;

reg [`DW-1:0] tw_xy_w10_d1, tw_xy_w10_d2, tw_xy_w10_d3, tw_xy_w10_d4, tw_xy_w10_d5, tw_xy_w10_d6, tw_xy_w10_d7, tw_xy_w10_d8, tw_xy_w10_d9, tw_xy_w10_d10, tw_xy_w10_d11, tw_xy_w10_d12;
wire [`DW-1:0] tw_xy_w10_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w10_d1 <= {(`DW){1'b0}};
        tw_xy_w10_d2 <= {(`DW){1'b0}};
        tw_xy_w10_d3 <= {(`DW){1'b0}};
        tw_xy_w10_d4 <= {(`DW){1'b0}};
        tw_xy_w10_d5 <= {(`DW){1'b0}};
        tw_xy_w10_d6 <= {(`DW){1'b0}};
        tw_xy_w10_d7 <= {(`DW){1'b0}};
        tw_xy_w10_d8 <= {(`DW){1'b0}};
        tw_xy_w10_d9 <= {(`DW){1'b0}};
        tw_xy_w10_d10 <= {(`DW){1'b0}};
        tw_xy_w10_d11 <= {(`DW){1'b0}};
        tw_xy_w10_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w10_d1 <= tw_xy_w10;
        tw_xy_w10_d2 <= tw_xy_w10_d1;
        tw_xy_w10_d3 <= tw_xy_w10_d2;
        tw_xy_w10_d4 <= tw_xy_w10_d3;
        tw_xy_w10_d5 <= tw_xy_w10_d4;
        tw_xy_w10_d6 <= tw_xy_w10_d5;
        tw_xy_w10_d7 <= tw_xy_w10_d6;
        tw_xy_w10_d8 <= tw_xy_w10_d7;
        tw_xy_w10_d9 <= tw_xy_w10_d8;
        tw_xy_w10_d10 <= tw_xy_w10_d9;
        tw_xy_w10_d11 <= tw_xy_w10_d10;
        tw_xy_w10_d12 <= tw_xy_w10_d11;
    end
end

assign tw_xy_w10_final = tw_xy_w10_d12;

reg [`DW-1:0] tw_xy_w10_square_d1, tw_xy_w10_square_d2, tw_xy_w10_square_d3, tw_xy_w10_square_d4, tw_xy_w10_square_d5, tw_xy_w10_square_d6, tw_xy_w10_square_d7, tw_xy_w10_square_d8;
wire [`DW-1:0] tw_xy_w10_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w10_square_d1 <= {(`DW){1'b0}};
        tw_xy_w10_square_d2 <= {(`DW){1'b0}};
        tw_xy_w10_square_d3 <= {(`DW){1'b0}};
        tw_xy_w10_square_d4 <= {(`DW){1'b0}};
        tw_xy_w10_square_d5 <= {(`DW){1'b0}};
        tw_xy_w10_square_d6 <= {(`DW){1'b0}};
        tw_xy_w10_square_d7 <= {(`DW){1'b0}};
        tw_xy_w10_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w10_square_d1 <= tw_xy_w10_square;
        tw_xy_w10_square_d2 <= tw_xy_w10_square_d1;
        tw_xy_w10_square_d3 <= tw_xy_w10_square_d2;
        tw_xy_w10_square_d4 <= tw_xy_w10_square_d3;
        tw_xy_w10_square_d5 <= tw_xy_w10_square_d4;
        tw_xy_w10_square_d6 <= tw_xy_w10_square_d5;
        tw_xy_w10_square_d7 <= tw_xy_w10_square_d6;
        tw_xy_w10_square_d8 <= tw_xy_w10_square_d7;
    end
end

assign tw_xy_w10_square_final = tw_xy_w10_square_d8;

reg [`DW-1:0] tw_xy_w10_fourthpower_d1, tw_xy_w10_fourthpower_d2, tw_xy_w10_fourthpower_d3, tw_xy_w10_fourthpower_d4;
wire [`DW-1:0] tw_xy_w10_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w10_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w10_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w10_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w10_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w10_fourthpower_d1 <= tw_xy_w10_fourthpower;
        tw_xy_w10_fourthpower_d2 <= tw_xy_w10_fourthpower_d1;
        tw_xy_w10_fourthpower_d3 <= tw_xy_w10_fourthpower_d2;
        tw_xy_w10_fourthpower_d4 <= tw_xy_w10_fourthpower_d3;
    end
end

assign tw_xy_w10_fourthpower_final = tw_xy_w10_fourthpower_d4;

reg [`DW-1:0] tw_xy_w11_d1, tw_xy_w11_d2, tw_xy_w11_d3, tw_xy_w11_d4, tw_xy_w11_d5, tw_xy_w11_d6, tw_xy_w11_d7, tw_xy_w11_d8, tw_xy_w11_d9, tw_xy_w11_d10, tw_xy_w11_d11, tw_xy_w11_d12;
wire [`DW-1:0] tw_xy_w11_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w11_d1 <= {(`DW){1'b0}};
        tw_xy_w11_d2 <= {(`DW){1'b0}};
        tw_xy_w11_d3 <= {(`DW){1'b0}};
        tw_xy_w11_d4 <= {(`DW){1'b0}};
        tw_xy_w11_d5 <= {(`DW){1'b0}};
        tw_xy_w11_d6 <= {(`DW){1'b0}};
        tw_xy_w11_d7 <= {(`DW){1'b0}};
        tw_xy_w11_d8 <= {(`DW){1'b0}};
        tw_xy_w11_d9 <= {(`DW){1'b0}};
        tw_xy_w11_d10 <= {(`DW){1'b0}};
        tw_xy_w11_d11 <= {(`DW){1'b0}};
        tw_xy_w11_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w11_d1 <= tw_xy_w11;
        tw_xy_w11_d2 <= tw_xy_w11_d1;
        tw_xy_w11_d3 <= tw_xy_w11_d2;
        tw_xy_w11_d4 <= tw_xy_w11_d3;
        tw_xy_w11_d5 <= tw_xy_w11_d4;
        tw_xy_w11_d6 <= tw_xy_w11_d5;
        tw_xy_w11_d7 <= tw_xy_w11_d6;
        tw_xy_w11_d8 <= tw_xy_w11_d7;
        tw_xy_w11_d9 <= tw_xy_w11_d8;
        tw_xy_w11_d10 <= tw_xy_w11_d9;
        tw_xy_w11_d11 <= tw_xy_w11_d10;
        tw_xy_w11_d12 <= tw_xy_w11_d11;
    end
end

assign tw_xy_w11_final = tw_xy_w11_d12;

reg [`DW-1:0] tw_xy_w11_square_d1, tw_xy_w11_square_d2, tw_xy_w11_square_d3, tw_xy_w11_square_d4, tw_xy_w11_square_d5, tw_xy_w11_square_d6, tw_xy_w11_square_d7, tw_xy_w11_square_d8;
wire [`DW-1:0] tw_xy_w11_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w11_square_d1 <= {(`DW){1'b0}};
        tw_xy_w11_square_d2 <= {(`DW){1'b0}};
        tw_xy_w11_square_d3 <= {(`DW){1'b0}};
        tw_xy_w11_square_d4 <= {(`DW){1'b0}};
        tw_xy_w11_square_d5 <= {(`DW){1'b0}};
        tw_xy_w11_square_d6 <= {(`DW){1'b0}};
        tw_xy_w11_square_d7 <= {(`DW){1'b0}};
        tw_xy_w11_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w11_square_d1 <= tw_xy_w11_square;
        tw_xy_w11_square_d2 <= tw_xy_w11_square_d1;
        tw_xy_w11_square_d3 <= tw_xy_w11_square_d2;
        tw_xy_w11_square_d4 <= tw_xy_w11_square_d3;
        tw_xy_w11_square_d5 <= tw_xy_w11_square_d4;
        tw_xy_w11_square_d6 <= tw_xy_w11_square_d5;
        tw_xy_w11_square_d7 <= tw_xy_w11_square_d6;
        tw_xy_w11_square_d8 <= tw_xy_w11_square_d7;
    end
end

assign tw_xy_w11_square_final = tw_xy_w11_square_d8;

reg [`DW-1:0] tw_xy_w11_fourthpower_d1, tw_xy_w11_fourthpower_d2, tw_xy_w11_fourthpower_d3, tw_xy_w11_fourthpower_d4;
wire [`DW-1:0] tw_xy_w11_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w11_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w11_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w11_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w11_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w11_fourthpower_d1 <= tw_xy_w11_fourthpower;
        tw_xy_w11_fourthpower_d2 <= tw_xy_w11_fourthpower_d1;
        tw_xy_w11_fourthpower_d3 <= tw_xy_w11_fourthpower_d2;
        tw_xy_w11_fourthpower_d4 <= tw_xy_w11_fourthpower_d3;
    end
end

assign tw_xy_w11_fourthpower_final = tw_xy_w11_fourthpower_d4;

reg [`DW-1:0] tw_xy_w12_d1, tw_xy_w12_d2, tw_xy_w12_d3, tw_xy_w12_d4, tw_xy_w12_d5, tw_xy_w12_d6, tw_xy_w12_d7, tw_xy_w12_d8, tw_xy_w12_d9, tw_xy_w12_d10, tw_xy_w12_d11, tw_xy_w12_d12;
wire [`DW-1:0] tw_xy_w12_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w12_d1 <= {(`DW){1'b0}};
        tw_xy_w12_d2 <= {(`DW){1'b0}};
        tw_xy_w12_d3 <= {(`DW){1'b0}};
        tw_xy_w12_d4 <= {(`DW){1'b0}};
        tw_xy_w12_d5 <= {(`DW){1'b0}};
        tw_xy_w12_d6 <= {(`DW){1'b0}};
        tw_xy_w12_d7 <= {(`DW){1'b0}};
        tw_xy_w12_d8 <= {(`DW){1'b0}};
        tw_xy_w12_d9 <= {(`DW){1'b0}};
        tw_xy_w12_d10 <= {(`DW){1'b0}};
        tw_xy_w12_d11 <= {(`DW){1'b0}};
        tw_xy_w12_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w12_d1 <= tw_xy_w12;
        tw_xy_w12_d2 <= tw_xy_w12_d1;
        tw_xy_w12_d3 <= tw_xy_w12_d2;
        tw_xy_w12_d4 <= tw_xy_w12_d3;
        tw_xy_w12_d5 <= tw_xy_w12_d4;
        tw_xy_w12_d6 <= tw_xy_w12_d5;
        tw_xy_w12_d7 <= tw_xy_w12_d6;
        tw_xy_w12_d8 <= tw_xy_w12_d7;
        tw_xy_w12_d9 <= tw_xy_w12_d8;
        tw_xy_w12_d10 <= tw_xy_w12_d9;
        tw_xy_w12_d11 <= tw_xy_w12_d10;
        tw_xy_w12_d12 <= tw_xy_w12_d11;
    end
end

assign tw_xy_w12_final = tw_xy_w12_d12;

reg [`DW-1:0] tw_xy_w12_square_d1, tw_xy_w12_square_d2, tw_xy_w12_square_d3, tw_xy_w12_square_d4, tw_xy_w12_square_d5, tw_xy_w12_square_d6, tw_xy_w12_square_d7, tw_xy_w12_square_d8;
wire [`DW-1:0] tw_xy_w12_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w12_square_d1 <= {(`DW){1'b0}};
        tw_xy_w12_square_d2 <= {(`DW){1'b0}};
        tw_xy_w12_square_d3 <= {(`DW){1'b0}};
        tw_xy_w12_square_d4 <= {(`DW){1'b0}};
        tw_xy_w12_square_d5 <= {(`DW){1'b0}};
        tw_xy_w12_square_d6 <= {(`DW){1'b0}};
        tw_xy_w12_square_d7 <= {(`DW){1'b0}};
        tw_xy_w12_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w12_square_d1 <= tw_xy_w12_square;
        tw_xy_w12_square_d2 <= tw_xy_w12_square_d1;
        tw_xy_w12_square_d3 <= tw_xy_w12_square_d2;
        tw_xy_w12_square_d4 <= tw_xy_w12_square_d3;
        tw_xy_w12_square_d5 <= tw_xy_w12_square_d4;
        tw_xy_w12_square_d6 <= tw_xy_w12_square_d5;
        tw_xy_w12_square_d7 <= tw_xy_w12_square_d6;
        tw_xy_w12_square_d8 <= tw_xy_w12_square_d7;
    end
end

assign tw_xy_w12_square_final = tw_xy_w12_square_d8;

reg [`DW-1:0] tw_xy_w12_fourthpower_d1, tw_xy_w12_fourthpower_d2, tw_xy_w12_fourthpower_d3, tw_xy_w12_fourthpower_d4;
wire [`DW-1:0] tw_xy_w12_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w12_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w12_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w12_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w12_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w12_fourthpower_d1 <= tw_xy_w12_fourthpower;
        tw_xy_w12_fourthpower_d2 <= tw_xy_w12_fourthpower_d1;
        tw_xy_w12_fourthpower_d3 <= tw_xy_w12_fourthpower_d2;
        tw_xy_w12_fourthpower_d4 <= tw_xy_w12_fourthpower_d3;
    end
end

assign tw_xy_w12_fourthpower_final = tw_xy_w12_fourthpower_d4;

reg [`DW-1:0] tw_xy_w13_d1, tw_xy_w13_d2, tw_xy_w13_d3, tw_xy_w13_d4, tw_xy_w13_d5, tw_xy_w13_d6, tw_xy_w13_d7, tw_xy_w13_d8, tw_xy_w13_d9, tw_xy_w13_d10, tw_xy_w13_d11, tw_xy_w13_d12;
wire [`DW-1:0] tw_xy_w13_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w13_d1 <= {(`DW){1'b0}};
        tw_xy_w13_d2 <= {(`DW){1'b0}};
        tw_xy_w13_d3 <= {(`DW){1'b0}};
        tw_xy_w13_d4 <= {(`DW){1'b0}};
        tw_xy_w13_d5 <= {(`DW){1'b0}};
        tw_xy_w13_d6 <= {(`DW){1'b0}};
        tw_xy_w13_d7 <= {(`DW){1'b0}};
        tw_xy_w13_d8 <= {(`DW){1'b0}};
        tw_xy_w13_d9 <= {(`DW){1'b0}};
        tw_xy_w13_d10 <= {(`DW){1'b0}};
        tw_xy_w13_d11 <= {(`DW){1'b0}};
        tw_xy_w13_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w13_d1 <= tw_xy_w13;
        tw_xy_w13_d2 <= tw_xy_w13_d1;
        tw_xy_w13_d3 <= tw_xy_w13_d2;
        tw_xy_w13_d4 <= tw_xy_w13_d3;
        tw_xy_w13_d5 <= tw_xy_w13_d4;
        tw_xy_w13_d6 <= tw_xy_w13_d5;
        tw_xy_w13_d7 <= tw_xy_w13_d6;
        tw_xy_w13_d8 <= tw_xy_w13_d7;
        tw_xy_w13_d9 <= tw_xy_w13_d8;
        tw_xy_w13_d10 <= tw_xy_w13_d9;
        tw_xy_w13_d11 <= tw_xy_w13_d10;
        tw_xy_w13_d12 <= tw_xy_w13_d11;
    end
end

assign tw_xy_w13_final = tw_xy_w13_d12;

reg [`DW-1:0] tw_xy_w13_square_d1, tw_xy_w13_square_d2, tw_xy_w13_square_d3, tw_xy_w13_square_d4, tw_xy_w13_square_d5, tw_xy_w13_square_d6, tw_xy_w13_square_d7, tw_xy_w13_square_d8;
wire [`DW-1:0] tw_xy_w13_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w13_square_d1 <= {(`DW){1'b0}};
        tw_xy_w13_square_d2 <= {(`DW){1'b0}};
        tw_xy_w13_square_d3 <= {(`DW){1'b0}};
        tw_xy_w13_square_d4 <= {(`DW){1'b0}};
        tw_xy_w13_square_d5 <= {(`DW){1'b0}};
        tw_xy_w13_square_d6 <= {(`DW){1'b0}};
        tw_xy_w13_square_d7 <= {(`DW){1'b0}};
        tw_xy_w13_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w13_square_d1 <= tw_xy_w13_square;
        tw_xy_w13_square_d2 <= tw_xy_w13_square_d1;
        tw_xy_w13_square_d3 <= tw_xy_w13_square_d2;
        tw_xy_w13_square_d4 <= tw_xy_w13_square_d3;
        tw_xy_w13_square_d5 <= tw_xy_w13_square_d4;
        tw_xy_w13_square_d6 <= tw_xy_w13_square_d5;
        tw_xy_w13_square_d7 <= tw_xy_w13_square_d6;
        tw_xy_w13_square_d8 <= tw_xy_w13_square_d7;
    end
end

assign tw_xy_w13_square_final = tw_xy_w13_square_d8;

reg [`DW-1:0] tw_xy_w13_fourthpower_d1, tw_xy_w13_fourthpower_d2, tw_xy_w13_fourthpower_d3, tw_xy_w13_fourthpower_d4;
wire [`DW-1:0] tw_xy_w13_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w13_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w13_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w13_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w13_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w13_fourthpower_d1 <= tw_xy_w13_fourthpower;
        tw_xy_w13_fourthpower_d2 <= tw_xy_w13_fourthpower_d1;
        tw_xy_w13_fourthpower_d3 <= tw_xy_w13_fourthpower_d2;
        tw_xy_w13_fourthpower_d4 <= tw_xy_w13_fourthpower_d3;
    end
end

assign tw_xy_w13_fourthpower_final = tw_xy_w13_fourthpower_d4;

reg [`DW-1:0] tw_xy_w14_d1, tw_xy_w14_d2, tw_xy_w14_d3, tw_xy_w14_d4, tw_xy_w14_d5, tw_xy_w14_d6, tw_xy_w14_d7, tw_xy_w14_d8, tw_xy_w14_d9, tw_xy_w14_d10, tw_xy_w14_d11, tw_xy_w14_d12;
wire [`DW-1:0] tw_xy_w14_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w14_d1 <= {(`DW){1'b0}};
        tw_xy_w14_d2 <= {(`DW){1'b0}};
        tw_xy_w14_d3 <= {(`DW){1'b0}};
        tw_xy_w14_d4 <= {(`DW){1'b0}};
        tw_xy_w14_d5 <= {(`DW){1'b0}};
        tw_xy_w14_d6 <= {(`DW){1'b0}};
        tw_xy_w14_d7 <= {(`DW){1'b0}};
        tw_xy_w14_d8 <= {(`DW){1'b0}};
        tw_xy_w14_d9 <= {(`DW){1'b0}};
        tw_xy_w14_d10 <= {(`DW){1'b0}};
        tw_xy_w14_d11 <= {(`DW){1'b0}};
        tw_xy_w14_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w14_d1 <= tw_xy_w14;
        tw_xy_w14_d2 <= tw_xy_w14_d1;
        tw_xy_w14_d3 <= tw_xy_w14_d2;
        tw_xy_w14_d4 <= tw_xy_w14_d3;
        tw_xy_w14_d5 <= tw_xy_w14_d4;
        tw_xy_w14_d6 <= tw_xy_w14_d5;
        tw_xy_w14_d7 <= tw_xy_w14_d6;
        tw_xy_w14_d8 <= tw_xy_w14_d7;
        tw_xy_w14_d9 <= tw_xy_w14_d8;
        tw_xy_w14_d10 <= tw_xy_w14_d9;
        tw_xy_w14_d11 <= tw_xy_w14_d10;
        tw_xy_w14_d12 <= tw_xy_w14_d11;
    end
end

assign tw_xy_w14_final = tw_xy_w14_d12;

reg [`DW-1:0] tw_xy_w14_square_d1, tw_xy_w14_square_d2, tw_xy_w14_square_d3, tw_xy_w14_square_d4, tw_xy_w14_square_d5, tw_xy_w14_square_d6, tw_xy_w14_square_d7, tw_xy_w14_square_d8;
wire [`DW-1:0] tw_xy_w14_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w14_square_d1 <= {(`DW){1'b0}};
        tw_xy_w14_square_d2 <= {(`DW){1'b0}};
        tw_xy_w14_square_d3 <= {(`DW){1'b0}};
        tw_xy_w14_square_d4 <= {(`DW){1'b0}};
        tw_xy_w14_square_d5 <= {(`DW){1'b0}};
        tw_xy_w14_square_d6 <= {(`DW){1'b0}};
        tw_xy_w14_square_d7 <= {(`DW){1'b0}};
        tw_xy_w14_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w14_square_d1 <= tw_xy_w14_square;
        tw_xy_w14_square_d2 <= tw_xy_w14_square_d1;
        tw_xy_w14_square_d3 <= tw_xy_w14_square_d2;
        tw_xy_w14_square_d4 <= tw_xy_w14_square_d3;
        tw_xy_w14_square_d5 <= tw_xy_w14_square_d4;
        tw_xy_w14_square_d6 <= tw_xy_w14_square_d5;
        tw_xy_w14_square_d7 <= tw_xy_w14_square_d6;
        tw_xy_w14_square_d8 <= tw_xy_w14_square_d7;
    end
end

assign tw_xy_w14_square_final = tw_xy_w14_square_d8;

reg [`DW-1:0] tw_xy_w14_fourthpower_d1, tw_xy_w14_fourthpower_d2, tw_xy_w14_fourthpower_d3, tw_xy_w14_fourthpower_d4;
wire [`DW-1:0] tw_xy_w14_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w14_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w14_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w14_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w14_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w14_fourthpower_d1 <= tw_xy_w14_fourthpower;
        tw_xy_w14_fourthpower_d2 <= tw_xy_w14_fourthpower_d1;
        tw_xy_w14_fourthpower_d3 <= tw_xy_w14_fourthpower_d2;
        tw_xy_w14_fourthpower_d4 <= tw_xy_w14_fourthpower_d3;
    end
end

assign tw_xy_w14_fourthpower_final = tw_xy_w14_fourthpower_d4;

reg [`DW-1:0] tw_xy_w15_d1, tw_xy_w15_d2, tw_xy_w15_d3, tw_xy_w15_d4, tw_xy_w15_d5, tw_xy_w15_d6, tw_xy_w15_d7, tw_xy_w15_d8, tw_xy_w15_d9, tw_xy_w15_d10, tw_xy_w15_d11, tw_xy_w15_d12;
wire [`DW-1:0] tw_xy_w15_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w15_d1 <= {(`DW){1'b0}};
        tw_xy_w15_d2 <= {(`DW){1'b0}};
        tw_xy_w15_d3 <= {(`DW){1'b0}};
        tw_xy_w15_d4 <= {(`DW){1'b0}};
        tw_xy_w15_d5 <= {(`DW){1'b0}};
        tw_xy_w15_d6 <= {(`DW){1'b0}};
        tw_xy_w15_d7 <= {(`DW){1'b0}};
        tw_xy_w15_d8 <= {(`DW){1'b0}};
        tw_xy_w15_d9 <= {(`DW){1'b0}};
        tw_xy_w15_d10 <= {(`DW){1'b0}};
        tw_xy_w15_d11 <= {(`DW){1'b0}};
        tw_xy_w15_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w15_d1 <= tw_xy_w15;
        tw_xy_w15_d2 <= tw_xy_w15_d1;
        tw_xy_w15_d3 <= tw_xy_w15_d2;
        tw_xy_w15_d4 <= tw_xy_w15_d3;
        tw_xy_w15_d5 <= tw_xy_w15_d4;
        tw_xy_w15_d6 <= tw_xy_w15_d5;
        tw_xy_w15_d7 <= tw_xy_w15_d6;
        tw_xy_w15_d8 <= tw_xy_w15_d7;
        tw_xy_w15_d9 <= tw_xy_w15_d8;
        tw_xy_w15_d10 <= tw_xy_w15_d9;
        tw_xy_w15_d11 <= tw_xy_w15_d10;
        tw_xy_w15_d12 <= tw_xy_w15_d11;
    end
end

assign tw_xy_w15_final = tw_xy_w15_d12;

reg [`DW-1:0] tw_xy_w15_square_d1, tw_xy_w15_square_d2, tw_xy_w15_square_d3, tw_xy_w15_square_d4, tw_xy_w15_square_d5, tw_xy_w15_square_d6, tw_xy_w15_square_d7, tw_xy_w15_square_d8;
wire [`DW-1:0] tw_xy_w15_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w15_square_d1 <= {(`DW){1'b0}};
        tw_xy_w15_square_d2 <= {(`DW){1'b0}};
        tw_xy_w15_square_d3 <= {(`DW){1'b0}};
        tw_xy_w15_square_d4 <= {(`DW){1'b0}};
        tw_xy_w15_square_d5 <= {(`DW){1'b0}};
        tw_xy_w15_square_d6 <= {(`DW){1'b0}};
        tw_xy_w15_square_d7 <= {(`DW){1'b0}};
        tw_xy_w15_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w15_square_d1 <= tw_xy_w15_square;
        tw_xy_w15_square_d2 <= tw_xy_w15_square_d1;
        tw_xy_w15_square_d3 <= tw_xy_w15_square_d2;
        tw_xy_w15_square_d4 <= tw_xy_w15_square_d3;
        tw_xy_w15_square_d5 <= tw_xy_w15_square_d4;
        tw_xy_w15_square_d6 <= tw_xy_w15_square_d5;
        tw_xy_w15_square_d7 <= tw_xy_w15_square_d6;
        tw_xy_w15_square_d8 <= tw_xy_w15_square_d7;
    end
end

assign tw_xy_w15_square_final = tw_xy_w15_square_d8;

reg [`DW-1:0] tw_xy_w15_fourthpower_d1, tw_xy_w15_fourthpower_d2, tw_xy_w15_fourthpower_d3, tw_xy_w15_fourthpower_d4;
wire [`DW-1:0] tw_xy_w15_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w15_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w15_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w15_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w15_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w15_fourthpower_d1 <= tw_xy_w15_fourthpower;
        tw_xy_w15_fourthpower_d2 <= tw_xy_w15_fourthpower_d1;
        tw_xy_w15_fourthpower_d3 <= tw_xy_w15_fourthpower_d2;
        tw_xy_w15_fourthpower_d4 <= tw_xy_w15_fourthpower_d3;
    end
end

assign tw_xy_w15_fourthpower_final = tw_xy_w15_fourthpower_d4;

reg [`DW-1:0] tw_xy_w16_d1, tw_xy_w16_d2, tw_xy_w16_d3, tw_xy_w16_d4, tw_xy_w16_d5, tw_xy_w16_d6, tw_xy_w16_d7, tw_xy_w16_d8, tw_xy_w16_d9, tw_xy_w16_d10, tw_xy_w16_d11, tw_xy_w16_d12;
wire [`DW-1:0] tw_xy_w16_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w16_d1 <= {(`DW){1'b0}};
        tw_xy_w16_d2 <= {(`DW){1'b0}};
        tw_xy_w16_d3 <= {(`DW){1'b0}};
        tw_xy_w16_d4 <= {(`DW){1'b0}};
        tw_xy_w16_d5 <= {(`DW){1'b0}};
        tw_xy_w16_d6 <= {(`DW){1'b0}};
        tw_xy_w16_d7 <= {(`DW){1'b0}};
        tw_xy_w16_d8 <= {(`DW){1'b0}};
        tw_xy_w16_d9 <= {(`DW){1'b0}};
        tw_xy_w16_d10 <= {(`DW){1'b0}};
        tw_xy_w16_d11 <= {(`DW){1'b0}};
        tw_xy_w16_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w16_d1 <= tw_xy_w16;
        tw_xy_w16_d2 <= tw_xy_w16_d1;
        tw_xy_w16_d3 <= tw_xy_w16_d2;
        tw_xy_w16_d4 <= tw_xy_w16_d3;
        tw_xy_w16_d5 <= tw_xy_w16_d4;
        tw_xy_w16_d6 <= tw_xy_w16_d5;
        tw_xy_w16_d7 <= tw_xy_w16_d6;
        tw_xy_w16_d8 <= tw_xy_w16_d7;
        tw_xy_w16_d9 <= tw_xy_w16_d8;
        tw_xy_w16_d10 <= tw_xy_w16_d9;
        tw_xy_w16_d11 <= tw_xy_w16_d10;
        tw_xy_w16_d12 <= tw_xy_w16_d11;
    end
end

assign tw_xy_w16_final = tw_xy_w16_d12;

reg [`DW-1:0] tw_xy_w16_square_d1, tw_xy_w16_square_d2, tw_xy_w16_square_d3, tw_xy_w16_square_d4, tw_xy_w16_square_d5, tw_xy_w16_square_d6, tw_xy_w16_square_d7, tw_xy_w16_square_d8;
wire [`DW-1:0] tw_xy_w16_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w16_square_d1 <= {(`DW){1'b0}};
        tw_xy_w16_square_d2 <= {(`DW){1'b0}};
        tw_xy_w16_square_d3 <= {(`DW){1'b0}};
        tw_xy_w16_square_d4 <= {(`DW){1'b0}};
        tw_xy_w16_square_d5 <= {(`DW){1'b0}};
        tw_xy_w16_square_d6 <= {(`DW){1'b0}};
        tw_xy_w16_square_d7 <= {(`DW){1'b0}};
        tw_xy_w16_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w16_square_d1 <= tw_xy_w16_square;
        tw_xy_w16_square_d2 <= tw_xy_w16_square_d1;
        tw_xy_w16_square_d3 <= tw_xy_w16_square_d2;
        tw_xy_w16_square_d4 <= tw_xy_w16_square_d3;
        tw_xy_w16_square_d5 <= tw_xy_w16_square_d4;
        tw_xy_w16_square_d6 <= tw_xy_w16_square_d5;
        tw_xy_w16_square_d7 <= tw_xy_w16_square_d6;
        tw_xy_w16_square_d8 <= tw_xy_w16_square_d7;
    end
end

assign tw_xy_w16_square_final = tw_xy_w16_square_d8;

reg [`DW-1:0] tw_xy_w16_fourthpower_d1, tw_xy_w16_fourthpower_d2, tw_xy_w16_fourthpower_d3, tw_xy_w16_fourthpower_d4;
wire [`DW-1:0] tw_xy_w16_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w16_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w16_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w16_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w16_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w16_fourthpower_d1 <= tw_xy_w16_fourthpower;
        tw_xy_w16_fourthpower_d2 <= tw_xy_w16_fourthpower_d1;
        tw_xy_w16_fourthpower_d3 <= tw_xy_w16_fourthpower_d2;
        tw_xy_w16_fourthpower_d4 <= tw_xy_w16_fourthpower_d3;
    end
end

assign tw_xy_w16_fourthpower_final = tw_xy_w16_fourthpower_d4;

reg [`DW-1:0] tw_xy_w17_d1, tw_xy_w17_d2, tw_xy_w17_d3, tw_xy_w17_d4, tw_xy_w17_d5, tw_xy_w17_d6, tw_xy_w17_d7, tw_xy_w17_d8, tw_xy_w17_d9, tw_xy_w17_d10, tw_xy_w17_d11, tw_xy_w17_d12;
wire [`DW-1:0] tw_xy_w17_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w17_d1 <= {(`DW){1'b0}};
        tw_xy_w17_d2 <= {(`DW){1'b0}};
        tw_xy_w17_d3 <= {(`DW){1'b0}};
        tw_xy_w17_d4 <= {(`DW){1'b0}};
        tw_xy_w17_d5 <= {(`DW){1'b0}};
        tw_xy_w17_d6 <= {(`DW){1'b0}};
        tw_xy_w17_d7 <= {(`DW){1'b0}};
        tw_xy_w17_d8 <= {(`DW){1'b0}};
        tw_xy_w17_d9 <= {(`DW){1'b0}};
        tw_xy_w17_d10 <= {(`DW){1'b0}};
        tw_xy_w17_d11 <= {(`DW){1'b0}};
        tw_xy_w17_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w17_d1 <= tw_xy_w17;
        tw_xy_w17_d2 <= tw_xy_w17_d1;
        tw_xy_w17_d3 <= tw_xy_w17_d2;
        tw_xy_w17_d4 <= tw_xy_w17_d3;
        tw_xy_w17_d5 <= tw_xy_w17_d4;
        tw_xy_w17_d6 <= tw_xy_w17_d5;
        tw_xy_w17_d7 <= tw_xy_w17_d6;
        tw_xy_w17_d8 <= tw_xy_w17_d7;
        tw_xy_w17_d9 <= tw_xy_w17_d8;
        tw_xy_w17_d10 <= tw_xy_w17_d9;
        tw_xy_w17_d11 <= tw_xy_w17_d10;
        tw_xy_w17_d12 <= tw_xy_w17_d11;
    end
end

assign tw_xy_w17_final = tw_xy_w17_d12;

reg [`DW-1:0] tw_xy_w17_square_d1, tw_xy_w17_square_d2, tw_xy_w17_square_d3, tw_xy_w17_square_d4, tw_xy_w17_square_d5, tw_xy_w17_square_d6, tw_xy_w17_square_d7, tw_xy_w17_square_d8;
wire [`DW-1:0] tw_xy_w17_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w17_square_d1 <= {(`DW){1'b0}};
        tw_xy_w17_square_d2 <= {(`DW){1'b0}};
        tw_xy_w17_square_d3 <= {(`DW){1'b0}};
        tw_xy_w17_square_d4 <= {(`DW){1'b0}};
        tw_xy_w17_square_d5 <= {(`DW){1'b0}};
        tw_xy_w17_square_d6 <= {(`DW){1'b0}};
        tw_xy_w17_square_d7 <= {(`DW){1'b0}};
        tw_xy_w17_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w17_square_d1 <= tw_xy_w17_square;
        tw_xy_w17_square_d2 <= tw_xy_w17_square_d1;
        tw_xy_w17_square_d3 <= tw_xy_w17_square_d2;
        tw_xy_w17_square_d4 <= tw_xy_w17_square_d3;
        tw_xy_w17_square_d5 <= tw_xy_w17_square_d4;
        tw_xy_w17_square_d6 <= tw_xy_w17_square_d5;
        tw_xy_w17_square_d7 <= tw_xy_w17_square_d6;
        tw_xy_w17_square_d8 <= tw_xy_w17_square_d7;
    end
end

assign tw_xy_w17_square_final = tw_xy_w17_square_d8;

reg [`DW-1:0] tw_xy_w17_fourthpower_d1, tw_xy_w17_fourthpower_d2, tw_xy_w17_fourthpower_d3, tw_xy_w17_fourthpower_d4;
wire [`DW-1:0] tw_xy_w17_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w17_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w17_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w17_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w17_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w17_fourthpower_d1 <= tw_xy_w17_fourthpower;
        tw_xy_w17_fourthpower_d2 <= tw_xy_w17_fourthpower_d1;
        tw_xy_w17_fourthpower_d3 <= tw_xy_w17_fourthpower_d2;
        tw_xy_w17_fourthpower_d4 <= tw_xy_w17_fourthpower_d3;
    end
end

assign tw_xy_w17_fourthpower_final = tw_xy_w17_fourthpower_d4;

reg [`DW-1:0] tw_xy_w18_d1, tw_xy_w18_d2, tw_xy_w18_d3, tw_xy_w18_d4, tw_xy_w18_d5, tw_xy_w18_d6, tw_xy_w18_d7, tw_xy_w18_d8, tw_xy_w18_d9, tw_xy_w18_d10, tw_xy_w18_d11, tw_xy_w18_d12;
wire [`DW-1:0] tw_xy_w18_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w18_d1 <= {(`DW){1'b0}};
        tw_xy_w18_d2 <= {(`DW){1'b0}};
        tw_xy_w18_d3 <= {(`DW){1'b0}};
        tw_xy_w18_d4 <= {(`DW){1'b0}};
        tw_xy_w18_d5 <= {(`DW){1'b0}};
        tw_xy_w18_d6 <= {(`DW){1'b0}};
        tw_xy_w18_d7 <= {(`DW){1'b0}};
        tw_xy_w18_d8 <= {(`DW){1'b0}};
        tw_xy_w18_d9 <= {(`DW){1'b0}};
        tw_xy_w18_d10 <= {(`DW){1'b0}};
        tw_xy_w18_d11 <= {(`DW){1'b0}};
        tw_xy_w18_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w18_d1 <= tw_xy_w18;
        tw_xy_w18_d2 <= tw_xy_w18_d1;
        tw_xy_w18_d3 <= tw_xy_w18_d2;
        tw_xy_w18_d4 <= tw_xy_w18_d3;
        tw_xy_w18_d5 <= tw_xy_w18_d4;
        tw_xy_w18_d6 <= tw_xy_w18_d5;
        tw_xy_w18_d7 <= tw_xy_w18_d6;
        tw_xy_w18_d8 <= tw_xy_w18_d7;
        tw_xy_w18_d9 <= tw_xy_w18_d8;
        tw_xy_w18_d10 <= tw_xy_w18_d9;
        tw_xy_w18_d11 <= tw_xy_w18_d10;
        tw_xy_w18_d12 <= tw_xy_w18_d11;
    end
end

assign tw_xy_w18_final = tw_xy_w18_d12;

reg [`DW-1:0] tw_xy_w18_square_d1, tw_xy_w18_square_d2, tw_xy_w18_square_d3, tw_xy_w18_square_d4, tw_xy_w18_square_d5, tw_xy_w18_square_d6, tw_xy_w18_square_d7, tw_xy_w18_square_d8;
wire [`DW-1:0] tw_xy_w18_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w18_square_d1 <= {(`DW){1'b0}};
        tw_xy_w18_square_d2 <= {(`DW){1'b0}};
        tw_xy_w18_square_d3 <= {(`DW){1'b0}};
        tw_xy_w18_square_d4 <= {(`DW){1'b0}};
        tw_xy_w18_square_d5 <= {(`DW){1'b0}};
        tw_xy_w18_square_d6 <= {(`DW){1'b0}};
        tw_xy_w18_square_d7 <= {(`DW){1'b0}};
        tw_xy_w18_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w18_square_d1 <= tw_xy_w18_square;
        tw_xy_w18_square_d2 <= tw_xy_w18_square_d1;
        tw_xy_w18_square_d3 <= tw_xy_w18_square_d2;
        tw_xy_w18_square_d4 <= tw_xy_w18_square_d3;
        tw_xy_w18_square_d5 <= tw_xy_w18_square_d4;
        tw_xy_w18_square_d6 <= tw_xy_w18_square_d5;
        tw_xy_w18_square_d7 <= tw_xy_w18_square_d6;
        tw_xy_w18_square_d8 <= tw_xy_w18_square_d7;
    end
end

assign tw_xy_w18_square_final = tw_xy_w18_square_d8;

reg [`DW-1:0] tw_xy_w18_fourthpower_d1, tw_xy_w18_fourthpower_d2, tw_xy_w18_fourthpower_d3, tw_xy_w18_fourthpower_d4;
wire [`DW-1:0] tw_xy_w18_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w18_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w18_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w18_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w18_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w18_fourthpower_d1 <= tw_xy_w18_fourthpower;
        tw_xy_w18_fourthpower_d2 <= tw_xy_w18_fourthpower_d1;
        tw_xy_w18_fourthpower_d3 <= tw_xy_w18_fourthpower_d2;
        tw_xy_w18_fourthpower_d4 <= tw_xy_w18_fourthpower_d3;
    end
end

assign tw_xy_w18_fourthpower_final = tw_xy_w18_fourthpower_d4;

reg [`DW-1:0] tw_xy_w19_d1, tw_xy_w19_d2, tw_xy_w19_d3, tw_xy_w19_d4, tw_xy_w19_d5, tw_xy_w19_d6, tw_xy_w19_d7, tw_xy_w19_d8, tw_xy_w19_d9, tw_xy_w19_d10, tw_xy_w19_d11, tw_xy_w19_d12;
wire [`DW-1:0] tw_xy_w19_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w19_d1 <= {(`DW){1'b0}};
        tw_xy_w19_d2 <= {(`DW){1'b0}};
        tw_xy_w19_d3 <= {(`DW){1'b0}};
        tw_xy_w19_d4 <= {(`DW){1'b0}};
        tw_xy_w19_d5 <= {(`DW){1'b0}};
        tw_xy_w19_d6 <= {(`DW){1'b0}};
        tw_xy_w19_d7 <= {(`DW){1'b0}};
        tw_xy_w19_d8 <= {(`DW){1'b0}};
        tw_xy_w19_d9 <= {(`DW){1'b0}};
        tw_xy_w19_d10 <= {(`DW){1'b0}};
        tw_xy_w19_d11 <= {(`DW){1'b0}};
        tw_xy_w19_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w19_d1 <= tw_xy_w19;
        tw_xy_w19_d2 <= tw_xy_w19_d1;
        tw_xy_w19_d3 <= tw_xy_w19_d2;
        tw_xy_w19_d4 <= tw_xy_w19_d3;
        tw_xy_w19_d5 <= tw_xy_w19_d4;
        tw_xy_w19_d6 <= tw_xy_w19_d5;
        tw_xy_w19_d7 <= tw_xy_w19_d6;
        tw_xy_w19_d8 <= tw_xy_w19_d7;
        tw_xy_w19_d9 <= tw_xy_w19_d8;
        tw_xy_w19_d10 <= tw_xy_w19_d9;
        tw_xy_w19_d11 <= tw_xy_w19_d10;
        tw_xy_w19_d12 <= tw_xy_w19_d11;
    end
end

assign tw_xy_w19_final = tw_xy_w19_d12;

reg [`DW-1:0] tw_xy_w19_square_d1, tw_xy_w19_square_d2, tw_xy_w19_square_d3, tw_xy_w19_square_d4, tw_xy_w19_square_d5, tw_xy_w19_square_d6, tw_xy_w19_square_d7, tw_xy_w19_square_d8;
wire [`DW-1:0] tw_xy_w19_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w19_square_d1 <= {(`DW){1'b0}};
        tw_xy_w19_square_d2 <= {(`DW){1'b0}};
        tw_xy_w19_square_d3 <= {(`DW){1'b0}};
        tw_xy_w19_square_d4 <= {(`DW){1'b0}};
        tw_xy_w19_square_d5 <= {(`DW){1'b0}};
        tw_xy_w19_square_d6 <= {(`DW){1'b0}};
        tw_xy_w19_square_d7 <= {(`DW){1'b0}};
        tw_xy_w19_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w19_square_d1 <= tw_xy_w19_square;
        tw_xy_w19_square_d2 <= tw_xy_w19_square_d1;
        tw_xy_w19_square_d3 <= tw_xy_w19_square_d2;
        tw_xy_w19_square_d4 <= tw_xy_w19_square_d3;
        tw_xy_w19_square_d5 <= tw_xy_w19_square_d4;
        tw_xy_w19_square_d6 <= tw_xy_w19_square_d5;
        tw_xy_w19_square_d7 <= tw_xy_w19_square_d6;
        tw_xy_w19_square_d8 <= tw_xy_w19_square_d7;
    end
end

assign tw_xy_w19_square_final = tw_xy_w19_square_d8;

reg [`DW-1:0] tw_xy_w19_fourthpower_d1, tw_xy_w19_fourthpower_d2, tw_xy_w19_fourthpower_d3, tw_xy_w19_fourthpower_d4;
wire [`DW-1:0] tw_xy_w19_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w19_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w19_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w19_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w19_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w19_fourthpower_d1 <= tw_xy_w19_fourthpower;
        tw_xy_w19_fourthpower_d2 <= tw_xy_w19_fourthpower_d1;
        tw_xy_w19_fourthpower_d3 <= tw_xy_w19_fourthpower_d2;
        tw_xy_w19_fourthpower_d4 <= tw_xy_w19_fourthpower_d3;
    end
end

assign tw_xy_w19_fourthpower_final = tw_xy_w19_fourthpower_d4;

reg [`DW-1:0] tw_xy_w20_d1, tw_xy_w20_d2, tw_xy_w20_d3, tw_xy_w20_d4, tw_xy_w20_d5, tw_xy_w20_d6, tw_xy_w20_d7, tw_xy_w20_d8, tw_xy_w20_d9, tw_xy_w20_d10, tw_xy_w20_d11, tw_xy_w20_d12;
wire [`DW-1:0] tw_xy_w20_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w20_d1 <= {(`DW){1'b0}};
        tw_xy_w20_d2 <= {(`DW){1'b0}};
        tw_xy_w20_d3 <= {(`DW){1'b0}};
        tw_xy_w20_d4 <= {(`DW){1'b0}};
        tw_xy_w20_d5 <= {(`DW){1'b0}};
        tw_xy_w20_d6 <= {(`DW){1'b0}};
        tw_xy_w20_d7 <= {(`DW){1'b0}};
        tw_xy_w20_d8 <= {(`DW){1'b0}};
        tw_xy_w20_d9 <= {(`DW){1'b0}};
        tw_xy_w20_d10 <= {(`DW){1'b0}};
        tw_xy_w20_d11 <= {(`DW){1'b0}};
        tw_xy_w20_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w20_d1 <= tw_xy_w20;
        tw_xy_w20_d2 <= tw_xy_w20_d1;
        tw_xy_w20_d3 <= tw_xy_w20_d2;
        tw_xy_w20_d4 <= tw_xy_w20_d3;
        tw_xy_w20_d5 <= tw_xy_w20_d4;
        tw_xy_w20_d6 <= tw_xy_w20_d5;
        tw_xy_w20_d7 <= tw_xy_w20_d6;
        tw_xy_w20_d8 <= tw_xy_w20_d7;
        tw_xy_w20_d9 <= tw_xy_w20_d8;
        tw_xy_w20_d10 <= tw_xy_w20_d9;
        tw_xy_w20_d11 <= tw_xy_w20_d10;
        tw_xy_w20_d12 <= tw_xy_w20_d11;
    end
end

assign tw_xy_w20_final = tw_xy_w20_d12;

reg [`DW-1:0] tw_xy_w20_square_d1, tw_xy_w20_square_d2, tw_xy_w20_square_d3, tw_xy_w20_square_d4, tw_xy_w20_square_d5, tw_xy_w20_square_d6, tw_xy_w20_square_d7, tw_xy_w20_square_d8;
wire [`DW-1:0] tw_xy_w20_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w20_square_d1 <= {(`DW){1'b0}};
        tw_xy_w20_square_d2 <= {(`DW){1'b0}};
        tw_xy_w20_square_d3 <= {(`DW){1'b0}};
        tw_xy_w20_square_d4 <= {(`DW){1'b0}};
        tw_xy_w20_square_d5 <= {(`DW){1'b0}};
        tw_xy_w20_square_d6 <= {(`DW){1'b0}};
        tw_xy_w20_square_d7 <= {(`DW){1'b0}};
        tw_xy_w20_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w20_square_d1 <= tw_xy_w20_square;
        tw_xy_w20_square_d2 <= tw_xy_w20_square_d1;
        tw_xy_w20_square_d3 <= tw_xy_w20_square_d2;
        tw_xy_w20_square_d4 <= tw_xy_w20_square_d3;
        tw_xy_w20_square_d5 <= tw_xy_w20_square_d4;
        tw_xy_w20_square_d6 <= tw_xy_w20_square_d5;
        tw_xy_w20_square_d7 <= tw_xy_w20_square_d6;
        tw_xy_w20_square_d8 <= tw_xy_w20_square_d7;
    end
end

assign tw_xy_w20_square_final = tw_xy_w20_square_d8;

reg [`DW-1:0] tw_xy_w20_fourthpower_d1, tw_xy_w20_fourthpower_d2, tw_xy_w20_fourthpower_d3, tw_xy_w20_fourthpower_d4;
wire [`DW-1:0] tw_xy_w20_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w20_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w20_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w20_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w20_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w20_fourthpower_d1 <= tw_xy_w20_fourthpower;
        tw_xy_w20_fourthpower_d2 <= tw_xy_w20_fourthpower_d1;
        tw_xy_w20_fourthpower_d3 <= tw_xy_w20_fourthpower_d2;
        tw_xy_w20_fourthpower_d4 <= tw_xy_w20_fourthpower_d3;
    end
end

assign tw_xy_w20_fourthpower_final = tw_xy_w20_fourthpower_d4;

reg [`DW-1:0] tw_xy_w21_d1, tw_xy_w21_d2, tw_xy_w21_d3, tw_xy_w21_d4, tw_xy_w21_d5, tw_xy_w21_d6, tw_xy_w21_d7, tw_xy_w21_d8, tw_xy_w21_d9, tw_xy_w21_d10, tw_xy_w21_d11, tw_xy_w21_d12;
wire [`DW-1:0] tw_xy_w21_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w21_d1 <= {(`DW){1'b0}};
        tw_xy_w21_d2 <= {(`DW){1'b0}};
        tw_xy_w21_d3 <= {(`DW){1'b0}};
        tw_xy_w21_d4 <= {(`DW){1'b0}};
        tw_xy_w21_d5 <= {(`DW){1'b0}};
        tw_xy_w21_d6 <= {(`DW){1'b0}};
        tw_xy_w21_d7 <= {(`DW){1'b0}};
        tw_xy_w21_d8 <= {(`DW){1'b0}};
        tw_xy_w21_d9 <= {(`DW){1'b0}};
        tw_xy_w21_d10 <= {(`DW){1'b0}};
        tw_xy_w21_d11 <= {(`DW){1'b0}};
        tw_xy_w21_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w21_d1 <= tw_xy_w21;
        tw_xy_w21_d2 <= tw_xy_w21_d1;
        tw_xy_w21_d3 <= tw_xy_w21_d2;
        tw_xy_w21_d4 <= tw_xy_w21_d3;
        tw_xy_w21_d5 <= tw_xy_w21_d4;
        tw_xy_w21_d6 <= tw_xy_w21_d5;
        tw_xy_w21_d7 <= tw_xy_w21_d6;
        tw_xy_w21_d8 <= tw_xy_w21_d7;
        tw_xy_w21_d9 <= tw_xy_w21_d8;
        tw_xy_w21_d10 <= tw_xy_w21_d9;
        tw_xy_w21_d11 <= tw_xy_w21_d10;
        tw_xy_w21_d12 <= tw_xy_w21_d11;
    end
end

assign tw_xy_w21_final = tw_xy_w21_d12;

reg [`DW-1:0] tw_xy_w21_square_d1, tw_xy_w21_square_d2, tw_xy_w21_square_d3, tw_xy_w21_square_d4, tw_xy_w21_square_d5, tw_xy_w21_square_d6, tw_xy_w21_square_d7, tw_xy_w21_square_d8;
wire [`DW-1:0] tw_xy_w21_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w21_square_d1 <= {(`DW){1'b0}};
        tw_xy_w21_square_d2 <= {(`DW){1'b0}};
        tw_xy_w21_square_d3 <= {(`DW){1'b0}};
        tw_xy_w21_square_d4 <= {(`DW){1'b0}};
        tw_xy_w21_square_d5 <= {(`DW){1'b0}};
        tw_xy_w21_square_d6 <= {(`DW){1'b0}};
        tw_xy_w21_square_d7 <= {(`DW){1'b0}};
        tw_xy_w21_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w21_square_d1 <= tw_xy_w21_square;
        tw_xy_w21_square_d2 <= tw_xy_w21_square_d1;
        tw_xy_w21_square_d3 <= tw_xy_w21_square_d2;
        tw_xy_w21_square_d4 <= tw_xy_w21_square_d3;
        tw_xy_w21_square_d5 <= tw_xy_w21_square_d4;
        tw_xy_w21_square_d6 <= tw_xy_w21_square_d5;
        tw_xy_w21_square_d7 <= tw_xy_w21_square_d6;
        tw_xy_w21_square_d8 <= tw_xy_w21_square_d7;
    end
end

assign tw_xy_w21_square_final = tw_xy_w21_square_d8;

reg [`DW-1:0] tw_xy_w21_fourthpower_d1, tw_xy_w21_fourthpower_d2, tw_xy_w21_fourthpower_d3, tw_xy_w21_fourthpower_d4;
wire [`DW-1:0] tw_xy_w21_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w21_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w21_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w21_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w21_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w21_fourthpower_d1 <= tw_xy_w21_fourthpower;
        tw_xy_w21_fourthpower_d2 <= tw_xy_w21_fourthpower_d1;
        tw_xy_w21_fourthpower_d3 <= tw_xy_w21_fourthpower_d2;
        tw_xy_w21_fourthpower_d4 <= tw_xy_w21_fourthpower_d3;
    end
end

assign tw_xy_w21_fourthpower_final = tw_xy_w21_fourthpower_d4;

reg [`DW-1:0] tw_xy_w22_d1, tw_xy_w22_d2, tw_xy_w22_d3, tw_xy_w22_d4, tw_xy_w22_d5, tw_xy_w22_d6, tw_xy_w22_d7, tw_xy_w22_d8, tw_xy_w22_d9, tw_xy_w22_d10, tw_xy_w22_d11, tw_xy_w22_d12;
wire [`DW-1:0] tw_xy_w22_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w22_d1 <= {(`DW){1'b0}};
        tw_xy_w22_d2 <= {(`DW){1'b0}};
        tw_xy_w22_d3 <= {(`DW){1'b0}};
        tw_xy_w22_d4 <= {(`DW){1'b0}};
        tw_xy_w22_d5 <= {(`DW){1'b0}};
        tw_xy_w22_d6 <= {(`DW){1'b0}};
        tw_xy_w22_d7 <= {(`DW){1'b0}};
        tw_xy_w22_d8 <= {(`DW){1'b0}};
        tw_xy_w22_d9 <= {(`DW){1'b0}};
        tw_xy_w22_d10 <= {(`DW){1'b0}};
        tw_xy_w22_d11 <= {(`DW){1'b0}};
        tw_xy_w22_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w22_d1 <= tw_xy_w22;
        tw_xy_w22_d2 <= tw_xy_w22_d1;
        tw_xy_w22_d3 <= tw_xy_w22_d2;
        tw_xy_w22_d4 <= tw_xy_w22_d3;
        tw_xy_w22_d5 <= tw_xy_w22_d4;
        tw_xy_w22_d6 <= tw_xy_w22_d5;
        tw_xy_w22_d7 <= tw_xy_w22_d6;
        tw_xy_w22_d8 <= tw_xy_w22_d7;
        tw_xy_w22_d9 <= tw_xy_w22_d8;
        tw_xy_w22_d10 <= tw_xy_w22_d9;
        tw_xy_w22_d11 <= tw_xy_w22_d10;
        tw_xy_w22_d12 <= tw_xy_w22_d11;
    end
end

assign tw_xy_w22_final = tw_xy_w22_d12;

reg [`DW-1:0] tw_xy_w22_square_d1, tw_xy_w22_square_d2, tw_xy_w22_square_d3, tw_xy_w22_square_d4, tw_xy_w22_square_d5, tw_xy_w22_square_d6, tw_xy_w22_square_d7, tw_xy_w22_square_d8;
wire [`DW-1:0] tw_xy_w22_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w22_square_d1 <= {(`DW){1'b0}};
        tw_xy_w22_square_d2 <= {(`DW){1'b0}};
        tw_xy_w22_square_d3 <= {(`DW){1'b0}};
        tw_xy_w22_square_d4 <= {(`DW){1'b0}};
        tw_xy_w22_square_d5 <= {(`DW){1'b0}};
        tw_xy_w22_square_d6 <= {(`DW){1'b0}};
        tw_xy_w22_square_d7 <= {(`DW){1'b0}};
        tw_xy_w22_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w22_square_d1 <= tw_xy_w22_square;
        tw_xy_w22_square_d2 <= tw_xy_w22_square_d1;
        tw_xy_w22_square_d3 <= tw_xy_w22_square_d2;
        tw_xy_w22_square_d4 <= tw_xy_w22_square_d3;
        tw_xy_w22_square_d5 <= tw_xy_w22_square_d4;
        tw_xy_w22_square_d6 <= tw_xy_w22_square_d5;
        tw_xy_w22_square_d7 <= tw_xy_w22_square_d6;
        tw_xy_w22_square_d8 <= tw_xy_w22_square_d7;
    end
end

assign tw_xy_w22_square_final = tw_xy_w22_square_d8;

reg [`DW-1:0] tw_xy_w22_fourthpower_d1, tw_xy_w22_fourthpower_d2, tw_xy_w22_fourthpower_d3, tw_xy_w22_fourthpower_d4;
wire [`DW-1:0] tw_xy_w22_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w22_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w22_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w22_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w22_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w22_fourthpower_d1 <= tw_xy_w22_fourthpower;
        tw_xy_w22_fourthpower_d2 <= tw_xy_w22_fourthpower_d1;
        tw_xy_w22_fourthpower_d3 <= tw_xy_w22_fourthpower_d2;
        tw_xy_w22_fourthpower_d4 <= tw_xy_w22_fourthpower_d3;
    end
end

assign tw_xy_w22_fourthpower_final = tw_xy_w22_fourthpower_d4;

reg [`DW-1:0] tw_xy_w23_d1, tw_xy_w23_d2, tw_xy_w23_d3, tw_xy_w23_d4, tw_xy_w23_d5, tw_xy_w23_d6, tw_xy_w23_d7, tw_xy_w23_d8, tw_xy_w23_d9, tw_xy_w23_d10, tw_xy_w23_d11, tw_xy_w23_d12;
wire [`DW-1:0] tw_xy_w23_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w23_d1 <= {(`DW){1'b0}};
        tw_xy_w23_d2 <= {(`DW){1'b0}};
        tw_xy_w23_d3 <= {(`DW){1'b0}};
        tw_xy_w23_d4 <= {(`DW){1'b0}};
        tw_xy_w23_d5 <= {(`DW){1'b0}};
        tw_xy_w23_d6 <= {(`DW){1'b0}};
        tw_xy_w23_d7 <= {(`DW){1'b0}};
        tw_xy_w23_d8 <= {(`DW){1'b0}};
        tw_xy_w23_d9 <= {(`DW){1'b0}};
        tw_xy_w23_d10 <= {(`DW){1'b0}};
        tw_xy_w23_d11 <= {(`DW){1'b0}};
        tw_xy_w23_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w23_d1 <= tw_xy_w23;
        tw_xy_w23_d2 <= tw_xy_w23_d1;
        tw_xy_w23_d3 <= tw_xy_w23_d2;
        tw_xy_w23_d4 <= tw_xy_w23_d3;
        tw_xy_w23_d5 <= tw_xy_w23_d4;
        tw_xy_w23_d6 <= tw_xy_w23_d5;
        tw_xy_w23_d7 <= tw_xy_w23_d6;
        tw_xy_w23_d8 <= tw_xy_w23_d7;
        tw_xy_w23_d9 <= tw_xy_w23_d8;
        tw_xy_w23_d10 <= tw_xy_w23_d9;
        tw_xy_w23_d11 <= tw_xy_w23_d10;
        tw_xy_w23_d12 <= tw_xy_w23_d11;
    end
end

assign tw_xy_w23_final = tw_xy_w23_d12;

reg [`DW-1:0] tw_xy_w23_square_d1, tw_xy_w23_square_d2, tw_xy_w23_square_d3, tw_xy_w23_square_d4, tw_xy_w23_square_d5, tw_xy_w23_square_d6, tw_xy_w23_square_d7, tw_xy_w23_square_d8;
wire [`DW-1:0] tw_xy_w23_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w23_square_d1 <= {(`DW){1'b0}};
        tw_xy_w23_square_d2 <= {(`DW){1'b0}};
        tw_xy_w23_square_d3 <= {(`DW){1'b0}};
        tw_xy_w23_square_d4 <= {(`DW){1'b0}};
        tw_xy_w23_square_d5 <= {(`DW){1'b0}};
        tw_xy_w23_square_d6 <= {(`DW){1'b0}};
        tw_xy_w23_square_d7 <= {(`DW){1'b0}};
        tw_xy_w23_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w23_square_d1 <= tw_xy_w23_square;
        tw_xy_w23_square_d2 <= tw_xy_w23_square_d1;
        tw_xy_w23_square_d3 <= tw_xy_w23_square_d2;
        tw_xy_w23_square_d4 <= tw_xy_w23_square_d3;
        tw_xy_w23_square_d5 <= tw_xy_w23_square_d4;
        tw_xy_w23_square_d6 <= tw_xy_w23_square_d5;
        tw_xy_w23_square_d7 <= tw_xy_w23_square_d6;
        tw_xy_w23_square_d8 <= tw_xy_w23_square_d7;
    end
end

assign tw_xy_w23_square_final = tw_xy_w23_square_d8;

reg [`DW-1:0] tw_xy_w23_fourthpower_d1, tw_xy_w23_fourthpower_d2, tw_xy_w23_fourthpower_d3, tw_xy_w23_fourthpower_d4;
wire [`DW-1:0] tw_xy_w23_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w23_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w23_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w23_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w23_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w23_fourthpower_d1 <= tw_xy_w23_fourthpower;
        tw_xy_w23_fourthpower_d2 <= tw_xy_w23_fourthpower_d1;
        tw_xy_w23_fourthpower_d3 <= tw_xy_w23_fourthpower_d2;
        tw_xy_w23_fourthpower_d4 <= tw_xy_w23_fourthpower_d3;
    end
end

assign tw_xy_w23_fourthpower_final = tw_xy_w23_fourthpower_d4;

reg [`DW-1:0] tw_xy_w24_d1, tw_xy_w24_d2, tw_xy_w24_d3, tw_xy_w24_d4, tw_xy_w24_d5, tw_xy_w24_d6, tw_xy_w24_d7, tw_xy_w24_d8, tw_xy_w24_d9, tw_xy_w24_d10, tw_xy_w24_d11, tw_xy_w24_d12;
wire [`DW-1:0] tw_xy_w24_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w24_d1 <= {(`DW){1'b0}};
        tw_xy_w24_d2 <= {(`DW){1'b0}};
        tw_xy_w24_d3 <= {(`DW){1'b0}};
        tw_xy_w24_d4 <= {(`DW){1'b0}};
        tw_xy_w24_d5 <= {(`DW){1'b0}};
        tw_xy_w24_d6 <= {(`DW){1'b0}};
        tw_xy_w24_d7 <= {(`DW){1'b0}};
        tw_xy_w24_d8 <= {(`DW){1'b0}};
        tw_xy_w24_d9 <= {(`DW){1'b0}};
        tw_xy_w24_d10 <= {(`DW){1'b0}};
        tw_xy_w24_d11 <= {(`DW){1'b0}};
        tw_xy_w24_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w24_d1 <= tw_xy_w24;
        tw_xy_w24_d2 <= tw_xy_w24_d1;
        tw_xy_w24_d3 <= tw_xy_w24_d2;
        tw_xy_w24_d4 <= tw_xy_w24_d3;
        tw_xy_w24_d5 <= tw_xy_w24_d4;
        tw_xy_w24_d6 <= tw_xy_w24_d5;
        tw_xy_w24_d7 <= tw_xy_w24_d6;
        tw_xy_w24_d8 <= tw_xy_w24_d7;
        tw_xy_w24_d9 <= tw_xy_w24_d8;
        tw_xy_w24_d10 <= tw_xy_w24_d9;
        tw_xy_w24_d11 <= tw_xy_w24_d10;
        tw_xy_w24_d12 <= tw_xy_w24_d11;
    end
end

assign tw_xy_w24_final = tw_xy_w24_d12;

reg [`DW-1:0] tw_xy_w24_square_d1, tw_xy_w24_square_d2, tw_xy_w24_square_d3, tw_xy_w24_square_d4, tw_xy_w24_square_d5, tw_xy_w24_square_d6, tw_xy_w24_square_d7, tw_xy_w24_square_d8;
wire [`DW-1:0] tw_xy_w24_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w24_square_d1 <= {(`DW){1'b0}};
        tw_xy_w24_square_d2 <= {(`DW){1'b0}};
        tw_xy_w24_square_d3 <= {(`DW){1'b0}};
        tw_xy_w24_square_d4 <= {(`DW){1'b0}};
        tw_xy_w24_square_d5 <= {(`DW){1'b0}};
        tw_xy_w24_square_d6 <= {(`DW){1'b0}};
        tw_xy_w24_square_d7 <= {(`DW){1'b0}};
        tw_xy_w24_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w24_square_d1 <= tw_xy_w24_square;
        tw_xy_w24_square_d2 <= tw_xy_w24_square_d1;
        tw_xy_w24_square_d3 <= tw_xy_w24_square_d2;
        tw_xy_w24_square_d4 <= tw_xy_w24_square_d3;
        tw_xy_w24_square_d5 <= tw_xy_w24_square_d4;
        tw_xy_w24_square_d6 <= tw_xy_w24_square_d5;
        tw_xy_w24_square_d7 <= tw_xy_w24_square_d6;
        tw_xy_w24_square_d8 <= tw_xy_w24_square_d7;
    end
end

assign tw_xy_w24_square_final = tw_xy_w24_square_d8;

reg [`DW-1:0] tw_xy_w24_fourthpower_d1, tw_xy_w24_fourthpower_d2, tw_xy_w24_fourthpower_d3, tw_xy_w24_fourthpower_d4;
wire [`DW-1:0] tw_xy_w24_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w24_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w24_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w24_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w24_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w24_fourthpower_d1 <= tw_xy_w24_fourthpower;
        tw_xy_w24_fourthpower_d2 <= tw_xy_w24_fourthpower_d1;
        tw_xy_w24_fourthpower_d3 <= tw_xy_w24_fourthpower_d2;
        tw_xy_w24_fourthpower_d4 <= tw_xy_w24_fourthpower_d3;
    end
end

assign tw_xy_w24_fourthpower_final = tw_xy_w24_fourthpower_d4;

reg [`DW-1:0] tw_xy_w25_d1, tw_xy_w25_d2, tw_xy_w25_d3, tw_xy_w25_d4, tw_xy_w25_d5, tw_xy_w25_d6, tw_xy_w25_d7, tw_xy_w25_d8, tw_xy_w25_d9, tw_xy_w25_d10, tw_xy_w25_d11, tw_xy_w25_d12;
wire [`DW-1:0] tw_xy_w25_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w25_d1 <= {(`DW){1'b0}};
        tw_xy_w25_d2 <= {(`DW){1'b0}};
        tw_xy_w25_d3 <= {(`DW){1'b0}};
        tw_xy_w25_d4 <= {(`DW){1'b0}};
        tw_xy_w25_d5 <= {(`DW){1'b0}};
        tw_xy_w25_d6 <= {(`DW){1'b0}};
        tw_xy_w25_d7 <= {(`DW){1'b0}};
        tw_xy_w25_d8 <= {(`DW){1'b0}};
        tw_xy_w25_d9 <= {(`DW){1'b0}};
        tw_xy_w25_d10 <= {(`DW){1'b0}};
        tw_xy_w25_d11 <= {(`DW){1'b0}};
        tw_xy_w25_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w25_d1 <= tw_xy_w25;
        tw_xy_w25_d2 <= tw_xy_w25_d1;
        tw_xy_w25_d3 <= tw_xy_w25_d2;
        tw_xy_w25_d4 <= tw_xy_w25_d3;
        tw_xy_w25_d5 <= tw_xy_w25_d4;
        tw_xy_w25_d6 <= tw_xy_w25_d5;
        tw_xy_w25_d7 <= tw_xy_w25_d6;
        tw_xy_w25_d8 <= tw_xy_w25_d7;
        tw_xy_w25_d9 <= tw_xy_w25_d8;
        tw_xy_w25_d10 <= tw_xy_w25_d9;
        tw_xy_w25_d11 <= tw_xy_w25_d10;
        tw_xy_w25_d12 <= tw_xy_w25_d11;
    end
end

assign tw_xy_w25_final = tw_xy_w25_d12;

reg [`DW-1:0] tw_xy_w25_square_d1, tw_xy_w25_square_d2, tw_xy_w25_square_d3, tw_xy_w25_square_d4, tw_xy_w25_square_d5, tw_xy_w25_square_d6, tw_xy_w25_square_d7, tw_xy_w25_square_d8;
wire [`DW-1:0] tw_xy_w25_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w25_square_d1 <= {(`DW){1'b0}};
        tw_xy_w25_square_d2 <= {(`DW){1'b0}};
        tw_xy_w25_square_d3 <= {(`DW){1'b0}};
        tw_xy_w25_square_d4 <= {(`DW){1'b0}};
        tw_xy_w25_square_d5 <= {(`DW){1'b0}};
        tw_xy_w25_square_d6 <= {(`DW){1'b0}};
        tw_xy_w25_square_d7 <= {(`DW){1'b0}};
        tw_xy_w25_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w25_square_d1 <= tw_xy_w25_square;
        tw_xy_w25_square_d2 <= tw_xy_w25_square_d1;
        tw_xy_w25_square_d3 <= tw_xy_w25_square_d2;
        tw_xy_w25_square_d4 <= tw_xy_w25_square_d3;
        tw_xy_w25_square_d5 <= tw_xy_w25_square_d4;
        tw_xy_w25_square_d6 <= tw_xy_w25_square_d5;
        tw_xy_w25_square_d7 <= tw_xy_w25_square_d6;
        tw_xy_w25_square_d8 <= tw_xy_w25_square_d7;
    end
end

assign tw_xy_w25_square_final = tw_xy_w25_square_d8;

reg [`DW-1:0] tw_xy_w25_fourthpower_d1, tw_xy_w25_fourthpower_d2, tw_xy_w25_fourthpower_d3, tw_xy_w25_fourthpower_d4;
wire [`DW-1:0] tw_xy_w25_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w25_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w25_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w25_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w25_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w25_fourthpower_d1 <= tw_xy_w25_fourthpower;
        tw_xy_w25_fourthpower_d2 <= tw_xy_w25_fourthpower_d1;
        tw_xy_w25_fourthpower_d3 <= tw_xy_w25_fourthpower_d2;
        tw_xy_w25_fourthpower_d4 <= tw_xy_w25_fourthpower_d3;
    end
end

assign tw_xy_w25_fourthpower_final = tw_xy_w25_fourthpower_d4;

reg [`DW-1:0] tw_xy_w26_d1, tw_xy_w26_d2, tw_xy_w26_d3, tw_xy_w26_d4, tw_xy_w26_d5, tw_xy_w26_d6, tw_xy_w26_d7, tw_xy_w26_d8, tw_xy_w26_d9, tw_xy_w26_d10, tw_xy_w26_d11, tw_xy_w26_d12;
wire [`DW-1:0] tw_xy_w26_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w26_d1 <= {(`DW){1'b0}};
        tw_xy_w26_d2 <= {(`DW){1'b0}};
        tw_xy_w26_d3 <= {(`DW){1'b0}};
        tw_xy_w26_d4 <= {(`DW){1'b0}};
        tw_xy_w26_d5 <= {(`DW){1'b0}};
        tw_xy_w26_d6 <= {(`DW){1'b0}};
        tw_xy_w26_d7 <= {(`DW){1'b0}};
        tw_xy_w26_d8 <= {(`DW){1'b0}};
        tw_xy_w26_d9 <= {(`DW){1'b0}};
        tw_xy_w26_d10 <= {(`DW){1'b0}};
        tw_xy_w26_d11 <= {(`DW){1'b0}};
        tw_xy_w26_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w26_d1 <= tw_xy_w26;
        tw_xy_w26_d2 <= tw_xy_w26_d1;
        tw_xy_w26_d3 <= tw_xy_w26_d2;
        tw_xy_w26_d4 <= tw_xy_w26_d3;
        tw_xy_w26_d5 <= tw_xy_w26_d4;
        tw_xy_w26_d6 <= tw_xy_w26_d5;
        tw_xy_w26_d7 <= tw_xy_w26_d6;
        tw_xy_w26_d8 <= tw_xy_w26_d7;
        tw_xy_w26_d9 <= tw_xy_w26_d8;
        tw_xy_w26_d10 <= tw_xy_w26_d9;
        tw_xy_w26_d11 <= tw_xy_w26_d10;
        tw_xy_w26_d12 <= tw_xy_w26_d11;
    end
end

assign tw_xy_w26_final = tw_xy_w26_d12;

reg [`DW-1:0] tw_xy_w26_square_d1, tw_xy_w26_square_d2, tw_xy_w26_square_d3, tw_xy_w26_square_d4, tw_xy_w26_square_d5, tw_xy_w26_square_d6, tw_xy_w26_square_d7, tw_xy_w26_square_d8;
wire [`DW-1:0] tw_xy_w26_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w26_square_d1 <= {(`DW){1'b0}};
        tw_xy_w26_square_d2 <= {(`DW){1'b0}};
        tw_xy_w26_square_d3 <= {(`DW){1'b0}};
        tw_xy_w26_square_d4 <= {(`DW){1'b0}};
        tw_xy_w26_square_d5 <= {(`DW){1'b0}};
        tw_xy_w26_square_d6 <= {(`DW){1'b0}};
        tw_xy_w26_square_d7 <= {(`DW){1'b0}};
        tw_xy_w26_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w26_square_d1 <= tw_xy_w26_square;
        tw_xy_w26_square_d2 <= tw_xy_w26_square_d1;
        tw_xy_w26_square_d3 <= tw_xy_w26_square_d2;
        tw_xy_w26_square_d4 <= tw_xy_w26_square_d3;
        tw_xy_w26_square_d5 <= tw_xy_w26_square_d4;
        tw_xy_w26_square_d6 <= tw_xy_w26_square_d5;
        tw_xy_w26_square_d7 <= tw_xy_w26_square_d6;
        tw_xy_w26_square_d8 <= tw_xy_w26_square_d7;
    end
end

assign tw_xy_w26_square_final = tw_xy_w26_square_d8;

reg [`DW-1:0] tw_xy_w26_fourthpower_d1, tw_xy_w26_fourthpower_d2, tw_xy_w26_fourthpower_d3, tw_xy_w26_fourthpower_d4;
wire [`DW-1:0] tw_xy_w26_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w26_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w26_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w26_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w26_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w26_fourthpower_d1 <= tw_xy_w26_fourthpower;
        tw_xy_w26_fourthpower_d2 <= tw_xy_w26_fourthpower_d1;
        tw_xy_w26_fourthpower_d3 <= tw_xy_w26_fourthpower_d2;
        tw_xy_w26_fourthpower_d4 <= tw_xy_w26_fourthpower_d3;
    end
end

assign tw_xy_w26_fourthpower_final = tw_xy_w26_fourthpower_d4;

reg [`DW-1:0] tw_xy_w27_d1, tw_xy_w27_d2, tw_xy_w27_d3, tw_xy_w27_d4, tw_xy_w27_d5, tw_xy_w27_d6, tw_xy_w27_d7, tw_xy_w27_d8, tw_xy_w27_d9, tw_xy_w27_d10, tw_xy_w27_d11, tw_xy_w27_d12;
wire [`DW-1:0] tw_xy_w27_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w27_d1 <= {(`DW){1'b0}};
        tw_xy_w27_d2 <= {(`DW){1'b0}};
        tw_xy_w27_d3 <= {(`DW){1'b0}};
        tw_xy_w27_d4 <= {(`DW){1'b0}};
        tw_xy_w27_d5 <= {(`DW){1'b0}};
        tw_xy_w27_d6 <= {(`DW){1'b0}};
        tw_xy_w27_d7 <= {(`DW){1'b0}};
        tw_xy_w27_d8 <= {(`DW){1'b0}};
        tw_xy_w27_d9 <= {(`DW){1'b0}};
        tw_xy_w27_d10 <= {(`DW){1'b0}};
        tw_xy_w27_d11 <= {(`DW){1'b0}};
        tw_xy_w27_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w27_d1 <= tw_xy_w27;
        tw_xy_w27_d2 <= tw_xy_w27_d1;
        tw_xy_w27_d3 <= tw_xy_w27_d2;
        tw_xy_w27_d4 <= tw_xy_w27_d3;
        tw_xy_w27_d5 <= tw_xy_w27_d4;
        tw_xy_w27_d6 <= tw_xy_w27_d5;
        tw_xy_w27_d7 <= tw_xy_w27_d6;
        tw_xy_w27_d8 <= tw_xy_w27_d7;
        tw_xy_w27_d9 <= tw_xy_w27_d8;
        tw_xy_w27_d10 <= tw_xy_w27_d9;
        tw_xy_w27_d11 <= tw_xy_w27_d10;
        tw_xy_w27_d12 <= tw_xy_w27_d11;
    end
end

assign tw_xy_w27_final = tw_xy_w27_d12;

reg [`DW-1:0] tw_xy_w27_square_d1, tw_xy_w27_square_d2, tw_xy_w27_square_d3, tw_xy_w27_square_d4, tw_xy_w27_square_d5, tw_xy_w27_square_d6, tw_xy_w27_square_d7, tw_xy_w27_square_d8;
wire [`DW-1:0] tw_xy_w27_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w27_square_d1 <= {(`DW){1'b0}};
        tw_xy_w27_square_d2 <= {(`DW){1'b0}};
        tw_xy_w27_square_d3 <= {(`DW){1'b0}};
        tw_xy_w27_square_d4 <= {(`DW){1'b0}};
        tw_xy_w27_square_d5 <= {(`DW){1'b0}};
        tw_xy_w27_square_d6 <= {(`DW){1'b0}};
        tw_xy_w27_square_d7 <= {(`DW){1'b0}};
        tw_xy_w27_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w27_square_d1 <= tw_xy_w27_square;
        tw_xy_w27_square_d2 <= tw_xy_w27_square_d1;
        tw_xy_w27_square_d3 <= tw_xy_w27_square_d2;
        tw_xy_w27_square_d4 <= tw_xy_w27_square_d3;
        tw_xy_w27_square_d5 <= tw_xy_w27_square_d4;
        tw_xy_w27_square_d6 <= tw_xy_w27_square_d5;
        tw_xy_w27_square_d7 <= tw_xy_w27_square_d6;
        tw_xy_w27_square_d8 <= tw_xy_w27_square_d7;
    end
end

assign tw_xy_w27_square_final = tw_xy_w27_square_d8;

reg [`DW-1:0] tw_xy_w27_fourthpower_d1, tw_xy_w27_fourthpower_d2, tw_xy_w27_fourthpower_d3, tw_xy_w27_fourthpower_d4;
wire [`DW-1:0] tw_xy_w27_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w27_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w27_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w27_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w27_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w27_fourthpower_d1 <= tw_xy_w27_fourthpower;
        tw_xy_w27_fourthpower_d2 <= tw_xy_w27_fourthpower_d1;
        tw_xy_w27_fourthpower_d3 <= tw_xy_w27_fourthpower_d2;
        tw_xy_w27_fourthpower_d4 <= tw_xy_w27_fourthpower_d3;
    end
end

assign tw_xy_w27_fourthpower_final = tw_xy_w27_fourthpower_d4;

reg [`DW-1:0] tw_xy_w28_d1, tw_xy_w28_d2, tw_xy_w28_d3, tw_xy_w28_d4, tw_xy_w28_d5, tw_xy_w28_d6, tw_xy_w28_d7, tw_xy_w28_d8, tw_xy_w28_d9, tw_xy_w28_d10, tw_xy_w28_d11, tw_xy_w28_d12;
wire [`DW-1:0] tw_xy_w28_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w28_d1 <= {(`DW){1'b0}};
        tw_xy_w28_d2 <= {(`DW){1'b0}};
        tw_xy_w28_d3 <= {(`DW){1'b0}};
        tw_xy_w28_d4 <= {(`DW){1'b0}};
        tw_xy_w28_d5 <= {(`DW){1'b0}};
        tw_xy_w28_d6 <= {(`DW){1'b0}};
        tw_xy_w28_d7 <= {(`DW){1'b0}};
        tw_xy_w28_d8 <= {(`DW){1'b0}};
        tw_xy_w28_d9 <= {(`DW){1'b0}};
        tw_xy_w28_d10 <= {(`DW){1'b0}};
        tw_xy_w28_d11 <= {(`DW){1'b0}};
        tw_xy_w28_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w28_d1 <= tw_xy_w28;
        tw_xy_w28_d2 <= tw_xy_w28_d1;
        tw_xy_w28_d3 <= tw_xy_w28_d2;
        tw_xy_w28_d4 <= tw_xy_w28_d3;
        tw_xy_w28_d5 <= tw_xy_w28_d4;
        tw_xy_w28_d6 <= tw_xy_w28_d5;
        tw_xy_w28_d7 <= tw_xy_w28_d6;
        tw_xy_w28_d8 <= tw_xy_w28_d7;
        tw_xy_w28_d9 <= tw_xy_w28_d8;
        tw_xy_w28_d10 <= tw_xy_w28_d9;
        tw_xy_w28_d11 <= tw_xy_w28_d10;
        tw_xy_w28_d12 <= tw_xy_w28_d11;
    end
end

assign tw_xy_w28_final = tw_xy_w28_d12;

reg [`DW-1:0] tw_xy_w28_square_d1, tw_xy_w28_square_d2, tw_xy_w28_square_d3, tw_xy_w28_square_d4, tw_xy_w28_square_d5, tw_xy_w28_square_d6, tw_xy_w28_square_d7, tw_xy_w28_square_d8;
wire [`DW-1:0] tw_xy_w28_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w28_square_d1 <= {(`DW){1'b0}};
        tw_xy_w28_square_d2 <= {(`DW){1'b0}};
        tw_xy_w28_square_d3 <= {(`DW){1'b0}};
        tw_xy_w28_square_d4 <= {(`DW){1'b0}};
        tw_xy_w28_square_d5 <= {(`DW){1'b0}};
        tw_xy_w28_square_d6 <= {(`DW){1'b0}};
        tw_xy_w28_square_d7 <= {(`DW){1'b0}};
        tw_xy_w28_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w28_square_d1 <= tw_xy_w28_square;
        tw_xy_w28_square_d2 <= tw_xy_w28_square_d1;
        tw_xy_w28_square_d3 <= tw_xy_w28_square_d2;
        tw_xy_w28_square_d4 <= tw_xy_w28_square_d3;
        tw_xy_w28_square_d5 <= tw_xy_w28_square_d4;
        tw_xy_w28_square_d6 <= tw_xy_w28_square_d5;
        tw_xy_w28_square_d7 <= tw_xy_w28_square_d6;
        tw_xy_w28_square_d8 <= tw_xy_w28_square_d7;
    end
end

assign tw_xy_w28_square_final = tw_xy_w28_square_d8;

reg [`DW-1:0] tw_xy_w28_fourthpower_d1, tw_xy_w28_fourthpower_d2, tw_xy_w28_fourthpower_d3, tw_xy_w28_fourthpower_d4;
wire [`DW-1:0] tw_xy_w28_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w28_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w28_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w28_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w28_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w28_fourthpower_d1 <= tw_xy_w28_fourthpower;
        tw_xy_w28_fourthpower_d2 <= tw_xy_w28_fourthpower_d1;
        tw_xy_w28_fourthpower_d3 <= tw_xy_w28_fourthpower_d2;
        tw_xy_w28_fourthpower_d4 <= tw_xy_w28_fourthpower_d3;
    end
end

assign tw_xy_w28_fourthpower_final = tw_xy_w28_fourthpower_d4;

reg [`DW-1:0] tw_xy_w29_d1, tw_xy_w29_d2, tw_xy_w29_d3, tw_xy_w29_d4, tw_xy_w29_d5, tw_xy_w29_d6, tw_xy_w29_d7, tw_xy_w29_d8, tw_xy_w29_d9, tw_xy_w29_d10, tw_xy_w29_d11, tw_xy_w29_d12;
wire [`DW-1:0] tw_xy_w29_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w29_d1 <= {(`DW){1'b0}};
        tw_xy_w29_d2 <= {(`DW){1'b0}};
        tw_xy_w29_d3 <= {(`DW){1'b0}};
        tw_xy_w29_d4 <= {(`DW){1'b0}};
        tw_xy_w29_d5 <= {(`DW){1'b0}};
        tw_xy_w29_d6 <= {(`DW){1'b0}};
        tw_xy_w29_d7 <= {(`DW){1'b0}};
        tw_xy_w29_d8 <= {(`DW){1'b0}};
        tw_xy_w29_d9 <= {(`DW){1'b0}};
        tw_xy_w29_d10 <= {(`DW){1'b0}};
        tw_xy_w29_d11 <= {(`DW){1'b0}};
        tw_xy_w29_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w29_d1 <= tw_xy_w29;
        tw_xy_w29_d2 <= tw_xy_w29_d1;
        tw_xy_w29_d3 <= tw_xy_w29_d2;
        tw_xy_w29_d4 <= tw_xy_w29_d3;
        tw_xy_w29_d5 <= tw_xy_w29_d4;
        tw_xy_w29_d6 <= tw_xy_w29_d5;
        tw_xy_w29_d7 <= tw_xy_w29_d6;
        tw_xy_w29_d8 <= tw_xy_w29_d7;
        tw_xy_w29_d9 <= tw_xy_w29_d8;
        tw_xy_w29_d10 <= tw_xy_w29_d9;
        tw_xy_w29_d11 <= tw_xy_w29_d10;
        tw_xy_w29_d12 <= tw_xy_w29_d11;
    end
end

assign tw_xy_w29_final = tw_xy_w29_d12;

reg [`DW-1:0] tw_xy_w29_square_d1, tw_xy_w29_square_d2, tw_xy_w29_square_d3, tw_xy_w29_square_d4, tw_xy_w29_square_d5, tw_xy_w29_square_d6, tw_xy_w29_square_d7, tw_xy_w29_square_d8;
wire [`DW-1:0] tw_xy_w29_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w29_square_d1 <= {(`DW){1'b0}};
        tw_xy_w29_square_d2 <= {(`DW){1'b0}};
        tw_xy_w29_square_d3 <= {(`DW){1'b0}};
        tw_xy_w29_square_d4 <= {(`DW){1'b0}};
        tw_xy_w29_square_d5 <= {(`DW){1'b0}};
        tw_xy_w29_square_d6 <= {(`DW){1'b0}};
        tw_xy_w29_square_d7 <= {(`DW){1'b0}};
        tw_xy_w29_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w29_square_d1 <= tw_xy_w29_square;
        tw_xy_w29_square_d2 <= tw_xy_w29_square_d1;
        tw_xy_w29_square_d3 <= tw_xy_w29_square_d2;
        tw_xy_w29_square_d4 <= tw_xy_w29_square_d3;
        tw_xy_w29_square_d5 <= tw_xy_w29_square_d4;
        tw_xy_w29_square_d6 <= tw_xy_w29_square_d5;
        tw_xy_w29_square_d7 <= tw_xy_w29_square_d6;
        tw_xy_w29_square_d8 <= tw_xy_w29_square_d7;
    end
end

assign tw_xy_w29_square_final = tw_xy_w29_square_d8;

reg [`DW-1:0] tw_xy_w29_fourthpower_d1, tw_xy_w29_fourthpower_d2, tw_xy_w29_fourthpower_d3, tw_xy_w29_fourthpower_d4;
wire [`DW-1:0] tw_xy_w29_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w29_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w29_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w29_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w29_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w29_fourthpower_d1 <= tw_xy_w29_fourthpower;
        tw_xy_w29_fourthpower_d2 <= tw_xy_w29_fourthpower_d1;
        tw_xy_w29_fourthpower_d3 <= tw_xy_w29_fourthpower_d2;
        tw_xy_w29_fourthpower_d4 <= tw_xy_w29_fourthpower_d3;
    end
end

assign tw_xy_w29_fourthpower_final = tw_xy_w29_fourthpower_d4;

reg [`DW-1:0] tw_xy_w30_d1, tw_xy_w30_d2, tw_xy_w30_d3, tw_xy_w30_d4, tw_xy_w30_d5, tw_xy_w30_d6, tw_xy_w30_d7, tw_xy_w30_d8, tw_xy_w30_d9, tw_xy_w30_d10, tw_xy_w30_d11, tw_xy_w30_d12;
wire [`DW-1:0] tw_xy_w30_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w30_d1 <= {(`DW){1'b0}};
        tw_xy_w30_d2 <= {(`DW){1'b0}};
        tw_xy_w30_d3 <= {(`DW){1'b0}};
        tw_xy_w30_d4 <= {(`DW){1'b0}};
        tw_xy_w30_d5 <= {(`DW){1'b0}};
        tw_xy_w30_d6 <= {(`DW){1'b0}};
        tw_xy_w30_d7 <= {(`DW){1'b0}};
        tw_xy_w30_d8 <= {(`DW){1'b0}};
        tw_xy_w30_d9 <= {(`DW){1'b0}};
        tw_xy_w30_d10 <= {(`DW){1'b0}};
        tw_xy_w30_d11 <= {(`DW){1'b0}};
        tw_xy_w30_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w30_d1 <= tw_xy_w30;
        tw_xy_w30_d2 <= tw_xy_w30_d1;
        tw_xy_w30_d3 <= tw_xy_w30_d2;
        tw_xy_w30_d4 <= tw_xy_w30_d3;
        tw_xy_w30_d5 <= tw_xy_w30_d4;
        tw_xy_w30_d6 <= tw_xy_w30_d5;
        tw_xy_w30_d7 <= tw_xy_w30_d6;
        tw_xy_w30_d8 <= tw_xy_w30_d7;
        tw_xy_w30_d9 <= tw_xy_w30_d8;
        tw_xy_w30_d10 <= tw_xy_w30_d9;
        tw_xy_w30_d11 <= tw_xy_w30_d10;
        tw_xy_w30_d12 <= tw_xy_w30_d11;
    end
end

assign tw_xy_w30_final = tw_xy_w30_d12;

reg [`DW-1:0] tw_xy_w30_square_d1, tw_xy_w30_square_d2, tw_xy_w30_square_d3, tw_xy_w30_square_d4, tw_xy_w30_square_d5, tw_xy_w30_square_d6, tw_xy_w30_square_d7, tw_xy_w30_square_d8;
wire [`DW-1:0] tw_xy_w30_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w30_square_d1 <= {(`DW){1'b0}};
        tw_xy_w30_square_d2 <= {(`DW){1'b0}};
        tw_xy_w30_square_d3 <= {(`DW){1'b0}};
        tw_xy_w30_square_d4 <= {(`DW){1'b0}};
        tw_xy_w30_square_d5 <= {(`DW){1'b0}};
        tw_xy_w30_square_d6 <= {(`DW){1'b0}};
        tw_xy_w30_square_d7 <= {(`DW){1'b0}};
        tw_xy_w30_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w30_square_d1 <= tw_xy_w30_square;
        tw_xy_w30_square_d2 <= tw_xy_w30_square_d1;
        tw_xy_w30_square_d3 <= tw_xy_w30_square_d2;
        tw_xy_w30_square_d4 <= tw_xy_w30_square_d3;
        tw_xy_w30_square_d5 <= tw_xy_w30_square_d4;
        tw_xy_w30_square_d6 <= tw_xy_w30_square_d5;
        tw_xy_w30_square_d7 <= tw_xy_w30_square_d6;
        tw_xy_w30_square_d8 <= tw_xy_w30_square_d7;
    end
end

assign tw_xy_w30_square_final = tw_xy_w30_square_d8;

reg [`DW-1:0] tw_xy_w30_fourthpower_d1, tw_xy_w30_fourthpower_d2, tw_xy_w30_fourthpower_d3, tw_xy_w30_fourthpower_d4;
wire [`DW-1:0] tw_xy_w30_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w30_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w30_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w30_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w30_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w30_fourthpower_d1 <= tw_xy_w30_fourthpower;
        tw_xy_w30_fourthpower_d2 <= tw_xy_w30_fourthpower_d1;
        tw_xy_w30_fourthpower_d3 <= tw_xy_w30_fourthpower_d2;
        tw_xy_w30_fourthpower_d4 <= tw_xy_w30_fourthpower_d3;
    end
end

assign tw_xy_w30_fourthpower_final = tw_xy_w30_fourthpower_d4;

reg [`DW-1:0] tw_xy_w31_d1, tw_xy_w31_d2, tw_xy_w31_d3, tw_xy_w31_d4, tw_xy_w31_d5, tw_xy_w31_d6, tw_xy_w31_d7, tw_xy_w31_d8, tw_xy_w31_d9, tw_xy_w31_d10, tw_xy_w31_d11, tw_xy_w31_d12;
wire [`DW-1:0] tw_xy_w31_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w31_d1 <= {(`DW){1'b0}};
        tw_xy_w31_d2 <= {(`DW){1'b0}};
        tw_xy_w31_d3 <= {(`DW){1'b0}};
        tw_xy_w31_d4 <= {(`DW){1'b0}};
        tw_xy_w31_d5 <= {(`DW){1'b0}};
        tw_xy_w31_d6 <= {(`DW){1'b0}};
        tw_xy_w31_d7 <= {(`DW){1'b0}};
        tw_xy_w31_d8 <= {(`DW){1'b0}};
        tw_xy_w31_d9 <= {(`DW){1'b0}};
        tw_xy_w31_d10 <= {(`DW){1'b0}};
        tw_xy_w31_d11 <= {(`DW){1'b0}};
        tw_xy_w31_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w31_d1 <= tw_xy_w31;
        tw_xy_w31_d2 <= tw_xy_w31_d1;
        tw_xy_w31_d3 <= tw_xy_w31_d2;
        tw_xy_w31_d4 <= tw_xy_w31_d3;
        tw_xy_w31_d5 <= tw_xy_w31_d4;
        tw_xy_w31_d6 <= tw_xy_w31_d5;
        tw_xy_w31_d7 <= tw_xy_w31_d6;
        tw_xy_w31_d8 <= tw_xy_w31_d7;
        tw_xy_w31_d9 <= tw_xy_w31_d8;
        tw_xy_w31_d10 <= tw_xy_w31_d9;
        tw_xy_w31_d11 <= tw_xy_w31_d10;
        tw_xy_w31_d12 <= tw_xy_w31_d11;
    end
end

assign tw_xy_w31_final = tw_xy_w31_d12;

reg [`DW-1:0] tw_xy_w31_square_d1, tw_xy_w31_square_d2, tw_xy_w31_square_d3, tw_xy_w31_square_d4, tw_xy_w31_square_d5, tw_xy_w31_square_d6, tw_xy_w31_square_d7, tw_xy_w31_square_d8;
wire [`DW-1:0] tw_xy_w31_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w31_square_d1 <= {(`DW){1'b0}};
        tw_xy_w31_square_d2 <= {(`DW){1'b0}};
        tw_xy_w31_square_d3 <= {(`DW){1'b0}};
        tw_xy_w31_square_d4 <= {(`DW){1'b0}};
        tw_xy_w31_square_d5 <= {(`DW){1'b0}};
        tw_xy_w31_square_d6 <= {(`DW){1'b0}};
        tw_xy_w31_square_d7 <= {(`DW){1'b0}};
        tw_xy_w31_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w31_square_d1 <= tw_xy_w31_square;
        tw_xy_w31_square_d2 <= tw_xy_w31_square_d1;
        tw_xy_w31_square_d3 <= tw_xy_w31_square_d2;
        tw_xy_w31_square_d4 <= tw_xy_w31_square_d3;
        tw_xy_w31_square_d5 <= tw_xy_w31_square_d4;
        tw_xy_w31_square_d6 <= tw_xy_w31_square_d5;
        tw_xy_w31_square_d7 <= tw_xy_w31_square_d6;
        tw_xy_w31_square_d8 <= tw_xy_w31_square_d7;
    end
end

assign tw_xy_w31_square_final = tw_xy_w31_square_d8;

reg [`DW-1:0] tw_xy_w31_fourthpower_d1, tw_xy_w31_fourthpower_d2, tw_xy_w31_fourthpower_d3, tw_xy_w31_fourthpower_d4;
wire [`DW-1:0] tw_xy_w31_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w31_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w31_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w31_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w31_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w31_fourthpower_d1 <= tw_xy_w31_fourthpower;
        tw_xy_w31_fourthpower_d2 <= tw_xy_w31_fourthpower_d1;
        tw_xy_w31_fourthpower_d3 <= tw_xy_w31_fourthpower_d2;
        tw_xy_w31_fourthpower_d4 <= tw_xy_w31_fourthpower_d3;
    end
end

assign tw_xy_w31_fourthpower_final = tw_xy_w31_fourthpower_d4;

reg [`DW-1:0] tw_xy_w32_d1, tw_xy_w32_d2, tw_xy_w32_d3, tw_xy_w32_d4, tw_xy_w32_d5, tw_xy_w32_d6, tw_xy_w32_d7, tw_xy_w32_d8, tw_xy_w32_d9, tw_xy_w32_d10, tw_xy_w32_d11, tw_xy_w32_d12;
wire [`DW-1:0] tw_xy_w32_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w32_d1 <= {(`DW){1'b0}};
        tw_xy_w32_d2 <= {(`DW){1'b0}};
        tw_xy_w32_d3 <= {(`DW){1'b0}};
        tw_xy_w32_d4 <= {(`DW){1'b0}};
        tw_xy_w32_d5 <= {(`DW){1'b0}};
        tw_xy_w32_d6 <= {(`DW){1'b0}};
        tw_xy_w32_d7 <= {(`DW){1'b0}};
        tw_xy_w32_d8 <= {(`DW){1'b0}};
        tw_xy_w32_d9 <= {(`DW){1'b0}};
        tw_xy_w32_d10 <= {(`DW){1'b0}};
        tw_xy_w32_d11 <= {(`DW){1'b0}};
        tw_xy_w32_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w32_d1 <= tw_xy_w32;
        tw_xy_w32_d2 <= tw_xy_w32_d1;
        tw_xy_w32_d3 <= tw_xy_w32_d2;
        tw_xy_w32_d4 <= tw_xy_w32_d3;
        tw_xy_w32_d5 <= tw_xy_w32_d4;
        tw_xy_w32_d6 <= tw_xy_w32_d5;
        tw_xy_w32_d7 <= tw_xy_w32_d6;
        tw_xy_w32_d8 <= tw_xy_w32_d7;
        tw_xy_w32_d9 <= tw_xy_w32_d8;
        tw_xy_w32_d10 <= tw_xy_w32_d9;
        tw_xy_w32_d11 <= tw_xy_w32_d10;
        tw_xy_w32_d12 <= tw_xy_w32_d11;
    end
end

assign tw_xy_w32_final = tw_xy_w32_d12;

reg [`DW-1:0] tw_xy_w32_square_d1, tw_xy_w32_square_d2, tw_xy_w32_square_d3, tw_xy_w32_square_d4, tw_xy_w32_square_d5, tw_xy_w32_square_d6, tw_xy_w32_square_d7, tw_xy_w32_square_d8;
wire [`DW-1:0] tw_xy_w32_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w32_square_d1 <= {(`DW){1'b0}};
        tw_xy_w32_square_d2 <= {(`DW){1'b0}};
        tw_xy_w32_square_d3 <= {(`DW){1'b0}};
        tw_xy_w32_square_d4 <= {(`DW){1'b0}};
        tw_xy_w32_square_d5 <= {(`DW){1'b0}};
        tw_xy_w32_square_d6 <= {(`DW){1'b0}};
        tw_xy_w32_square_d7 <= {(`DW){1'b0}};
        tw_xy_w32_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w32_square_d1 <= tw_xy_w32_square;
        tw_xy_w32_square_d2 <= tw_xy_w32_square_d1;
        tw_xy_w32_square_d3 <= tw_xy_w32_square_d2;
        tw_xy_w32_square_d4 <= tw_xy_w32_square_d3;
        tw_xy_w32_square_d5 <= tw_xy_w32_square_d4;
        tw_xy_w32_square_d6 <= tw_xy_w32_square_d5;
        tw_xy_w32_square_d7 <= tw_xy_w32_square_d6;
        tw_xy_w32_square_d8 <= tw_xy_w32_square_d7;
    end
end

assign tw_xy_w32_square_final = tw_xy_w32_square_d8;

reg [`DW-1:0] tw_xy_w32_fourthpower_d1, tw_xy_w32_fourthpower_d2, tw_xy_w32_fourthpower_d3, tw_xy_w32_fourthpower_d4;
wire [`DW-1:0] tw_xy_w32_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w32_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w32_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w32_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w32_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w32_fourthpower_d1 <= tw_xy_w32_fourthpower;
        tw_xy_w32_fourthpower_d2 <= tw_xy_w32_fourthpower_d1;
        tw_xy_w32_fourthpower_d3 <= tw_xy_w32_fourthpower_d2;
        tw_xy_w32_fourthpower_d4 <= tw_xy_w32_fourthpower_d3;
    end
end

assign tw_xy_w32_fourthpower_final = tw_xy_w32_fourthpower_d4;

reg [`DW-1:0] tw_xy_w33_d1, tw_xy_w33_d2, tw_xy_w33_d3, tw_xy_w33_d4, tw_xy_w33_d5, tw_xy_w33_d6, tw_xy_w33_d7, tw_xy_w33_d8, tw_xy_w33_d9, tw_xy_w33_d10, tw_xy_w33_d11, tw_xy_w33_d12;
wire [`DW-1:0] tw_xy_w33_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w33_d1 <= {(`DW){1'b0}};
        tw_xy_w33_d2 <= {(`DW){1'b0}};
        tw_xy_w33_d3 <= {(`DW){1'b0}};
        tw_xy_w33_d4 <= {(`DW){1'b0}};
        tw_xy_w33_d5 <= {(`DW){1'b0}};
        tw_xy_w33_d6 <= {(`DW){1'b0}};
        tw_xy_w33_d7 <= {(`DW){1'b0}};
        tw_xy_w33_d8 <= {(`DW){1'b0}};
        tw_xy_w33_d9 <= {(`DW){1'b0}};
        tw_xy_w33_d10 <= {(`DW){1'b0}};
        tw_xy_w33_d11 <= {(`DW){1'b0}};
        tw_xy_w33_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w33_d1 <= tw_xy_w33;
        tw_xy_w33_d2 <= tw_xy_w33_d1;
        tw_xy_w33_d3 <= tw_xy_w33_d2;
        tw_xy_w33_d4 <= tw_xy_w33_d3;
        tw_xy_w33_d5 <= tw_xy_w33_d4;
        tw_xy_w33_d6 <= tw_xy_w33_d5;
        tw_xy_w33_d7 <= tw_xy_w33_d6;
        tw_xy_w33_d8 <= tw_xy_w33_d7;
        tw_xy_w33_d9 <= tw_xy_w33_d8;
        tw_xy_w33_d10 <= tw_xy_w33_d9;
        tw_xy_w33_d11 <= tw_xy_w33_d10;
        tw_xy_w33_d12 <= tw_xy_w33_d11;
    end
end

assign tw_xy_w33_final = tw_xy_w33_d12;

reg [`DW-1:0] tw_xy_w33_square_d1, tw_xy_w33_square_d2, tw_xy_w33_square_d3, tw_xy_w33_square_d4, tw_xy_w33_square_d5, tw_xy_w33_square_d6, tw_xy_w33_square_d7, tw_xy_w33_square_d8;
wire [`DW-1:0] tw_xy_w33_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w33_square_d1 <= {(`DW){1'b0}};
        tw_xy_w33_square_d2 <= {(`DW){1'b0}};
        tw_xy_w33_square_d3 <= {(`DW){1'b0}};
        tw_xy_w33_square_d4 <= {(`DW){1'b0}};
        tw_xy_w33_square_d5 <= {(`DW){1'b0}};
        tw_xy_w33_square_d6 <= {(`DW){1'b0}};
        tw_xy_w33_square_d7 <= {(`DW){1'b0}};
        tw_xy_w33_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w33_square_d1 <= tw_xy_w33_square;
        tw_xy_w33_square_d2 <= tw_xy_w33_square_d1;
        tw_xy_w33_square_d3 <= tw_xy_w33_square_d2;
        tw_xy_w33_square_d4 <= tw_xy_w33_square_d3;
        tw_xy_w33_square_d5 <= tw_xy_w33_square_d4;
        tw_xy_w33_square_d6 <= tw_xy_w33_square_d5;
        tw_xy_w33_square_d7 <= tw_xy_w33_square_d6;
        tw_xy_w33_square_d8 <= tw_xy_w33_square_d7;
    end
end

assign tw_xy_w33_square_final = tw_xy_w33_square_d8;

reg [`DW-1:0] tw_xy_w33_fourthpower_d1, tw_xy_w33_fourthpower_d2, tw_xy_w33_fourthpower_d3, tw_xy_w33_fourthpower_d4;
wire [`DW-1:0] tw_xy_w33_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w33_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w33_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w33_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w33_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w33_fourthpower_d1 <= tw_xy_w33_fourthpower;
        tw_xy_w33_fourthpower_d2 <= tw_xy_w33_fourthpower_d1;
        tw_xy_w33_fourthpower_d3 <= tw_xy_w33_fourthpower_d2;
        tw_xy_w33_fourthpower_d4 <= tw_xy_w33_fourthpower_d3;
    end
end

assign tw_xy_w33_fourthpower_final = tw_xy_w33_fourthpower_d4;

reg [`DW-1:0] tw_xy_w34_d1, tw_xy_w34_d2, tw_xy_w34_d3, tw_xy_w34_d4, tw_xy_w34_d5, tw_xy_w34_d6, tw_xy_w34_d7, tw_xy_w34_d8, tw_xy_w34_d9, tw_xy_w34_d10, tw_xy_w34_d11, tw_xy_w34_d12;
wire [`DW-1:0] tw_xy_w34_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w34_d1 <= {(`DW){1'b0}};
        tw_xy_w34_d2 <= {(`DW){1'b0}};
        tw_xy_w34_d3 <= {(`DW){1'b0}};
        tw_xy_w34_d4 <= {(`DW){1'b0}};
        tw_xy_w34_d5 <= {(`DW){1'b0}};
        tw_xy_w34_d6 <= {(`DW){1'b0}};
        tw_xy_w34_d7 <= {(`DW){1'b0}};
        tw_xy_w34_d8 <= {(`DW){1'b0}};
        tw_xy_w34_d9 <= {(`DW){1'b0}};
        tw_xy_w34_d10 <= {(`DW){1'b0}};
        tw_xy_w34_d11 <= {(`DW){1'b0}};
        tw_xy_w34_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w34_d1 <= tw_xy_w34;
        tw_xy_w34_d2 <= tw_xy_w34_d1;
        tw_xy_w34_d3 <= tw_xy_w34_d2;
        tw_xy_w34_d4 <= tw_xy_w34_d3;
        tw_xy_w34_d5 <= tw_xy_w34_d4;
        tw_xy_w34_d6 <= tw_xy_w34_d5;
        tw_xy_w34_d7 <= tw_xy_w34_d6;
        tw_xy_w34_d8 <= tw_xy_w34_d7;
        tw_xy_w34_d9 <= tw_xy_w34_d8;
        tw_xy_w34_d10 <= tw_xy_w34_d9;
        tw_xy_w34_d11 <= tw_xy_w34_d10;
        tw_xy_w34_d12 <= tw_xy_w34_d11;
    end
end

assign tw_xy_w34_final = tw_xy_w34_d12;

reg [`DW-1:0] tw_xy_w34_square_d1, tw_xy_w34_square_d2, tw_xy_w34_square_d3, tw_xy_w34_square_d4, tw_xy_w34_square_d5, tw_xy_w34_square_d6, tw_xy_w34_square_d7, tw_xy_w34_square_d8;
wire [`DW-1:0] tw_xy_w34_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w34_square_d1 <= {(`DW){1'b0}};
        tw_xy_w34_square_d2 <= {(`DW){1'b0}};
        tw_xy_w34_square_d3 <= {(`DW){1'b0}};
        tw_xy_w34_square_d4 <= {(`DW){1'b0}};
        tw_xy_w34_square_d5 <= {(`DW){1'b0}};
        tw_xy_w34_square_d6 <= {(`DW){1'b0}};
        tw_xy_w34_square_d7 <= {(`DW){1'b0}};
        tw_xy_w34_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w34_square_d1 <= tw_xy_w34_square;
        tw_xy_w34_square_d2 <= tw_xy_w34_square_d1;
        tw_xy_w34_square_d3 <= tw_xy_w34_square_d2;
        tw_xy_w34_square_d4 <= tw_xy_w34_square_d3;
        tw_xy_w34_square_d5 <= tw_xy_w34_square_d4;
        tw_xy_w34_square_d6 <= tw_xy_w34_square_d5;
        tw_xy_w34_square_d7 <= tw_xy_w34_square_d6;
        tw_xy_w34_square_d8 <= tw_xy_w34_square_d7;
    end
end

assign tw_xy_w34_square_final = tw_xy_w34_square_d8;

reg [`DW-1:0] tw_xy_w34_fourthpower_d1, tw_xy_w34_fourthpower_d2, tw_xy_w34_fourthpower_d3, tw_xy_w34_fourthpower_d4;
wire [`DW-1:0] tw_xy_w34_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w34_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w34_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w34_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w34_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w34_fourthpower_d1 <= tw_xy_w34_fourthpower;
        tw_xy_w34_fourthpower_d2 <= tw_xy_w34_fourthpower_d1;
        tw_xy_w34_fourthpower_d3 <= tw_xy_w34_fourthpower_d2;
        tw_xy_w34_fourthpower_d4 <= tw_xy_w34_fourthpower_d3;
    end
end

assign tw_xy_w34_fourthpower_final = tw_xy_w34_fourthpower_d4;

reg [`DW-1:0] tw_xy_w35_d1, tw_xy_w35_d2, tw_xy_w35_d3, tw_xy_w35_d4, tw_xy_w35_d5, tw_xy_w35_d6, tw_xy_w35_d7, tw_xy_w35_d8, tw_xy_w35_d9, tw_xy_w35_d10, tw_xy_w35_d11, tw_xy_w35_d12;
wire [`DW-1:0] tw_xy_w35_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w35_d1 <= {(`DW){1'b0}};
        tw_xy_w35_d2 <= {(`DW){1'b0}};
        tw_xy_w35_d3 <= {(`DW){1'b0}};
        tw_xy_w35_d4 <= {(`DW){1'b0}};
        tw_xy_w35_d5 <= {(`DW){1'b0}};
        tw_xy_w35_d6 <= {(`DW){1'b0}};
        tw_xy_w35_d7 <= {(`DW){1'b0}};
        tw_xy_w35_d8 <= {(`DW){1'b0}};
        tw_xy_w35_d9 <= {(`DW){1'b0}};
        tw_xy_w35_d10 <= {(`DW){1'b0}};
        tw_xy_w35_d11 <= {(`DW){1'b0}};
        tw_xy_w35_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w35_d1 <= tw_xy_w35;
        tw_xy_w35_d2 <= tw_xy_w35_d1;
        tw_xy_w35_d3 <= tw_xy_w35_d2;
        tw_xy_w35_d4 <= tw_xy_w35_d3;
        tw_xy_w35_d5 <= tw_xy_w35_d4;
        tw_xy_w35_d6 <= tw_xy_w35_d5;
        tw_xy_w35_d7 <= tw_xy_w35_d6;
        tw_xy_w35_d8 <= tw_xy_w35_d7;
        tw_xy_w35_d9 <= tw_xy_w35_d8;
        tw_xy_w35_d10 <= tw_xy_w35_d9;
        tw_xy_w35_d11 <= tw_xy_w35_d10;
        tw_xy_w35_d12 <= tw_xy_w35_d11;
    end
end

assign tw_xy_w35_final = tw_xy_w35_d12;

reg [`DW-1:0] tw_xy_w35_square_d1, tw_xy_w35_square_d2, tw_xy_w35_square_d3, tw_xy_w35_square_d4, tw_xy_w35_square_d5, tw_xy_w35_square_d6, tw_xy_w35_square_d7, tw_xy_w35_square_d8;
wire [`DW-1:0] tw_xy_w35_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w35_square_d1 <= {(`DW){1'b0}};
        tw_xy_w35_square_d2 <= {(`DW){1'b0}};
        tw_xy_w35_square_d3 <= {(`DW){1'b0}};
        tw_xy_w35_square_d4 <= {(`DW){1'b0}};
        tw_xy_w35_square_d5 <= {(`DW){1'b0}};
        tw_xy_w35_square_d6 <= {(`DW){1'b0}};
        tw_xy_w35_square_d7 <= {(`DW){1'b0}};
        tw_xy_w35_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w35_square_d1 <= tw_xy_w35_square;
        tw_xy_w35_square_d2 <= tw_xy_w35_square_d1;
        tw_xy_w35_square_d3 <= tw_xy_w35_square_d2;
        tw_xy_w35_square_d4 <= tw_xy_w35_square_d3;
        tw_xy_w35_square_d5 <= tw_xy_w35_square_d4;
        tw_xy_w35_square_d6 <= tw_xy_w35_square_d5;
        tw_xy_w35_square_d7 <= tw_xy_w35_square_d6;
        tw_xy_w35_square_d8 <= tw_xy_w35_square_d7;
    end
end

assign tw_xy_w35_square_final = tw_xy_w35_square_d8;

reg [`DW-1:0] tw_xy_w35_fourthpower_d1, tw_xy_w35_fourthpower_d2, tw_xy_w35_fourthpower_d3, tw_xy_w35_fourthpower_d4;
wire [`DW-1:0] tw_xy_w35_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w35_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w35_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w35_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w35_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w35_fourthpower_d1 <= tw_xy_w35_fourthpower;
        tw_xy_w35_fourthpower_d2 <= tw_xy_w35_fourthpower_d1;
        tw_xy_w35_fourthpower_d3 <= tw_xy_w35_fourthpower_d2;
        tw_xy_w35_fourthpower_d4 <= tw_xy_w35_fourthpower_d3;
    end
end

assign tw_xy_w35_fourthpower_final = tw_xy_w35_fourthpower_d4;

reg [`DW-1:0] tw_xy_w36_d1, tw_xy_w36_d2, tw_xy_w36_d3, tw_xy_w36_d4, tw_xy_w36_d5, tw_xy_w36_d6, tw_xy_w36_d7, tw_xy_w36_d8, tw_xy_w36_d9, tw_xy_w36_d10, tw_xy_w36_d11, tw_xy_w36_d12;
wire [`DW-1:0] tw_xy_w36_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w36_d1 <= {(`DW){1'b0}};
        tw_xy_w36_d2 <= {(`DW){1'b0}};
        tw_xy_w36_d3 <= {(`DW){1'b0}};
        tw_xy_w36_d4 <= {(`DW){1'b0}};
        tw_xy_w36_d5 <= {(`DW){1'b0}};
        tw_xy_w36_d6 <= {(`DW){1'b0}};
        tw_xy_w36_d7 <= {(`DW){1'b0}};
        tw_xy_w36_d8 <= {(`DW){1'b0}};
        tw_xy_w36_d9 <= {(`DW){1'b0}};
        tw_xy_w36_d10 <= {(`DW){1'b0}};
        tw_xy_w36_d11 <= {(`DW){1'b0}};
        tw_xy_w36_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w36_d1 <= tw_xy_w36;
        tw_xy_w36_d2 <= tw_xy_w36_d1;
        tw_xy_w36_d3 <= tw_xy_w36_d2;
        tw_xy_w36_d4 <= tw_xy_w36_d3;
        tw_xy_w36_d5 <= tw_xy_w36_d4;
        tw_xy_w36_d6 <= tw_xy_w36_d5;
        tw_xy_w36_d7 <= tw_xy_w36_d6;
        tw_xy_w36_d8 <= tw_xy_w36_d7;
        tw_xy_w36_d9 <= tw_xy_w36_d8;
        tw_xy_w36_d10 <= tw_xy_w36_d9;
        tw_xy_w36_d11 <= tw_xy_w36_d10;
        tw_xy_w36_d12 <= tw_xy_w36_d11;
    end
end

assign tw_xy_w36_final = tw_xy_w36_d12;

reg [`DW-1:0] tw_xy_w36_square_d1, tw_xy_w36_square_d2, tw_xy_w36_square_d3, tw_xy_w36_square_d4, tw_xy_w36_square_d5, tw_xy_w36_square_d6, tw_xy_w36_square_d7, tw_xy_w36_square_d8;
wire [`DW-1:0] tw_xy_w36_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w36_square_d1 <= {(`DW){1'b0}};
        tw_xy_w36_square_d2 <= {(`DW){1'b0}};
        tw_xy_w36_square_d3 <= {(`DW){1'b0}};
        tw_xy_w36_square_d4 <= {(`DW){1'b0}};
        tw_xy_w36_square_d5 <= {(`DW){1'b0}};
        tw_xy_w36_square_d6 <= {(`DW){1'b0}};
        tw_xy_w36_square_d7 <= {(`DW){1'b0}};
        tw_xy_w36_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w36_square_d1 <= tw_xy_w36_square;
        tw_xy_w36_square_d2 <= tw_xy_w36_square_d1;
        tw_xy_w36_square_d3 <= tw_xy_w36_square_d2;
        tw_xy_w36_square_d4 <= tw_xy_w36_square_d3;
        tw_xy_w36_square_d5 <= tw_xy_w36_square_d4;
        tw_xy_w36_square_d6 <= tw_xy_w36_square_d5;
        tw_xy_w36_square_d7 <= tw_xy_w36_square_d6;
        tw_xy_w36_square_d8 <= tw_xy_w36_square_d7;
    end
end

assign tw_xy_w36_square_final = tw_xy_w36_square_d8;

reg [`DW-1:0] tw_xy_w36_fourthpower_d1, tw_xy_w36_fourthpower_d2, tw_xy_w36_fourthpower_d3, tw_xy_w36_fourthpower_d4;
wire [`DW-1:0] tw_xy_w36_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w36_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w36_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w36_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w36_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w36_fourthpower_d1 <= tw_xy_w36_fourthpower;
        tw_xy_w36_fourthpower_d2 <= tw_xy_w36_fourthpower_d1;
        tw_xy_w36_fourthpower_d3 <= tw_xy_w36_fourthpower_d2;
        tw_xy_w36_fourthpower_d4 <= tw_xy_w36_fourthpower_d3;
    end
end

assign tw_xy_w36_fourthpower_final = tw_xy_w36_fourthpower_d4;

reg [`DW-1:0] tw_xy_w37_d1, tw_xy_w37_d2, tw_xy_w37_d3, tw_xy_w37_d4, tw_xy_w37_d5, tw_xy_w37_d6, tw_xy_w37_d7, tw_xy_w37_d8, tw_xy_w37_d9, tw_xy_w37_d10, tw_xy_w37_d11, tw_xy_w37_d12;
wire [`DW-1:0] tw_xy_w37_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w37_d1 <= {(`DW){1'b0}};
        tw_xy_w37_d2 <= {(`DW){1'b0}};
        tw_xy_w37_d3 <= {(`DW){1'b0}};
        tw_xy_w37_d4 <= {(`DW){1'b0}};
        tw_xy_w37_d5 <= {(`DW){1'b0}};
        tw_xy_w37_d6 <= {(`DW){1'b0}};
        tw_xy_w37_d7 <= {(`DW){1'b0}};
        tw_xy_w37_d8 <= {(`DW){1'b0}};
        tw_xy_w37_d9 <= {(`DW){1'b0}};
        tw_xy_w37_d10 <= {(`DW){1'b0}};
        tw_xy_w37_d11 <= {(`DW){1'b0}};
        tw_xy_w37_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w37_d1 <= tw_xy_w37;
        tw_xy_w37_d2 <= tw_xy_w37_d1;
        tw_xy_w37_d3 <= tw_xy_w37_d2;
        tw_xy_w37_d4 <= tw_xy_w37_d3;
        tw_xy_w37_d5 <= tw_xy_w37_d4;
        tw_xy_w37_d6 <= tw_xy_w37_d5;
        tw_xy_w37_d7 <= tw_xy_w37_d6;
        tw_xy_w37_d8 <= tw_xy_w37_d7;
        tw_xy_w37_d9 <= tw_xy_w37_d8;
        tw_xy_w37_d10 <= tw_xy_w37_d9;
        tw_xy_w37_d11 <= tw_xy_w37_d10;
        tw_xy_w37_d12 <= tw_xy_w37_d11;
    end
end

assign tw_xy_w37_final = tw_xy_w37_d12;

reg [`DW-1:0] tw_xy_w37_square_d1, tw_xy_w37_square_d2, tw_xy_w37_square_d3, tw_xy_w37_square_d4, tw_xy_w37_square_d5, tw_xy_w37_square_d6, tw_xy_w37_square_d7, tw_xy_w37_square_d8;
wire [`DW-1:0] tw_xy_w37_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w37_square_d1 <= {(`DW){1'b0}};
        tw_xy_w37_square_d2 <= {(`DW){1'b0}};
        tw_xy_w37_square_d3 <= {(`DW){1'b0}};
        tw_xy_w37_square_d4 <= {(`DW){1'b0}};
        tw_xy_w37_square_d5 <= {(`DW){1'b0}};
        tw_xy_w37_square_d6 <= {(`DW){1'b0}};
        tw_xy_w37_square_d7 <= {(`DW){1'b0}};
        tw_xy_w37_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w37_square_d1 <= tw_xy_w37_square;
        tw_xy_w37_square_d2 <= tw_xy_w37_square_d1;
        tw_xy_w37_square_d3 <= tw_xy_w37_square_d2;
        tw_xy_w37_square_d4 <= tw_xy_w37_square_d3;
        tw_xy_w37_square_d5 <= tw_xy_w37_square_d4;
        tw_xy_w37_square_d6 <= tw_xy_w37_square_d5;
        tw_xy_w37_square_d7 <= tw_xy_w37_square_d6;
        tw_xy_w37_square_d8 <= tw_xy_w37_square_d7;
    end
end

assign tw_xy_w37_square_final = tw_xy_w37_square_d8;

reg [`DW-1:0] tw_xy_w37_fourthpower_d1, tw_xy_w37_fourthpower_d2, tw_xy_w37_fourthpower_d3, tw_xy_w37_fourthpower_d4;
wire [`DW-1:0] tw_xy_w37_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w37_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w37_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w37_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w37_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w37_fourthpower_d1 <= tw_xy_w37_fourthpower;
        tw_xy_w37_fourthpower_d2 <= tw_xy_w37_fourthpower_d1;
        tw_xy_w37_fourthpower_d3 <= tw_xy_w37_fourthpower_d2;
        tw_xy_w37_fourthpower_d4 <= tw_xy_w37_fourthpower_d3;
    end
end

assign tw_xy_w37_fourthpower_final = tw_xy_w37_fourthpower_d4;

reg [`DW-1:0] tw_xy_w38_d1, tw_xy_w38_d2, tw_xy_w38_d3, tw_xy_w38_d4, tw_xy_w38_d5, tw_xy_w38_d6, tw_xy_w38_d7, tw_xy_w38_d8, tw_xy_w38_d9, tw_xy_w38_d10, tw_xy_w38_d11, tw_xy_w38_d12;
wire [`DW-1:0] tw_xy_w38_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w38_d1 <= {(`DW){1'b0}};
        tw_xy_w38_d2 <= {(`DW){1'b0}};
        tw_xy_w38_d3 <= {(`DW){1'b0}};
        tw_xy_w38_d4 <= {(`DW){1'b0}};
        tw_xy_w38_d5 <= {(`DW){1'b0}};
        tw_xy_w38_d6 <= {(`DW){1'b0}};
        tw_xy_w38_d7 <= {(`DW){1'b0}};
        tw_xy_w38_d8 <= {(`DW){1'b0}};
        tw_xy_w38_d9 <= {(`DW){1'b0}};
        tw_xy_w38_d10 <= {(`DW){1'b0}};
        tw_xy_w38_d11 <= {(`DW){1'b0}};
        tw_xy_w38_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w38_d1 <= tw_xy_w38;
        tw_xy_w38_d2 <= tw_xy_w38_d1;
        tw_xy_w38_d3 <= tw_xy_w38_d2;
        tw_xy_w38_d4 <= tw_xy_w38_d3;
        tw_xy_w38_d5 <= tw_xy_w38_d4;
        tw_xy_w38_d6 <= tw_xy_w38_d5;
        tw_xy_w38_d7 <= tw_xy_w38_d6;
        tw_xy_w38_d8 <= tw_xy_w38_d7;
        tw_xy_w38_d9 <= tw_xy_w38_d8;
        tw_xy_w38_d10 <= tw_xy_w38_d9;
        tw_xy_w38_d11 <= tw_xy_w38_d10;
        tw_xy_w38_d12 <= tw_xy_w38_d11;
    end
end

assign tw_xy_w38_final = tw_xy_w38_d12;

reg [`DW-1:0] tw_xy_w38_square_d1, tw_xy_w38_square_d2, tw_xy_w38_square_d3, tw_xy_w38_square_d4, tw_xy_w38_square_d5, tw_xy_w38_square_d6, tw_xy_w38_square_d7, tw_xy_w38_square_d8;
wire [`DW-1:0] tw_xy_w38_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w38_square_d1 <= {(`DW){1'b0}};
        tw_xy_w38_square_d2 <= {(`DW){1'b0}};
        tw_xy_w38_square_d3 <= {(`DW){1'b0}};
        tw_xy_w38_square_d4 <= {(`DW){1'b0}};
        tw_xy_w38_square_d5 <= {(`DW){1'b0}};
        tw_xy_w38_square_d6 <= {(`DW){1'b0}};
        tw_xy_w38_square_d7 <= {(`DW){1'b0}};
        tw_xy_w38_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w38_square_d1 <= tw_xy_w38_square;
        tw_xy_w38_square_d2 <= tw_xy_w38_square_d1;
        tw_xy_w38_square_d3 <= tw_xy_w38_square_d2;
        tw_xy_w38_square_d4 <= tw_xy_w38_square_d3;
        tw_xy_w38_square_d5 <= tw_xy_w38_square_d4;
        tw_xy_w38_square_d6 <= tw_xy_w38_square_d5;
        tw_xy_w38_square_d7 <= tw_xy_w38_square_d6;
        tw_xy_w38_square_d8 <= tw_xy_w38_square_d7;
    end
end

assign tw_xy_w38_square_final = tw_xy_w38_square_d8;

reg [`DW-1:0] tw_xy_w38_fourthpower_d1, tw_xy_w38_fourthpower_d2, tw_xy_w38_fourthpower_d3, tw_xy_w38_fourthpower_d4;
wire [`DW-1:0] tw_xy_w38_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w38_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w38_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w38_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w38_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w38_fourthpower_d1 <= tw_xy_w38_fourthpower;
        tw_xy_w38_fourthpower_d2 <= tw_xy_w38_fourthpower_d1;
        tw_xy_w38_fourthpower_d3 <= tw_xy_w38_fourthpower_d2;
        tw_xy_w38_fourthpower_d4 <= tw_xy_w38_fourthpower_d3;
    end
end

assign tw_xy_w38_fourthpower_final = tw_xy_w38_fourthpower_d4;

reg [`DW-1:0] tw_xy_w39_d1, tw_xy_w39_d2, tw_xy_w39_d3, tw_xy_w39_d4, tw_xy_w39_d5, tw_xy_w39_d6, tw_xy_w39_d7, tw_xy_w39_d8, tw_xy_w39_d9, tw_xy_w39_d10, tw_xy_w39_d11, tw_xy_w39_d12;
wire [`DW-1:0] tw_xy_w39_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w39_d1 <= {(`DW){1'b0}};
        tw_xy_w39_d2 <= {(`DW){1'b0}};
        tw_xy_w39_d3 <= {(`DW){1'b0}};
        tw_xy_w39_d4 <= {(`DW){1'b0}};
        tw_xy_w39_d5 <= {(`DW){1'b0}};
        tw_xy_w39_d6 <= {(`DW){1'b0}};
        tw_xy_w39_d7 <= {(`DW){1'b0}};
        tw_xy_w39_d8 <= {(`DW){1'b0}};
        tw_xy_w39_d9 <= {(`DW){1'b0}};
        tw_xy_w39_d10 <= {(`DW){1'b0}};
        tw_xy_w39_d11 <= {(`DW){1'b0}};
        tw_xy_w39_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w39_d1 <= tw_xy_w39;
        tw_xy_w39_d2 <= tw_xy_w39_d1;
        tw_xy_w39_d3 <= tw_xy_w39_d2;
        tw_xy_w39_d4 <= tw_xy_w39_d3;
        tw_xy_w39_d5 <= tw_xy_w39_d4;
        tw_xy_w39_d6 <= tw_xy_w39_d5;
        tw_xy_w39_d7 <= tw_xy_w39_d6;
        tw_xy_w39_d8 <= tw_xy_w39_d7;
        tw_xy_w39_d9 <= tw_xy_w39_d8;
        tw_xy_w39_d10 <= tw_xy_w39_d9;
        tw_xy_w39_d11 <= tw_xy_w39_d10;
        tw_xy_w39_d12 <= tw_xy_w39_d11;
    end
end

assign tw_xy_w39_final = tw_xy_w39_d12;

reg [`DW-1:0] tw_xy_w39_square_d1, tw_xy_w39_square_d2, tw_xy_w39_square_d3, tw_xy_w39_square_d4, tw_xy_w39_square_d5, tw_xy_w39_square_d6, tw_xy_w39_square_d7, tw_xy_w39_square_d8;
wire [`DW-1:0] tw_xy_w39_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w39_square_d1 <= {(`DW){1'b0}};
        tw_xy_w39_square_d2 <= {(`DW){1'b0}};
        tw_xy_w39_square_d3 <= {(`DW){1'b0}};
        tw_xy_w39_square_d4 <= {(`DW){1'b0}};
        tw_xy_w39_square_d5 <= {(`DW){1'b0}};
        tw_xy_w39_square_d6 <= {(`DW){1'b0}};
        tw_xy_w39_square_d7 <= {(`DW){1'b0}};
        tw_xy_w39_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w39_square_d1 <= tw_xy_w39_square;
        tw_xy_w39_square_d2 <= tw_xy_w39_square_d1;
        tw_xy_w39_square_d3 <= tw_xy_w39_square_d2;
        tw_xy_w39_square_d4 <= tw_xy_w39_square_d3;
        tw_xy_w39_square_d5 <= tw_xy_w39_square_d4;
        tw_xy_w39_square_d6 <= tw_xy_w39_square_d5;
        tw_xy_w39_square_d7 <= tw_xy_w39_square_d6;
        tw_xy_w39_square_d8 <= tw_xy_w39_square_d7;
    end
end

assign tw_xy_w39_square_final = tw_xy_w39_square_d8;

reg [`DW-1:0] tw_xy_w39_fourthpower_d1, tw_xy_w39_fourthpower_d2, tw_xy_w39_fourthpower_d3, tw_xy_w39_fourthpower_d4;
wire [`DW-1:0] tw_xy_w39_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w39_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w39_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w39_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w39_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w39_fourthpower_d1 <= tw_xy_w39_fourthpower;
        tw_xy_w39_fourthpower_d2 <= tw_xy_w39_fourthpower_d1;
        tw_xy_w39_fourthpower_d3 <= tw_xy_w39_fourthpower_d2;
        tw_xy_w39_fourthpower_d4 <= tw_xy_w39_fourthpower_d3;
    end
end

assign tw_xy_w39_fourthpower_final = tw_xy_w39_fourthpower_d4;

reg [`DW-1:0] tw_xy_w40_d1, tw_xy_w40_d2, tw_xy_w40_d3, tw_xy_w40_d4, tw_xy_w40_d5, tw_xy_w40_d6, tw_xy_w40_d7, tw_xy_w40_d8, tw_xy_w40_d9, tw_xy_w40_d10, tw_xy_w40_d11, tw_xy_w40_d12;
wire [`DW-1:0] tw_xy_w40_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w40_d1 <= {(`DW){1'b0}};
        tw_xy_w40_d2 <= {(`DW){1'b0}};
        tw_xy_w40_d3 <= {(`DW){1'b0}};
        tw_xy_w40_d4 <= {(`DW){1'b0}};
        tw_xy_w40_d5 <= {(`DW){1'b0}};
        tw_xy_w40_d6 <= {(`DW){1'b0}};
        tw_xy_w40_d7 <= {(`DW){1'b0}};
        tw_xy_w40_d8 <= {(`DW){1'b0}};
        tw_xy_w40_d9 <= {(`DW){1'b0}};
        tw_xy_w40_d10 <= {(`DW){1'b0}};
        tw_xy_w40_d11 <= {(`DW){1'b0}};
        tw_xy_w40_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w40_d1 <= tw_xy_w40;
        tw_xy_w40_d2 <= tw_xy_w40_d1;
        tw_xy_w40_d3 <= tw_xy_w40_d2;
        tw_xy_w40_d4 <= tw_xy_w40_d3;
        tw_xy_w40_d5 <= tw_xy_w40_d4;
        tw_xy_w40_d6 <= tw_xy_w40_d5;
        tw_xy_w40_d7 <= tw_xy_w40_d6;
        tw_xy_w40_d8 <= tw_xy_w40_d7;
        tw_xy_w40_d9 <= tw_xy_w40_d8;
        tw_xy_w40_d10 <= tw_xy_w40_d9;
        tw_xy_w40_d11 <= tw_xy_w40_d10;
        tw_xy_w40_d12 <= tw_xy_w40_d11;
    end
end

assign tw_xy_w40_final = tw_xy_w40_d12;

reg [`DW-1:0] tw_xy_w40_square_d1, tw_xy_w40_square_d2, tw_xy_w40_square_d3, tw_xy_w40_square_d4, tw_xy_w40_square_d5, tw_xy_w40_square_d6, tw_xy_w40_square_d7, tw_xy_w40_square_d8;
wire [`DW-1:0] tw_xy_w40_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w40_square_d1 <= {(`DW){1'b0}};
        tw_xy_w40_square_d2 <= {(`DW){1'b0}};
        tw_xy_w40_square_d3 <= {(`DW){1'b0}};
        tw_xy_w40_square_d4 <= {(`DW){1'b0}};
        tw_xy_w40_square_d5 <= {(`DW){1'b0}};
        tw_xy_w40_square_d6 <= {(`DW){1'b0}};
        tw_xy_w40_square_d7 <= {(`DW){1'b0}};
        tw_xy_w40_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w40_square_d1 <= tw_xy_w40_square;
        tw_xy_w40_square_d2 <= tw_xy_w40_square_d1;
        tw_xy_w40_square_d3 <= tw_xy_w40_square_d2;
        tw_xy_w40_square_d4 <= tw_xy_w40_square_d3;
        tw_xy_w40_square_d5 <= tw_xy_w40_square_d4;
        tw_xy_w40_square_d6 <= tw_xy_w40_square_d5;
        tw_xy_w40_square_d7 <= tw_xy_w40_square_d6;
        tw_xy_w40_square_d8 <= tw_xy_w40_square_d7;
    end
end

assign tw_xy_w40_square_final = tw_xy_w40_square_d8;

reg [`DW-1:0] tw_xy_w40_fourthpower_d1, tw_xy_w40_fourthpower_d2, tw_xy_w40_fourthpower_d3, tw_xy_w40_fourthpower_d4;
wire [`DW-1:0] tw_xy_w40_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w40_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w40_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w40_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w40_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w40_fourthpower_d1 <= tw_xy_w40_fourthpower;
        tw_xy_w40_fourthpower_d2 <= tw_xy_w40_fourthpower_d1;
        tw_xy_w40_fourthpower_d3 <= tw_xy_w40_fourthpower_d2;
        tw_xy_w40_fourthpower_d4 <= tw_xy_w40_fourthpower_d3;
    end
end

assign tw_xy_w40_fourthpower_final = tw_xy_w40_fourthpower_d4;

reg [`DW-1:0] tw_xy_w41_d1, tw_xy_w41_d2, tw_xy_w41_d3, tw_xy_w41_d4, tw_xy_w41_d5, tw_xy_w41_d6, tw_xy_w41_d7, tw_xy_w41_d8, tw_xy_w41_d9, tw_xy_w41_d10, tw_xy_w41_d11, tw_xy_w41_d12;
wire [`DW-1:0] tw_xy_w41_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w41_d1 <= {(`DW){1'b0}};
        tw_xy_w41_d2 <= {(`DW){1'b0}};
        tw_xy_w41_d3 <= {(`DW){1'b0}};
        tw_xy_w41_d4 <= {(`DW){1'b0}};
        tw_xy_w41_d5 <= {(`DW){1'b0}};
        tw_xy_w41_d6 <= {(`DW){1'b0}};
        tw_xy_w41_d7 <= {(`DW){1'b0}};
        tw_xy_w41_d8 <= {(`DW){1'b0}};
        tw_xy_w41_d9 <= {(`DW){1'b0}};
        tw_xy_w41_d10 <= {(`DW){1'b0}};
        tw_xy_w41_d11 <= {(`DW){1'b0}};
        tw_xy_w41_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w41_d1 <= tw_xy_w41;
        tw_xy_w41_d2 <= tw_xy_w41_d1;
        tw_xy_w41_d3 <= tw_xy_w41_d2;
        tw_xy_w41_d4 <= tw_xy_w41_d3;
        tw_xy_w41_d5 <= tw_xy_w41_d4;
        tw_xy_w41_d6 <= tw_xy_w41_d5;
        tw_xy_w41_d7 <= tw_xy_w41_d6;
        tw_xy_w41_d8 <= tw_xy_w41_d7;
        tw_xy_w41_d9 <= tw_xy_w41_d8;
        tw_xy_w41_d10 <= tw_xy_w41_d9;
        tw_xy_w41_d11 <= tw_xy_w41_d10;
        tw_xy_w41_d12 <= tw_xy_w41_d11;
    end
end

assign tw_xy_w41_final = tw_xy_w41_d12;

reg [`DW-1:0] tw_xy_w41_square_d1, tw_xy_w41_square_d2, tw_xy_w41_square_d3, tw_xy_w41_square_d4, tw_xy_w41_square_d5, tw_xy_w41_square_d6, tw_xy_w41_square_d7, tw_xy_w41_square_d8;
wire [`DW-1:0] tw_xy_w41_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w41_square_d1 <= {(`DW){1'b0}};
        tw_xy_w41_square_d2 <= {(`DW){1'b0}};
        tw_xy_w41_square_d3 <= {(`DW){1'b0}};
        tw_xy_w41_square_d4 <= {(`DW){1'b0}};
        tw_xy_w41_square_d5 <= {(`DW){1'b0}};
        tw_xy_w41_square_d6 <= {(`DW){1'b0}};
        tw_xy_w41_square_d7 <= {(`DW){1'b0}};
        tw_xy_w41_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w41_square_d1 <= tw_xy_w41_square;
        tw_xy_w41_square_d2 <= tw_xy_w41_square_d1;
        tw_xy_w41_square_d3 <= tw_xy_w41_square_d2;
        tw_xy_w41_square_d4 <= tw_xy_w41_square_d3;
        tw_xy_w41_square_d5 <= tw_xy_w41_square_d4;
        tw_xy_w41_square_d6 <= tw_xy_w41_square_d5;
        tw_xy_w41_square_d7 <= tw_xy_w41_square_d6;
        tw_xy_w41_square_d8 <= tw_xy_w41_square_d7;
    end
end

assign tw_xy_w41_square_final = tw_xy_w41_square_d8;

reg [`DW-1:0] tw_xy_w41_fourthpower_d1, tw_xy_w41_fourthpower_d2, tw_xy_w41_fourthpower_d3, tw_xy_w41_fourthpower_d4;
wire [`DW-1:0] tw_xy_w41_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w41_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w41_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w41_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w41_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w41_fourthpower_d1 <= tw_xy_w41_fourthpower;
        tw_xy_w41_fourthpower_d2 <= tw_xy_w41_fourthpower_d1;
        tw_xy_w41_fourthpower_d3 <= tw_xy_w41_fourthpower_d2;
        tw_xy_w41_fourthpower_d4 <= tw_xy_w41_fourthpower_d3;
    end
end

assign tw_xy_w41_fourthpower_final = tw_xy_w41_fourthpower_d4;

reg [`DW-1:0] tw_xy_w42_d1, tw_xy_w42_d2, tw_xy_w42_d3, tw_xy_w42_d4, tw_xy_w42_d5, tw_xy_w42_d6, tw_xy_w42_d7, tw_xy_w42_d8, tw_xy_w42_d9, tw_xy_w42_d10, tw_xy_w42_d11, tw_xy_w42_d12;
wire [`DW-1:0] tw_xy_w42_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w42_d1 <= {(`DW){1'b0}};
        tw_xy_w42_d2 <= {(`DW){1'b0}};
        tw_xy_w42_d3 <= {(`DW){1'b0}};
        tw_xy_w42_d4 <= {(`DW){1'b0}};
        tw_xy_w42_d5 <= {(`DW){1'b0}};
        tw_xy_w42_d6 <= {(`DW){1'b0}};
        tw_xy_w42_d7 <= {(`DW){1'b0}};
        tw_xy_w42_d8 <= {(`DW){1'b0}};
        tw_xy_w42_d9 <= {(`DW){1'b0}};
        tw_xy_w42_d10 <= {(`DW){1'b0}};
        tw_xy_w42_d11 <= {(`DW){1'b0}};
        tw_xy_w42_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w42_d1 <= tw_xy_w42;
        tw_xy_w42_d2 <= tw_xy_w42_d1;
        tw_xy_w42_d3 <= tw_xy_w42_d2;
        tw_xy_w42_d4 <= tw_xy_w42_d3;
        tw_xy_w42_d5 <= tw_xy_w42_d4;
        tw_xy_w42_d6 <= tw_xy_w42_d5;
        tw_xy_w42_d7 <= tw_xy_w42_d6;
        tw_xy_w42_d8 <= tw_xy_w42_d7;
        tw_xy_w42_d9 <= tw_xy_w42_d8;
        tw_xy_w42_d10 <= tw_xy_w42_d9;
        tw_xy_w42_d11 <= tw_xy_w42_d10;
        tw_xy_w42_d12 <= tw_xy_w42_d11;
    end
end

assign tw_xy_w42_final = tw_xy_w42_d12;

reg [`DW-1:0] tw_xy_w42_square_d1, tw_xy_w42_square_d2, tw_xy_w42_square_d3, tw_xy_w42_square_d4, tw_xy_w42_square_d5, tw_xy_w42_square_d6, tw_xy_w42_square_d7, tw_xy_w42_square_d8;
wire [`DW-1:0] tw_xy_w42_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w42_square_d1 <= {(`DW){1'b0}};
        tw_xy_w42_square_d2 <= {(`DW){1'b0}};
        tw_xy_w42_square_d3 <= {(`DW){1'b0}};
        tw_xy_w42_square_d4 <= {(`DW){1'b0}};
        tw_xy_w42_square_d5 <= {(`DW){1'b0}};
        tw_xy_w42_square_d6 <= {(`DW){1'b0}};
        tw_xy_w42_square_d7 <= {(`DW){1'b0}};
        tw_xy_w42_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w42_square_d1 <= tw_xy_w42_square;
        tw_xy_w42_square_d2 <= tw_xy_w42_square_d1;
        tw_xy_w42_square_d3 <= tw_xy_w42_square_d2;
        tw_xy_w42_square_d4 <= tw_xy_w42_square_d3;
        tw_xy_w42_square_d5 <= tw_xy_w42_square_d4;
        tw_xy_w42_square_d6 <= tw_xy_w42_square_d5;
        tw_xy_w42_square_d7 <= tw_xy_w42_square_d6;
        tw_xy_w42_square_d8 <= tw_xy_w42_square_d7;
    end
end

assign tw_xy_w42_square_final = tw_xy_w42_square_d8;

reg [`DW-1:0] tw_xy_w42_fourthpower_d1, tw_xy_w42_fourthpower_d2, tw_xy_w42_fourthpower_d3, tw_xy_w42_fourthpower_d4;
wire [`DW-1:0] tw_xy_w42_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w42_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w42_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w42_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w42_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w42_fourthpower_d1 <= tw_xy_w42_fourthpower;
        tw_xy_w42_fourthpower_d2 <= tw_xy_w42_fourthpower_d1;
        tw_xy_w42_fourthpower_d3 <= tw_xy_w42_fourthpower_d2;
        tw_xy_w42_fourthpower_d4 <= tw_xy_w42_fourthpower_d3;
    end
end

assign tw_xy_w42_fourthpower_final = tw_xy_w42_fourthpower_d4;

reg [`DW-1:0] tw_xy_w43_d1, tw_xy_w43_d2, tw_xy_w43_d3, tw_xy_w43_d4, tw_xy_w43_d5, tw_xy_w43_d6, tw_xy_w43_d7, tw_xy_w43_d8, tw_xy_w43_d9, tw_xy_w43_d10, tw_xy_w43_d11, tw_xy_w43_d12;
wire [`DW-1:0] tw_xy_w43_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w43_d1 <= {(`DW){1'b0}};
        tw_xy_w43_d2 <= {(`DW){1'b0}};
        tw_xy_w43_d3 <= {(`DW){1'b0}};
        tw_xy_w43_d4 <= {(`DW){1'b0}};
        tw_xy_w43_d5 <= {(`DW){1'b0}};
        tw_xy_w43_d6 <= {(`DW){1'b0}};
        tw_xy_w43_d7 <= {(`DW){1'b0}};
        tw_xy_w43_d8 <= {(`DW){1'b0}};
        tw_xy_w43_d9 <= {(`DW){1'b0}};
        tw_xy_w43_d10 <= {(`DW){1'b0}};
        tw_xy_w43_d11 <= {(`DW){1'b0}};
        tw_xy_w43_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w43_d1 <= tw_xy_w43;
        tw_xy_w43_d2 <= tw_xy_w43_d1;
        tw_xy_w43_d3 <= tw_xy_w43_d2;
        tw_xy_w43_d4 <= tw_xy_w43_d3;
        tw_xy_w43_d5 <= tw_xy_w43_d4;
        tw_xy_w43_d6 <= tw_xy_w43_d5;
        tw_xy_w43_d7 <= tw_xy_w43_d6;
        tw_xy_w43_d8 <= tw_xy_w43_d7;
        tw_xy_w43_d9 <= tw_xy_w43_d8;
        tw_xy_w43_d10 <= tw_xy_w43_d9;
        tw_xy_w43_d11 <= tw_xy_w43_d10;
        tw_xy_w43_d12 <= tw_xy_w43_d11;
    end
end

assign tw_xy_w43_final = tw_xy_w43_d12;

reg [`DW-1:0] tw_xy_w43_square_d1, tw_xy_w43_square_d2, tw_xy_w43_square_d3, tw_xy_w43_square_d4, tw_xy_w43_square_d5, tw_xy_w43_square_d6, tw_xy_w43_square_d7, tw_xy_w43_square_d8;
wire [`DW-1:0] tw_xy_w43_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w43_square_d1 <= {(`DW){1'b0}};
        tw_xy_w43_square_d2 <= {(`DW){1'b0}};
        tw_xy_w43_square_d3 <= {(`DW){1'b0}};
        tw_xy_w43_square_d4 <= {(`DW){1'b0}};
        tw_xy_w43_square_d5 <= {(`DW){1'b0}};
        tw_xy_w43_square_d6 <= {(`DW){1'b0}};
        tw_xy_w43_square_d7 <= {(`DW){1'b0}};
        tw_xy_w43_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w43_square_d1 <= tw_xy_w43_square;
        tw_xy_w43_square_d2 <= tw_xy_w43_square_d1;
        tw_xy_w43_square_d3 <= tw_xy_w43_square_d2;
        tw_xy_w43_square_d4 <= tw_xy_w43_square_d3;
        tw_xy_w43_square_d5 <= tw_xy_w43_square_d4;
        tw_xy_w43_square_d6 <= tw_xy_w43_square_d5;
        tw_xy_w43_square_d7 <= tw_xy_w43_square_d6;
        tw_xy_w43_square_d8 <= tw_xy_w43_square_d7;
    end
end

assign tw_xy_w43_square_final = tw_xy_w43_square_d8;

reg [`DW-1:0] tw_xy_w43_fourthpower_d1, tw_xy_w43_fourthpower_d2, tw_xy_w43_fourthpower_d3, tw_xy_w43_fourthpower_d4;
wire [`DW-1:0] tw_xy_w43_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w43_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w43_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w43_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w43_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w43_fourthpower_d1 <= tw_xy_w43_fourthpower;
        tw_xy_w43_fourthpower_d2 <= tw_xy_w43_fourthpower_d1;
        tw_xy_w43_fourthpower_d3 <= tw_xy_w43_fourthpower_d2;
        tw_xy_w43_fourthpower_d4 <= tw_xy_w43_fourthpower_d3;
    end
end

assign tw_xy_w43_fourthpower_final = tw_xy_w43_fourthpower_d4;

reg [`DW-1:0] tw_xy_w44_d1, tw_xy_w44_d2, tw_xy_w44_d3, tw_xy_w44_d4, tw_xy_w44_d5, tw_xy_w44_d6, tw_xy_w44_d7, tw_xy_w44_d8, tw_xy_w44_d9, tw_xy_w44_d10, tw_xy_w44_d11, tw_xy_w44_d12;
wire [`DW-1:0] tw_xy_w44_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w44_d1 <= {(`DW){1'b0}};
        tw_xy_w44_d2 <= {(`DW){1'b0}};
        tw_xy_w44_d3 <= {(`DW){1'b0}};
        tw_xy_w44_d4 <= {(`DW){1'b0}};
        tw_xy_w44_d5 <= {(`DW){1'b0}};
        tw_xy_w44_d6 <= {(`DW){1'b0}};
        tw_xy_w44_d7 <= {(`DW){1'b0}};
        tw_xy_w44_d8 <= {(`DW){1'b0}};
        tw_xy_w44_d9 <= {(`DW){1'b0}};
        tw_xy_w44_d10 <= {(`DW){1'b0}};
        tw_xy_w44_d11 <= {(`DW){1'b0}};
        tw_xy_w44_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w44_d1 <= tw_xy_w44;
        tw_xy_w44_d2 <= tw_xy_w44_d1;
        tw_xy_w44_d3 <= tw_xy_w44_d2;
        tw_xy_w44_d4 <= tw_xy_w44_d3;
        tw_xy_w44_d5 <= tw_xy_w44_d4;
        tw_xy_w44_d6 <= tw_xy_w44_d5;
        tw_xy_w44_d7 <= tw_xy_w44_d6;
        tw_xy_w44_d8 <= tw_xy_w44_d7;
        tw_xy_w44_d9 <= tw_xy_w44_d8;
        tw_xy_w44_d10 <= tw_xy_w44_d9;
        tw_xy_w44_d11 <= tw_xy_w44_d10;
        tw_xy_w44_d12 <= tw_xy_w44_d11;
    end
end

assign tw_xy_w44_final = tw_xy_w44_d12;

reg [`DW-1:0] tw_xy_w44_square_d1, tw_xy_w44_square_d2, tw_xy_w44_square_d3, tw_xy_w44_square_d4, tw_xy_w44_square_d5, tw_xy_w44_square_d6, tw_xy_w44_square_d7, tw_xy_w44_square_d8;
wire [`DW-1:0] tw_xy_w44_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w44_square_d1 <= {(`DW){1'b0}};
        tw_xy_w44_square_d2 <= {(`DW){1'b0}};
        tw_xy_w44_square_d3 <= {(`DW){1'b0}};
        tw_xy_w44_square_d4 <= {(`DW){1'b0}};
        tw_xy_w44_square_d5 <= {(`DW){1'b0}};
        tw_xy_w44_square_d6 <= {(`DW){1'b0}};
        tw_xy_w44_square_d7 <= {(`DW){1'b0}};
        tw_xy_w44_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w44_square_d1 <= tw_xy_w44_square;
        tw_xy_w44_square_d2 <= tw_xy_w44_square_d1;
        tw_xy_w44_square_d3 <= tw_xy_w44_square_d2;
        tw_xy_w44_square_d4 <= tw_xy_w44_square_d3;
        tw_xy_w44_square_d5 <= tw_xy_w44_square_d4;
        tw_xy_w44_square_d6 <= tw_xy_w44_square_d5;
        tw_xy_w44_square_d7 <= tw_xy_w44_square_d6;
        tw_xy_w44_square_d8 <= tw_xy_w44_square_d7;
    end
end

assign tw_xy_w44_square_final = tw_xy_w44_square_d8;

reg [`DW-1:0] tw_xy_w44_fourthpower_d1, tw_xy_w44_fourthpower_d2, tw_xy_w44_fourthpower_d3, tw_xy_w44_fourthpower_d4;
wire [`DW-1:0] tw_xy_w44_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w44_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w44_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w44_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w44_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w44_fourthpower_d1 <= tw_xy_w44_fourthpower;
        tw_xy_w44_fourthpower_d2 <= tw_xy_w44_fourthpower_d1;
        tw_xy_w44_fourthpower_d3 <= tw_xy_w44_fourthpower_d2;
        tw_xy_w44_fourthpower_d4 <= tw_xy_w44_fourthpower_d3;
    end
end

assign tw_xy_w44_fourthpower_final = tw_xy_w44_fourthpower_d4;

reg [`DW-1:0] tw_xy_w45_d1, tw_xy_w45_d2, tw_xy_w45_d3, tw_xy_w45_d4, tw_xy_w45_d5, tw_xy_w45_d6, tw_xy_w45_d7, tw_xy_w45_d8, tw_xy_w45_d9, tw_xy_w45_d10, tw_xy_w45_d11, tw_xy_w45_d12;
wire [`DW-1:0] tw_xy_w45_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w45_d1 <= {(`DW){1'b0}};
        tw_xy_w45_d2 <= {(`DW){1'b0}};
        tw_xy_w45_d3 <= {(`DW){1'b0}};
        tw_xy_w45_d4 <= {(`DW){1'b0}};
        tw_xy_w45_d5 <= {(`DW){1'b0}};
        tw_xy_w45_d6 <= {(`DW){1'b0}};
        tw_xy_w45_d7 <= {(`DW){1'b0}};
        tw_xy_w45_d8 <= {(`DW){1'b0}};
        tw_xy_w45_d9 <= {(`DW){1'b0}};
        tw_xy_w45_d10 <= {(`DW){1'b0}};
        tw_xy_w45_d11 <= {(`DW){1'b0}};
        tw_xy_w45_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w45_d1 <= tw_xy_w45;
        tw_xy_w45_d2 <= tw_xy_w45_d1;
        tw_xy_w45_d3 <= tw_xy_w45_d2;
        tw_xy_w45_d4 <= tw_xy_w45_d3;
        tw_xy_w45_d5 <= tw_xy_w45_d4;
        tw_xy_w45_d6 <= tw_xy_w45_d5;
        tw_xy_w45_d7 <= tw_xy_w45_d6;
        tw_xy_w45_d8 <= tw_xy_w45_d7;
        tw_xy_w45_d9 <= tw_xy_w45_d8;
        tw_xy_w45_d10 <= tw_xy_w45_d9;
        tw_xy_w45_d11 <= tw_xy_w45_d10;
        tw_xy_w45_d12 <= tw_xy_w45_d11;
    end
end

assign tw_xy_w45_final = tw_xy_w45_d12;

reg [`DW-1:0] tw_xy_w45_square_d1, tw_xy_w45_square_d2, tw_xy_w45_square_d3, tw_xy_w45_square_d4, tw_xy_w45_square_d5, tw_xy_w45_square_d6, tw_xy_w45_square_d7, tw_xy_w45_square_d8;
wire [`DW-1:0] tw_xy_w45_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w45_square_d1 <= {(`DW){1'b0}};
        tw_xy_w45_square_d2 <= {(`DW){1'b0}};
        tw_xy_w45_square_d3 <= {(`DW){1'b0}};
        tw_xy_w45_square_d4 <= {(`DW){1'b0}};
        tw_xy_w45_square_d5 <= {(`DW){1'b0}};
        tw_xy_w45_square_d6 <= {(`DW){1'b0}};
        tw_xy_w45_square_d7 <= {(`DW){1'b0}};
        tw_xy_w45_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w45_square_d1 <= tw_xy_w45_square;
        tw_xy_w45_square_d2 <= tw_xy_w45_square_d1;
        tw_xy_w45_square_d3 <= tw_xy_w45_square_d2;
        tw_xy_w45_square_d4 <= tw_xy_w45_square_d3;
        tw_xy_w45_square_d5 <= tw_xy_w45_square_d4;
        tw_xy_w45_square_d6 <= tw_xy_w45_square_d5;
        tw_xy_w45_square_d7 <= tw_xy_w45_square_d6;
        tw_xy_w45_square_d8 <= tw_xy_w45_square_d7;
    end
end

assign tw_xy_w45_square_final = tw_xy_w45_square_d8;

reg [`DW-1:0] tw_xy_w45_fourthpower_d1, tw_xy_w45_fourthpower_d2, tw_xy_w45_fourthpower_d3, tw_xy_w45_fourthpower_d4;
wire [`DW-1:0] tw_xy_w45_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w45_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w45_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w45_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w45_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w45_fourthpower_d1 <= tw_xy_w45_fourthpower;
        tw_xy_w45_fourthpower_d2 <= tw_xy_w45_fourthpower_d1;
        tw_xy_w45_fourthpower_d3 <= tw_xy_w45_fourthpower_d2;
        tw_xy_w45_fourthpower_d4 <= tw_xy_w45_fourthpower_d3;
    end
end

assign tw_xy_w45_fourthpower_final = tw_xy_w45_fourthpower_d4;

reg [`DW-1:0] tw_xy_w46_d1, tw_xy_w46_d2, tw_xy_w46_d3, tw_xy_w46_d4, tw_xy_w46_d5, tw_xy_w46_d6, tw_xy_w46_d7, tw_xy_w46_d8, tw_xy_w46_d9, tw_xy_w46_d10, tw_xy_w46_d11, tw_xy_w46_d12;
wire [`DW-1:0] tw_xy_w46_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w46_d1 <= {(`DW){1'b0}};
        tw_xy_w46_d2 <= {(`DW){1'b0}};
        tw_xy_w46_d3 <= {(`DW){1'b0}};
        tw_xy_w46_d4 <= {(`DW){1'b0}};
        tw_xy_w46_d5 <= {(`DW){1'b0}};
        tw_xy_w46_d6 <= {(`DW){1'b0}};
        tw_xy_w46_d7 <= {(`DW){1'b0}};
        tw_xy_w46_d8 <= {(`DW){1'b0}};
        tw_xy_w46_d9 <= {(`DW){1'b0}};
        tw_xy_w46_d10 <= {(`DW){1'b0}};
        tw_xy_w46_d11 <= {(`DW){1'b0}};
        tw_xy_w46_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w46_d1 <= tw_xy_w46;
        tw_xy_w46_d2 <= tw_xy_w46_d1;
        tw_xy_w46_d3 <= tw_xy_w46_d2;
        tw_xy_w46_d4 <= tw_xy_w46_d3;
        tw_xy_w46_d5 <= tw_xy_w46_d4;
        tw_xy_w46_d6 <= tw_xy_w46_d5;
        tw_xy_w46_d7 <= tw_xy_w46_d6;
        tw_xy_w46_d8 <= tw_xy_w46_d7;
        tw_xy_w46_d9 <= tw_xy_w46_d8;
        tw_xy_w46_d10 <= tw_xy_w46_d9;
        tw_xy_w46_d11 <= tw_xy_w46_d10;
        tw_xy_w46_d12 <= tw_xy_w46_d11;
    end
end

assign tw_xy_w46_final = tw_xy_w46_d12;

reg [`DW-1:0] tw_xy_w46_square_d1, tw_xy_w46_square_d2, tw_xy_w46_square_d3, tw_xy_w46_square_d4, tw_xy_w46_square_d5, tw_xy_w46_square_d6, tw_xy_w46_square_d7, tw_xy_w46_square_d8;
wire [`DW-1:0] tw_xy_w46_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w46_square_d1 <= {(`DW){1'b0}};
        tw_xy_w46_square_d2 <= {(`DW){1'b0}};
        tw_xy_w46_square_d3 <= {(`DW){1'b0}};
        tw_xy_w46_square_d4 <= {(`DW){1'b0}};
        tw_xy_w46_square_d5 <= {(`DW){1'b0}};
        tw_xy_w46_square_d6 <= {(`DW){1'b0}};
        tw_xy_w46_square_d7 <= {(`DW){1'b0}};
        tw_xy_w46_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w46_square_d1 <= tw_xy_w46_square;
        tw_xy_w46_square_d2 <= tw_xy_w46_square_d1;
        tw_xy_w46_square_d3 <= tw_xy_w46_square_d2;
        tw_xy_w46_square_d4 <= tw_xy_w46_square_d3;
        tw_xy_w46_square_d5 <= tw_xy_w46_square_d4;
        tw_xy_w46_square_d6 <= tw_xy_w46_square_d5;
        tw_xy_w46_square_d7 <= tw_xy_w46_square_d6;
        tw_xy_w46_square_d8 <= tw_xy_w46_square_d7;
    end
end

assign tw_xy_w46_square_final = tw_xy_w46_square_d8;

reg [`DW-1:0] tw_xy_w46_fourthpower_d1, tw_xy_w46_fourthpower_d2, tw_xy_w46_fourthpower_d3, tw_xy_w46_fourthpower_d4;
wire [`DW-1:0] tw_xy_w46_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w46_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w46_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w46_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w46_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w46_fourthpower_d1 <= tw_xy_w46_fourthpower;
        tw_xy_w46_fourthpower_d2 <= tw_xy_w46_fourthpower_d1;
        tw_xy_w46_fourthpower_d3 <= tw_xy_w46_fourthpower_d2;
        tw_xy_w46_fourthpower_d4 <= tw_xy_w46_fourthpower_d3;
    end
end

assign tw_xy_w46_fourthpower_final = tw_xy_w46_fourthpower_d4;

reg [`DW-1:0] tw_xy_w47_d1, tw_xy_w47_d2, tw_xy_w47_d3, tw_xy_w47_d4, tw_xy_w47_d5, tw_xy_w47_d6, tw_xy_w47_d7, tw_xy_w47_d8, tw_xy_w47_d9, tw_xy_w47_d10, tw_xy_w47_d11, tw_xy_w47_d12;
wire [`DW-1:0] tw_xy_w47_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w47_d1 <= {(`DW){1'b0}};
        tw_xy_w47_d2 <= {(`DW){1'b0}};
        tw_xy_w47_d3 <= {(`DW){1'b0}};
        tw_xy_w47_d4 <= {(`DW){1'b0}};
        tw_xy_w47_d5 <= {(`DW){1'b0}};
        tw_xy_w47_d6 <= {(`DW){1'b0}};
        tw_xy_w47_d7 <= {(`DW){1'b0}};
        tw_xy_w47_d8 <= {(`DW){1'b0}};
        tw_xy_w47_d9 <= {(`DW){1'b0}};
        tw_xy_w47_d10 <= {(`DW){1'b0}};
        tw_xy_w47_d11 <= {(`DW){1'b0}};
        tw_xy_w47_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w47_d1 <= tw_xy_w47;
        tw_xy_w47_d2 <= tw_xy_w47_d1;
        tw_xy_w47_d3 <= tw_xy_w47_d2;
        tw_xy_w47_d4 <= tw_xy_w47_d3;
        tw_xy_w47_d5 <= tw_xy_w47_d4;
        tw_xy_w47_d6 <= tw_xy_w47_d5;
        tw_xy_w47_d7 <= tw_xy_w47_d6;
        tw_xy_w47_d8 <= tw_xy_w47_d7;
        tw_xy_w47_d9 <= tw_xy_w47_d8;
        tw_xy_w47_d10 <= tw_xy_w47_d9;
        tw_xy_w47_d11 <= tw_xy_w47_d10;
        tw_xy_w47_d12 <= tw_xy_w47_d11;
    end
end

assign tw_xy_w47_final = tw_xy_w47_d12;

reg [`DW-1:0] tw_xy_w47_square_d1, tw_xy_w47_square_d2, tw_xy_w47_square_d3, tw_xy_w47_square_d4, tw_xy_w47_square_d5, tw_xy_w47_square_d6, tw_xy_w47_square_d7, tw_xy_w47_square_d8;
wire [`DW-1:0] tw_xy_w47_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w47_square_d1 <= {(`DW){1'b0}};
        tw_xy_w47_square_d2 <= {(`DW){1'b0}};
        tw_xy_w47_square_d3 <= {(`DW){1'b0}};
        tw_xy_w47_square_d4 <= {(`DW){1'b0}};
        tw_xy_w47_square_d5 <= {(`DW){1'b0}};
        tw_xy_w47_square_d6 <= {(`DW){1'b0}};
        tw_xy_w47_square_d7 <= {(`DW){1'b0}};
        tw_xy_w47_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w47_square_d1 <= tw_xy_w47_square;
        tw_xy_w47_square_d2 <= tw_xy_w47_square_d1;
        tw_xy_w47_square_d3 <= tw_xy_w47_square_d2;
        tw_xy_w47_square_d4 <= tw_xy_w47_square_d3;
        tw_xy_w47_square_d5 <= tw_xy_w47_square_d4;
        tw_xy_w47_square_d6 <= tw_xy_w47_square_d5;
        tw_xy_w47_square_d7 <= tw_xy_w47_square_d6;
        tw_xy_w47_square_d8 <= tw_xy_w47_square_d7;
    end
end

assign tw_xy_w47_square_final = tw_xy_w47_square_d8;

reg [`DW-1:0] tw_xy_w47_fourthpower_d1, tw_xy_w47_fourthpower_d2, tw_xy_w47_fourthpower_d3, tw_xy_w47_fourthpower_d4;
wire [`DW-1:0] tw_xy_w47_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w47_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w47_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w47_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w47_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w47_fourthpower_d1 <= tw_xy_w47_fourthpower;
        tw_xy_w47_fourthpower_d2 <= tw_xy_w47_fourthpower_d1;
        tw_xy_w47_fourthpower_d3 <= tw_xy_w47_fourthpower_d2;
        tw_xy_w47_fourthpower_d4 <= tw_xy_w47_fourthpower_d3;
    end
end

assign tw_xy_w47_fourthpower_final = tw_xy_w47_fourthpower_d4;

reg [`DW-1:0] tw_xy_w48_d1, tw_xy_w48_d2, tw_xy_w48_d3, tw_xy_w48_d4, tw_xy_w48_d5, tw_xy_w48_d6, tw_xy_w48_d7, tw_xy_w48_d8, tw_xy_w48_d9, tw_xy_w48_d10, tw_xy_w48_d11, tw_xy_w48_d12;
wire [`DW-1:0] tw_xy_w48_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w48_d1 <= {(`DW){1'b0}};
        tw_xy_w48_d2 <= {(`DW){1'b0}};
        tw_xy_w48_d3 <= {(`DW){1'b0}};
        tw_xy_w48_d4 <= {(`DW){1'b0}};
        tw_xy_w48_d5 <= {(`DW){1'b0}};
        tw_xy_w48_d6 <= {(`DW){1'b0}};
        tw_xy_w48_d7 <= {(`DW){1'b0}};
        tw_xy_w48_d8 <= {(`DW){1'b0}};
        tw_xy_w48_d9 <= {(`DW){1'b0}};
        tw_xy_w48_d10 <= {(`DW){1'b0}};
        tw_xy_w48_d11 <= {(`DW){1'b0}};
        tw_xy_w48_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w48_d1 <= tw_xy_w48;
        tw_xy_w48_d2 <= tw_xy_w48_d1;
        tw_xy_w48_d3 <= tw_xy_w48_d2;
        tw_xy_w48_d4 <= tw_xy_w48_d3;
        tw_xy_w48_d5 <= tw_xy_w48_d4;
        tw_xy_w48_d6 <= tw_xy_w48_d5;
        tw_xy_w48_d7 <= tw_xy_w48_d6;
        tw_xy_w48_d8 <= tw_xy_w48_d7;
        tw_xy_w48_d9 <= tw_xy_w48_d8;
        tw_xy_w48_d10 <= tw_xy_w48_d9;
        tw_xy_w48_d11 <= tw_xy_w48_d10;
        tw_xy_w48_d12 <= tw_xy_w48_d11;
    end
end

assign tw_xy_w48_final = tw_xy_w48_d12;

reg [`DW-1:0] tw_xy_w48_square_d1, tw_xy_w48_square_d2, tw_xy_w48_square_d3, tw_xy_w48_square_d4, tw_xy_w48_square_d5, tw_xy_w48_square_d6, tw_xy_w48_square_d7, tw_xy_w48_square_d8;
wire [`DW-1:0] tw_xy_w48_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w48_square_d1 <= {(`DW){1'b0}};
        tw_xy_w48_square_d2 <= {(`DW){1'b0}};
        tw_xy_w48_square_d3 <= {(`DW){1'b0}};
        tw_xy_w48_square_d4 <= {(`DW){1'b0}};
        tw_xy_w48_square_d5 <= {(`DW){1'b0}};
        tw_xy_w48_square_d6 <= {(`DW){1'b0}};
        tw_xy_w48_square_d7 <= {(`DW){1'b0}};
        tw_xy_w48_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w48_square_d1 <= tw_xy_w48_square;
        tw_xy_w48_square_d2 <= tw_xy_w48_square_d1;
        tw_xy_w48_square_d3 <= tw_xy_w48_square_d2;
        tw_xy_w48_square_d4 <= tw_xy_w48_square_d3;
        tw_xy_w48_square_d5 <= tw_xy_w48_square_d4;
        tw_xy_w48_square_d6 <= tw_xy_w48_square_d5;
        tw_xy_w48_square_d7 <= tw_xy_w48_square_d6;
        tw_xy_w48_square_d8 <= tw_xy_w48_square_d7;
    end
end

assign tw_xy_w48_square_final = tw_xy_w48_square_d8;

reg [`DW-1:0] tw_xy_w48_fourthpower_d1, tw_xy_w48_fourthpower_d2, tw_xy_w48_fourthpower_d3, tw_xy_w48_fourthpower_d4;
wire [`DW-1:0] tw_xy_w48_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w48_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w48_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w48_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w48_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w48_fourthpower_d1 <= tw_xy_w48_fourthpower;
        tw_xy_w48_fourthpower_d2 <= tw_xy_w48_fourthpower_d1;
        tw_xy_w48_fourthpower_d3 <= tw_xy_w48_fourthpower_d2;
        tw_xy_w48_fourthpower_d4 <= tw_xy_w48_fourthpower_d3;
    end
end

assign tw_xy_w48_fourthpower_final = tw_xy_w48_fourthpower_d4;

reg [`DW-1:0] tw_xy_w49_d1, tw_xy_w49_d2, tw_xy_w49_d3, tw_xy_w49_d4, tw_xy_w49_d5, tw_xy_w49_d6, tw_xy_w49_d7, tw_xy_w49_d8, tw_xy_w49_d9, tw_xy_w49_d10, tw_xy_w49_d11, tw_xy_w49_d12;
wire [`DW-1:0] tw_xy_w49_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w49_d1 <= {(`DW){1'b0}};
        tw_xy_w49_d2 <= {(`DW){1'b0}};
        tw_xy_w49_d3 <= {(`DW){1'b0}};
        tw_xy_w49_d4 <= {(`DW){1'b0}};
        tw_xy_w49_d5 <= {(`DW){1'b0}};
        tw_xy_w49_d6 <= {(`DW){1'b0}};
        tw_xy_w49_d7 <= {(`DW){1'b0}};
        tw_xy_w49_d8 <= {(`DW){1'b0}};
        tw_xy_w49_d9 <= {(`DW){1'b0}};
        tw_xy_w49_d10 <= {(`DW){1'b0}};
        tw_xy_w49_d11 <= {(`DW){1'b0}};
        tw_xy_w49_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w49_d1 <= tw_xy_w49;
        tw_xy_w49_d2 <= tw_xy_w49_d1;
        tw_xy_w49_d3 <= tw_xy_w49_d2;
        tw_xy_w49_d4 <= tw_xy_w49_d3;
        tw_xy_w49_d5 <= tw_xy_w49_d4;
        tw_xy_w49_d6 <= tw_xy_w49_d5;
        tw_xy_w49_d7 <= tw_xy_w49_d6;
        tw_xy_w49_d8 <= tw_xy_w49_d7;
        tw_xy_w49_d9 <= tw_xy_w49_d8;
        tw_xy_w49_d10 <= tw_xy_w49_d9;
        tw_xy_w49_d11 <= tw_xy_w49_d10;
        tw_xy_w49_d12 <= tw_xy_w49_d11;
    end
end

assign tw_xy_w49_final = tw_xy_w49_d12;

reg [`DW-1:0] tw_xy_w49_square_d1, tw_xy_w49_square_d2, tw_xy_w49_square_d3, tw_xy_w49_square_d4, tw_xy_w49_square_d5, tw_xy_w49_square_d6, tw_xy_w49_square_d7, tw_xy_w49_square_d8;
wire [`DW-1:0] tw_xy_w49_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w49_square_d1 <= {(`DW){1'b0}};
        tw_xy_w49_square_d2 <= {(`DW){1'b0}};
        tw_xy_w49_square_d3 <= {(`DW){1'b0}};
        tw_xy_w49_square_d4 <= {(`DW){1'b0}};
        tw_xy_w49_square_d5 <= {(`DW){1'b0}};
        tw_xy_w49_square_d6 <= {(`DW){1'b0}};
        tw_xy_w49_square_d7 <= {(`DW){1'b0}};
        tw_xy_w49_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w49_square_d1 <= tw_xy_w49_square;
        tw_xy_w49_square_d2 <= tw_xy_w49_square_d1;
        tw_xy_w49_square_d3 <= tw_xy_w49_square_d2;
        tw_xy_w49_square_d4 <= tw_xy_w49_square_d3;
        tw_xy_w49_square_d5 <= tw_xy_w49_square_d4;
        tw_xy_w49_square_d6 <= tw_xy_w49_square_d5;
        tw_xy_w49_square_d7 <= tw_xy_w49_square_d6;
        tw_xy_w49_square_d8 <= tw_xy_w49_square_d7;
    end
end

assign tw_xy_w49_square_final = tw_xy_w49_square_d8;

reg [`DW-1:0] tw_xy_w49_fourthpower_d1, tw_xy_w49_fourthpower_d2, tw_xy_w49_fourthpower_d3, tw_xy_w49_fourthpower_d4;
wire [`DW-1:0] tw_xy_w49_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w49_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w49_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w49_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w49_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w49_fourthpower_d1 <= tw_xy_w49_fourthpower;
        tw_xy_w49_fourthpower_d2 <= tw_xy_w49_fourthpower_d1;
        tw_xy_w49_fourthpower_d3 <= tw_xy_w49_fourthpower_d2;
        tw_xy_w49_fourthpower_d4 <= tw_xy_w49_fourthpower_d3;
    end
end

assign tw_xy_w49_fourthpower_final = tw_xy_w49_fourthpower_d4;

reg [`DW-1:0] tw_xy_w50_d1, tw_xy_w50_d2, tw_xy_w50_d3, tw_xy_w50_d4, tw_xy_w50_d5, tw_xy_w50_d6, tw_xy_w50_d7, tw_xy_w50_d8, tw_xy_w50_d9, tw_xy_w50_d10, tw_xy_w50_d11, tw_xy_w50_d12;
wire [`DW-1:0] tw_xy_w50_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w50_d1 <= {(`DW){1'b0}};
        tw_xy_w50_d2 <= {(`DW){1'b0}};
        tw_xy_w50_d3 <= {(`DW){1'b0}};
        tw_xy_w50_d4 <= {(`DW){1'b0}};
        tw_xy_w50_d5 <= {(`DW){1'b0}};
        tw_xy_w50_d6 <= {(`DW){1'b0}};
        tw_xy_w50_d7 <= {(`DW){1'b0}};
        tw_xy_w50_d8 <= {(`DW){1'b0}};
        tw_xy_w50_d9 <= {(`DW){1'b0}};
        tw_xy_w50_d10 <= {(`DW){1'b0}};
        tw_xy_w50_d11 <= {(`DW){1'b0}};
        tw_xy_w50_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w50_d1 <= tw_xy_w50;
        tw_xy_w50_d2 <= tw_xy_w50_d1;
        tw_xy_w50_d3 <= tw_xy_w50_d2;
        tw_xy_w50_d4 <= tw_xy_w50_d3;
        tw_xy_w50_d5 <= tw_xy_w50_d4;
        tw_xy_w50_d6 <= tw_xy_w50_d5;
        tw_xy_w50_d7 <= tw_xy_w50_d6;
        tw_xy_w50_d8 <= tw_xy_w50_d7;
        tw_xy_w50_d9 <= tw_xy_w50_d8;
        tw_xy_w50_d10 <= tw_xy_w50_d9;
        tw_xy_w50_d11 <= tw_xy_w50_d10;
        tw_xy_w50_d12 <= tw_xy_w50_d11;
    end
end

assign tw_xy_w50_final = tw_xy_w50_d12;

reg [`DW-1:0] tw_xy_w50_square_d1, tw_xy_w50_square_d2, tw_xy_w50_square_d3, tw_xy_w50_square_d4, tw_xy_w50_square_d5, tw_xy_w50_square_d6, tw_xy_w50_square_d7, tw_xy_w50_square_d8;
wire [`DW-1:0] tw_xy_w50_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w50_square_d1 <= {(`DW){1'b0}};
        tw_xy_w50_square_d2 <= {(`DW){1'b0}};
        tw_xy_w50_square_d3 <= {(`DW){1'b0}};
        tw_xy_w50_square_d4 <= {(`DW){1'b0}};
        tw_xy_w50_square_d5 <= {(`DW){1'b0}};
        tw_xy_w50_square_d6 <= {(`DW){1'b0}};
        tw_xy_w50_square_d7 <= {(`DW){1'b0}};
        tw_xy_w50_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w50_square_d1 <= tw_xy_w50_square;
        tw_xy_w50_square_d2 <= tw_xy_w50_square_d1;
        tw_xy_w50_square_d3 <= tw_xy_w50_square_d2;
        tw_xy_w50_square_d4 <= tw_xy_w50_square_d3;
        tw_xy_w50_square_d5 <= tw_xy_w50_square_d4;
        tw_xy_w50_square_d6 <= tw_xy_w50_square_d5;
        tw_xy_w50_square_d7 <= tw_xy_w50_square_d6;
        tw_xy_w50_square_d8 <= tw_xy_w50_square_d7;
    end
end

assign tw_xy_w50_square_final = tw_xy_w50_square_d8;

reg [`DW-1:0] tw_xy_w50_fourthpower_d1, tw_xy_w50_fourthpower_d2, tw_xy_w50_fourthpower_d3, tw_xy_w50_fourthpower_d4;
wire [`DW-1:0] tw_xy_w50_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w50_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w50_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w50_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w50_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w50_fourthpower_d1 <= tw_xy_w50_fourthpower;
        tw_xy_w50_fourthpower_d2 <= tw_xy_w50_fourthpower_d1;
        tw_xy_w50_fourthpower_d3 <= tw_xy_w50_fourthpower_d2;
        tw_xy_w50_fourthpower_d4 <= tw_xy_w50_fourthpower_d3;
    end
end

assign tw_xy_w50_fourthpower_final = tw_xy_w50_fourthpower_d4;

reg [`DW-1:0] tw_xy_w51_d1, tw_xy_w51_d2, tw_xy_w51_d3, tw_xy_w51_d4, tw_xy_w51_d5, tw_xy_w51_d6, tw_xy_w51_d7, tw_xy_w51_d8, tw_xy_w51_d9, tw_xy_w51_d10, tw_xy_w51_d11, tw_xy_w51_d12;
wire [`DW-1:0] tw_xy_w51_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w51_d1 <= {(`DW){1'b0}};
        tw_xy_w51_d2 <= {(`DW){1'b0}};
        tw_xy_w51_d3 <= {(`DW){1'b0}};
        tw_xy_w51_d4 <= {(`DW){1'b0}};
        tw_xy_w51_d5 <= {(`DW){1'b0}};
        tw_xy_w51_d6 <= {(`DW){1'b0}};
        tw_xy_w51_d7 <= {(`DW){1'b0}};
        tw_xy_w51_d8 <= {(`DW){1'b0}};
        tw_xy_w51_d9 <= {(`DW){1'b0}};
        tw_xy_w51_d10 <= {(`DW){1'b0}};
        tw_xy_w51_d11 <= {(`DW){1'b0}};
        tw_xy_w51_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w51_d1 <= tw_xy_w51;
        tw_xy_w51_d2 <= tw_xy_w51_d1;
        tw_xy_w51_d3 <= tw_xy_w51_d2;
        tw_xy_w51_d4 <= tw_xy_w51_d3;
        tw_xy_w51_d5 <= tw_xy_w51_d4;
        tw_xy_w51_d6 <= tw_xy_w51_d5;
        tw_xy_w51_d7 <= tw_xy_w51_d6;
        tw_xy_w51_d8 <= tw_xy_w51_d7;
        tw_xy_w51_d9 <= tw_xy_w51_d8;
        tw_xy_w51_d10 <= tw_xy_w51_d9;
        tw_xy_w51_d11 <= tw_xy_w51_d10;
        tw_xy_w51_d12 <= tw_xy_w51_d11;
    end
end

assign tw_xy_w51_final = tw_xy_w51_d12;

reg [`DW-1:0] tw_xy_w51_square_d1, tw_xy_w51_square_d2, tw_xy_w51_square_d3, tw_xy_w51_square_d4, tw_xy_w51_square_d5, tw_xy_w51_square_d6, tw_xy_w51_square_d7, tw_xy_w51_square_d8;
wire [`DW-1:0] tw_xy_w51_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w51_square_d1 <= {(`DW){1'b0}};
        tw_xy_w51_square_d2 <= {(`DW){1'b0}};
        tw_xy_w51_square_d3 <= {(`DW){1'b0}};
        tw_xy_w51_square_d4 <= {(`DW){1'b0}};
        tw_xy_w51_square_d5 <= {(`DW){1'b0}};
        tw_xy_w51_square_d6 <= {(`DW){1'b0}};
        tw_xy_w51_square_d7 <= {(`DW){1'b0}};
        tw_xy_w51_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w51_square_d1 <= tw_xy_w51_square;
        tw_xy_w51_square_d2 <= tw_xy_w51_square_d1;
        tw_xy_w51_square_d3 <= tw_xy_w51_square_d2;
        tw_xy_w51_square_d4 <= tw_xy_w51_square_d3;
        tw_xy_w51_square_d5 <= tw_xy_w51_square_d4;
        tw_xy_w51_square_d6 <= tw_xy_w51_square_d5;
        tw_xy_w51_square_d7 <= tw_xy_w51_square_d6;
        tw_xy_w51_square_d8 <= tw_xy_w51_square_d7;
    end
end

assign tw_xy_w51_square_final = tw_xy_w51_square_d8;

reg [`DW-1:0] tw_xy_w51_fourthpower_d1, tw_xy_w51_fourthpower_d2, tw_xy_w51_fourthpower_d3, tw_xy_w51_fourthpower_d4;
wire [`DW-1:0] tw_xy_w51_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w51_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w51_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w51_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w51_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w51_fourthpower_d1 <= tw_xy_w51_fourthpower;
        tw_xy_w51_fourthpower_d2 <= tw_xy_w51_fourthpower_d1;
        tw_xy_w51_fourthpower_d3 <= tw_xy_w51_fourthpower_d2;
        tw_xy_w51_fourthpower_d4 <= tw_xy_w51_fourthpower_d3;
    end
end

assign tw_xy_w51_fourthpower_final = tw_xy_w51_fourthpower_d4;

reg [`DW-1:0] tw_xy_w52_d1, tw_xy_w52_d2, tw_xy_w52_d3, tw_xy_w52_d4, tw_xy_w52_d5, tw_xy_w52_d6, tw_xy_w52_d7, tw_xy_w52_d8, tw_xy_w52_d9, tw_xy_w52_d10, tw_xy_w52_d11, tw_xy_w52_d12;
wire [`DW-1:0] tw_xy_w52_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w52_d1 <= {(`DW){1'b0}};
        tw_xy_w52_d2 <= {(`DW){1'b0}};
        tw_xy_w52_d3 <= {(`DW){1'b0}};
        tw_xy_w52_d4 <= {(`DW){1'b0}};
        tw_xy_w52_d5 <= {(`DW){1'b0}};
        tw_xy_w52_d6 <= {(`DW){1'b0}};
        tw_xy_w52_d7 <= {(`DW){1'b0}};
        tw_xy_w52_d8 <= {(`DW){1'b0}};
        tw_xy_w52_d9 <= {(`DW){1'b0}};
        tw_xy_w52_d10 <= {(`DW){1'b0}};
        tw_xy_w52_d11 <= {(`DW){1'b0}};
        tw_xy_w52_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w52_d1 <= tw_xy_w52;
        tw_xy_w52_d2 <= tw_xy_w52_d1;
        tw_xy_w52_d3 <= tw_xy_w52_d2;
        tw_xy_w52_d4 <= tw_xy_w52_d3;
        tw_xy_w52_d5 <= tw_xy_w52_d4;
        tw_xy_w52_d6 <= tw_xy_w52_d5;
        tw_xy_w52_d7 <= tw_xy_w52_d6;
        tw_xy_w52_d8 <= tw_xy_w52_d7;
        tw_xy_w52_d9 <= tw_xy_w52_d8;
        tw_xy_w52_d10 <= tw_xy_w52_d9;
        tw_xy_w52_d11 <= tw_xy_w52_d10;
        tw_xy_w52_d12 <= tw_xy_w52_d11;
    end
end

assign tw_xy_w52_final = tw_xy_w52_d12;

reg [`DW-1:0] tw_xy_w52_square_d1, tw_xy_w52_square_d2, tw_xy_w52_square_d3, tw_xy_w52_square_d4, tw_xy_w52_square_d5, tw_xy_w52_square_d6, tw_xy_w52_square_d7, tw_xy_w52_square_d8;
wire [`DW-1:0] tw_xy_w52_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w52_square_d1 <= {(`DW){1'b0}};
        tw_xy_w52_square_d2 <= {(`DW){1'b0}};
        tw_xy_w52_square_d3 <= {(`DW){1'b0}};
        tw_xy_w52_square_d4 <= {(`DW){1'b0}};
        tw_xy_w52_square_d5 <= {(`DW){1'b0}};
        tw_xy_w52_square_d6 <= {(`DW){1'b0}};
        tw_xy_w52_square_d7 <= {(`DW){1'b0}};
        tw_xy_w52_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w52_square_d1 <= tw_xy_w52_square;
        tw_xy_w52_square_d2 <= tw_xy_w52_square_d1;
        tw_xy_w52_square_d3 <= tw_xy_w52_square_d2;
        tw_xy_w52_square_d4 <= tw_xy_w52_square_d3;
        tw_xy_w52_square_d5 <= tw_xy_w52_square_d4;
        tw_xy_w52_square_d6 <= tw_xy_w52_square_d5;
        tw_xy_w52_square_d7 <= tw_xy_w52_square_d6;
        tw_xy_w52_square_d8 <= tw_xy_w52_square_d7;
    end
end

assign tw_xy_w52_square_final = tw_xy_w52_square_d8;

reg [`DW-1:0] tw_xy_w52_fourthpower_d1, tw_xy_w52_fourthpower_d2, tw_xy_w52_fourthpower_d3, tw_xy_w52_fourthpower_d4;
wire [`DW-1:0] tw_xy_w52_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w52_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w52_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w52_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w52_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w52_fourthpower_d1 <= tw_xy_w52_fourthpower;
        tw_xy_w52_fourthpower_d2 <= tw_xy_w52_fourthpower_d1;
        tw_xy_w52_fourthpower_d3 <= tw_xy_w52_fourthpower_d2;
        tw_xy_w52_fourthpower_d4 <= tw_xy_w52_fourthpower_d3;
    end
end

assign tw_xy_w52_fourthpower_final = tw_xy_w52_fourthpower_d4;

reg [`DW-1:0] tw_xy_w53_d1, tw_xy_w53_d2, tw_xy_w53_d3, tw_xy_w53_d4, tw_xy_w53_d5, tw_xy_w53_d6, tw_xy_w53_d7, tw_xy_w53_d8, tw_xy_w53_d9, tw_xy_w53_d10, tw_xy_w53_d11, tw_xy_w53_d12;
wire [`DW-1:0] tw_xy_w53_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w53_d1 <= {(`DW){1'b0}};
        tw_xy_w53_d2 <= {(`DW){1'b0}};
        tw_xy_w53_d3 <= {(`DW){1'b0}};
        tw_xy_w53_d4 <= {(`DW){1'b0}};
        tw_xy_w53_d5 <= {(`DW){1'b0}};
        tw_xy_w53_d6 <= {(`DW){1'b0}};
        tw_xy_w53_d7 <= {(`DW){1'b0}};
        tw_xy_w53_d8 <= {(`DW){1'b0}};
        tw_xy_w53_d9 <= {(`DW){1'b0}};
        tw_xy_w53_d10 <= {(`DW){1'b0}};
        tw_xy_w53_d11 <= {(`DW){1'b0}};
        tw_xy_w53_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w53_d1 <= tw_xy_w53;
        tw_xy_w53_d2 <= tw_xy_w53_d1;
        tw_xy_w53_d3 <= tw_xy_w53_d2;
        tw_xy_w53_d4 <= tw_xy_w53_d3;
        tw_xy_w53_d5 <= tw_xy_w53_d4;
        tw_xy_w53_d6 <= tw_xy_w53_d5;
        tw_xy_w53_d7 <= tw_xy_w53_d6;
        tw_xy_w53_d8 <= tw_xy_w53_d7;
        tw_xy_w53_d9 <= tw_xy_w53_d8;
        tw_xy_w53_d10 <= tw_xy_w53_d9;
        tw_xy_w53_d11 <= tw_xy_w53_d10;
        tw_xy_w53_d12 <= tw_xy_w53_d11;
    end
end

assign tw_xy_w53_final = tw_xy_w53_d12;

reg [`DW-1:0] tw_xy_w53_square_d1, tw_xy_w53_square_d2, tw_xy_w53_square_d3, tw_xy_w53_square_d4, tw_xy_w53_square_d5, tw_xy_w53_square_d6, tw_xy_w53_square_d7, tw_xy_w53_square_d8;
wire [`DW-1:0] tw_xy_w53_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w53_square_d1 <= {(`DW){1'b0}};
        tw_xy_w53_square_d2 <= {(`DW){1'b0}};
        tw_xy_w53_square_d3 <= {(`DW){1'b0}};
        tw_xy_w53_square_d4 <= {(`DW){1'b0}};
        tw_xy_w53_square_d5 <= {(`DW){1'b0}};
        tw_xy_w53_square_d6 <= {(`DW){1'b0}};
        tw_xy_w53_square_d7 <= {(`DW){1'b0}};
        tw_xy_w53_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w53_square_d1 <= tw_xy_w53_square;
        tw_xy_w53_square_d2 <= tw_xy_w53_square_d1;
        tw_xy_w53_square_d3 <= tw_xy_w53_square_d2;
        tw_xy_w53_square_d4 <= tw_xy_w53_square_d3;
        tw_xy_w53_square_d5 <= tw_xy_w53_square_d4;
        tw_xy_w53_square_d6 <= tw_xy_w53_square_d5;
        tw_xy_w53_square_d7 <= tw_xy_w53_square_d6;
        tw_xy_w53_square_d8 <= tw_xy_w53_square_d7;
    end
end

assign tw_xy_w53_square_final = tw_xy_w53_square_d8;

reg [`DW-1:0] tw_xy_w53_fourthpower_d1, tw_xy_w53_fourthpower_d2, tw_xy_w53_fourthpower_d3, tw_xy_w53_fourthpower_d4;
wire [`DW-1:0] tw_xy_w53_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w53_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w53_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w53_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w53_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w53_fourthpower_d1 <= tw_xy_w53_fourthpower;
        tw_xy_w53_fourthpower_d2 <= tw_xy_w53_fourthpower_d1;
        tw_xy_w53_fourthpower_d3 <= tw_xy_w53_fourthpower_d2;
        tw_xy_w53_fourthpower_d4 <= tw_xy_w53_fourthpower_d3;
    end
end

assign tw_xy_w53_fourthpower_final = tw_xy_w53_fourthpower_d4;

reg [`DW-1:0] tw_xy_w54_d1, tw_xy_w54_d2, tw_xy_w54_d3, tw_xy_w54_d4, tw_xy_w54_d5, tw_xy_w54_d6, tw_xy_w54_d7, tw_xy_w54_d8, tw_xy_w54_d9, tw_xy_w54_d10, tw_xy_w54_d11, tw_xy_w54_d12;
wire [`DW-1:0] tw_xy_w54_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w54_d1 <= {(`DW){1'b0}};
        tw_xy_w54_d2 <= {(`DW){1'b0}};
        tw_xy_w54_d3 <= {(`DW){1'b0}};
        tw_xy_w54_d4 <= {(`DW){1'b0}};
        tw_xy_w54_d5 <= {(`DW){1'b0}};
        tw_xy_w54_d6 <= {(`DW){1'b0}};
        tw_xy_w54_d7 <= {(`DW){1'b0}};
        tw_xy_w54_d8 <= {(`DW){1'b0}};
        tw_xy_w54_d9 <= {(`DW){1'b0}};
        tw_xy_w54_d10 <= {(`DW){1'b0}};
        tw_xy_w54_d11 <= {(`DW){1'b0}};
        tw_xy_w54_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w54_d1 <= tw_xy_w54;
        tw_xy_w54_d2 <= tw_xy_w54_d1;
        tw_xy_w54_d3 <= tw_xy_w54_d2;
        tw_xy_w54_d4 <= tw_xy_w54_d3;
        tw_xy_w54_d5 <= tw_xy_w54_d4;
        tw_xy_w54_d6 <= tw_xy_w54_d5;
        tw_xy_w54_d7 <= tw_xy_w54_d6;
        tw_xy_w54_d8 <= tw_xy_w54_d7;
        tw_xy_w54_d9 <= tw_xy_w54_d8;
        tw_xy_w54_d10 <= tw_xy_w54_d9;
        tw_xy_w54_d11 <= tw_xy_w54_d10;
        tw_xy_w54_d12 <= tw_xy_w54_d11;
    end
end

assign tw_xy_w54_final = tw_xy_w54_d12;

reg [`DW-1:0] tw_xy_w54_square_d1, tw_xy_w54_square_d2, tw_xy_w54_square_d3, tw_xy_w54_square_d4, tw_xy_w54_square_d5, tw_xy_w54_square_d6, tw_xy_w54_square_d7, tw_xy_w54_square_d8;
wire [`DW-1:0] tw_xy_w54_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w54_square_d1 <= {(`DW){1'b0}};
        tw_xy_w54_square_d2 <= {(`DW){1'b0}};
        tw_xy_w54_square_d3 <= {(`DW){1'b0}};
        tw_xy_w54_square_d4 <= {(`DW){1'b0}};
        tw_xy_w54_square_d5 <= {(`DW){1'b0}};
        tw_xy_w54_square_d6 <= {(`DW){1'b0}};
        tw_xy_w54_square_d7 <= {(`DW){1'b0}};
        tw_xy_w54_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w54_square_d1 <= tw_xy_w54_square;
        tw_xy_w54_square_d2 <= tw_xy_w54_square_d1;
        tw_xy_w54_square_d3 <= tw_xy_w54_square_d2;
        tw_xy_w54_square_d4 <= tw_xy_w54_square_d3;
        tw_xy_w54_square_d5 <= tw_xy_w54_square_d4;
        tw_xy_w54_square_d6 <= tw_xy_w54_square_d5;
        tw_xy_w54_square_d7 <= tw_xy_w54_square_d6;
        tw_xy_w54_square_d8 <= tw_xy_w54_square_d7;
    end
end

assign tw_xy_w54_square_final = tw_xy_w54_square_d8;

reg [`DW-1:0] tw_xy_w54_fourthpower_d1, tw_xy_w54_fourthpower_d2, tw_xy_w54_fourthpower_d3, tw_xy_w54_fourthpower_d4;
wire [`DW-1:0] tw_xy_w54_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w54_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w54_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w54_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w54_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w54_fourthpower_d1 <= tw_xy_w54_fourthpower;
        tw_xy_w54_fourthpower_d2 <= tw_xy_w54_fourthpower_d1;
        tw_xy_w54_fourthpower_d3 <= tw_xy_w54_fourthpower_d2;
        tw_xy_w54_fourthpower_d4 <= tw_xy_w54_fourthpower_d3;
    end
end

assign tw_xy_w54_fourthpower_final = tw_xy_w54_fourthpower_d4;

reg [`DW-1:0] tw_xy_w55_d1, tw_xy_w55_d2, tw_xy_w55_d3, tw_xy_w55_d4, tw_xy_w55_d5, tw_xy_w55_d6, tw_xy_w55_d7, tw_xy_w55_d8, tw_xy_w55_d9, tw_xy_w55_d10, tw_xy_w55_d11, tw_xy_w55_d12;
wire [`DW-1:0] tw_xy_w55_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w55_d1 <= {(`DW){1'b0}};
        tw_xy_w55_d2 <= {(`DW){1'b0}};
        tw_xy_w55_d3 <= {(`DW){1'b0}};
        tw_xy_w55_d4 <= {(`DW){1'b0}};
        tw_xy_w55_d5 <= {(`DW){1'b0}};
        tw_xy_w55_d6 <= {(`DW){1'b0}};
        tw_xy_w55_d7 <= {(`DW){1'b0}};
        tw_xy_w55_d8 <= {(`DW){1'b0}};
        tw_xy_w55_d9 <= {(`DW){1'b0}};
        tw_xy_w55_d10 <= {(`DW){1'b0}};
        tw_xy_w55_d11 <= {(`DW){1'b0}};
        tw_xy_w55_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w55_d1 <= tw_xy_w55;
        tw_xy_w55_d2 <= tw_xy_w55_d1;
        tw_xy_w55_d3 <= tw_xy_w55_d2;
        tw_xy_w55_d4 <= tw_xy_w55_d3;
        tw_xy_w55_d5 <= tw_xy_w55_d4;
        tw_xy_w55_d6 <= tw_xy_w55_d5;
        tw_xy_w55_d7 <= tw_xy_w55_d6;
        tw_xy_w55_d8 <= tw_xy_w55_d7;
        tw_xy_w55_d9 <= tw_xy_w55_d8;
        tw_xy_w55_d10 <= tw_xy_w55_d9;
        tw_xy_w55_d11 <= tw_xy_w55_d10;
        tw_xy_w55_d12 <= tw_xy_w55_d11;
    end
end

assign tw_xy_w55_final = tw_xy_w55_d12;

reg [`DW-1:0] tw_xy_w55_square_d1, tw_xy_w55_square_d2, tw_xy_w55_square_d3, tw_xy_w55_square_d4, tw_xy_w55_square_d5, tw_xy_w55_square_d6, tw_xy_w55_square_d7, tw_xy_w55_square_d8;
wire [`DW-1:0] tw_xy_w55_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w55_square_d1 <= {(`DW){1'b0}};
        tw_xy_w55_square_d2 <= {(`DW){1'b0}};
        tw_xy_w55_square_d3 <= {(`DW){1'b0}};
        tw_xy_w55_square_d4 <= {(`DW){1'b0}};
        tw_xy_w55_square_d5 <= {(`DW){1'b0}};
        tw_xy_w55_square_d6 <= {(`DW){1'b0}};
        tw_xy_w55_square_d7 <= {(`DW){1'b0}};
        tw_xy_w55_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w55_square_d1 <= tw_xy_w55_square;
        tw_xy_w55_square_d2 <= tw_xy_w55_square_d1;
        tw_xy_w55_square_d3 <= tw_xy_w55_square_d2;
        tw_xy_w55_square_d4 <= tw_xy_w55_square_d3;
        tw_xy_w55_square_d5 <= tw_xy_w55_square_d4;
        tw_xy_w55_square_d6 <= tw_xy_w55_square_d5;
        tw_xy_w55_square_d7 <= tw_xy_w55_square_d6;
        tw_xy_w55_square_d8 <= tw_xy_w55_square_d7;
    end
end

assign tw_xy_w55_square_final = tw_xy_w55_square_d8;

reg [`DW-1:0] tw_xy_w55_fourthpower_d1, tw_xy_w55_fourthpower_d2, tw_xy_w55_fourthpower_d3, tw_xy_w55_fourthpower_d4;
wire [`DW-1:0] tw_xy_w55_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w55_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w55_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w55_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w55_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w55_fourthpower_d1 <= tw_xy_w55_fourthpower;
        tw_xy_w55_fourthpower_d2 <= tw_xy_w55_fourthpower_d1;
        tw_xy_w55_fourthpower_d3 <= tw_xy_w55_fourthpower_d2;
        tw_xy_w55_fourthpower_d4 <= tw_xy_w55_fourthpower_d3;
    end
end

assign tw_xy_w55_fourthpower_final = tw_xy_w55_fourthpower_d4;

reg [`DW-1:0] tw_xy_w56_d1, tw_xy_w56_d2, tw_xy_w56_d3, tw_xy_w56_d4, tw_xy_w56_d5, tw_xy_w56_d6, tw_xy_w56_d7, tw_xy_w56_d8, tw_xy_w56_d9, tw_xy_w56_d10, tw_xy_w56_d11, tw_xy_w56_d12;
wire [`DW-1:0] tw_xy_w56_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w56_d1 <= {(`DW){1'b0}};
        tw_xy_w56_d2 <= {(`DW){1'b0}};
        tw_xy_w56_d3 <= {(`DW){1'b0}};
        tw_xy_w56_d4 <= {(`DW){1'b0}};
        tw_xy_w56_d5 <= {(`DW){1'b0}};
        tw_xy_w56_d6 <= {(`DW){1'b0}};
        tw_xy_w56_d7 <= {(`DW){1'b0}};
        tw_xy_w56_d8 <= {(`DW){1'b0}};
        tw_xy_w56_d9 <= {(`DW){1'b0}};
        tw_xy_w56_d10 <= {(`DW){1'b0}};
        tw_xy_w56_d11 <= {(`DW){1'b0}};
        tw_xy_w56_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w56_d1 <= tw_xy_w56;
        tw_xy_w56_d2 <= tw_xy_w56_d1;
        tw_xy_w56_d3 <= tw_xy_w56_d2;
        tw_xy_w56_d4 <= tw_xy_w56_d3;
        tw_xy_w56_d5 <= tw_xy_w56_d4;
        tw_xy_w56_d6 <= tw_xy_w56_d5;
        tw_xy_w56_d7 <= tw_xy_w56_d6;
        tw_xy_w56_d8 <= tw_xy_w56_d7;
        tw_xy_w56_d9 <= tw_xy_w56_d8;
        tw_xy_w56_d10 <= tw_xy_w56_d9;
        tw_xy_w56_d11 <= tw_xy_w56_d10;
        tw_xy_w56_d12 <= tw_xy_w56_d11;
    end
end

assign tw_xy_w56_final = tw_xy_w56_d12;

reg [`DW-1:0] tw_xy_w56_square_d1, tw_xy_w56_square_d2, tw_xy_w56_square_d3, tw_xy_w56_square_d4, tw_xy_w56_square_d5, tw_xy_w56_square_d6, tw_xy_w56_square_d7, tw_xy_w56_square_d8;
wire [`DW-1:0] tw_xy_w56_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w56_square_d1 <= {(`DW){1'b0}};
        tw_xy_w56_square_d2 <= {(`DW){1'b0}};
        tw_xy_w56_square_d3 <= {(`DW){1'b0}};
        tw_xy_w56_square_d4 <= {(`DW){1'b0}};
        tw_xy_w56_square_d5 <= {(`DW){1'b0}};
        tw_xy_w56_square_d6 <= {(`DW){1'b0}};
        tw_xy_w56_square_d7 <= {(`DW){1'b0}};
        tw_xy_w56_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w56_square_d1 <= tw_xy_w56_square;
        tw_xy_w56_square_d2 <= tw_xy_w56_square_d1;
        tw_xy_w56_square_d3 <= tw_xy_w56_square_d2;
        tw_xy_w56_square_d4 <= tw_xy_w56_square_d3;
        tw_xy_w56_square_d5 <= tw_xy_w56_square_d4;
        tw_xy_w56_square_d6 <= tw_xy_w56_square_d5;
        tw_xy_w56_square_d7 <= tw_xy_w56_square_d6;
        tw_xy_w56_square_d8 <= tw_xy_w56_square_d7;
    end
end

assign tw_xy_w56_square_final = tw_xy_w56_square_d8;

reg [`DW-1:0] tw_xy_w56_fourthpower_d1, tw_xy_w56_fourthpower_d2, tw_xy_w56_fourthpower_d3, tw_xy_w56_fourthpower_d4;
wire [`DW-1:0] tw_xy_w56_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w56_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w56_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w56_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w56_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w56_fourthpower_d1 <= tw_xy_w56_fourthpower;
        tw_xy_w56_fourthpower_d2 <= tw_xy_w56_fourthpower_d1;
        tw_xy_w56_fourthpower_d3 <= tw_xy_w56_fourthpower_d2;
        tw_xy_w56_fourthpower_d4 <= tw_xy_w56_fourthpower_d3;
    end
end

assign tw_xy_w56_fourthpower_final = tw_xy_w56_fourthpower_d4;

reg [`DW-1:0] tw_xy_w57_d1, tw_xy_w57_d2, tw_xy_w57_d3, tw_xy_w57_d4, tw_xy_w57_d5, tw_xy_w57_d6, tw_xy_w57_d7, tw_xy_w57_d8, tw_xy_w57_d9, tw_xy_w57_d10, tw_xy_w57_d11, tw_xy_w57_d12;
wire [`DW-1:0] tw_xy_w57_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w57_d1 <= {(`DW){1'b0}};
        tw_xy_w57_d2 <= {(`DW){1'b0}};
        tw_xy_w57_d3 <= {(`DW){1'b0}};
        tw_xy_w57_d4 <= {(`DW){1'b0}};
        tw_xy_w57_d5 <= {(`DW){1'b0}};
        tw_xy_w57_d6 <= {(`DW){1'b0}};
        tw_xy_w57_d7 <= {(`DW){1'b0}};
        tw_xy_w57_d8 <= {(`DW){1'b0}};
        tw_xy_w57_d9 <= {(`DW){1'b0}};
        tw_xy_w57_d10 <= {(`DW){1'b0}};
        tw_xy_w57_d11 <= {(`DW){1'b0}};
        tw_xy_w57_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w57_d1 <= tw_xy_w57;
        tw_xy_w57_d2 <= tw_xy_w57_d1;
        tw_xy_w57_d3 <= tw_xy_w57_d2;
        tw_xy_w57_d4 <= tw_xy_w57_d3;
        tw_xy_w57_d5 <= tw_xy_w57_d4;
        tw_xy_w57_d6 <= tw_xy_w57_d5;
        tw_xy_w57_d7 <= tw_xy_w57_d6;
        tw_xy_w57_d8 <= tw_xy_w57_d7;
        tw_xy_w57_d9 <= tw_xy_w57_d8;
        tw_xy_w57_d10 <= tw_xy_w57_d9;
        tw_xy_w57_d11 <= tw_xy_w57_d10;
        tw_xy_w57_d12 <= tw_xy_w57_d11;
    end
end

assign tw_xy_w57_final = tw_xy_w57_d12;

reg [`DW-1:0] tw_xy_w57_square_d1, tw_xy_w57_square_d2, tw_xy_w57_square_d3, tw_xy_w57_square_d4, tw_xy_w57_square_d5, tw_xy_w57_square_d6, tw_xy_w57_square_d7, tw_xy_w57_square_d8;
wire [`DW-1:0] tw_xy_w57_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w57_square_d1 <= {(`DW){1'b0}};
        tw_xy_w57_square_d2 <= {(`DW){1'b0}};
        tw_xy_w57_square_d3 <= {(`DW){1'b0}};
        tw_xy_w57_square_d4 <= {(`DW){1'b0}};
        tw_xy_w57_square_d5 <= {(`DW){1'b0}};
        tw_xy_w57_square_d6 <= {(`DW){1'b0}};
        tw_xy_w57_square_d7 <= {(`DW){1'b0}};
        tw_xy_w57_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w57_square_d1 <= tw_xy_w57_square;
        tw_xy_w57_square_d2 <= tw_xy_w57_square_d1;
        tw_xy_w57_square_d3 <= tw_xy_w57_square_d2;
        tw_xy_w57_square_d4 <= tw_xy_w57_square_d3;
        tw_xy_w57_square_d5 <= tw_xy_w57_square_d4;
        tw_xy_w57_square_d6 <= tw_xy_w57_square_d5;
        tw_xy_w57_square_d7 <= tw_xy_w57_square_d6;
        tw_xy_w57_square_d8 <= tw_xy_w57_square_d7;
    end
end

assign tw_xy_w57_square_final = tw_xy_w57_square_d8;

reg [`DW-1:0] tw_xy_w57_fourthpower_d1, tw_xy_w57_fourthpower_d2, tw_xy_w57_fourthpower_d3, tw_xy_w57_fourthpower_d4;
wire [`DW-1:0] tw_xy_w57_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w57_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w57_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w57_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w57_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w57_fourthpower_d1 <= tw_xy_w57_fourthpower;
        tw_xy_w57_fourthpower_d2 <= tw_xy_w57_fourthpower_d1;
        tw_xy_w57_fourthpower_d3 <= tw_xy_w57_fourthpower_d2;
        tw_xy_w57_fourthpower_d4 <= tw_xy_w57_fourthpower_d3;
    end
end

assign tw_xy_w57_fourthpower_final = tw_xy_w57_fourthpower_d4;

reg [`DW-1:0] tw_xy_w58_d1, tw_xy_w58_d2, tw_xy_w58_d3, tw_xy_w58_d4, tw_xy_w58_d5, tw_xy_w58_d6, tw_xy_w58_d7, tw_xy_w58_d8, tw_xy_w58_d9, tw_xy_w58_d10, tw_xy_w58_d11, tw_xy_w58_d12;
wire [`DW-1:0] tw_xy_w58_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w58_d1 <= {(`DW){1'b0}};
        tw_xy_w58_d2 <= {(`DW){1'b0}};
        tw_xy_w58_d3 <= {(`DW){1'b0}};
        tw_xy_w58_d4 <= {(`DW){1'b0}};
        tw_xy_w58_d5 <= {(`DW){1'b0}};
        tw_xy_w58_d6 <= {(`DW){1'b0}};
        tw_xy_w58_d7 <= {(`DW){1'b0}};
        tw_xy_w58_d8 <= {(`DW){1'b0}};
        tw_xy_w58_d9 <= {(`DW){1'b0}};
        tw_xy_w58_d10 <= {(`DW){1'b0}};
        tw_xy_w58_d11 <= {(`DW){1'b0}};
        tw_xy_w58_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w58_d1 <= tw_xy_w58;
        tw_xy_w58_d2 <= tw_xy_w58_d1;
        tw_xy_w58_d3 <= tw_xy_w58_d2;
        tw_xy_w58_d4 <= tw_xy_w58_d3;
        tw_xy_w58_d5 <= tw_xy_w58_d4;
        tw_xy_w58_d6 <= tw_xy_w58_d5;
        tw_xy_w58_d7 <= tw_xy_w58_d6;
        tw_xy_w58_d8 <= tw_xy_w58_d7;
        tw_xy_w58_d9 <= tw_xy_w58_d8;
        tw_xy_w58_d10 <= tw_xy_w58_d9;
        tw_xy_w58_d11 <= tw_xy_w58_d10;
        tw_xy_w58_d12 <= tw_xy_w58_d11;
    end
end

assign tw_xy_w58_final = tw_xy_w58_d12;

reg [`DW-1:0] tw_xy_w58_square_d1, tw_xy_w58_square_d2, tw_xy_w58_square_d3, tw_xy_w58_square_d4, tw_xy_w58_square_d5, tw_xy_w58_square_d6, tw_xy_w58_square_d7, tw_xy_w58_square_d8;
wire [`DW-1:0] tw_xy_w58_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w58_square_d1 <= {(`DW){1'b0}};
        tw_xy_w58_square_d2 <= {(`DW){1'b0}};
        tw_xy_w58_square_d3 <= {(`DW){1'b0}};
        tw_xy_w58_square_d4 <= {(`DW){1'b0}};
        tw_xy_w58_square_d5 <= {(`DW){1'b0}};
        tw_xy_w58_square_d6 <= {(`DW){1'b0}};
        tw_xy_w58_square_d7 <= {(`DW){1'b0}};
        tw_xy_w58_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w58_square_d1 <= tw_xy_w58_square;
        tw_xy_w58_square_d2 <= tw_xy_w58_square_d1;
        tw_xy_w58_square_d3 <= tw_xy_w58_square_d2;
        tw_xy_w58_square_d4 <= tw_xy_w58_square_d3;
        tw_xy_w58_square_d5 <= tw_xy_w58_square_d4;
        tw_xy_w58_square_d6 <= tw_xy_w58_square_d5;
        tw_xy_w58_square_d7 <= tw_xy_w58_square_d6;
        tw_xy_w58_square_d8 <= tw_xy_w58_square_d7;
    end
end

assign tw_xy_w58_square_final = tw_xy_w58_square_d8;

reg [`DW-1:0] tw_xy_w58_fourthpower_d1, tw_xy_w58_fourthpower_d2, tw_xy_w58_fourthpower_d3, tw_xy_w58_fourthpower_d4;
wire [`DW-1:0] tw_xy_w58_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w58_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w58_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w58_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w58_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w58_fourthpower_d1 <= tw_xy_w58_fourthpower;
        tw_xy_w58_fourthpower_d2 <= tw_xy_w58_fourthpower_d1;
        tw_xy_w58_fourthpower_d3 <= tw_xy_w58_fourthpower_d2;
        tw_xy_w58_fourthpower_d4 <= tw_xy_w58_fourthpower_d3;
    end
end

assign tw_xy_w58_fourthpower_final = tw_xy_w58_fourthpower_d4;

reg [`DW-1:0] tw_xy_w59_d1, tw_xy_w59_d2, tw_xy_w59_d3, tw_xy_w59_d4, tw_xy_w59_d5, tw_xy_w59_d6, tw_xy_w59_d7, tw_xy_w59_d8, tw_xy_w59_d9, tw_xy_w59_d10, tw_xy_w59_d11, tw_xy_w59_d12;
wire [`DW-1:0] tw_xy_w59_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w59_d1 <= {(`DW){1'b0}};
        tw_xy_w59_d2 <= {(`DW){1'b0}};
        tw_xy_w59_d3 <= {(`DW){1'b0}};
        tw_xy_w59_d4 <= {(`DW){1'b0}};
        tw_xy_w59_d5 <= {(`DW){1'b0}};
        tw_xy_w59_d6 <= {(`DW){1'b0}};
        tw_xy_w59_d7 <= {(`DW){1'b0}};
        tw_xy_w59_d8 <= {(`DW){1'b0}};
        tw_xy_w59_d9 <= {(`DW){1'b0}};
        tw_xy_w59_d10 <= {(`DW){1'b0}};
        tw_xy_w59_d11 <= {(`DW){1'b0}};
        tw_xy_w59_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w59_d1 <= tw_xy_w59;
        tw_xy_w59_d2 <= tw_xy_w59_d1;
        tw_xy_w59_d3 <= tw_xy_w59_d2;
        tw_xy_w59_d4 <= tw_xy_w59_d3;
        tw_xy_w59_d5 <= tw_xy_w59_d4;
        tw_xy_w59_d6 <= tw_xy_w59_d5;
        tw_xy_w59_d7 <= tw_xy_w59_d6;
        tw_xy_w59_d8 <= tw_xy_w59_d7;
        tw_xy_w59_d9 <= tw_xy_w59_d8;
        tw_xy_w59_d10 <= tw_xy_w59_d9;
        tw_xy_w59_d11 <= tw_xy_w59_d10;
        tw_xy_w59_d12 <= tw_xy_w59_d11;
    end
end

assign tw_xy_w59_final = tw_xy_w59_d12;

reg [`DW-1:0] tw_xy_w59_square_d1, tw_xy_w59_square_d2, tw_xy_w59_square_d3, tw_xy_w59_square_d4, tw_xy_w59_square_d5, tw_xy_w59_square_d6, tw_xy_w59_square_d7, tw_xy_w59_square_d8;
wire [`DW-1:0] tw_xy_w59_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w59_square_d1 <= {(`DW){1'b0}};
        tw_xy_w59_square_d2 <= {(`DW){1'b0}};
        tw_xy_w59_square_d3 <= {(`DW){1'b0}};
        tw_xy_w59_square_d4 <= {(`DW){1'b0}};
        tw_xy_w59_square_d5 <= {(`DW){1'b0}};
        tw_xy_w59_square_d6 <= {(`DW){1'b0}};
        tw_xy_w59_square_d7 <= {(`DW){1'b0}};
        tw_xy_w59_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w59_square_d1 <= tw_xy_w59_square;
        tw_xy_w59_square_d2 <= tw_xy_w59_square_d1;
        tw_xy_w59_square_d3 <= tw_xy_w59_square_d2;
        tw_xy_w59_square_d4 <= tw_xy_w59_square_d3;
        tw_xy_w59_square_d5 <= tw_xy_w59_square_d4;
        tw_xy_w59_square_d6 <= tw_xy_w59_square_d5;
        tw_xy_w59_square_d7 <= tw_xy_w59_square_d6;
        tw_xy_w59_square_d8 <= tw_xy_w59_square_d7;
    end
end

assign tw_xy_w59_square_final = tw_xy_w59_square_d8;

reg [`DW-1:0] tw_xy_w59_fourthpower_d1, tw_xy_w59_fourthpower_d2, tw_xy_w59_fourthpower_d3, tw_xy_w59_fourthpower_d4;
wire [`DW-1:0] tw_xy_w59_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w59_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w59_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w59_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w59_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w59_fourthpower_d1 <= tw_xy_w59_fourthpower;
        tw_xy_w59_fourthpower_d2 <= tw_xy_w59_fourthpower_d1;
        tw_xy_w59_fourthpower_d3 <= tw_xy_w59_fourthpower_d2;
        tw_xy_w59_fourthpower_d4 <= tw_xy_w59_fourthpower_d3;
    end
end

assign tw_xy_w59_fourthpower_final = tw_xy_w59_fourthpower_d4;

reg [`DW-1:0] tw_xy_w60_d1, tw_xy_w60_d2, tw_xy_w60_d3, tw_xy_w60_d4, tw_xy_w60_d5, tw_xy_w60_d6, tw_xy_w60_d7, tw_xy_w60_d8, tw_xy_w60_d9, tw_xy_w60_d10, tw_xy_w60_d11, tw_xy_w60_d12;
wire [`DW-1:0] tw_xy_w60_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w60_d1 <= {(`DW){1'b0}};
        tw_xy_w60_d2 <= {(`DW){1'b0}};
        tw_xy_w60_d3 <= {(`DW){1'b0}};
        tw_xy_w60_d4 <= {(`DW){1'b0}};
        tw_xy_w60_d5 <= {(`DW){1'b0}};
        tw_xy_w60_d6 <= {(`DW){1'b0}};
        tw_xy_w60_d7 <= {(`DW){1'b0}};
        tw_xy_w60_d8 <= {(`DW){1'b0}};
        tw_xy_w60_d9 <= {(`DW){1'b0}};
        tw_xy_w60_d10 <= {(`DW){1'b0}};
        tw_xy_w60_d11 <= {(`DW){1'b0}};
        tw_xy_w60_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w60_d1 <= tw_xy_w60;
        tw_xy_w60_d2 <= tw_xy_w60_d1;
        tw_xy_w60_d3 <= tw_xy_w60_d2;
        tw_xy_w60_d4 <= tw_xy_w60_d3;
        tw_xy_w60_d5 <= tw_xy_w60_d4;
        tw_xy_w60_d6 <= tw_xy_w60_d5;
        tw_xy_w60_d7 <= tw_xy_w60_d6;
        tw_xy_w60_d8 <= tw_xy_w60_d7;
        tw_xy_w60_d9 <= tw_xy_w60_d8;
        tw_xy_w60_d10 <= tw_xy_w60_d9;
        tw_xy_w60_d11 <= tw_xy_w60_d10;
        tw_xy_w60_d12 <= tw_xy_w60_d11;
    end
end

assign tw_xy_w60_final = tw_xy_w60_d12;

reg [`DW-1:0] tw_xy_w60_square_d1, tw_xy_w60_square_d2, tw_xy_w60_square_d3, tw_xy_w60_square_d4, tw_xy_w60_square_d5, tw_xy_w60_square_d6, tw_xy_w60_square_d7, tw_xy_w60_square_d8;
wire [`DW-1:0] tw_xy_w60_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w60_square_d1 <= {(`DW){1'b0}};
        tw_xy_w60_square_d2 <= {(`DW){1'b0}};
        tw_xy_w60_square_d3 <= {(`DW){1'b0}};
        tw_xy_w60_square_d4 <= {(`DW){1'b0}};
        tw_xy_w60_square_d5 <= {(`DW){1'b0}};
        tw_xy_w60_square_d6 <= {(`DW){1'b0}};
        tw_xy_w60_square_d7 <= {(`DW){1'b0}};
        tw_xy_w60_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w60_square_d1 <= tw_xy_w60_square;
        tw_xy_w60_square_d2 <= tw_xy_w60_square_d1;
        tw_xy_w60_square_d3 <= tw_xy_w60_square_d2;
        tw_xy_w60_square_d4 <= tw_xy_w60_square_d3;
        tw_xy_w60_square_d5 <= tw_xy_w60_square_d4;
        tw_xy_w60_square_d6 <= tw_xy_w60_square_d5;
        tw_xy_w60_square_d7 <= tw_xy_w60_square_d6;
        tw_xy_w60_square_d8 <= tw_xy_w60_square_d7;
    end
end

assign tw_xy_w60_square_final = tw_xy_w60_square_d8;

reg [`DW-1:0] tw_xy_w60_fourthpower_d1, tw_xy_w60_fourthpower_d2, tw_xy_w60_fourthpower_d3, tw_xy_w60_fourthpower_d4;
wire [`DW-1:0] tw_xy_w60_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w60_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w60_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w60_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w60_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w60_fourthpower_d1 <= tw_xy_w60_fourthpower;
        tw_xy_w60_fourthpower_d2 <= tw_xy_w60_fourthpower_d1;
        tw_xy_w60_fourthpower_d3 <= tw_xy_w60_fourthpower_d2;
        tw_xy_w60_fourthpower_d4 <= tw_xy_w60_fourthpower_d3;
    end
end

assign tw_xy_w60_fourthpower_final = tw_xy_w60_fourthpower_d4;

reg [`DW-1:0] tw_xy_w61_d1, tw_xy_w61_d2, tw_xy_w61_d3, tw_xy_w61_d4, tw_xy_w61_d5, tw_xy_w61_d6, tw_xy_w61_d7, tw_xy_w61_d8, tw_xy_w61_d9, tw_xy_w61_d10, tw_xy_w61_d11, tw_xy_w61_d12;
wire [`DW-1:0] tw_xy_w61_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w61_d1 <= {(`DW){1'b0}};
        tw_xy_w61_d2 <= {(`DW){1'b0}};
        tw_xy_w61_d3 <= {(`DW){1'b0}};
        tw_xy_w61_d4 <= {(`DW){1'b0}};
        tw_xy_w61_d5 <= {(`DW){1'b0}};
        tw_xy_w61_d6 <= {(`DW){1'b0}};
        tw_xy_w61_d7 <= {(`DW){1'b0}};
        tw_xy_w61_d8 <= {(`DW){1'b0}};
        tw_xy_w61_d9 <= {(`DW){1'b0}};
        tw_xy_w61_d10 <= {(`DW){1'b0}};
        tw_xy_w61_d11 <= {(`DW){1'b0}};
        tw_xy_w61_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w61_d1 <= tw_xy_w61;
        tw_xy_w61_d2 <= tw_xy_w61_d1;
        tw_xy_w61_d3 <= tw_xy_w61_d2;
        tw_xy_w61_d4 <= tw_xy_w61_d3;
        tw_xy_w61_d5 <= tw_xy_w61_d4;
        tw_xy_w61_d6 <= tw_xy_w61_d5;
        tw_xy_w61_d7 <= tw_xy_w61_d6;
        tw_xy_w61_d8 <= tw_xy_w61_d7;
        tw_xy_w61_d9 <= tw_xy_w61_d8;
        tw_xy_w61_d10 <= tw_xy_w61_d9;
        tw_xy_w61_d11 <= tw_xy_w61_d10;
        tw_xy_w61_d12 <= tw_xy_w61_d11;
    end
end

assign tw_xy_w61_final = tw_xy_w61_d12;

reg [`DW-1:0] tw_xy_w61_square_d1, tw_xy_w61_square_d2, tw_xy_w61_square_d3, tw_xy_w61_square_d4, tw_xy_w61_square_d5, tw_xy_w61_square_d6, tw_xy_w61_square_d7, tw_xy_w61_square_d8;
wire [`DW-1:0] tw_xy_w61_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w61_square_d1 <= {(`DW){1'b0}};
        tw_xy_w61_square_d2 <= {(`DW){1'b0}};
        tw_xy_w61_square_d3 <= {(`DW){1'b0}};
        tw_xy_w61_square_d4 <= {(`DW){1'b0}};
        tw_xy_w61_square_d5 <= {(`DW){1'b0}};
        tw_xy_w61_square_d6 <= {(`DW){1'b0}};
        tw_xy_w61_square_d7 <= {(`DW){1'b0}};
        tw_xy_w61_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w61_square_d1 <= tw_xy_w61_square;
        tw_xy_w61_square_d2 <= tw_xy_w61_square_d1;
        tw_xy_w61_square_d3 <= tw_xy_w61_square_d2;
        tw_xy_w61_square_d4 <= tw_xy_w61_square_d3;
        tw_xy_w61_square_d5 <= tw_xy_w61_square_d4;
        tw_xy_w61_square_d6 <= tw_xy_w61_square_d5;
        tw_xy_w61_square_d7 <= tw_xy_w61_square_d6;
        tw_xy_w61_square_d8 <= tw_xy_w61_square_d7;
    end
end

assign tw_xy_w61_square_final = tw_xy_w61_square_d8;

reg [`DW-1:0] tw_xy_w61_fourthpower_d1, tw_xy_w61_fourthpower_d2, tw_xy_w61_fourthpower_d3, tw_xy_w61_fourthpower_d4;
wire [`DW-1:0] tw_xy_w61_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w61_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w61_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w61_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w61_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w61_fourthpower_d1 <= tw_xy_w61_fourthpower;
        tw_xy_w61_fourthpower_d2 <= tw_xy_w61_fourthpower_d1;
        tw_xy_w61_fourthpower_d3 <= tw_xy_w61_fourthpower_d2;
        tw_xy_w61_fourthpower_d4 <= tw_xy_w61_fourthpower_d3;
    end
end

assign tw_xy_w61_fourthpower_final = tw_xy_w61_fourthpower_d4;

reg [`DW-1:0] tw_xy_w62_d1, tw_xy_w62_d2, tw_xy_w62_d3, tw_xy_w62_d4, tw_xy_w62_d5, tw_xy_w62_d6, tw_xy_w62_d7, tw_xy_w62_d8, tw_xy_w62_d9, tw_xy_w62_d10, tw_xy_w62_d11, tw_xy_w62_d12;
wire [`DW-1:0] tw_xy_w62_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w62_d1 <= {(`DW){1'b0}};
        tw_xy_w62_d2 <= {(`DW){1'b0}};
        tw_xy_w62_d3 <= {(`DW){1'b0}};
        tw_xy_w62_d4 <= {(`DW){1'b0}};
        tw_xy_w62_d5 <= {(`DW){1'b0}};
        tw_xy_w62_d6 <= {(`DW){1'b0}};
        tw_xy_w62_d7 <= {(`DW){1'b0}};
        tw_xy_w62_d8 <= {(`DW){1'b0}};
        tw_xy_w62_d9 <= {(`DW){1'b0}};
        tw_xy_w62_d10 <= {(`DW){1'b0}};
        tw_xy_w62_d11 <= {(`DW){1'b0}};
        tw_xy_w62_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w62_d1 <= tw_xy_w62;
        tw_xy_w62_d2 <= tw_xy_w62_d1;
        tw_xy_w62_d3 <= tw_xy_w62_d2;
        tw_xy_w62_d4 <= tw_xy_w62_d3;
        tw_xy_w62_d5 <= tw_xy_w62_d4;
        tw_xy_w62_d6 <= tw_xy_w62_d5;
        tw_xy_w62_d7 <= tw_xy_w62_d6;
        tw_xy_w62_d8 <= tw_xy_w62_d7;
        tw_xy_w62_d9 <= tw_xy_w62_d8;
        tw_xy_w62_d10 <= tw_xy_w62_d9;
        tw_xy_w62_d11 <= tw_xy_w62_d10;
        tw_xy_w62_d12 <= tw_xy_w62_d11;
    end
end

assign tw_xy_w62_final = tw_xy_w62_d12;

reg [`DW-1:0] tw_xy_w62_square_d1, tw_xy_w62_square_d2, tw_xy_w62_square_d3, tw_xy_w62_square_d4, tw_xy_w62_square_d5, tw_xy_w62_square_d6, tw_xy_w62_square_d7, tw_xy_w62_square_d8;
wire [`DW-1:0] tw_xy_w62_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w62_square_d1 <= {(`DW){1'b0}};
        tw_xy_w62_square_d2 <= {(`DW){1'b0}};
        tw_xy_w62_square_d3 <= {(`DW){1'b0}};
        tw_xy_w62_square_d4 <= {(`DW){1'b0}};
        tw_xy_w62_square_d5 <= {(`DW){1'b0}};
        tw_xy_w62_square_d6 <= {(`DW){1'b0}};
        tw_xy_w62_square_d7 <= {(`DW){1'b0}};
        tw_xy_w62_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w62_square_d1 <= tw_xy_w62_square;
        tw_xy_w62_square_d2 <= tw_xy_w62_square_d1;
        tw_xy_w62_square_d3 <= tw_xy_w62_square_d2;
        tw_xy_w62_square_d4 <= tw_xy_w62_square_d3;
        tw_xy_w62_square_d5 <= tw_xy_w62_square_d4;
        tw_xy_w62_square_d6 <= tw_xy_w62_square_d5;
        tw_xy_w62_square_d7 <= tw_xy_w62_square_d6;
        tw_xy_w62_square_d8 <= tw_xy_w62_square_d7;
    end
end

assign tw_xy_w62_square_final = tw_xy_w62_square_d8;

reg [`DW-1:0] tw_xy_w62_fourthpower_d1, tw_xy_w62_fourthpower_d2, tw_xy_w62_fourthpower_d3, tw_xy_w62_fourthpower_d4;
wire [`DW-1:0] tw_xy_w62_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w62_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w62_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w62_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w62_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w62_fourthpower_d1 <= tw_xy_w62_fourthpower;
        tw_xy_w62_fourthpower_d2 <= tw_xy_w62_fourthpower_d1;
        tw_xy_w62_fourthpower_d3 <= tw_xy_w62_fourthpower_d2;
        tw_xy_w62_fourthpower_d4 <= tw_xy_w62_fourthpower_d3;
    end
end

assign tw_xy_w62_fourthpower_final = tw_xy_w62_fourthpower_d4;

reg [`DW-1:0] tw_xy_w63_d1, tw_xy_w63_d2, tw_xy_w63_d3, tw_xy_w63_d4, tw_xy_w63_d5, tw_xy_w63_d6, tw_xy_w63_d7, tw_xy_w63_d8, tw_xy_w63_d9, tw_xy_w63_d10, tw_xy_w63_d11, tw_xy_w63_d12;
wire [`DW-1:0] tw_xy_w63_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w63_d1 <= {(`DW){1'b0}};
        tw_xy_w63_d2 <= {(`DW){1'b0}};
        tw_xy_w63_d3 <= {(`DW){1'b0}};
        tw_xy_w63_d4 <= {(`DW){1'b0}};
        tw_xy_w63_d5 <= {(`DW){1'b0}};
        tw_xy_w63_d6 <= {(`DW){1'b0}};
        tw_xy_w63_d7 <= {(`DW){1'b0}};
        tw_xy_w63_d8 <= {(`DW){1'b0}};
        tw_xy_w63_d9 <= {(`DW){1'b0}};
        tw_xy_w63_d10 <= {(`DW){1'b0}};
        tw_xy_w63_d11 <= {(`DW){1'b0}};
        tw_xy_w63_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w63_d1 <= tw_xy_w63;
        tw_xy_w63_d2 <= tw_xy_w63_d1;
        tw_xy_w63_d3 <= tw_xy_w63_d2;
        tw_xy_w63_d4 <= tw_xy_w63_d3;
        tw_xy_w63_d5 <= tw_xy_w63_d4;
        tw_xy_w63_d6 <= tw_xy_w63_d5;
        tw_xy_w63_d7 <= tw_xy_w63_d6;
        tw_xy_w63_d8 <= tw_xy_w63_d7;
        tw_xy_w63_d9 <= tw_xy_w63_d8;
        tw_xy_w63_d10 <= tw_xy_w63_d9;
        tw_xy_w63_d11 <= tw_xy_w63_d10;
        tw_xy_w63_d12 <= tw_xy_w63_d11;
    end
end

assign tw_xy_w63_final = tw_xy_w63_d12;

reg [`DW-1:0] tw_xy_w63_square_d1, tw_xy_w63_square_d2, tw_xy_w63_square_d3, tw_xy_w63_square_d4, tw_xy_w63_square_d5, tw_xy_w63_square_d6, tw_xy_w63_square_d7, tw_xy_w63_square_d8;
wire [`DW-1:0] tw_xy_w63_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w63_square_d1 <= {(`DW){1'b0}};
        tw_xy_w63_square_d2 <= {(`DW){1'b0}};
        tw_xy_w63_square_d3 <= {(`DW){1'b0}};
        tw_xy_w63_square_d4 <= {(`DW){1'b0}};
        tw_xy_w63_square_d5 <= {(`DW){1'b0}};
        tw_xy_w63_square_d6 <= {(`DW){1'b0}};
        tw_xy_w63_square_d7 <= {(`DW){1'b0}};
        tw_xy_w63_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w63_square_d1 <= tw_xy_w63_square;
        tw_xy_w63_square_d2 <= tw_xy_w63_square_d1;
        tw_xy_w63_square_d3 <= tw_xy_w63_square_d2;
        tw_xy_w63_square_d4 <= tw_xy_w63_square_d3;
        tw_xy_w63_square_d5 <= tw_xy_w63_square_d4;
        tw_xy_w63_square_d6 <= tw_xy_w63_square_d5;
        tw_xy_w63_square_d7 <= tw_xy_w63_square_d6;
        tw_xy_w63_square_d8 <= tw_xy_w63_square_d7;
    end
end

assign tw_xy_w63_square_final = tw_xy_w63_square_d8;

reg [`DW-1:0] tw_xy_w63_fourthpower_d1, tw_xy_w63_fourthpower_d2, tw_xy_w63_fourthpower_d3, tw_xy_w63_fourthpower_d4;
wire [`DW-1:0] tw_xy_w63_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w63_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w63_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w63_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w63_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w63_fourthpower_d1 <= tw_xy_w63_fourthpower;
        tw_xy_w63_fourthpower_d2 <= tw_xy_w63_fourthpower_d1;
        tw_xy_w63_fourthpower_d3 <= tw_xy_w63_fourthpower_d2;
        tw_xy_w63_fourthpower_d4 <= tw_xy_w63_fourthpower_d3;
    end
end

assign tw_xy_w63_fourthpower_final = tw_xy_w63_fourthpower_d4;

reg [`DW-1:0] tw_xy_w64_d1, tw_xy_w64_d2, tw_xy_w64_d3, tw_xy_w64_d4, tw_xy_w64_d5, tw_xy_w64_d6, tw_xy_w64_d7, tw_xy_w64_d8, tw_xy_w64_d9, tw_xy_w64_d10, tw_xy_w64_d11, tw_xy_w64_d12;
wire [`DW-1:0] tw_xy_w64_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w64_d1 <= {(`DW){1'b0}};
        tw_xy_w64_d2 <= {(`DW){1'b0}};
        tw_xy_w64_d3 <= {(`DW){1'b0}};
        tw_xy_w64_d4 <= {(`DW){1'b0}};
        tw_xy_w64_d5 <= {(`DW){1'b0}};
        tw_xy_w64_d6 <= {(`DW){1'b0}};
        tw_xy_w64_d7 <= {(`DW){1'b0}};
        tw_xy_w64_d8 <= {(`DW){1'b0}};
        tw_xy_w64_d9 <= {(`DW){1'b0}};
        tw_xy_w64_d10 <= {(`DW){1'b0}};
        tw_xy_w64_d11 <= {(`DW){1'b0}};
        tw_xy_w64_d12 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w64_d1 <= tw_xy_w64;
        tw_xy_w64_d2 <= tw_xy_w64_d1;
        tw_xy_w64_d3 <= tw_xy_w64_d2;
        tw_xy_w64_d4 <= tw_xy_w64_d3;
        tw_xy_w64_d5 <= tw_xy_w64_d4;
        tw_xy_w64_d6 <= tw_xy_w64_d5;
        tw_xy_w64_d7 <= tw_xy_w64_d6;
        tw_xy_w64_d8 <= tw_xy_w64_d7;
        tw_xy_w64_d9 <= tw_xy_w64_d8;
        tw_xy_w64_d10 <= tw_xy_w64_d9;
        tw_xy_w64_d11 <= tw_xy_w64_d10;
        tw_xy_w64_d12 <= tw_xy_w64_d11;
    end
end

assign tw_xy_w64_final = tw_xy_w64_d12;

reg [`DW-1:0] tw_xy_w64_square_d1, tw_xy_w64_square_d2, tw_xy_w64_square_d3, tw_xy_w64_square_d4, tw_xy_w64_square_d5, tw_xy_w64_square_d6, tw_xy_w64_square_d7, tw_xy_w64_square_d8;
wire [`DW-1:0] tw_xy_w64_square_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w64_square_d1 <= {(`DW){1'b0}};
        tw_xy_w64_square_d2 <= {(`DW){1'b0}};
        tw_xy_w64_square_d3 <= {(`DW){1'b0}};
        tw_xy_w64_square_d4 <= {(`DW){1'b0}};
        tw_xy_w64_square_d5 <= {(`DW){1'b0}};
        tw_xy_w64_square_d6 <= {(`DW){1'b0}};
        tw_xy_w64_square_d7 <= {(`DW){1'b0}};
        tw_xy_w64_square_d8 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w64_square_d1 <= tw_xy_w64_square;
        tw_xy_w64_square_d2 <= tw_xy_w64_square_d1;
        tw_xy_w64_square_d3 <= tw_xy_w64_square_d2;
        tw_xy_w64_square_d4 <= tw_xy_w64_square_d3;
        tw_xy_w64_square_d5 <= tw_xy_w64_square_d4;
        tw_xy_w64_square_d6 <= tw_xy_w64_square_d5;
        tw_xy_w64_square_d7 <= tw_xy_w64_square_d6;
        tw_xy_w64_square_d8 <= tw_xy_w64_square_d7;
    end
end

assign tw_xy_w64_square_final = tw_xy_w64_square_d8;

reg [`DW-1:0] tw_xy_w64_fourthpower_d1, tw_xy_w64_fourthpower_d2, tw_xy_w64_fourthpower_d3, tw_xy_w64_fourthpower_d4;
wire [`DW-1:0] tw_xy_w64_fourthpower_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_xy_w64_fourthpower_d1 <= {(`DW){1'b0}};
        tw_xy_w64_fourthpower_d2 <= {(`DW){1'b0}};
        tw_xy_w64_fourthpower_d3 <= {(`DW){1'b0}};
        tw_xy_w64_fourthpower_d4 <= {(`DW){1'b0}};
    end else begin
        tw_xy_w64_fourthpower_d1 <= tw_xy_w64_fourthpower;
        tw_xy_w64_fourthpower_d2 <= tw_xy_w64_fourthpower_d1;
        tw_xy_w64_fourthpower_d3 <= tw_xy_w64_fourthpower_d2;
        tw_xy_w64_fourthpower_d4 <= tw_xy_w64_fourthpower_d3;
    end
end

assign tw_xy_w64_fourthpower_final = tw_xy_w64_fourthpower_d4;




///*
///*
wire [`DW-1:0] tmp0_tw_xy_w01;
wire [`DW-1:0] tmp1_tw_xy_w01;
wire [`DW-1:0] tmp2_tw_xy_w01;
wire [`DW-1:0] tmp3_tw_xy_w01;
wire [`DW-1:0] tmp0_tw_xy_w02;
wire [`DW-1:0] tmp1_tw_xy_w02;
wire [`DW-1:0] tmp2_tw_xy_w02;
wire [`DW-1:0] tmp3_tw_xy_w02;
wire [`DW-1:0] tmp0_tw_xy_w03;
wire [`DW-1:0] tmp1_tw_xy_w03;
wire [`DW-1:0] tmp2_tw_xy_w03;
wire [`DW-1:0] tmp3_tw_xy_w03;
wire [`DW-1:0] tmp0_tw_xy_w04;
wire [`DW-1:0] tmp1_tw_xy_w04;
wire [`DW-1:0] tmp2_tw_xy_w04;
wire [`DW-1:0] tmp3_tw_xy_w04;
wire [`DW-1:0] tmp0_tw_xy_w05;
wire [`DW-1:0] tmp1_tw_xy_w05;
wire [`DW-1:0] tmp2_tw_xy_w05;
wire [`DW-1:0] tmp3_tw_xy_w05;
wire [`DW-1:0] tmp0_tw_xy_w06;
wire [`DW-1:0] tmp1_tw_xy_w06;
wire [`DW-1:0] tmp2_tw_xy_w06;
wire [`DW-1:0] tmp3_tw_xy_w06;
wire [`DW-1:0] tmp0_tw_xy_w07;
wire [`DW-1:0] tmp1_tw_xy_w07;
wire [`DW-1:0] tmp2_tw_xy_w07;
wire [`DW-1:0] tmp3_tw_xy_w07;
wire [`DW-1:0] tmp0_tw_xy_w08;
wire [`DW-1:0] tmp1_tw_xy_w08;
wire [`DW-1:0] tmp2_tw_xy_w08;
wire [`DW-1:0] tmp3_tw_xy_w08;
wire [`DW-1:0] tmp0_tw_xy_w09;
wire [`DW-1:0] tmp1_tw_xy_w09;
wire [`DW-1:0] tmp2_tw_xy_w09;
wire [`DW-1:0] tmp3_tw_xy_w09;
wire [`DW-1:0] tmp0_tw_xy_w10;
wire [`DW-1:0] tmp1_tw_xy_w10;
wire [`DW-1:0] tmp2_tw_xy_w10;
wire [`DW-1:0] tmp3_tw_xy_w10;
wire [`DW-1:0] tmp0_tw_xy_w11;
wire [`DW-1:0] tmp1_tw_xy_w11;
wire [`DW-1:0] tmp2_tw_xy_w11;
wire [`DW-1:0] tmp3_tw_xy_w11;
wire [`DW-1:0] tmp0_tw_xy_w12;
wire [`DW-1:0] tmp1_tw_xy_w12;
wire [`DW-1:0] tmp2_tw_xy_w12;
wire [`DW-1:0] tmp3_tw_xy_w12;
wire [`DW-1:0] tmp0_tw_xy_w13;
wire [`DW-1:0] tmp1_tw_xy_w13;
wire [`DW-1:0] tmp2_tw_xy_w13;
wire [`DW-1:0] tmp3_tw_xy_w13;
wire [`DW-1:0] tmp0_tw_xy_w14;
wire [`DW-1:0] tmp1_tw_xy_w14;
wire [`DW-1:0] tmp2_tw_xy_w14;
wire [`DW-1:0] tmp3_tw_xy_w14;
wire [`DW-1:0] tmp0_tw_xy_w15;
wire [`DW-1:0] tmp1_tw_xy_w15;
wire [`DW-1:0] tmp2_tw_xy_w15;
wire [`DW-1:0] tmp3_tw_xy_w15;
wire [`DW-1:0] tmp0_tw_xy_w16;
wire [`DW-1:0] tmp1_tw_xy_w16;
wire [`DW-1:0] tmp2_tw_xy_w16;
wire [`DW-1:0] tmp3_tw_xy_w16;
wire [`DW-1:0] tmp0_tw_xy_w17;
wire [`DW-1:0] tmp1_tw_xy_w17;
wire [`DW-1:0] tmp2_tw_xy_w17;
wire [`DW-1:0] tmp3_tw_xy_w17;
wire [`DW-1:0] tmp0_tw_xy_w18;
wire [`DW-1:0] tmp1_tw_xy_w18;
wire [`DW-1:0] tmp2_tw_xy_w18;
wire [`DW-1:0] tmp3_tw_xy_w18;
wire [`DW-1:0] tmp0_tw_xy_w19;
wire [`DW-1:0] tmp1_tw_xy_w19;
wire [`DW-1:0] tmp2_tw_xy_w19;
wire [`DW-1:0] tmp3_tw_xy_w19;
wire [`DW-1:0] tmp0_tw_xy_w20;
wire [`DW-1:0] tmp1_tw_xy_w20;
wire [`DW-1:0] tmp2_tw_xy_w20;
wire [`DW-1:0] tmp3_tw_xy_w20;
wire [`DW-1:0] tmp0_tw_xy_w21;
wire [`DW-1:0] tmp1_tw_xy_w21;
wire [`DW-1:0] tmp2_tw_xy_w21;
wire [`DW-1:0] tmp3_tw_xy_w21;
wire [`DW-1:0] tmp0_tw_xy_w22;
wire [`DW-1:0] tmp1_tw_xy_w22;
wire [`DW-1:0] tmp2_tw_xy_w22;
wire [`DW-1:0] tmp3_tw_xy_w22;
wire [`DW-1:0] tmp0_tw_xy_w23;
wire [`DW-1:0] tmp1_tw_xy_w23;
wire [`DW-1:0] tmp2_tw_xy_w23;
wire [`DW-1:0] tmp3_tw_xy_w23;
wire [`DW-1:0] tmp0_tw_xy_w24;
wire [`DW-1:0] tmp1_tw_xy_w24;
wire [`DW-1:0] tmp2_tw_xy_w24;
wire [`DW-1:0] tmp3_tw_xy_w24;
wire [`DW-1:0] tmp0_tw_xy_w25;
wire [`DW-1:0] tmp1_tw_xy_w25;
wire [`DW-1:0] tmp2_tw_xy_w25;
wire [`DW-1:0] tmp3_tw_xy_w25;
wire [`DW-1:0] tmp0_tw_xy_w26;
wire [`DW-1:0] tmp1_tw_xy_w26;
wire [`DW-1:0] tmp2_tw_xy_w26;
wire [`DW-1:0] tmp3_tw_xy_w26;
wire [`DW-1:0] tmp0_tw_xy_w27;
wire [`DW-1:0] tmp1_tw_xy_w27;
wire [`DW-1:0] tmp2_tw_xy_w27;
wire [`DW-1:0] tmp3_tw_xy_w27;
wire [`DW-1:0] tmp0_tw_xy_w28;
wire [`DW-1:0] tmp1_tw_xy_w28;
wire [`DW-1:0] tmp2_tw_xy_w28;
wire [`DW-1:0] tmp3_tw_xy_w28;
wire [`DW-1:0] tmp0_tw_xy_w29;
wire [`DW-1:0] tmp1_tw_xy_w29;
wire [`DW-1:0] tmp2_tw_xy_w29;
wire [`DW-1:0] tmp3_tw_xy_w29;
wire [`DW-1:0] tmp0_tw_xy_w30;
wire [`DW-1:0] tmp1_tw_xy_w30;
wire [`DW-1:0] tmp2_tw_xy_w30;
wire [`DW-1:0] tmp3_tw_xy_w30;
wire [`DW-1:0] tmp0_tw_xy_w31;
wire [`DW-1:0] tmp1_tw_xy_w31;
wire [`DW-1:0] tmp2_tw_xy_w31;
wire [`DW-1:0] tmp3_tw_xy_w31;
wire [`DW-1:0] tmp0_tw_xy_w32;
wire [`DW-1:0] tmp1_tw_xy_w32;
wire [`DW-1:0] tmp2_tw_xy_w32;
wire [`DW-1:0] tmp3_tw_xy_w32;
wire [`DW-1:0] tmp0_tw_xy_w33;
wire [`DW-1:0] tmp1_tw_xy_w33;
wire [`DW-1:0] tmp2_tw_xy_w33;
wire [`DW-1:0] tmp3_tw_xy_w33;
wire [`DW-1:0] tmp0_tw_xy_w34;
wire [`DW-1:0] tmp1_tw_xy_w34;
wire [`DW-1:0] tmp2_tw_xy_w34;
wire [`DW-1:0] tmp3_tw_xy_w34;
wire [`DW-1:0] tmp0_tw_xy_w35;
wire [`DW-1:0] tmp1_tw_xy_w35;
wire [`DW-1:0] tmp2_tw_xy_w35;
wire [`DW-1:0] tmp3_tw_xy_w35;
wire [`DW-1:0] tmp0_tw_xy_w36;
wire [`DW-1:0] tmp1_tw_xy_w36;
wire [`DW-1:0] tmp2_tw_xy_w36;
wire [`DW-1:0] tmp3_tw_xy_w36;
wire [`DW-1:0] tmp0_tw_xy_w37;
wire [`DW-1:0] tmp1_tw_xy_w37;
wire [`DW-1:0] tmp2_tw_xy_w37;
wire [`DW-1:0] tmp3_tw_xy_w37;
wire [`DW-1:0] tmp0_tw_xy_w38;
wire [`DW-1:0] tmp1_tw_xy_w38;
wire [`DW-1:0] tmp2_tw_xy_w38;
wire [`DW-1:0] tmp3_tw_xy_w38;
wire [`DW-1:0] tmp0_tw_xy_w39;
wire [`DW-1:0] tmp1_tw_xy_w39;
wire [`DW-1:0] tmp2_tw_xy_w39;
wire [`DW-1:0] tmp3_tw_xy_w39;
wire [`DW-1:0] tmp0_tw_xy_w40;
wire [`DW-1:0] tmp1_tw_xy_w40;
wire [`DW-1:0] tmp2_tw_xy_w40;
wire [`DW-1:0] tmp3_tw_xy_w40;
wire [`DW-1:0] tmp0_tw_xy_w41;
wire [`DW-1:0] tmp1_tw_xy_w41;
wire [`DW-1:0] tmp2_tw_xy_w41;
wire [`DW-1:0] tmp3_tw_xy_w41;
wire [`DW-1:0] tmp0_tw_xy_w42;
wire [`DW-1:0] tmp1_tw_xy_w42;
wire [`DW-1:0] tmp2_tw_xy_w42;
wire [`DW-1:0] tmp3_tw_xy_w42;
wire [`DW-1:0] tmp0_tw_xy_w43;
wire [`DW-1:0] tmp1_tw_xy_w43;
wire [`DW-1:0] tmp2_tw_xy_w43;
wire [`DW-1:0] tmp3_tw_xy_w43;
wire [`DW-1:0] tmp0_tw_xy_w44;
wire [`DW-1:0] tmp1_tw_xy_w44;
wire [`DW-1:0] tmp2_tw_xy_w44;
wire [`DW-1:0] tmp3_tw_xy_w44;
wire [`DW-1:0] tmp0_tw_xy_w45;
wire [`DW-1:0] tmp1_tw_xy_w45;
wire [`DW-1:0] tmp2_tw_xy_w45;
wire [`DW-1:0] tmp3_tw_xy_w45;
wire [`DW-1:0] tmp0_tw_xy_w46;
wire [`DW-1:0] tmp1_tw_xy_w46;
wire [`DW-1:0] tmp2_tw_xy_w46;
wire [`DW-1:0] tmp3_tw_xy_w46;
wire [`DW-1:0] tmp0_tw_xy_w47;
wire [`DW-1:0] tmp1_tw_xy_w47;
wire [`DW-1:0] tmp2_tw_xy_w47;
wire [`DW-1:0] tmp3_tw_xy_w47;
wire [`DW-1:0] tmp0_tw_xy_w48;
wire [`DW-1:0] tmp1_tw_xy_w48;
wire [`DW-1:0] tmp2_tw_xy_w48;
wire [`DW-1:0] tmp3_tw_xy_w48;
wire [`DW-1:0] tmp0_tw_xy_w49;
wire [`DW-1:0] tmp1_tw_xy_w49;
wire [`DW-1:0] tmp2_tw_xy_w49;
wire [`DW-1:0] tmp3_tw_xy_w49;
wire [`DW-1:0] tmp0_tw_xy_w50;
wire [`DW-1:0] tmp1_tw_xy_w50;
wire [`DW-1:0] tmp2_tw_xy_w50;
wire [`DW-1:0] tmp3_tw_xy_w50;
wire [`DW-1:0] tmp0_tw_xy_w51;
wire [`DW-1:0] tmp1_tw_xy_w51;
wire [`DW-1:0] tmp2_tw_xy_w51;
wire [`DW-1:0] tmp3_tw_xy_w51;
wire [`DW-1:0] tmp0_tw_xy_w52;
wire [`DW-1:0] tmp1_tw_xy_w52;
wire [`DW-1:0] tmp2_tw_xy_w52;
wire [`DW-1:0] tmp3_tw_xy_w52;
wire [`DW-1:0] tmp0_tw_xy_w53;
wire [`DW-1:0] tmp1_tw_xy_w53;
wire [`DW-1:0] tmp2_tw_xy_w53;
wire [`DW-1:0] tmp3_tw_xy_w53;
wire [`DW-1:0] tmp0_tw_xy_w54;
wire [`DW-1:0] tmp1_tw_xy_w54;
wire [`DW-1:0] tmp2_tw_xy_w54;
wire [`DW-1:0] tmp3_tw_xy_w54;
wire [`DW-1:0] tmp0_tw_xy_w55;
wire [`DW-1:0] tmp1_tw_xy_w55;
wire [`DW-1:0] tmp2_tw_xy_w55;
wire [`DW-1:0] tmp3_tw_xy_w55;
wire [`DW-1:0] tmp0_tw_xy_w56;
wire [`DW-1:0] tmp1_tw_xy_w56;
wire [`DW-1:0] tmp2_tw_xy_w56;
wire [`DW-1:0] tmp3_tw_xy_w56;
wire [`DW-1:0] tmp0_tw_xy_w57;
wire [`DW-1:0] tmp1_tw_xy_w57;
wire [`DW-1:0] tmp2_tw_xy_w57;
wire [`DW-1:0] tmp3_tw_xy_w57;
wire [`DW-1:0] tmp0_tw_xy_w58;
wire [`DW-1:0] tmp1_tw_xy_w58;
wire [`DW-1:0] tmp2_tw_xy_w58;
wire [`DW-1:0] tmp3_tw_xy_w58;
wire [`DW-1:0] tmp0_tw_xy_w59;
wire [`DW-1:0] tmp1_tw_xy_w59;
wire [`DW-1:0] tmp2_tw_xy_w59;
wire [`DW-1:0] tmp3_tw_xy_w59;
wire [`DW-1:0] tmp0_tw_xy_w60;
wire [`DW-1:0] tmp1_tw_xy_w60;
wire [`DW-1:0] tmp2_tw_xy_w60;
wire [`DW-1:0] tmp3_tw_xy_w60;
wire [`DW-1:0] tmp0_tw_xy_w61;
wire [`DW-1:0] tmp1_tw_xy_w61;
wire [`DW-1:0] tmp2_tw_xy_w61;
wire [`DW-1:0] tmp3_tw_xy_w61;
wire [`DW-1:0] tmp0_tw_xy_w62;
wire [`DW-1:0] tmp1_tw_xy_w62;
wire [`DW-1:0] tmp2_tw_xy_w62;
wire [`DW-1:0] tmp3_tw_xy_w62;
wire [`DW-1:0] tmp0_tw_xy_w63;
wire [`DW-1:0] tmp1_tw_xy_w63;
wire [`DW-1:0] tmp2_tw_xy_w63;
wire [`DW-1:0] tmp3_tw_xy_w63;
wire [`DW-1:0] tmp0_tw_xy_w64;
wire [`DW-1:0] tmp1_tw_xy_w64;
wire [`DW-1:0] tmp2_tw_xy_w64;
wire [`DW-1:0] tmp3_tw_xy_w64;



assign tmp0_tw_xy_w01 = (stage2_modmul_group[0]) ? tw_xy_w01_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w01 = (stage2_modmul_group[1]) ? tw_xy_w01_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w01 = (stage2_modmul_group[2]) ? tw_xy_w01_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w01 = (stage2_modmul_group[3]) ? tw_xy_w01_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w02 = (stage2_modmul_group[0]) ? tw_xy_w02_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w02 = (stage2_modmul_group[1]) ? tw_xy_w02_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w02 = (stage2_modmul_group[2]) ? tw_xy_w02_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w02 = (stage2_modmul_group[3]) ? tw_xy_w02_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w03 = (stage2_modmul_group[0]) ? tw_xy_w03_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w03 = (stage2_modmul_group[1]) ? tw_xy_w03_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w03 = (stage2_modmul_group[2]) ? tw_xy_w03_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w03 = (stage2_modmul_group[3]) ? tw_xy_w03_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w04 = (stage2_modmul_group[0]) ? tw_xy_w04_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w04 = (stage2_modmul_group[1]) ? tw_xy_w04_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w04 = (stage2_modmul_group[2]) ? tw_xy_w04_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w04 = (stage2_modmul_group[3]) ? tw_xy_w04_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w05 = (stage2_modmul_group[0]) ? tw_xy_w05_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w05 = (stage2_modmul_group[1]) ? tw_xy_w05_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w05 = (stage2_modmul_group[2]) ? tw_xy_w05_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w05 = (stage2_modmul_group[3]) ? tw_xy_w05_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w06 = (stage2_modmul_group[0]) ? tw_xy_w06_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w06 = (stage2_modmul_group[1]) ? tw_xy_w06_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w06 = (stage2_modmul_group[2]) ? tw_xy_w06_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w06 = (stage2_modmul_group[3]) ? tw_xy_w06_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w07 = (stage2_modmul_group[0]) ? tw_xy_w07_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w07 = (stage2_modmul_group[1]) ? tw_xy_w07_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w07 = (stage2_modmul_group[2]) ? tw_xy_w07_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w07 = (stage2_modmul_group[3]) ? tw_xy_w07_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w08 = (stage2_modmul_group[0]) ? tw_xy_w08_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w08 = (stage2_modmul_group[1]) ? tw_xy_w08_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w08 = (stage2_modmul_group[2]) ? tw_xy_w08_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w08 = (stage2_modmul_group[3]) ? tw_xy_w08_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w09 = (stage2_modmul_group[0]) ? tw_xy_w09_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w09 = (stage2_modmul_group[1]) ? tw_xy_w09_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w09 = (stage2_modmul_group[2]) ? tw_xy_w09_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w09 = (stage2_modmul_group[3]) ? tw_xy_w09_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w10 = (stage2_modmul_group[0]) ? tw_xy_w10_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w10 = (stage2_modmul_group[1]) ? tw_xy_w10_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w10 = (stage2_modmul_group[2]) ? tw_xy_w10_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w10 = (stage2_modmul_group[3]) ? tw_xy_w10_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w11 = (stage2_modmul_group[0]) ? tw_xy_w11_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w11 = (stage2_modmul_group[1]) ? tw_xy_w11_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w11 = (stage2_modmul_group[2]) ? tw_xy_w11_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w11 = (stage2_modmul_group[3]) ? tw_xy_w11_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w12 = (stage2_modmul_group[0]) ? tw_xy_w12_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w12 = (stage2_modmul_group[1]) ? tw_xy_w12_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w12 = (stage2_modmul_group[2]) ? tw_xy_w12_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w12 = (stage2_modmul_group[3]) ? tw_xy_w12_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w13 = (stage2_modmul_group[0]) ? tw_xy_w13_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w13 = (stage2_modmul_group[1]) ? tw_xy_w13_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w13 = (stage2_modmul_group[2]) ? tw_xy_w13_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w13 = (stage2_modmul_group[3]) ? tw_xy_w13_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w14 = (stage2_modmul_group[0]) ? tw_xy_w14_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w14 = (stage2_modmul_group[1]) ? tw_xy_w14_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w14 = (stage2_modmul_group[2]) ? tw_xy_w14_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w14 = (stage2_modmul_group[3]) ? tw_xy_w14_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w15 = (stage2_modmul_group[0]) ? tw_xy_w15_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w15 = (stage2_modmul_group[1]) ? tw_xy_w15_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w15 = (stage2_modmul_group[2]) ? tw_xy_w15_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w15 = (stage2_modmul_group[3]) ? tw_xy_w15_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w16 = (stage2_modmul_group[0]) ? tw_xy_w16_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w16 = (stage2_modmul_group[1]) ? tw_xy_w16_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w16 = (stage2_modmul_group[2]) ? tw_xy_w16_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w16 = (stage2_modmul_group[3]) ? tw_xy_w16_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w17 = (stage2_modmul_group[0]) ? tw_xy_w17_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w17 = (stage2_modmul_group[1]) ? tw_xy_w17_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w17 = (stage2_modmul_group[2]) ? tw_xy_w17_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w17 = (stage2_modmul_group[3]) ? tw_xy_w17_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w18 = (stage2_modmul_group[0]) ? tw_xy_w18_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w18 = (stage2_modmul_group[1]) ? tw_xy_w18_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w18 = (stage2_modmul_group[2]) ? tw_xy_w18_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w18 = (stage2_modmul_group[3]) ? tw_xy_w18_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w19 = (stage2_modmul_group[0]) ? tw_xy_w19_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w19 = (stage2_modmul_group[1]) ? tw_xy_w19_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w19 = (stage2_modmul_group[2]) ? tw_xy_w19_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w19 = (stage2_modmul_group[3]) ? tw_xy_w19_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w20 = (stage2_modmul_group[0]) ? tw_xy_w20_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w20 = (stage2_modmul_group[1]) ? tw_xy_w20_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w20 = (stage2_modmul_group[2]) ? tw_xy_w20_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w20 = (stage2_modmul_group[3]) ? tw_xy_w20_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w21 = (stage2_modmul_group[0]) ? tw_xy_w21_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w21 = (stage2_modmul_group[1]) ? tw_xy_w21_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w21 = (stage2_modmul_group[2]) ? tw_xy_w21_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w21 = (stage2_modmul_group[3]) ? tw_xy_w21_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w22 = (stage2_modmul_group[0]) ? tw_xy_w22_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w22 = (stage2_modmul_group[1]) ? tw_xy_w22_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w22 = (stage2_modmul_group[2]) ? tw_xy_w22_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w22 = (stage2_modmul_group[3]) ? tw_xy_w22_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w23 = (stage2_modmul_group[0]) ? tw_xy_w23_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w23 = (stage2_modmul_group[1]) ? tw_xy_w23_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w23 = (stage2_modmul_group[2]) ? tw_xy_w23_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w23 = (stage2_modmul_group[3]) ? tw_xy_w23_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w24 = (stage2_modmul_group[0]) ? tw_xy_w24_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w24 = (stage2_modmul_group[1]) ? tw_xy_w24_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w24 = (stage2_modmul_group[2]) ? tw_xy_w24_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w24 = (stage2_modmul_group[3]) ? tw_xy_w24_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w25 = (stage2_modmul_group[0]) ? tw_xy_w25_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w25 = (stage2_modmul_group[1]) ? tw_xy_w25_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w25 = (stage2_modmul_group[2]) ? tw_xy_w25_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w25 = (stage2_modmul_group[3]) ? tw_xy_w25_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w26 = (stage2_modmul_group[0]) ? tw_xy_w26_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w26 = (stage2_modmul_group[1]) ? tw_xy_w26_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w26 = (stage2_modmul_group[2]) ? tw_xy_w26_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w26 = (stage2_modmul_group[3]) ? tw_xy_w26_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w27 = (stage2_modmul_group[0]) ? tw_xy_w27_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w27 = (stage2_modmul_group[1]) ? tw_xy_w27_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w27 = (stage2_modmul_group[2]) ? tw_xy_w27_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w27 = (stage2_modmul_group[3]) ? tw_xy_w27_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w28 = (stage2_modmul_group[0]) ? tw_xy_w28_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w28 = (stage2_modmul_group[1]) ? tw_xy_w28_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w28 = (stage2_modmul_group[2]) ? tw_xy_w28_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w28 = (stage2_modmul_group[3]) ? tw_xy_w28_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w29 = (stage2_modmul_group[0]) ? tw_xy_w29_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w29 = (stage2_modmul_group[1]) ? tw_xy_w29_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w29 = (stage2_modmul_group[2]) ? tw_xy_w29_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w29 = (stage2_modmul_group[3]) ? tw_xy_w29_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w30 = (stage2_modmul_group[0]) ? tw_xy_w30_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w30 = (stage2_modmul_group[1]) ? tw_xy_w30_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w30 = (stage2_modmul_group[2]) ? tw_xy_w30_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w30 = (stage2_modmul_group[3]) ? tw_xy_w30_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w31 = (stage2_modmul_group[0]) ? tw_xy_w31_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w31 = (stage2_modmul_group[1]) ? tw_xy_w31_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w31 = (stage2_modmul_group[2]) ? tw_xy_w31_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w31 = (stage2_modmul_group[3]) ? tw_xy_w31_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w32 = (stage2_modmul_group[0]) ? tw_xy_w32_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w32 = (stage2_modmul_group[1]) ? tw_xy_w32_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w32 = (stage2_modmul_group[2]) ? tw_xy_w32_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w32 = (stage2_modmul_group[3]) ? tw_xy_w32_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w33 = (stage2_modmul_group[0]) ? tw_xy_w33_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w33 = (stage2_modmul_group[1]) ? tw_xy_w33_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w33 = (stage2_modmul_group[2]) ? tw_xy_w33_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w33 = (stage2_modmul_group[3]) ? tw_xy_w33_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w34 = (stage2_modmul_group[0]) ? tw_xy_w34_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w34 = (stage2_modmul_group[1]) ? tw_xy_w34_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w34 = (stage2_modmul_group[2]) ? tw_xy_w34_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w34 = (stage2_modmul_group[3]) ? tw_xy_w34_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w35 = (stage2_modmul_group[0]) ? tw_xy_w35_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w35 = (stage2_modmul_group[1]) ? tw_xy_w35_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w35 = (stage2_modmul_group[2]) ? tw_xy_w35_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w35 = (stage2_modmul_group[3]) ? tw_xy_w35_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w36 = (stage2_modmul_group[0]) ? tw_xy_w36_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w36 = (stage2_modmul_group[1]) ? tw_xy_w36_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w36 = (stage2_modmul_group[2]) ? tw_xy_w36_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w36 = (stage2_modmul_group[3]) ? tw_xy_w36_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w37 = (stage2_modmul_group[0]) ? tw_xy_w37_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w37 = (stage2_modmul_group[1]) ? tw_xy_w37_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w37 = (stage2_modmul_group[2]) ? tw_xy_w37_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w37 = (stage2_modmul_group[3]) ? tw_xy_w37_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w38 = (stage2_modmul_group[0]) ? tw_xy_w38_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w38 = (stage2_modmul_group[1]) ? tw_xy_w38_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w38 = (stage2_modmul_group[2]) ? tw_xy_w38_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w38 = (stage2_modmul_group[3]) ? tw_xy_w38_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w39 = (stage2_modmul_group[0]) ? tw_xy_w39_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w39 = (stage2_modmul_group[1]) ? tw_xy_w39_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w39 = (stage2_modmul_group[2]) ? tw_xy_w39_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w39 = (stage2_modmul_group[3]) ? tw_xy_w39_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w40 = (stage2_modmul_group[0]) ? tw_xy_w40_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w40 = (stage2_modmul_group[1]) ? tw_xy_w40_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w40 = (stage2_modmul_group[2]) ? tw_xy_w40_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w40 = (stage2_modmul_group[3]) ? tw_xy_w40_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w41 = (stage2_modmul_group[0]) ? tw_xy_w41_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w41 = (stage2_modmul_group[1]) ? tw_xy_w41_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w41 = (stage2_modmul_group[2]) ? tw_xy_w41_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w41 = (stage2_modmul_group[3]) ? tw_xy_w41_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w42 = (stage2_modmul_group[0]) ? tw_xy_w42_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w42 = (stage2_modmul_group[1]) ? tw_xy_w42_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w42 = (stage2_modmul_group[2]) ? tw_xy_w42_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w42 = (stage2_modmul_group[3]) ? tw_xy_w42_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w43 = (stage2_modmul_group[0]) ? tw_xy_w43_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w43 = (stage2_modmul_group[1]) ? tw_xy_w43_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w43 = (stage2_modmul_group[2]) ? tw_xy_w43_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w43 = (stage2_modmul_group[3]) ? tw_xy_w43_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w44 = (stage2_modmul_group[0]) ? tw_xy_w44_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w44 = (stage2_modmul_group[1]) ? tw_xy_w44_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w44 = (stage2_modmul_group[2]) ? tw_xy_w44_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w44 = (stage2_modmul_group[3]) ? tw_xy_w44_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w45 = (stage2_modmul_group[0]) ? tw_xy_w45_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w45 = (stage2_modmul_group[1]) ? tw_xy_w45_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w45 = (stage2_modmul_group[2]) ? tw_xy_w45_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w45 = (stage2_modmul_group[3]) ? tw_xy_w45_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w46 = (stage2_modmul_group[0]) ? tw_xy_w46_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w46 = (stage2_modmul_group[1]) ? tw_xy_w46_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w46 = (stage2_modmul_group[2]) ? tw_xy_w46_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w46 = (stage2_modmul_group[3]) ? tw_xy_w46_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w47 = (stage2_modmul_group[0]) ? tw_xy_w47_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w47 = (stage2_modmul_group[1]) ? tw_xy_w47_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w47 = (stage2_modmul_group[2]) ? tw_xy_w47_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w47 = (stage2_modmul_group[3]) ? tw_xy_w47_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w48 = (stage2_modmul_group[0]) ? tw_xy_w48_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w48 = (stage2_modmul_group[1]) ? tw_xy_w48_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w48 = (stage2_modmul_group[2]) ? tw_xy_w48_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w48 = (stage2_modmul_group[3]) ? tw_xy_w48_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w49 = (stage2_modmul_group[0]) ? tw_xy_w49_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w49 = (stage2_modmul_group[1]) ? tw_xy_w49_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w49 = (stage2_modmul_group[2]) ? tw_xy_w49_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w49 = (stage2_modmul_group[3]) ? tw_xy_w49_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w50 = (stage2_modmul_group[0]) ? tw_xy_w50_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w50 = (stage2_modmul_group[1]) ? tw_xy_w50_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w50 = (stage2_modmul_group[2]) ? tw_xy_w50_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w50 = (stage2_modmul_group[3]) ? tw_xy_w50_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w51 = (stage2_modmul_group[0]) ? tw_xy_w51_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w51 = (stage2_modmul_group[1]) ? tw_xy_w51_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w51 = (stage2_modmul_group[2]) ? tw_xy_w51_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w51 = (stage2_modmul_group[3]) ? tw_xy_w51_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w52 = (stage2_modmul_group[0]) ? tw_xy_w52_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w52 = (stage2_modmul_group[1]) ? tw_xy_w52_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w52 = (stage2_modmul_group[2]) ? tw_xy_w52_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w52 = (stage2_modmul_group[3]) ? tw_xy_w52_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w53 = (stage2_modmul_group[0]) ? tw_xy_w53_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w53 = (stage2_modmul_group[1]) ? tw_xy_w53_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w53 = (stage2_modmul_group[2]) ? tw_xy_w53_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w53 = (stage2_modmul_group[3]) ? tw_xy_w53_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w54 = (stage2_modmul_group[0]) ? tw_xy_w54_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w54 = (stage2_modmul_group[1]) ? tw_xy_w54_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w54 = (stage2_modmul_group[2]) ? tw_xy_w54_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w54 = (stage2_modmul_group[3]) ? tw_xy_w54_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w55 = (stage2_modmul_group[0]) ? tw_xy_w55_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w55 = (stage2_modmul_group[1]) ? tw_xy_w55_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w55 = (stage2_modmul_group[2]) ? tw_xy_w55_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w55 = (stage2_modmul_group[3]) ? tw_xy_w55_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w56 = (stage2_modmul_group[0]) ? tw_xy_w56_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w56 = (stage2_modmul_group[1]) ? tw_xy_w56_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w56 = (stage2_modmul_group[2]) ? tw_xy_w56_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w56 = (stage2_modmul_group[3]) ? tw_xy_w56_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w57 = (stage2_modmul_group[0]) ? tw_xy_w57_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w57 = (stage2_modmul_group[1]) ? tw_xy_w57_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w57 = (stage2_modmul_group[2]) ? tw_xy_w57_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w57 = (stage2_modmul_group[3]) ? tw_xy_w57_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w58 = (stage2_modmul_group[0]) ? tw_xy_w58_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w58 = (stage2_modmul_group[1]) ? tw_xy_w58_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w58 = (stage2_modmul_group[2]) ? tw_xy_w58_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w58 = (stage2_modmul_group[3]) ? tw_xy_w58_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w59 = (stage2_modmul_group[0]) ? tw_xy_w59_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w59 = (stage2_modmul_group[1]) ? tw_xy_w59_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w59 = (stage2_modmul_group[2]) ? tw_xy_w59_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w59 = (stage2_modmul_group[3]) ? tw_xy_w59_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w60 = (stage2_modmul_group[0]) ? tw_xy_w60_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w60 = (stage2_modmul_group[1]) ? tw_xy_w60_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w60 = (stage2_modmul_group[2]) ? tw_xy_w60_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w60 = (stage2_modmul_group[3]) ? tw_xy_w60_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w61 = (stage2_modmul_group[0]) ? tw_xy_w61_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w61 = (stage2_modmul_group[1]) ? tw_xy_w61_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w61 = (stage2_modmul_group[2]) ? tw_xy_w61_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w61 = (stage2_modmul_group[3]) ? tw_xy_w61_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w62 = (stage2_modmul_group[0]) ? tw_xy_w62_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w62 = (stage2_modmul_group[1]) ? tw_xy_w62_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w62 = (stage2_modmul_group[2]) ? tw_xy_w62_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w62 = (stage2_modmul_group[3]) ? tw_xy_w62_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w63 = (stage2_modmul_group[0]) ? tw_xy_w63_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w63 = (stage2_modmul_group[1]) ? tw_xy_w63_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w63 = (stage2_modmul_group[2]) ? tw_xy_w63_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w63 = (stage2_modmul_group[3]) ? tw_xy_w63_eighthpower : {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w64 = (stage2_modmul_group[0]) ? tw_xy_w64_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w64 = (stage2_modmul_group[1]) ? tw_xy_w64_square_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w64 = (stage2_modmul_group[2]) ? tw_xy_w64_fourthpower_final : {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w64 = (stage2_modmul_group[3]) ? tw_xy_w64_eighthpower : {{(`DW-1){1'b0}}, 1'b1};




SC_mod_mul mod_mul_1_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w01),.y_mul_in(tmp1_tw_xy_w01),.z_mul_out(mid01_tw_xy_w01));
SC_mod_mul mod_mul_1_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w01),.y_mul_in(tmp3_tw_xy_w01),.z_mul_out(mid23_tw_xy_w01));
SC_mod_mul mod_mul_1_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w01),.y_mul_in(mid23_tw_xy_w01),.z_mul_out(tw_modmul_w1));
SC_mod_mul mod_mul_2_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w02),.y_mul_in(tmp1_tw_xy_w02),.z_mul_out(mid01_tw_xy_w02));
SC_mod_mul mod_mul_2_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w02),.y_mul_in(tmp3_tw_xy_w02),.z_mul_out(mid23_tw_xy_w02));
SC_mod_mul mod_mul_2_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w02),.y_mul_in(mid23_tw_xy_w02),.z_mul_out(tw_modmul_w2));
SC_mod_mul mod_mul_3_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w03),.y_mul_in(tmp1_tw_xy_w03),.z_mul_out(mid01_tw_xy_w03));
SC_mod_mul mod_mul_3_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w03),.y_mul_in(tmp3_tw_xy_w03),.z_mul_out(mid23_tw_xy_w03));
SC_mod_mul mod_mul_3_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w03),.y_mul_in(mid23_tw_xy_w03),.z_mul_out(tw_modmul_w3));
SC_mod_mul mod_mul_4_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w04),.y_mul_in(tmp1_tw_xy_w04),.z_mul_out(mid01_tw_xy_w04));
SC_mod_mul mod_mul_4_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w04),.y_mul_in(tmp3_tw_xy_w04),.z_mul_out(mid23_tw_xy_w04));
SC_mod_mul mod_mul_4_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w04),.y_mul_in(mid23_tw_xy_w04),.z_mul_out(tw_modmul_w4));
SC_mod_mul mod_mul_5_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w05),.y_mul_in(tmp1_tw_xy_w05),.z_mul_out(mid01_tw_xy_w05));
SC_mod_mul mod_mul_5_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w05),.y_mul_in(tmp3_tw_xy_w05),.z_mul_out(mid23_tw_xy_w05));
SC_mod_mul mod_mul_5_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w05),.y_mul_in(mid23_tw_xy_w05),.z_mul_out(tw_modmul_w5));
SC_mod_mul mod_mul_6_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w06),.y_mul_in(tmp1_tw_xy_w06),.z_mul_out(mid01_tw_xy_w06));
SC_mod_mul mod_mul_6_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w06),.y_mul_in(tmp3_tw_xy_w06),.z_mul_out(mid23_tw_xy_w06));
SC_mod_mul mod_mul_6_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w06),.y_mul_in(mid23_tw_xy_w06),.z_mul_out(tw_modmul_w6));
SC_mod_mul mod_mul_7_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w07),.y_mul_in(tmp1_tw_xy_w07),.z_mul_out(mid01_tw_xy_w07));
SC_mod_mul mod_mul_7_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w07),.y_mul_in(tmp3_tw_xy_w07),.z_mul_out(mid23_tw_xy_w07));
SC_mod_mul mod_mul_7_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w07),.y_mul_in(mid23_tw_xy_w07),.z_mul_out(tw_modmul_w7));
SC_mod_mul mod_mul_8_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w08),.y_mul_in(tmp1_tw_xy_w08),.z_mul_out(mid01_tw_xy_w08));
SC_mod_mul mod_mul_8_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w08),.y_mul_in(tmp3_tw_xy_w08),.z_mul_out(mid23_tw_xy_w08));
SC_mod_mul mod_mul_8_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w08),.y_mul_in(mid23_tw_xy_w08),.z_mul_out(tw_modmul_w8));
SC_mod_mul mod_mul_9_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w09),.y_mul_in(tmp1_tw_xy_w09),.z_mul_out(mid01_tw_xy_w09));
SC_mod_mul mod_mul_9_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w09),.y_mul_in(tmp3_tw_xy_w09),.z_mul_out(mid23_tw_xy_w09));
SC_mod_mul mod_mul_9_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w09),.y_mul_in(mid23_tw_xy_w09),.z_mul_out(tw_modmul_w9));
SC_mod_mul mod_mul_10_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w10),.y_mul_in(tmp1_tw_xy_w10),.z_mul_out(mid01_tw_xy_w10));
SC_mod_mul mod_mul_10_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w10),.y_mul_in(tmp3_tw_xy_w10),.z_mul_out(mid23_tw_xy_w10));
SC_mod_mul mod_mul_10_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w10),.y_mul_in(mid23_tw_xy_w10),.z_mul_out(tw_modmul_w10));
SC_mod_mul mod_mul_11_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w11),.y_mul_in(tmp1_tw_xy_w11),.z_mul_out(mid01_tw_xy_w11));
SC_mod_mul mod_mul_11_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w11),.y_mul_in(tmp3_tw_xy_w11),.z_mul_out(mid23_tw_xy_w11));
SC_mod_mul mod_mul_11_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w11),.y_mul_in(mid23_tw_xy_w11),.z_mul_out(tw_modmul_w11));
SC_mod_mul mod_mul_12_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w12),.y_mul_in(tmp1_tw_xy_w12),.z_mul_out(mid01_tw_xy_w12));
SC_mod_mul mod_mul_12_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w12),.y_mul_in(tmp3_tw_xy_w12),.z_mul_out(mid23_tw_xy_w12));
SC_mod_mul mod_mul_12_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w12),.y_mul_in(mid23_tw_xy_w12),.z_mul_out(tw_modmul_w12));
SC_mod_mul mod_mul_13_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w13),.y_mul_in(tmp1_tw_xy_w13),.z_mul_out(mid01_tw_xy_w13));
SC_mod_mul mod_mul_13_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w13),.y_mul_in(tmp3_tw_xy_w13),.z_mul_out(mid23_tw_xy_w13));
SC_mod_mul mod_mul_13_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w13),.y_mul_in(mid23_tw_xy_w13),.z_mul_out(tw_modmul_w13));
SC_mod_mul mod_mul_14_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w14),.y_mul_in(tmp1_tw_xy_w14),.z_mul_out(mid01_tw_xy_w14));
SC_mod_mul mod_mul_14_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w14),.y_mul_in(tmp3_tw_xy_w14),.z_mul_out(mid23_tw_xy_w14));
SC_mod_mul mod_mul_14_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w14),.y_mul_in(mid23_tw_xy_w14),.z_mul_out(tw_modmul_w14));
SC_mod_mul mod_mul_15_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w15),.y_mul_in(tmp1_tw_xy_w15),.z_mul_out(mid01_tw_xy_w15));
SC_mod_mul mod_mul_15_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w15),.y_mul_in(tmp3_tw_xy_w15),.z_mul_out(mid23_tw_xy_w15));
SC_mod_mul mod_mul_15_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w15),.y_mul_in(mid23_tw_xy_w15),.z_mul_out(tw_modmul_w15));
SC_mod_mul mod_mul_16_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w16),.y_mul_in(tmp1_tw_xy_w16),.z_mul_out(mid01_tw_xy_w16));
SC_mod_mul mod_mul_16_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w16),.y_mul_in(tmp3_tw_xy_w16),.z_mul_out(mid23_tw_xy_w16));
SC_mod_mul mod_mul_16_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w16),.y_mul_in(mid23_tw_xy_w16),.z_mul_out(tw_modmul_w16));
SC_mod_mul mod_mul_17_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w17),.y_mul_in(tmp1_tw_xy_w17),.z_mul_out(mid01_tw_xy_w17));
SC_mod_mul mod_mul_17_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w17),.y_mul_in(tmp3_tw_xy_w17),.z_mul_out(mid23_tw_xy_w17));
SC_mod_mul mod_mul_17_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w17),.y_mul_in(mid23_tw_xy_w17),.z_mul_out(tw_modmul_w17));
SC_mod_mul mod_mul_18_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w18),.y_mul_in(tmp1_tw_xy_w18),.z_mul_out(mid01_tw_xy_w18));
SC_mod_mul mod_mul_18_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w18),.y_mul_in(tmp3_tw_xy_w18),.z_mul_out(mid23_tw_xy_w18));
SC_mod_mul mod_mul_18_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w18),.y_mul_in(mid23_tw_xy_w18),.z_mul_out(tw_modmul_w18));
SC_mod_mul mod_mul_19_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w19),.y_mul_in(tmp1_tw_xy_w19),.z_mul_out(mid01_tw_xy_w19));
SC_mod_mul mod_mul_19_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w19),.y_mul_in(tmp3_tw_xy_w19),.z_mul_out(mid23_tw_xy_w19));
SC_mod_mul mod_mul_19_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w19),.y_mul_in(mid23_tw_xy_w19),.z_mul_out(tw_modmul_w19));
SC_mod_mul mod_mul_20_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w20),.y_mul_in(tmp1_tw_xy_w20),.z_mul_out(mid01_tw_xy_w20));
SC_mod_mul mod_mul_20_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w20),.y_mul_in(tmp3_tw_xy_w20),.z_mul_out(mid23_tw_xy_w20));
SC_mod_mul mod_mul_20_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w20),.y_mul_in(mid23_tw_xy_w20),.z_mul_out(tw_modmul_w20));
SC_mod_mul mod_mul_21_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w21),.y_mul_in(tmp1_tw_xy_w21),.z_mul_out(mid01_tw_xy_w21));
SC_mod_mul mod_mul_21_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w21),.y_mul_in(tmp3_tw_xy_w21),.z_mul_out(mid23_tw_xy_w21));
SC_mod_mul mod_mul_21_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w21),.y_mul_in(mid23_tw_xy_w21),.z_mul_out(tw_modmul_w21));
SC_mod_mul mod_mul_22_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w22),.y_mul_in(tmp1_tw_xy_w22),.z_mul_out(mid01_tw_xy_w22));
SC_mod_mul mod_mul_22_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w22),.y_mul_in(tmp3_tw_xy_w22),.z_mul_out(mid23_tw_xy_w22));
SC_mod_mul mod_mul_22_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w22),.y_mul_in(mid23_tw_xy_w22),.z_mul_out(tw_modmul_w22));
SC_mod_mul mod_mul_23_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w23),.y_mul_in(tmp1_tw_xy_w23),.z_mul_out(mid01_tw_xy_w23));
SC_mod_mul mod_mul_23_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w23),.y_mul_in(tmp3_tw_xy_w23),.z_mul_out(mid23_tw_xy_w23));
SC_mod_mul mod_mul_23_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w23),.y_mul_in(mid23_tw_xy_w23),.z_mul_out(tw_modmul_w23));
SC_mod_mul mod_mul_24_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w24),.y_mul_in(tmp1_tw_xy_w24),.z_mul_out(mid01_tw_xy_w24));
SC_mod_mul mod_mul_24_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w24),.y_mul_in(tmp3_tw_xy_w24),.z_mul_out(mid23_tw_xy_w24));
SC_mod_mul mod_mul_24_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w24),.y_mul_in(mid23_tw_xy_w24),.z_mul_out(tw_modmul_w24));
SC_mod_mul mod_mul_25_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w25),.y_mul_in(tmp1_tw_xy_w25),.z_mul_out(mid01_tw_xy_w25));
SC_mod_mul mod_mul_25_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w25),.y_mul_in(tmp3_tw_xy_w25),.z_mul_out(mid23_tw_xy_w25));
SC_mod_mul mod_mul_25_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w25),.y_mul_in(mid23_tw_xy_w25),.z_mul_out(tw_modmul_w25));
SC_mod_mul mod_mul_26_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w26),.y_mul_in(tmp1_tw_xy_w26),.z_mul_out(mid01_tw_xy_w26));
SC_mod_mul mod_mul_26_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w26),.y_mul_in(tmp3_tw_xy_w26),.z_mul_out(mid23_tw_xy_w26));
SC_mod_mul mod_mul_26_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w26),.y_mul_in(mid23_tw_xy_w26),.z_mul_out(tw_modmul_w26));
SC_mod_mul mod_mul_27_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w27),.y_mul_in(tmp1_tw_xy_w27),.z_mul_out(mid01_tw_xy_w27));
SC_mod_mul mod_mul_27_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w27),.y_mul_in(tmp3_tw_xy_w27),.z_mul_out(mid23_tw_xy_w27));
SC_mod_mul mod_mul_27_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w27),.y_mul_in(mid23_tw_xy_w27),.z_mul_out(tw_modmul_w27));
SC_mod_mul mod_mul_28_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w28),.y_mul_in(tmp1_tw_xy_w28),.z_mul_out(mid01_tw_xy_w28));
SC_mod_mul mod_mul_28_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w28),.y_mul_in(tmp3_tw_xy_w28),.z_mul_out(mid23_tw_xy_w28));
SC_mod_mul mod_mul_28_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w28),.y_mul_in(mid23_tw_xy_w28),.z_mul_out(tw_modmul_w28));
SC_mod_mul mod_mul_29_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w29),.y_mul_in(tmp1_tw_xy_w29),.z_mul_out(mid01_tw_xy_w29));
SC_mod_mul mod_mul_29_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w29),.y_mul_in(tmp3_tw_xy_w29),.z_mul_out(mid23_tw_xy_w29));
SC_mod_mul mod_mul_29_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w29),.y_mul_in(mid23_tw_xy_w29),.z_mul_out(tw_modmul_w29));
SC_mod_mul mod_mul_30_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w30),.y_mul_in(tmp1_tw_xy_w30),.z_mul_out(mid01_tw_xy_w30));
SC_mod_mul mod_mul_30_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w30),.y_mul_in(tmp3_tw_xy_w30),.z_mul_out(mid23_tw_xy_w30));
SC_mod_mul mod_mul_30_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w30),.y_mul_in(mid23_tw_xy_w30),.z_mul_out(tw_modmul_w30));
SC_mod_mul mod_mul_31_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w31),.y_mul_in(tmp1_tw_xy_w31),.z_mul_out(mid01_tw_xy_w31));
SC_mod_mul mod_mul_31_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w31),.y_mul_in(tmp3_tw_xy_w31),.z_mul_out(mid23_tw_xy_w31));
SC_mod_mul mod_mul_31_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w31),.y_mul_in(mid23_tw_xy_w31),.z_mul_out(tw_modmul_w31));
SC_mod_mul mod_mul_32_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w32),.y_mul_in(tmp1_tw_xy_w32),.z_mul_out(mid01_tw_xy_w32));
SC_mod_mul mod_mul_32_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w32),.y_mul_in(tmp3_tw_xy_w32),.z_mul_out(mid23_tw_xy_w32));
SC_mod_mul mod_mul_32_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w32),.y_mul_in(mid23_tw_xy_w32),.z_mul_out(tw_modmul_w32));
SC_mod_mul mod_mul_33_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w33),.y_mul_in(tmp1_tw_xy_w33),.z_mul_out(mid01_tw_xy_w33));
SC_mod_mul mod_mul_33_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w33),.y_mul_in(tmp3_tw_xy_w33),.z_mul_out(mid23_tw_xy_w33));
SC_mod_mul mod_mul_33_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w33),.y_mul_in(mid23_tw_xy_w33),.z_mul_out(tw_modmul_w33));
SC_mod_mul mod_mul_34_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w34),.y_mul_in(tmp1_tw_xy_w34),.z_mul_out(mid01_tw_xy_w34));
SC_mod_mul mod_mul_34_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w34),.y_mul_in(tmp3_tw_xy_w34),.z_mul_out(mid23_tw_xy_w34));
SC_mod_mul mod_mul_34_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w34),.y_mul_in(mid23_tw_xy_w34),.z_mul_out(tw_modmul_w34));
SC_mod_mul mod_mul_35_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w35),.y_mul_in(tmp1_tw_xy_w35),.z_mul_out(mid01_tw_xy_w35));
SC_mod_mul mod_mul_35_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w35),.y_mul_in(tmp3_tw_xy_w35),.z_mul_out(mid23_tw_xy_w35));
SC_mod_mul mod_mul_35_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w35),.y_mul_in(mid23_tw_xy_w35),.z_mul_out(tw_modmul_w35));
SC_mod_mul mod_mul_36_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w36),.y_mul_in(tmp1_tw_xy_w36),.z_mul_out(mid01_tw_xy_w36));
SC_mod_mul mod_mul_36_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w36),.y_mul_in(tmp3_tw_xy_w36),.z_mul_out(mid23_tw_xy_w36));
SC_mod_mul mod_mul_36_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w36),.y_mul_in(mid23_tw_xy_w36),.z_mul_out(tw_modmul_w36));
SC_mod_mul mod_mul_37_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w37),.y_mul_in(tmp1_tw_xy_w37),.z_mul_out(mid01_tw_xy_w37));
SC_mod_mul mod_mul_37_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w37),.y_mul_in(tmp3_tw_xy_w37),.z_mul_out(mid23_tw_xy_w37));
SC_mod_mul mod_mul_37_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w37),.y_mul_in(mid23_tw_xy_w37),.z_mul_out(tw_modmul_w37));
SC_mod_mul mod_mul_38_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w38),.y_mul_in(tmp1_tw_xy_w38),.z_mul_out(mid01_tw_xy_w38));
SC_mod_mul mod_mul_38_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w38),.y_mul_in(tmp3_tw_xy_w38),.z_mul_out(mid23_tw_xy_w38));
SC_mod_mul mod_mul_38_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w38),.y_mul_in(mid23_tw_xy_w38),.z_mul_out(tw_modmul_w38));
SC_mod_mul mod_mul_39_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w39),.y_mul_in(tmp1_tw_xy_w39),.z_mul_out(mid01_tw_xy_w39));
SC_mod_mul mod_mul_39_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w39),.y_mul_in(tmp3_tw_xy_w39),.z_mul_out(mid23_tw_xy_w39));
SC_mod_mul mod_mul_39_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w39),.y_mul_in(mid23_tw_xy_w39),.z_mul_out(tw_modmul_w39));
SC_mod_mul mod_mul_40_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w40),.y_mul_in(tmp1_tw_xy_w40),.z_mul_out(mid01_tw_xy_w40));
SC_mod_mul mod_mul_40_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w40),.y_mul_in(tmp3_tw_xy_w40),.z_mul_out(mid23_tw_xy_w40));
SC_mod_mul mod_mul_40_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w40),.y_mul_in(mid23_tw_xy_w40),.z_mul_out(tw_modmul_w40));
SC_mod_mul mod_mul_41_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w41),.y_mul_in(tmp1_tw_xy_w41),.z_mul_out(mid01_tw_xy_w41));
SC_mod_mul mod_mul_41_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w41),.y_mul_in(tmp3_tw_xy_w41),.z_mul_out(mid23_tw_xy_w41));
SC_mod_mul mod_mul_41_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w41),.y_mul_in(mid23_tw_xy_w41),.z_mul_out(tw_modmul_w41));
SC_mod_mul mod_mul_42_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w42),.y_mul_in(tmp1_tw_xy_w42),.z_mul_out(mid01_tw_xy_w42));
SC_mod_mul mod_mul_42_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w42),.y_mul_in(tmp3_tw_xy_w42),.z_mul_out(mid23_tw_xy_w42));
SC_mod_mul mod_mul_42_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w42),.y_mul_in(mid23_tw_xy_w42),.z_mul_out(tw_modmul_w42));
SC_mod_mul mod_mul_43_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w43),.y_mul_in(tmp1_tw_xy_w43),.z_mul_out(mid01_tw_xy_w43));
SC_mod_mul mod_mul_43_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w43),.y_mul_in(tmp3_tw_xy_w43),.z_mul_out(mid23_tw_xy_w43));
SC_mod_mul mod_mul_43_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w43),.y_mul_in(mid23_tw_xy_w43),.z_mul_out(tw_modmul_w43));
SC_mod_mul mod_mul_44_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w44),.y_mul_in(tmp1_tw_xy_w44),.z_mul_out(mid01_tw_xy_w44));
SC_mod_mul mod_mul_44_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w44),.y_mul_in(tmp3_tw_xy_w44),.z_mul_out(mid23_tw_xy_w44));
SC_mod_mul mod_mul_44_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w44),.y_mul_in(mid23_tw_xy_w44),.z_mul_out(tw_modmul_w44));
SC_mod_mul mod_mul_45_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w45),.y_mul_in(tmp1_tw_xy_w45),.z_mul_out(mid01_tw_xy_w45));
SC_mod_mul mod_mul_45_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w45),.y_mul_in(tmp3_tw_xy_w45),.z_mul_out(mid23_tw_xy_w45));
SC_mod_mul mod_mul_45_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w45),.y_mul_in(mid23_tw_xy_w45),.z_mul_out(tw_modmul_w45));
SC_mod_mul mod_mul_46_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w46),.y_mul_in(tmp1_tw_xy_w46),.z_mul_out(mid01_tw_xy_w46));
SC_mod_mul mod_mul_46_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w46),.y_mul_in(tmp3_tw_xy_w46),.z_mul_out(mid23_tw_xy_w46));
SC_mod_mul mod_mul_46_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w46),.y_mul_in(mid23_tw_xy_w46),.z_mul_out(tw_modmul_w46));
SC_mod_mul mod_mul_47_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w47),.y_mul_in(tmp1_tw_xy_w47),.z_mul_out(mid01_tw_xy_w47));
SC_mod_mul mod_mul_47_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w47),.y_mul_in(tmp3_tw_xy_w47),.z_mul_out(mid23_tw_xy_w47));
SC_mod_mul mod_mul_47_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w47),.y_mul_in(mid23_tw_xy_w47),.z_mul_out(tw_modmul_w47));
SC_mod_mul mod_mul_48_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w48),.y_mul_in(tmp1_tw_xy_w48),.z_mul_out(mid01_tw_xy_w48));
SC_mod_mul mod_mul_48_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w48),.y_mul_in(tmp3_tw_xy_w48),.z_mul_out(mid23_tw_xy_w48));
SC_mod_mul mod_mul_48_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w48),.y_mul_in(mid23_tw_xy_w48),.z_mul_out(tw_modmul_w48));
SC_mod_mul mod_mul_49_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w49),.y_mul_in(tmp1_tw_xy_w49),.z_mul_out(mid01_tw_xy_w49));
SC_mod_mul mod_mul_49_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w49),.y_mul_in(tmp3_tw_xy_w49),.z_mul_out(mid23_tw_xy_w49));
SC_mod_mul mod_mul_49_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w49),.y_mul_in(mid23_tw_xy_w49),.z_mul_out(tw_modmul_w49));
SC_mod_mul mod_mul_50_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w50),.y_mul_in(tmp1_tw_xy_w50),.z_mul_out(mid01_tw_xy_w50));
SC_mod_mul mod_mul_50_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w50),.y_mul_in(tmp3_tw_xy_w50),.z_mul_out(mid23_tw_xy_w50));
SC_mod_mul mod_mul_50_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w50),.y_mul_in(mid23_tw_xy_w50),.z_mul_out(tw_modmul_w50));
SC_mod_mul mod_mul_51_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w51),.y_mul_in(tmp1_tw_xy_w51),.z_mul_out(mid01_tw_xy_w51));
SC_mod_mul mod_mul_51_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w51),.y_mul_in(tmp3_tw_xy_w51),.z_mul_out(mid23_tw_xy_w51));
SC_mod_mul mod_mul_51_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w51),.y_mul_in(mid23_tw_xy_w51),.z_mul_out(tw_modmul_w51));
SC_mod_mul mod_mul_52_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w52),.y_mul_in(tmp1_tw_xy_w52),.z_mul_out(mid01_tw_xy_w52));
SC_mod_mul mod_mul_52_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w52),.y_mul_in(tmp3_tw_xy_w52),.z_mul_out(mid23_tw_xy_w52));
SC_mod_mul mod_mul_52_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w52),.y_mul_in(mid23_tw_xy_w52),.z_mul_out(tw_modmul_w52));
SC_mod_mul mod_mul_53_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w53),.y_mul_in(tmp1_tw_xy_w53),.z_mul_out(mid01_tw_xy_w53));
SC_mod_mul mod_mul_53_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w53),.y_mul_in(tmp3_tw_xy_w53),.z_mul_out(mid23_tw_xy_w53));
SC_mod_mul mod_mul_53_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w53),.y_mul_in(mid23_tw_xy_w53),.z_mul_out(tw_modmul_w53));
SC_mod_mul mod_mul_54_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w54),.y_mul_in(tmp1_tw_xy_w54),.z_mul_out(mid01_tw_xy_w54));
SC_mod_mul mod_mul_54_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w54),.y_mul_in(tmp3_tw_xy_w54),.z_mul_out(mid23_tw_xy_w54));
SC_mod_mul mod_mul_54_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w54),.y_mul_in(mid23_tw_xy_w54),.z_mul_out(tw_modmul_w54));
SC_mod_mul mod_mul_55_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w55),.y_mul_in(tmp1_tw_xy_w55),.z_mul_out(mid01_tw_xy_w55));
SC_mod_mul mod_mul_55_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w55),.y_mul_in(tmp3_tw_xy_w55),.z_mul_out(mid23_tw_xy_w55));
SC_mod_mul mod_mul_55_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w55),.y_mul_in(mid23_tw_xy_w55),.z_mul_out(tw_modmul_w55));
SC_mod_mul mod_mul_56_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w56),.y_mul_in(tmp1_tw_xy_w56),.z_mul_out(mid01_tw_xy_w56));
SC_mod_mul mod_mul_56_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w56),.y_mul_in(tmp3_tw_xy_w56),.z_mul_out(mid23_tw_xy_w56));
SC_mod_mul mod_mul_56_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w56),.y_mul_in(mid23_tw_xy_w56),.z_mul_out(tw_modmul_w56));
SC_mod_mul mod_mul_57_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w57),.y_mul_in(tmp1_tw_xy_w57),.z_mul_out(mid01_tw_xy_w57));
SC_mod_mul mod_mul_57_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w57),.y_mul_in(tmp3_tw_xy_w57),.z_mul_out(mid23_tw_xy_w57));
SC_mod_mul mod_mul_57_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w57),.y_mul_in(mid23_tw_xy_w57),.z_mul_out(tw_modmul_w57));
SC_mod_mul mod_mul_58_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w58),.y_mul_in(tmp1_tw_xy_w58),.z_mul_out(mid01_tw_xy_w58));
SC_mod_mul mod_mul_58_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w58),.y_mul_in(tmp3_tw_xy_w58),.z_mul_out(mid23_tw_xy_w58));
SC_mod_mul mod_mul_58_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w58),.y_mul_in(mid23_tw_xy_w58),.z_mul_out(tw_modmul_w58));
SC_mod_mul mod_mul_59_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w59),.y_mul_in(tmp1_tw_xy_w59),.z_mul_out(mid01_tw_xy_w59));
SC_mod_mul mod_mul_59_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w59),.y_mul_in(tmp3_tw_xy_w59),.z_mul_out(mid23_tw_xy_w59));
SC_mod_mul mod_mul_59_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w59),.y_mul_in(mid23_tw_xy_w59),.z_mul_out(tw_modmul_w59));
SC_mod_mul mod_mul_60_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w60),.y_mul_in(tmp1_tw_xy_w60),.z_mul_out(mid01_tw_xy_w60));
SC_mod_mul mod_mul_60_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w60),.y_mul_in(tmp3_tw_xy_w60),.z_mul_out(mid23_tw_xy_w60));
SC_mod_mul mod_mul_60_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w60),.y_mul_in(mid23_tw_xy_w60),.z_mul_out(tw_modmul_w60));
SC_mod_mul mod_mul_61_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w61),.y_mul_in(tmp1_tw_xy_w61),.z_mul_out(mid01_tw_xy_w61));
SC_mod_mul mod_mul_61_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w61),.y_mul_in(tmp3_tw_xy_w61),.z_mul_out(mid23_tw_xy_w61));
SC_mod_mul mod_mul_61_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w61),.y_mul_in(mid23_tw_xy_w61),.z_mul_out(tw_modmul_w61));
SC_mod_mul mod_mul_62_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w62),.y_mul_in(tmp1_tw_xy_w62),.z_mul_out(mid01_tw_xy_w62));
SC_mod_mul mod_mul_62_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w62),.y_mul_in(tmp3_tw_xy_w62),.z_mul_out(mid23_tw_xy_w62));
SC_mod_mul mod_mul_62_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w62),.y_mul_in(mid23_tw_xy_w62),.z_mul_out(tw_modmul_w62));
SC_mod_mul mod_mul_63_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w63),.y_mul_in(tmp1_tw_xy_w63),.z_mul_out(mid01_tw_xy_w63));
SC_mod_mul mod_mul_63_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w63),.y_mul_in(tmp3_tw_xy_w63),.z_mul_out(mid23_tw_xy_w63));
SC_mod_mul mod_mul_63_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w63),.y_mul_in(mid23_tw_xy_w63),.z_mul_out(tw_modmul_w63));
SC_mod_mul mod_mul_64_mid01(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp0_tw_xy_w64),.y_mul_in(tmp1_tw_xy_w64),.z_mul_out(mid01_tw_xy_w64));
SC_mod_mul mod_mul_64_mid23(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tmp2_tw_xy_w64),.y_mul_in(tmp3_tw_xy_w64),.z_mul_out(mid23_tw_xy_w64));
SC_mod_mul mod_mul_64_final(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(mid01_tw_xy_w64),.y_mul_in(mid23_tw_xy_w64),.z_mul_out(tw_modmul_w64));









endmodule
