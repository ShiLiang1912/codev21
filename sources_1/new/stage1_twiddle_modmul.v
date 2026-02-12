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

module stage1_twiddle_modmul(
input wire  clk,
input wire rstn,
input wire enable,
input wire [2:0] sel,
input wire [2:0] parallel,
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

output wire step_done,
output wire step_done_backup
    );
	
wire vld;	
assign vld=enable;


reg [4:0] stage1_modmul_cnt_65536;
always@(posedge clk or negedge rstn)begin
    if(!rstn)
    stage1_modmul_cnt_65536<=3'b0;
    else if(enable)begin
    stage1_modmul_cnt_65536<=stage1_modmul_cnt_65536+1'b1;
    end
    else begin
    stage1_modmul_cnt_65536<=3'b0;
    end
    end  


reg [5:0] stage1_modmul_cnt_2048;
always@(posedge clk or negedge rstn)begin
    if(!rstn)
    stage1_modmul_cnt_2048<=6'b0;
    else if(enable)begin
    stage1_modmul_cnt_2048<=stage1_modmul_cnt_2048+1'b1;
    end
    else begin
    stage1_modmul_cnt_2048<=6'b0;
    end
    end  	

reg [4:0] stage1_modmul_cnt_1024;
always@(posedge clk or negedge rstn)begin
    if(!rstn)
    stage1_modmul_cnt_1024<=5'b0;
    else if(enable)begin
    stage1_modmul_cnt_1024<=stage1_modmul_cnt_1024+1'b1;
    end
    else begin
    stage1_modmul_cnt_1024<=5'b0;
    end
    end  



wire [`DW-1:0] tw_y;
wire [`DW-1:0] tw_y_square;
wire [`DW-1:0] tw_y_fourthpower;
wire [`DW-1:0] tw_y_eighthpower;
wire [`DW-1:0] tw_y_sixteenththpower;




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

    end
end

//assign step_done = step_done_r23; // 鍙牴鎹渶姹備慨鏀硅緭鍑哄欢杩熺骇
//assign step_done = step_done_r26; // 鍙?

//assign step_done_backup = step_done_r23; // 鍙?

//assign step_done = step_done_r14; // 鍙?

//assign step_done_backup = step_done_r11; // 鍙?


//65536de
//assign step_done = step_done_r31; // 鍙?

//2048de
//assign step_done = step_done_r31; // 鍙?
//assign step_done_backup = step_done_r29; // 鍙?
assign step_done = step_done_r13; // 鍙?
assign step_done_backup = step_done_r11; // 鍙?

////1024de
//assign step_done = step_done_r13; // 鍙?
//assign step_done_backup = step_done_r11; // 鍙?


wire [`DW*5-1:0] stage1_tw_y_rd_data;
wire [`DW*5-1:0] stage1_tw_y_rd_data_64;
wire [`DW*5-1:0] stage1_tw_y_rd_data_32;

wire [5:0]stage1_rom_tw_y_addr_64;

//assign stage1_rom_tw_y_addr=stage1_modmul_cnt_65536*8+parallel;

assign stage1_rom_tw_y_addr_64=(sel[0]) ? (stage1_modmul_cnt_65536*2+parallel) :stage1_modmul_cnt_2048;


wire [4:0]stage1_rom_tw_y_addr_32;
//assign stage1_rom_tw_y_addr_32=stage1_modmul_cnt_1024*8+parallel;
assign stage1_rom_tw_y_addr_32=stage1_modmul_cnt_1024;
//wire stage1_rom_tw_y_addr;
//assign stage1_rom_tw_y_addr=1'b0;



////65536=32*64*16*2   NTT/INTT   DATA_WIDTH_36

//single_port_ram #(
//    .DATA_WIDTH(180),
//    .DATA_DEPTH(64)
//) stage1_ram_tw_y_w5x36_d64 (
//    .clka(clk),
//    .ena(enable&sel[1]),
//    .wea(1'b0),   // 运行时只读
//    .addra(stage1_rom_tw_y_addr_64),
//    .dina(180'd0),
//    .douta(stage1_tw_y_rd_data_64)
//);
//////65536=32*64*16*2   NTT/INTT   DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(225),
//    .DATA_DEPTH(64)
//) stage1_ram_tw_y_w5x45_d64 (
//    .clka(clk),
//    .ena(enable&sel[1]),
//    .wea(1'b0),   // 运行时只读
//    .addra(stage1_rom_tw_y_addr_64),
//    .dina(225'd0),
//    .douta(stage1_tw_y_rd_data_64)
//);

//////2048=32*64 NTT/INTT  DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(180),
    .DATA_DEPTH(64)
) stage1_ram_tw_y_w5x36_d64 (
    .clka(clk),
    .ena(enable&sel[1]),
    .wea(1'b0),   // 运行时只读
    .addra(stage1_rom_tw_y_addr_64),
    .dina(180'd0),
    .douta(stage1_tw_y_rd_data_64)
);

////1024=32*32 NTT/INTT

single_port_ram #(
    .DATA_WIDTH(150),
    .DATA_DEPTH(32)
) stage1_ram_tw_y_w5x30_d32 (
    .clka(clk),
    .ena(enable&~sel[1]),
    .wea(1'b0),   // 运行时只读
    .addra(stage1_rom_tw_y_addr_32),
    .dina(150'd0),
    .douta(stage1_tw_y_rd_data_32)
);





//assign stage1_tw_y_rd_data = stage1_tw_y_rd_data_64 ;
assign stage1_tw_y_rd_data = (sel[1]) ? stage1_tw_y_rd_data_64 : stage1_tw_y_rd_data_32;

assign {tw_y, tw_y_square, tw_y_fourthpower, tw_y_eighthpower, tw_y_sixteenththpower}= stage1_tw_y_rd_data;





///*
///*
wire [`DW-1:0] tmp0_tw_xy_w01;
wire [`DW-1:0] tmp1_tw_xy_w01;
wire [`DW-1:0] tmp2_tw_xy_w01;
wire [`DW-1:0] tmp3_tw_xy_w01;
wire [`DW-1:0] tmp4_tw_xy_w01;

wire [`DW-1:0] tmp0_tw_xy_w02;
wire [`DW-1:0] tmp1_tw_xy_w02;
wire [`DW-1:0] tmp2_tw_xy_w02;
wire [`DW-1:0] tmp3_tw_xy_w02;
wire [`DW-1:0] tmp4_tw_xy_w02;

wire [`DW-1:0] tmp0_tw_xy_w03;
wire [`DW-1:0] tmp1_tw_xy_w03;
wire [`DW-1:0] tmp2_tw_xy_w03;
wire [`DW-1:0] tmp3_tw_xy_w03;
wire [`DW-1:0] tmp4_tw_xy_w03;

wire [`DW-1:0] tmp0_tw_xy_w04;
wire [`DW-1:0] tmp1_tw_xy_w04;
wire [`DW-1:0] tmp2_tw_xy_w04;
wire [`DW-1:0] tmp3_tw_xy_w04;
wire [`DW-1:0] tmp4_tw_xy_w04;

wire [`DW-1:0] tmp0_tw_xy_w05;
wire [`DW-1:0] tmp1_tw_xy_w05;
wire [`DW-1:0] tmp2_tw_xy_w05;
wire [`DW-1:0] tmp3_tw_xy_w05;
wire [`DW-1:0] tmp4_tw_xy_w05;

wire [`DW-1:0] tmp0_tw_xy_w06;
wire [`DW-1:0] tmp1_tw_xy_w06;
wire [`DW-1:0] tmp2_tw_xy_w06;
wire [`DW-1:0] tmp3_tw_xy_w06;
wire [`DW-1:0] tmp4_tw_xy_w06;

wire [`DW-1:0] tmp0_tw_xy_w07;
wire [`DW-1:0] tmp1_tw_xy_w07;
wire [`DW-1:0] tmp2_tw_xy_w07;
wire [`DW-1:0] tmp3_tw_xy_w07;
wire [`DW-1:0] tmp4_tw_xy_w07;

wire [`DW-1:0] tmp0_tw_xy_w08;
wire [`DW-1:0] tmp1_tw_xy_w08;
wire [`DW-1:0] tmp2_tw_xy_w08;
wire [`DW-1:0] tmp3_tw_xy_w08;
wire [`DW-1:0] tmp4_tw_xy_w08;

wire [`DW-1:0] tmp0_tw_xy_w09;
wire [`DW-1:0] tmp1_tw_xy_w09;
wire [`DW-1:0] tmp2_tw_xy_w09;
wire [`DW-1:0] tmp3_tw_xy_w09;
wire [`DW-1:0] tmp4_tw_xy_w09;

wire [`DW-1:0] tmp0_tw_xy_w10;
wire [`DW-1:0] tmp1_tw_xy_w10;
wire [`DW-1:0] tmp2_tw_xy_w10;
wire [`DW-1:0] tmp3_tw_xy_w10;
wire [`DW-1:0] tmp4_tw_xy_w10;

wire [`DW-1:0] tmp0_tw_xy_w11;
wire [`DW-1:0] tmp1_tw_xy_w11;
wire [`DW-1:0] tmp2_tw_xy_w11;
wire [`DW-1:0] tmp3_tw_xy_w11;
wire [`DW-1:0] tmp4_tw_xy_w11;

wire [`DW-1:0] tmp0_tw_xy_w12;
wire [`DW-1:0] tmp1_tw_xy_w12;
wire [`DW-1:0] tmp2_tw_xy_w12;
wire [`DW-1:0] tmp3_tw_xy_w12;
wire [`DW-1:0] tmp4_tw_xy_w12;

wire [`DW-1:0] tmp0_tw_xy_w13;
wire [`DW-1:0] tmp1_tw_xy_w13;
wire [`DW-1:0] tmp2_tw_xy_w13;
wire [`DW-1:0] tmp3_tw_xy_w13;
wire [`DW-1:0] tmp4_tw_xy_w13;

wire [`DW-1:0] tmp0_tw_xy_w14;
wire [`DW-1:0] tmp1_tw_xy_w14;
wire [`DW-1:0] tmp2_tw_xy_w14;
wire [`DW-1:0] tmp3_tw_xy_w14;
wire [`DW-1:0] tmp4_tw_xy_w14;

wire [`DW-1:0] tmp0_tw_xy_w15;
wire [`DW-1:0] tmp1_tw_xy_w15;
wire [`DW-1:0] tmp2_tw_xy_w15;
wire [`DW-1:0] tmp3_tw_xy_w15;
wire [`DW-1:0] tmp4_tw_xy_w15;

wire [`DW-1:0] tmp0_tw_xy_w16;
wire [`DW-1:0] tmp1_tw_xy_w16;
wire [`DW-1:0] tmp2_tw_xy_w16;
wire [`DW-1:0] tmp3_tw_xy_w16;
wire [`DW-1:0] tmp4_tw_xy_w16;

wire [`DW-1:0] tmp0_tw_xy_w17;
wire [`DW-1:0] tmp1_tw_xy_w17;
wire [`DW-1:0] tmp2_tw_xy_w17;
wire [`DW-1:0] tmp3_tw_xy_w17;
wire [`DW-1:0] tmp4_tw_xy_w17;

wire [`DW-1:0] tmp0_tw_xy_w18;
wire [`DW-1:0] tmp1_tw_xy_w18;
wire [`DW-1:0] tmp2_tw_xy_w18;
wire [`DW-1:0] tmp3_tw_xy_w18;
wire [`DW-1:0] tmp4_tw_xy_w18;

wire [`DW-1:0] tmp0_tw_xy_w19;
wire [`DW-1:0] tmp1_tw_xy_w19;
wire [`DW-1:0] tmp2_tw_xy_w19;
wire [`DW-1:0] tmp3_tw_xy_w19;
wire [`DW-1:0] tmp4_tw_xy_w19;

wire [`DW-1:0] tmp0_tw_xy_w20;
wire [`DW-1:0] tmp1_tw_xy_w20;
wire [`DW-1:0] tmp2_tw_xy_w20;
wire [`DW-1:0] tmp3_tw_xy_w20;
wire [`DW-1:0] tmp4_tw_xy_w20;

wire [`DW-1:0] tmp0_tw_xy_w21;
wire [`DW-1:0] tmp1_tw_xy_w21;
wire [`DW-1:0] tmp2_tw_xy_w21;
wire [`DW-1:0] tmp3_tw_xy_w21;
wire [`DW-1:0] tmp4_tw_xy_w21;

wire [`DW-1:0] tmp0_tw_xy_w22;
wire [`DW-1:0] tmp1_tw_xy_w22;
wire [`DW-1:0] tmp2_tw_xy_w22;
wire [`DW-1:0] tmp3_tw_xy_w22;
wire [`DW-1:0] tmp4_tw_xy_w22;

wire [`DW-1:0] tmp0_tw_xy_w23;
wire [`DW-1:0] tmp1_tw_xy_w23;
wire [`DW-1:0] tmp2_tw_xy_w23;
wire [`DW-1:0] tmp3_tw_xy_w23;
wire [`DW-1:0] tmp4_tw_xy_w23;

wire [`DW-1:0] tmp0_tw_xy_w24;
wire [`DW-1:0] tmp1_tw_xy_w24;
wire [`DW-1:0] tmp2_tw_xy_w24;
wire [`DW-1:0] tmp3_tw_xy_w24;
wire [`DW-1:0] tmp4_tw_xy_w24;

wire [`DW-1:0] tmp0_tw_xy_w25;
wire [`DW-1:0] tmp1_tw_xy_w25;
wire [`DW-1:0] tmp2_tw_xy_w25;
wire [`DW-1:0] tmp3_tw_xy_w25;
wire [`DW-1:0] tmp4_tw_xy_w25;

wire [`DW-1:0] tmp0_tw_xy_w26;
wire [`DW-1:0] tmp1_tw_xy_w26;
wire [`DW-1:0] tmp2_tw_xy_w26;
wire [`DW-1:0] tmp3_tw_xy_w26;
wire [`DW-1:0] tmp4_tw_xy_w26;

wire [`DW-1:0] tmp0_tw_xy_w27;
wire [`DW-1:0] tmp1_tw_xy_w27;
wire [`DW-1:0] tmp2_tw_xy_w27;
wire [`DW-1:0] tmp3_tw_xy_w27;
wire [`DW-1:0] tmp4_tw_xy_w27;

wire [`DW-1:0] tmp0_tw_xy_w28;
wire [`DW-1:0] tmp1_tw_xy_w28;
wire [`DW-1:0] tmp2_tw_xy_w28;
wire [`DW-1:0] tmp3_tw_xy_w28;
wire [`DW-1:0] tmp4_tw_xy_w28;

wire [`DW-1:0] tmp0_tw_xy_w29;
wire [`DW-1:0] tmp1_tw_xy_w29;
wire [`DW-1:0] tmp2_tw_xy_w29;
wire [`DW-1:0] tmp3_tw_xy_w29;
wire [`DW-1:0] tmp4_tw_xy_w29;

wire [`DW-1:0] tmp0_tw_xy_w30;
wire [`DW-1:0] tmp1_tw_xy_w30;
wire [`DW-1:0] tmp2_tw_xy_w30;
wire [`DW-1:0] tmp3_tw_xy_w30;
wire [`DW-1:0] tmp4_tw_xy_w30;

wire [`DW-1:0] tmp0_tw_xy_w31;
wire [`DW-1:0] tmp1_tw_xy_w31;
wire [`DW-1:0] tmp2_tw_xy_w31;
wire [`DW-1:0] tmp3_tw_xy_w31;
wire [`DW-1:0] tmp4_tw_xy_w31;

wire [`DW-1:0] tmp0_tw_xy_w32;
wire [`DW-1:0] tmp1_tw_xy_w32;
wire [`DW-1:0] tmp2_tw_xy_w32;
wire [`DW-1:0] tmp3_tw_xy_w32;
wire [`DW-1:0] tmp4_tw_xy_w32;

assign tmp0_tw_xy_w01 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w01 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w01 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w01 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w01 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w02 = tw_y ;
assign tmp1_tw_xy_w02 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w02 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w02 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w02 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w03 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w03 = tw_y_square ;
assign tmp2_tw_xy_w03 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w03 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w03 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w04 = tw_y ;
assign tmp1_tw_xy_w04 = tw_y_square ;
assign tmp2_tw_xy_w04 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w04 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w04 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w05 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w05 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w05 = tw_y_fourthpower ;
assign tmp3_tw_xy_w05 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w05 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w06 = tw_y ;
assign tmp1_tw_xy_w06 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w06 = tw_y_fourthpower ;
assign tmp3_tw_xy_w06 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w06 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w07 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w07 = tw_y_square ;
assign tmp2_tw_xy_w07 = tw_y_fourthpower ;
assign tmp3_tw_xy_w07 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w07 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w08 = tw_y ;
assign tmp1_tw_xy_w08 = tw_y_square ;
assign tmp2_tw_xy_w08 = tw_y_fourthpower ;
assign tmp3_tw_xy_w08 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w08 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w09 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w09 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w09 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w09 = tw_y_eighthpower ;
assign tmp4_tw_xy_w09 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w10 = tw_y ;
assign tmp1_tw_xy_w10 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w10 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w10 = tw_y_eighthpower ;
assign tmp4_tw_xy_w10 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w11 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w11 = tw_y_square ;
assign tmp2_tw_xy_w11 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w11 = tw_y_eighthpower ;
assign tmp4_tw_xy_w11 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w12 = tw_y ;
assign tmp1_tw_xy_w12 = tw_y_square ;
assign tmp2_tw_xy_w12 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w12 = tw_y_eighthpower ;
assign tmp4_tw_xy_w12 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w13 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w13 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w13 = tw_y_fourthpower ;
assign tmp3_tw_xy_w13 = tw_y_eighthpower ;
assign tmp4_tw_xy_w13 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w14 = tw_y ;
assign tmp1_tw_xy_w14 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w14 = tw_y_fourthpower ;
assign tmp3_tw_xy_w14 = tw_y_eighthpower ;
assign tmp4_tw_xy_w14 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w15 =  (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w15 = tw_y_square ;
assign tmp2_tw_xy_w15 = tw_y_fourthpower ;
assign tmp3_tw_xy_w15 = tw_y_eighthpower ;
assign tmp4_tw_xy_w15 = {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w16 = tw_y ;
assign tmp1_tw_xy_w16 = tw_y_square ;
assign tmp2_tw_xy_w16 = tw_y_fourthpower ;
assign tmp3_tw_xy_w16 = tw_y_eighthpower ;
assign tmp4_tw_xy_w16 =  {{(`DW-1){1'b0}}, 1'b1};

assign tmp0_tw_xy_w17 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w17 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w17 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w17 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w17 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w18 = tw_y ;
assign tmp1_tw_xy_w18 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w18 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w18 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w18 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w19 =  (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w19 = tw_y_square ;
assign tmp2_tw_xy_w19 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w19 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w19 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w20 = tw_y ;
assign tmp1_tw_xy_w20 = tw_y_square ;
assign tmp2_tw_xy_w20 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w20 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w20 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w21 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w21 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w21 = tw_y_fourthpower ;
assign tmp3_tw_xy_w21 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w21 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w22 = tw_y ;
assign tmp1_tw_xy_w22 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w22 = tw_y_fourthpower ;
assign tmp3_tw_xy_w22 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w22 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w23 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w23 = tw_y_square ;
assign tmp2_tw_xy_w23 = tw_y_fourthpower ;
assign tmp3_tw_xy_w23 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w23 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w24 = tw_y ;
assign tmp1_tw_xy_w24 = tw_y_square ;
assign tmp2_tw_xy_w24 = tw_y_fourthpower ;
assign tmp3_tw_xy_w24 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp4_tw_xy_w24 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w25 =  (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w25 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w25 =  {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w25 = tw_y_eighthpower ;
assign tmp4_tw_xy_w25 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w26 = tw_y ;
assign tmp1_tw_xy_w26 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w26 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w26 = tw_y_eighthpower ;
assign tmp4_tw_xy_w26 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w27 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w27 = tw_y_square ;
assign tmp2_tw_xy_w27 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w27 = tw_y_eighthpower ;
assign tmp4_tw_xy_w27 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w28 = tw_y ;
assign tmp1_tw_xy_w28 = tw_y_square ;
assign tmp2_tw_xy_w28 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp3_tw_xy_w28 = tw_y_eighthpower ;
assign tmp4_tw_xy_w28 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w29 = (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w29 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w29 = tw_y_fourthpower ;
assign tmp3_tw_xy_w29 = tw_y_eighthpower ;
assign tmp4_tw_xy_w29 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w30 = tw_y ;
assign tmp1_tw_xy_w30 = {{(`DW-1){1'b0}}, 1'b1};
assign tmp2_tw_xy_w30 = tw_y_fourthpower ;
assign tmp3_tw_xy_w30 = tw_y_eighthpower ;
assign tmp4_tw_xy_w30 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w31 =  (sel[2]) ? `N_inv : {{(`DW-1){1'b0}}, 1'b1};
assign tmp1_tw_xy_w31 = tw_y_square ;
assign tmp2_tw_xy_w31 = tw_y_fourthpower ;
assign tmp3_tw_xy_w31 = tw_y_eighthpower ;
assign tmp4_tw_xy_w31 = tw_y_sixteenththpower;

assign tmp0_tw_xy_w32 = tw_y ;
assign tmp1_tw_xy_w32 = tw_y_square;
assign tmp2_tw_xy_w32 = tw_y_fourthpower ;
assign tmp3_tw_xy_w32 = tw_y_eighthpower ;
assign tmp4_tw_xy_w32 = tw_y_sixteenththpower;





/*
wire [`DW-1:0] tmp4_tw_xy_w01_final;
wire [`DW-1:0] tmp4_tw_xy_w02_final;
wire [`DW-1:0] tmp4_tw_xy_w03_final;
wire [`DW-1:0] tmp4_tw_xy_w04_final;
wire [`DW-1:0] tmp4_tw_xy_w05_final;
wire [`DW-1:0] tmp4_tw_xy_w06_final;
wire [`DW-1:0] tmp4_tw_xy_w07_final;
wire [`DW-1:0] tmp4_tw_xy_w08_final;
wire [`DW-1:0] tmp4_tw_xy_w09_final;
wire [`DW-1:0] tmp4_tw_xy_w10_final;
wire [`DW-1:0] tmp4_tw_xy_w11_final;
wire [`DW-1:0] tmp4_tw_xy_w12_final;
wire [`DW-1:0] tmp4_tw_xy_w13_final;
wire [`DW-1:0] tmp4_tw_xy_w14_final;
wire [`DW-1:0] tmp4_tw_xy_w15_final;
wire [`DW-1:0] tmp4_tw_xy_w16_final;
wire [`DW-1:0] tmp4_tw_xy_w17_final;
wire [`DW-1:0] tmp4_tw_xy_w18_final;
wire [`DW-1:0] tmp4_tw_xy_w19_final;
wire [`DW-1:0] tmp4_tw_xy_w20_final;
wire [`DW-1:0] tmp4_tw_xy_w21_final;
wire [`DW-1:0] tmp4_tw_xy_w22_final;
wire [`DW-1:0] tmp4_tw_xy_w23_final;
wire [`DW-1:0] tmp4_tw_xy_w24_final;
wire [`DW-1:0] tmp4_tw_xy_w25_final;
wire [`DW-1:0] tmp4_tw_xy_w26_final;
wire [`DW-1:0] tmp4_tw_xy_w27_final;
wire [`DW-1:0] tmp4_tw_xy_w28_final;
wire [`DW-1:0] tmp4_tw_xy_w29_final;
wire [`DW-1:0] tmp4_tw_xy_w30_final;
wire [`DW-1:0] tmp4_tw_xy_w31_final;
wire [`DW-1:0] tmp4_tw_xy_w32_final;


wire [`DW-1:0] tmp4_tw_xy_w [1:32];

assign tmp4_tw_xy_w[ 1] = tmp4_tw_xy_w01;
assign tmp4_tw_xy_w[ 2] = tmp4_tw_xy_w02;
assign tmp4_tw_xy_w[ 3] = tmp4_tw_xy_w03;
assign tmp4_tw_xy_w[ 4] = tmp4_tw_xy_w04;
assign tmp4_tw_xy_w[ 5] = tmp4_tw_xy_w05;
assign tmp4_tw_xy_w[ 6] = tmp4_tw_xy_w06;
assign tmp4_tw_xy_w[ 7] = tmp4_tw_xy_w07;
assign tmp4_tw_xy_w[ 8] = tmp4_tw_xy_w08;
assign tmp4_tw_xy_w[ 9] = tmp4_tw_xy_w09;
assign tmp4_tw_xy_w[10] = tmp4_tw_xy_w10;
assign tmp4_tw_xy_w[11] = tmp4_tw_xy_w11;
assign tmp4_tw_xy_w[12] = tmp4_tw_xy_w12;
assign tmp4_tw_xy_w[13] = tmp4_tw_xy_w13;
assign tmp4_tw_xy_w[14] = tmp4_tw_xy_w14;
assign tmp4_tw_xy_w[15] = tmp4_tw_xy_w15;
assign tmp4_tw_xy_w[16] = tmp4_tw_xy_w16;
assign tmp4_tw_xy_w[17] = tmp4_tw_xy_w17;
assign tmp4_tw_xy_w[18] = tmp4_tw_xy_w18;
assign tmp4_tw_xy_w[19] = tmp4_tw_xy_w19;
assign tmp4_tw_xy_w[20] = tmp4_tw_xy_w20;
assign tmp4_tw_xy_w[21] = tmp4_tw_xy_w21;
assign tmp4_tw_xy_w[22] = tmp4_tw_xy_w22;
assign tmp4_tw_xy_w[23] = tmp4_tw_xy_w23;
assign tmp4_tw_xy_w[24] = tmp4_tw_xy_w24;
assign tmp4_tw_xy_w[25] = tmp4_tw_xy_w25;
assign tmp4_tw_xy_w[26] = tmp4_tw_xy_w26;
assign tmp4_tw_xy_w[27] = tmp4_tw_xy_w27;
assign tmp4_tw_xy_w[28] = tmp4_tw_xy_w28;
assign tmp4_tw_xy_w[29] = tmp4_tw_xy_w29;
assign tmp4_tw_xy_w[30] = tmp4_tw_xy_w30;
assign tmp4_tw_xy_w[31] = tmp4_tw_xy_w31;
assign tmp4_tw_xy_w[32] = tmp4_tw_xy_w32;


// =====================================================
// tmp4_tw_xy delay line: w[01..32], d[01..20]
// =====================================================
reg [`DW:0] tmp4_tw_xy_dly [1:32][1:20];

integer w_i;
integer d_i;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (w_i = 1; w_i <= 32; w_i = w_i + 1) begin
            for (d_i = 1; d_i <= 20; d_i = d_i + 1) begin
                tmp4_tw_xy_dly[w_i][d_i] <= 36'b0;
            end
        end
    end
    else if (vld) begin
        // shift when vld=1
        // d1 <= in, d2 <= d1, ... d20 <= d19
        for (w_i = 1; w_i <= 32; w_i = w_i + 1) begin
            tmp4_tw_xy_dly[w_i][1] <= tmp4_tw_xy_w[w_i];
            for (d_i = 2; d_i <= 20; d_i = d_i + 1) begin
                tmp4_tw_xy_dly[w_i][d_i] <= tmp4_tw_xy_dly[w_i][d_i-1];
            end
        end
    end

end



assign tmp4_tw_xy_w01_final = tmp4_tw_xy_dly[ 1][20];
assign tmp4_tw_xy_w02_final = tmp4_tw_xy_dly[ 2][20];
assign tmp4_tw_xy_w03_final = tmp4_tw_xy_dly[ 3][20];
assign tmp4_tw_xy_w04_final = tmp4_tw_xy_dly[ 4][20];
assign tmp4_tw_xy_w05_final = tmp4_tw_xy_dly[ 5][20];
assign tmp4_tw_xy_w06_final = tmp4_tw_xy_dly[ 6][20];
assign tmp4_tw_xy_w07_final = tmp4_tw_xy_dly[ 7][20];
assign tmp4_tw_xy_w08_final = tmp4_tw_xy_dly[ 8][20];
assign tmp4_tw_xy_w09_final = tmp4_tw_xy_dly[ 9][20];
assign tmp4_tw_xy_w10_final = tmp4_tw_xy_dly[10][20];
assign tmp4_tw_xy_w11_final = tmp4_tw_xy_dly[11][20];
assign tmp4_tw_xy_w12_final = tmp4_tw_xy_dly[12][20];
assign tmp4_tw_xy_w13_final = tmp4_tw_xy_dly[13][20];
assign tmp4_tw_xy_w14_final = tmp4_tw_xy_dly[14][20];
assign tmp4_tw_xy_w15_final = tmp4_tw_xy_dly[15][20];
assign tmp4_tw_xy_w16_final = tmp4_tw_xy_dly[16][20];
assign tmp4_tw_xy_w17_final = tmp4_tw_xy_dly[17][20];
assign tmp4_tw_xy_w18_final = tmp4_tw_xy_dly[18][20];
assign tmp4_tw_xy_w19_final = tmp4_tw_xy_dly[19][20];
assign tmp4_tw_xy_w20_final = tmp4_tw_xy_dly[20][20];
assign tmp4_tw_xy_w21_final = tmp4_tw_xy_dly[21][20];
assign tmp4_tw_xy_w22_final = tmp4_tw_xy_dly[22][20];
assign tmp4_tw_xy_w23_final = tmp4_tw_xy_dly[23][20];
assign tmp4_tw_xy_w24_final = tmp4_tw_xy_dly[24][20];
assign tmp4_tw_xy_w25_final = tmp4_tw_xy_dly[25][20];
assign tmp4_tw_xy_w26_final = tmp4_tw_xy_dly[26][20];
assign tmp4_tw_xy_w27_final = tmp4_tw_xy_dly[27][20];
assign tmp4_tw_xy_w28_final = tmp4_tw_xy_dly[28][20];
assign tmp4_tw_xy_w29_final = tmp4_tw_xy_dly[29][20];
assign tmp4_tw_xy_w30_final = tmp4_tw_xy_dly[30][20];
assign tmp4_tw_xy_w31_final = tmp4_tw_xy_dly[31][20];
assign tmp4_tw_xy_w32_final = tmp4_tw_xy_dly[32][20];


*/


reg [`DW-1:0] tmp4_tw_xy_w01_d1, tmp4_tw_xy_w01_d2, tmp4_tw_xy_w01_d3, tmp4_tw_xy_w01_d4;
reg [`DW-1:0] tmp4_tw_xy_w01_d5, tmp4_tw_xy_w01_d6, tmp4_tw_xy_w01_d7, tmp4_tw_xy_w01_d8;
wire [`DW-1:0] tmp4_tw_xy_w01_final;

reg [`DW-1:0] tmp4_tw_xy_w02_d1, tmp4_tw_xy_w02_d2, tmp4_tw_xy_w02_d3, tmp4_tw_xy_w02_d4;
reg [`DW-1:0] tmp4_tw_xy_w02_d5, tmp4_tw_xy_w02_d6, tmp4_tw_xy_w02_d7, tmp4_tw_xy_w02_d8;
wire [`DW-1:0] tmp4_tw_xy_w02_final;

reg [`DW-1:0] tmp4_tw_xy_w03_d1, tmp4_tw_xy_w03_d2, tmp4_tw_xy_w03_d3, tmp4_tw_xy_w03_d4;
reg [`DW-1:0] tmp4_tw_xy_w03_d5, tmp4_tw_xy_w03_d6, tmp4_tw_xy_w03_d7, tmp4_tw_xy_w03_d8;
wire [`DW-1:0] tmp4_tw_xy_w03_final;

reg [`DW-1:0] tmp4_tw_xy_w04_d1, tmp4_tw_xy_w04_d2, tmp4_tw_xy_w04_d3, tmp4_tw_xy_w04_d4;
reg [`DW-1:0] tmp4_tw_xy_w04_d5, tmp4_tw_xy_w04_d6, tmp4_tw_xy_w04_d7, tmp4_tw_xy_w04_d8;
wire [`DW-1:0] tmp4_tw_xy_w04_final;

reg [`DW-1:0] tmp4_tw_xy_w05_d1, tmp4_tw_xy_w05_d2, tmp4_tw_xy_w05_d3, tmp4_tw_xy_w05_d4;
reg [`DW-1:0] tmp4_tw_xy_w05_d5, tmp4_tw_xy_w05_d6, tmp4_tw_xy_w05_d7, tmp4_tw_xy_w05_d8;
wire [`DW-1:0] tmp4_tw_xy_w05_final;

reg [`DW-1:0] tmp4_tw_xy_w06_d1, tmp4_tw_xy_w06_d2, tmp4_tw_xy_w06_d3, tmp4_tw_xy_w06_d4;
reg [`DW-1:0] tmp4_tw_xy_w06_d5, tmp4_tw_xy_w06_d6, tmp4_tw_xy_w06_d7, tmp4_tw_xy_w06_d8;
wire [`DW-1:0] tmp4_tw_xy_w06_final;

reg [`DW-1:0] tmp4_tw_xy_w07_d1, tmp4_tw_xy_w07_d2, tmp4_tw_xy_w07_d3, tmp4_tw_xy_w07_d4;
reg [`DW-1:0] tmp4_tw_xy_w07_d5, tmp4_tw_xy_w07_d6, tmp4_tw_xy_w07_d7, tmp4_tw_xy_w07_d8;
wire [`DW-1:0] tmp4_tw_xy_w07_final;

reg [`DW-1:0] tmp4_tw_xy_w08_d1, tmp4_tw_xy_w08_d2, tmp4_tw_xy_w08_d3, tmp4_tw_xy_w08_d4;
reg [`DW-1:0] tmp4_tw_xy_w08_d5, tmp4_tw_xy_w08_d6, tmp4_tw_xy_w08_d7, tmp4_tw_xy_w08_d8;
wire [`DW-1:0] tmp4_tw_xy_w08_final;

reg [`DW-1:0] tmp4_tw_xy_w09_d1, tmp4_tw_xy_w09_d2, tmp4_tw_xy_w09_d3, tmp4_tw_xy_w09_d4;
reg [`DW-1:0] tmp4_tw_xy_w09_d5, tmp4_tw_xy_w09_d6, tmp4_tw_xy_w09_d7, tmp4_tw_xy_w09_d8;
wire [`DW-1:0] tmp4_tw_xy_w09_final;

reg [`DW-1:0] tmp4_tw_xy_w10_d1, tmp4_tw_xy_w10_d2, tmp4_tw_xy_w10_d3, tmp4_tw_xy_w10_d4;
reg [`DW-1:0] tmp4_tw_xy_w10_d5, tmp4_tw_xy_w10_d6, tmp4_tw_xy_w10_d7, tmp4_tw_xy_w10_d8;
wire [`DW-1:0] tmp4_tw_xy_w10_final;

reg [`DW-1:0] tmp4_tw_xy_w11_d1, tmp4_tw_xy_w11_d2, tmp4_tw_xy_w11_d3, tmp4_tw_xy_w11_d4;
reg [`DW-1:0] tmp4_tw_xy_w11_d5, tmp4_tw_xy_w11_d6, tmp4_tw_xy_w11_d7, tmp4_tw_xy_w11_d8;
wire [`DW-1:0] tmp4_tw_xy_w11_final;

reg [`DW-1:0] tmp4_tw_xy_w12_d1, tmp4_tw_xy_w12_d2, tmp4_tw_xy_w12_d3, tmp4_tw_xy_w12_d4;
reg [`DW-1:0] tmp4_tw_xy_w12_d5, tmp4_tw_xy_w12_d6, tmp4_tw_xy_w12_d7, tmp4_tw_xy_w12_d8;
wire [`DW-1:0] tmp4_tw_xy_w12_final;

reg [`DW-1:0] tmp4_tw_xy_w13_d1, tmp4_tw_xy_w13_d2, tmp4_tw_xy_w13_d3, tmp4_tw_xy_w13_d4;
reg [`DW-1:0] tmp4_tw_xy_w13_d5, tmp4_tw_xy_w13_d6, tmp4_tw_xy_w13_d7, tmp4_tw_xy_w13_d8;
wire [`DW-1:0] tmp4_tw_xy_w13_final;

reg [`DW-1:0] tmp4_tw_xy_w14_d1, tmp4_tw_xy_w14_d2, tmp4_tw_xy_w14_d3, tmp4_tw_xy_w14_d4;
reg [`DW-1:0] tmp4_tw_xy_w14_d5, tmp4_tw_xy_w14_d6, tmp4_tw_xy_w14_d7, tmp4_tw_xy_w14_d8;
wire [`DW-1:0] tmp4_tw_xy_w14_final;

reg [`DW-1:0] tmp4_tw_xy_w15_d1, tmp4_tw_xy_w15_d2, tmp4_tw_xy_w15_d3, tmp4_tw_xy_w15_d4;
reg [`DW-1:0] tmp4_tw_xy_w15_d5, tmp4_tw_xy_w15_d6, tmp4_tw_xy_w15_d7, tmp4_tw_xy_w15_d8;
wire [`DW-1:0] tmp4_tw_xy_w15_final;

reg [`DW-1:0] tmp4_tw_xy_w16_d1, tmp4_tw_xy_w16_d2, tmp4_tw_xy_w16_d3, tmp4_tw_xy_w16_d4;
reg [`DW-1:0] tmp4_tw_xy_w16_d5, tmp4_tw_xy_w16_d6, tmp4_tw_xy_w16_d7, tmp4_tw_xy_w16_d8;
wire [`DW-1:0] tmp4_tw_xy_w16_final;

reg [`DW-1:0] tmp4_tw_xy_w17_d1, tmp4_tw_xy_w17_d2, tmp4_tw_xy_w17_d3, tmp4_tw_xy_w17_d4;
reg [`DW-1:0] tmp4_tw_xy_w17_d5, tmp4_tw_xy_w17_d6, tmp4_tw_xy_w17_d7, tmp4_tw_xy_w17_d8;
wire [`DW-1:0] tmp4_tw_xy_w17_final;

reg [`DW-1:0] tmp4_tw_xy_w18_d1, tmp4_tw_xy_w18_d2, tmp4_tw_xy_w18_d3, tmp4_tw_xy_w18_d4;
reg [`DW-1:0] tmp4_tw_xy_w18_d5, tmp4_tw_xy_w18_d6, tmp4_tw_xy_w18_d7, tmp4_tw_xy_w18_d8;
wire [`DW-1:0] tmp4_tw_xy_w18_final;

reg [`DW-1:0] tmp4_tw_xy_w19_d1, tmp4_tw_xy_w19_d2, tmp4_tw_xy_w19_d3, tmp4_tw_xy_w19_d4;
reg [`DW-1:0] tmp4_tw_xy_w19_d5, tmp4_tw_xy_w19_d6, tmp4_tw_xy_w19_d7, tmp4_tw_xy_w19_d8;
wire [`DW-1:0] tmp4_tw_xy_w19_final;

reg [`DW-1:0] tmp4_tw_xy_w20_d1, tmp4_tw_xy_w20_d2, tmp4_tw_xy_w20_d3, tmp4_tw_xy_w20_d4;
reg [`DW-1:0] tmp4_tw_xy_w20_d5, tmp4_tw_xy_w20_d6, tmp4_tw_xy_w20_d7, tmp4_tw_xy_w20_d8;
wire [`DW-1:0] tmp4_tw_xy_w20_final;

reg [`DW-1:0] tmp4_tw_xy_w21_d1, tmp4_tw_xy_w21_d2, tmp4_tw_xy_w21_d3, tmp4_tw_xy_w21_d4;
reg [`DW-1:0] tmp4_tw_xy_w21_d5, tmp4_tw_xy_w21_d6, tmp4_tw_xy_w21_d7, tmp4_tw_xy_w21_d8;
wire [`DW-1:0] tmp4_tw_xy_w21_final;

reg [`DW-1:0] tmp4_tw_xy_w22_d1, tmp4_tw_xy_w22_d2, tmp4_tw_xy_w22_d3, tmp4_tw_xy_w22_d4;
reg [`DW-1:0] tmp4_tw_xy_w22_d5, tmp4_tw_xy_w22_d6, tmp4_tw_xy_w22_d7, tmp4_tw_xy_w22_d8;
wire [`DW-1:0] tmp4_tw_xy_w22_final;

reg [`DW-1:0] tmp4_tw_xy_w23_d1, tmp4_tw_xy_w23_d2, tmp4_tw_xy_w23_d3, tmp4_tw_xy_w23_d4;
reg [`DW-1:0] tmp4_tw_xy_w23_d5, tmp4_tw_xy_w23_d6, tmp4_tw_xy_w23_d7, tmp4_tw_xy_w23_d8;
wire [`DW-1:0] tmp4_tw_xy_w23_final;

reg [`DW-1:0] tmp4_tw_xy_w24_d1, tmp4_tw_xy_w24_d2, tmp4_tw_xy_w24_d3, tmp4_tw_xy_w24_d4;
reg [`DW-1:0] tmp4_tw_xy_w24_d5, tmp4_tw_xy_w24_d6, tmp4_tw_xy_w24_d7, tmp4_tw_xy_w24_d8;
wire [`DW-1:0] tmp4_tw_xy_w24_final;

reg [`DW-1:0] tmp4_tw_xy_w25_d1, tmp4_tw_xy_w25_d2, tmp4_tw_xy_w25_d3, tmp4_tw_xy_w25_d4;
reg [`DW-1:0] tmp4_tw_xy_w25_d5, tmp4_tw_xy_w25_d6, tmp4_tw_xy_w25_d7, tmp4_tw_xy_w25_d8;
wire [`DW-1:0] tmp4_tw_xy_w25_final;

reg [`DW-1:0] tmp4_tw_xy_w26_d1, tmp4_tw_xy_w26_d2, tmp4_tw_xy_w26_d3, tmp4_tw_xy_w26_d4;
reg [`DW-1:0] tmp4_tw_xy_w26_d5, tmp4_tw_xy_w26_d6, tmp4_tw_xy_w26_d7, tmp4_tw_xy_w26_d8;
wire [`DW-1:0] tmp4_tw_xy_w26_final;

reg [`DW-1:0] tmp4_tw_xy_w27_d1, tmp4_tw_xy_w27_d2, tmp4_tw_xy_w27_d3, tmp4_tw_xy_w27_d4;
reg [`DW-1:0] tmp4_tw_xy_w27_d5, tmp4_tw_xy_w27_d6, tmp4_tw_xy_w27_d7, tmp4_tw_xy_w27_d8;
wire [`DW-1:0] tmp4_tw_xy_w27_final;

reg [`DW-1:0] tmp4_tw_xy_w28_d1, tmp4_tw_xy_w28_d2, tmp4_tw_xy_w28_d3, tmp4_tw_xy_w28_d4;
reg [`DW-1:0] tmp4_tw_xy_w28_d5, tmp4_tw_xy_w28_d6, tmp4_tw_xy_w28_d7, tmp4_tw_xy_w28_d8;
wire [`DW-1:0] tmp4_tw_xy_w28_final;

reg [`DW-1:0] tmp4_tw_xy_w29_d1, tmp4_tw_xy_w29_d2, tmp4_tw_xy_w29_d3, tmp4_tw_xy_w29_d4;
reg [`DW-1:0] tmp4_tw_xy_w29_d5, tmp4_tw_xy_w29_d6, tmp4_tw_xy_w29_d7, tmp4_tw_xy_w29_d8;
wire [`DW-1:0] tmp4_tw_xy_w29_final;

reg [`DW-1:0] tmp4_tw_xy_w30_d1, tmp4_tw_xy_w30_d2, tmp4_tw_xy_w30_d3, tmp4_tw_xy_w30_d4;
reg [`DW-1:0] tmp4_tw_xy_w30_d5, tmp4_tw_xy_w30_d6, tmp4_tw_xy_w30_d7, tmp4_tw_xy_w30_d8;
wire [`DW-1:0] tmp4_tw_xy_w30_final;

reg [`DW-1:0] tmp4_tw_xy_w31_d1, tmp4_tw_xy_w31_d2, tmp4_tw_xy_w31_d3, tmp4_tw_xy_w31_d4;
reg [`DW-1:0] tmp4_tw_xy_w31_d5, tmp4_tw_xy_w31_d6, tmp4_tw_xy_w31_d7, tmp4_tw_xy_w31_d8;
wire [`DW-1:0] tmp4_tw_xy_w31_final;

reg [`DW-1:0] tmp4_tw_xy_w32_d1, tmp4_tw_xy_w32_d2, tmp4_tw_xy_w32_d3, tmp4_tw_xy_w32_d4;
reg [`DW-1:0] tmp4_tw_xy_w32_d5, tmp4_tw_xy_w32_d6, tmp4_tw_xy_w32_d7, tmp4_tw_xy_w32_d8;
wire [`DW-1:0] tmp4_tw_xy_w32_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w01_d1 <= 36'b0;
        tmp4_tw_xy_w01_d2 <= 36'b0;
        tmp4_tw_xy_w01_d3 <= 36'b0;
        tmp4_tw_xy_w01_d4 <= 36'b0;
        tmp4_tw_xy_w01_d5 <= 36'b0;
        tmp4_tw_xy_w01_d6 <= 36'b0;
        tmp4_tw_xy_w01_d7 <= 36'b0;
        tmp4_tw_xy_w01_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w01_d1 <= tmp4_tw_xy_w01; 
        tmp4_tw_xy_w01_d2 <= tmp4_tw_xy_w01_d1; 
        tmp4_tw_xy_w01_d3 <= tmp4_tw_xy_w01_d2; 
        tmp4_tw_xy_w01_d4 <= tmp4_tw_xy_w01_d3; 
        tmp4_tw_xy_w01_d5 <= tmp4_tw_xy_w01_d4; 
        tmp4_tw_xy_w01_d6 <= tmp4_tw_xy_w01_d5; 
        tmp4_tw_xy_w01_d7 <= tmp4_tw_xy_w01_d6; 
        tmp4_tw_xy_w01_d8 <= tmp4_tw_xy_w01_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w02_d1 <= 36'b0;
        tmp4_tw_xy_w02_d2 <= 36'b0;
        tmp4_tw_xy_w02_d3 <= 36'b0;
        tmp4_tw_xy_w02_d4 <= 36'b0;
        tmp4_tw_xy_w02_d5 <= 36'b0;
        tmp4_tw_xy_w02_d6 <= 36'b0;
        tmp4_tw_xy_w02_d7 <= 36'b0;
        tmp4_tw_xy_w02_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w02_d1 <= tmp4_tw_xy_w02; 
        tmp4_tw_xy_w02_d2 <= tmp4_tw_xy_w02_d1; 
        tmp4_tw_xy_w02_d3 <= tmp4_tw_xy_w02_d2; 
        tmp4_tw_xy_w02_d4 <= tmp4_tw_xy_w02_d3; 
        tmp4_tw_xy_w02_d5 <= tmp4_tw_xy_w02_d4; 
        tmp4_tw_xy_w02_d6 <= tmp4_tw_xy_w02_d5; 
        tmp4_tw_xy_w02_d7 <= tmp4_tw_xy_w02_d6; 
        tmp4_tw_xy_w02_d8 <= tmp4_tw_xy_w02_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w03_d1 <= 36'b0;
        tmp4_tw_xy_w03_d2 <= 36'b0;
        tmp4_tw_xy_w03_d3 <= 36'b0;
        tmp4_tw_xy_w03_d4 <= 36'b0;
        tmp4_tw_xy_w03_d5 <= 36'b0;
        tmp4_tw_xy_w03_d6 <= 36'b0;
        tmp4_tw_xy_w03_d7 <= 36'b0;
        tmp4_tw_xy_w03_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w03_d1 <= tmp4_tw_xy_w03; 
        tmp4_tw_xy_w03_d2 <= tmp4_tw_xy_w03_d1; 
        tmp4_tw_xy_w03_d3 <= tmp4_tw_xy_w03_d2; 
        tmp4_tw_xy_w03_d4 <= tmp4_tw_xy_w03_d3; 
        tmp4_tw_xy_w03_d5 <= tmp4_tw_xy_w03_d4; 
        tmp4_tw_xy_w03_d6 <= tmp4_tw_xy_w03_d5; 
        tmp4_tw_xy_w03_d7 <= tmp4_tw_xy_w03_d6; 
        tmp4_tw_xy_w03_d8 <= tmp4_tw_xy_w03_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w04_d1 <= 36'b0;
        tmp4_tw_xy_w04_d2 <= 36'b0;
        tmp4_tw_xy_w04_d3 <= 36'b0;
        tmp4_tw_xy_w04_d4 <= 36'b0;
        tmp4_tw_xy_w04_d5 <= 36'b0;
        tmp4_tw_xy_w04_d6 <= 36'b0;
        tmp4_tw_xy_w04_d7 <= 36'b0;
        tmp4_tw_xy_w04_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w04_d1 <= tmp4_tw_xy_w04; 
        tmp4_tw_xy_w04_d2 <= tmp4_tw_xy_w04_d1; 
        tmp4_tw_xy_w04_d3 <= tmp4_tw_xy_w04_d2; 
        tmp4_tw_xy_w04_d4 <= tmp4_tw_xy_w04_d3; 
        tmp4_tw_xy_w04_d5 <= tmp4_tw_xy_w04_d4; 
        tmp4_tw_xy_w04_d6 <= tmp4_tw_xy_w04_d5; 
        tmp4_tw_xy_w04_d7 <= tmp4_tw_xy_w04_d6; 
        tmp4_tw_xy_w04_d8 <= tmp4_tw_xy_w04_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w05_d1 <= 36'b0;
        tmp4_tw_xy_w05_d2 <= 36'b0;
        tmp4_tw_xy_w05_d3 <= 36'b0;
        tmp4_tw_xy_w05_d4 <= 36'b0;
        tmp4_tw_xy_w05_d5 <= 36'b0;
        tmp4_tw_xy_w05_d6 <= 36'b0;
        tmp4_tw_xy_w05_d7 <= 36'b0;
        tmp4_tw_xy_w05_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w05_d1 <= tmp4_tw_xy_w05; 
        tmp4_tw_xy_w05_d2 <= tmp4_tw_xy_w05_d1; 
        tmp4_tw_xy_w05_d3 <= tmp4_tw_xy_w05_d2; 
        tmp4_tw_xy_w05_d4 <= tmp4_tw_xy_w05_d3; 
        tmp4_tw_xy_w05_d5 <= tmp4_tw_xy_w05_d4; 
        tmp4_tw_xy_w05_d6 <= tmp4_tw_xy_w05_d5; 
        tmp4_tw_xy_w05_d7 <= tmp4_tw_xy_w05_d6; 
        tmp4_tw_xy_w05_d8 <= tmp4_tw_xy_w05_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w06_d1 <= 36'b0;
        tmp4_tw_xy_w06_d2 <= 36'b0;
        tmp4_tw_xy_w06_d3 <= 36'b0;
        tmp4_tw_xy_w06_d4 <= 36'b0;
        tmp4_tw_xy_w06_d5 <= 36'b0;
        tmp4_tw_xy_w06_d6 <= 36'b0;
        tmp4_tw_xy_w06_d7 <= 36'b0;
        tmp4_tw_xy_w06_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w06_d1 <= tmp4_tw_xy_w06; 
        tmp4_tw_xy_w06_d2 <= tmp4_tw_xy_w06_d1; 
        tmp4_tw_xy_w06_d3 <= tmp4_tw_xy_w06_d2; 
        tmp4_tw_xy_w06_d4 <= tmp4_tw_xy_w06_d3; 
        tmp4_tw_xy_w06_d5 <= tmp4_tw_xy_w06_d4; 
        tmp4_tw_xy_w06_d6 <= tmp4_tw_xy_w06_d5; 
        tmp4_tw_xy_w06_d7 <= tmp4_tw_xy_w06_d6; 
        tmp4_tw_xy_w06_d8 <= tmp4_tw_xy_w06_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w07_d1 <= 36'b0;
        tmp4_tw_xy_w07_d2 <= 36'b0;
        tmp4_tw_xy_w07_d3 <= 36'b0;
        tmp4_tw_xy_w07_d4 <= 36'b0;
        tmp4_tw_xy_w07_d5 <= 36'b0;
        tmp4_tw_xy_w07_d6 <= 36'b0;
        tmp4_tw_xy_w07_d7 <= 36'b0;
        tmp4_tw_xy_w07_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w07_d1 <= tmp4_tw_xy_w07; 
        tmp4_tw_xy_w07_d2 <= tmp4_tw_xy_w07_d1; 
        tmp4_tw_xy_w07_d3 <= tmp4_tw_xy_w07_d2; 
        tmp4_tw_xy_w07_d4 <= tmp4_tw_xy_w07_d3; 
        tmp4_tw_xy_w07_d5 <= tmp4_tw_xy_w07_d4; 
        tmp4_tw_xy_w07_d6 <= tmp4_tw_xy_w07_d5; 
        tmp4_tw_xy_w07_d7 <= tmp4_tw_xy_w07_d6; 
        tmp4_tw_xy_w07_d8 <= tmp4_tw_xy_w07_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w08_d1 <= 36'b0;
        tmp4_tw_xy_w08_d2 <= 36'b0;
        tmp4_tw_xy_w08_d3 <= 36'b0;
        tmp4_tw_xy_w08_d4 <= 36'b0;
        tmp4_tw_xy_w08_d5 <= 36'b0;
        tmp4_tw_xy_w08_d6 <= 36'b0;
        tmp4_tw_xy_w08_d7 <= 36'b0;
        tmp4_tw_xy_w08_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w08_d1 <= tmp4_tw_xy_w08; 
        tmp4_tw_xy_w08_d2 <= tmp4_tw_xy_w08_d1; 
        tmp4_tw_xy_w08_d3 <= tmp4_tw_xy_w08_d2; 
        tmp4_tw_xy_w08_d4 <= tmp4_tw_xy_w08_d3; 
        tmp4_tw_xy_w08_d5 <= tmp4_tw_xy_w08_d4; 
        tmp4_tw_xy_w08_d6 <= tmp4_tw_xy_w08_d5; 
        tmp4_tw_xy_w08_d7 <= tmp4_tw_xy_w08_d6; 
        tmp4_tw_xy_w08_d8 <= tmp4_tw_xy_w08_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w09_d1 <= 36'b0;
        tmp4_tw_xy_w09_d2 <= 36'b0;
        tmp4_tw_xy_w09_d3 <= 36'b0;
        tmp4_tw_xy_w09_d4 <= 36'b0;
        tmp4_tw_xy_w09_d5 <= 36'b0;
        tmp4_tw_xy_w09_d6 <= 36'b0;
        tmp4_tw_xy_w09_d7 <= 36'b0;
        tmp4_tw_xy_w09_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w09_d1 <= tmp4_tw_xy_w09; 
        tmp4_tw_xy_w09_d2 <= tmp4_tw_xy_w09_d1; 
        tmp4_tw_xy_w09_d3 <= tmp4_tw_xy_w09_d2; 
        tmp4_tw_xy_w09_d4 <= tmp4_tw_xy_w09_d3; 
        tmp4_tw_xy_w09_d5 <= tmp4_tw_xy_w09_d4; 
        tmp4_tw_xy_w09_d6 <= tmp4_tw_xy_w09_d5; 
        tmp4_tw_xy_w09_d7 <= tmp4_tw_xy_w09_d6; 
        tmp4_tw_xy_w09_d8 <= tmp4_tw_xy_w09_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w10_d1 <= 36'b0;
        tmp4_tw_xy_w10_d2 <= 36'b0;
        tmp4_tw_xy_w10_d3 <= 36'b0;
        tmp4_tw_xy_w10_d4 <= 36'b0;
        tmp4_tw_xy_w10_d5 <= 36'b0;
        tmp4_tw_xy_w10_d6 <= 36'b0;
        tmp4_tw_xy_w10_d7 <= 36'b0;
        tmp4_tw_xy_w10_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w10_d1 <= tmp4_tw_xy_w10; 
        tmp4_tw_xy_w10_d2 <= tmp4_tw_xy_w10_d1; 
        tmp4_tw_xy_w10_d3 <= tmp4_tw_xy_w10_d2; 
        tmp4_tw_xy_w10_d4 <= tmp4_tw_xy_w10_d3; 
        tmp4_tw_xy_w10_d5 <= tmp4_tw_xy_w10_d4; 
        tmp4_tw_xy_w10_d6 <= tmp4_tw_xy_w10_d5; 
        tmp4_tw_xy_w10_d7 <= tmp4_tw_xy_w10_d6; 
        tmp4_tw_xy_w10_d8 <= tmp4_tw_xy_w10_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w11_d1 <= 36'b0;
        tmp4_tw_xy_w11_d2 <= 36'b0;
        tmp4_tw_xy_w11_d3 <= 36'b0;
        tmp4_tw_xy_w11_d4 <= 36'b0;
        tmp4_tw_xy_w11_d5 <= 36'b0;
        tmp4_tw_xy_w11_d6 <= 36'b0;
        tmp4_tw_xy_w11_d7 <= 36'b0;
        tmp4_tw_xy_w11_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w11_d1 <= tmp4_tw_xy_w11; 
        tmp4_tw_xy_w11_d2 <= tmp4_tw_xy_w11_d1; 
        tmp4_tw_xy_w11_d3 <= tmp4_tw_xy_w11_d2; 
        tmp4_tw_xy_w11_d4 <= tmp4_tw_xy_w11_d3; 
        tmp4_tw_xy_w11_d5 <= tmp4_tw_xy_w11_d4; 
        tmp4_tw_xy_w11_d6 <= tmp4_tw_xy_w11_d5; 
        tmp4_tw_xy_w11_d7 <= tmp4_tw_xy_w11_d6; 
        tmp4_tw_xy_w11_d8 <= tmp4_tw_xy_w11_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w12_d1 <= 36'b0;
        tmp4_tw_xy_w12_d2 <= 36'b0;
        tmp4_tw_xy_w12_d3 <= 36'b0;
        tmp4_tw_xy_w12_d4 <= 36'b0;
        tmp4_tw_xy_w12_d5 <= 36'b0;
        tmp4_tw_xy_w12_d6 <= 36'b0;
        tmp4_tw_xy_w12_d7 <= 36'b0;
        tmp4_tw_xy_w12_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w12_d1 <= tmp4_tw_xy_w12; 
        tmp4_tw_xy_w12_d2 <= tmp4_tw_xy_w12_d1; 
        tmp4_tw_xy_w12_d3 <= tmp4_tw_xy_w12_d2; 
        tmp4_tw_xy_w12_d4 <= tmp4_tw_xy_w12_d3; 
        tmp4_tw_xy_w12_d5 <= tmp4_tw_xy_w12_d4; 
        tmp4_tw_xy_w12_d6 <= tmp4_tw_xy_w12_d5; 
        tmp4_tw_xy_w12_d7 <= tmp4_tw_xy_w12_d6; 
        tmp4_tw_xy_w12_d8 <= tmp4_tw_xy_w12_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w13_d1 <= 36'b0;
        tmp4_tw_xy_w13_d2 <= 36'b0;
        tmp4_tw_xy_w13_d3 <= 36'b0;
        tmp4_tw_xy_w13_d4 <= 36'b0;
        tmp4_tw_xy_w13_d5 <= 36'b0;
        tmp4_tw_xy_w13_d6 <= 36'b0;
        tmp4_tw_xy_w13_d7 <= 36'b0;
        tmp4_tw_xy_w13_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w13_d1 <= tmp4_tw_xy_w13; 
        tmp4_tw_xy_w13_d2 <= tmp4_tw_xy_w13_d1; 
        tmp4_tw_xy_w13_d3 <= tmp4_tw_xy_w13_d2; 
        tmp4_tw_xy_w13_d4 <= tmp4_tw_xy_w13_d3; 
        tmp4_tw_xy_w13_d5 <= tmp4_tw_xy_w13_d4; 
        tmp4_tw_xy_w13_d6 <= tmp4_tw_xy_w13_d5; 
        tmp4_tw_xy_w13_d7 <= tmp4_tw_xy_w13_d6; 
        tmp4_tw_xy_w13_d8 <= tmp4_tw_xy_w13_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w14_d1 <= 36'b0;
        tmp4_tw_xy_w14_d2 <= 36'b0;
        tmp4_tw_xy_w14_d3 <= 36'b0;
        tmp4_tw_xy_w14_d4 <= 36'b0;
        tmp4_tw_xy_w14_d5 <= 36'b0;
        tmp4_tw_xy_w14_d6 <= 36'b0;
        tmp4_tw_xy_w14_d7 <= 36'b0;
        tmp4_tw_xy_w14_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w14_d1 <= tmp4_tw_xy_w14; 
        tmp4_tw_xy_w14_d2 <= tmp4_tw_xy_w14_d1; 
        tmp4_tw_xy_w14_d3 <= tmp4_tw_xy_w14_d2; 
        tmp4_tw_xy_w14_d4 <= tmp4_tw_xy_w14_d3; 
        tmp4_tw_xy_w14_d5 <= tmp4_tw_xy_w14_d4; 
        tmp4_tw_xy_w14_d6 <= tmp4_tw_xy_w14_d5; 
        tmp4_tw_xy_w14_d7 <= tmp4_tw_xy_w14_d6; 
        tmp4_tw_xy_w14_d8 <= tmp4_tw_xy_w14_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w15_d1 <= 36'b0;
        tmp4_tw_xy_w15_d2 <= 36'b0;
        tmp4_tw_xy_w15_d3 <= 36'b0;
        tmp4_tw_xy_w15_d4 <= 36'b0;
        tmp4_tw_xy_w15_d5 <= 36'b0;
        tmp4_tw_xy_w15_d6 <= 36'b0;
        tmp4_tw_xy_w15_d7 <= 36'b0;
        tmp4_tw_xy_w15_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w15_d1 <= tmp4_tw_xy_w15; 
        tmp4_tw_xy_w15_d2 <= tmp4_tw_xy_w15_d1; 
        tmp4_tw_xy_w15_d3 <= tmp4_tw_xy_w15_d2; 
        tmp4_tw_xy_w15_d4 <= tmp4_tw_xy_w15_d3; 
        tmp4_tw_xy_w15_d5 <= tmp4_tw_xy_w15_d4; 
        tmp4_tw_xy_w15_d6 <= tmp4_tw_xy_w15_d5; 
        tmp4_tw_xy_w15_d7 <= tmp4_tw_xy_w15_d6; 
        tmp4_tw_xy_w15_d8 <= tmp4_tw_xy_w15_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w16_d1 <= 36'b0;
        tmp4_tw_xy_w16_d2 <= 36'b0;
        tmp4_tw_xy_w16_d3 <= 36'b0;
        tmp4_tw_xy_w16_d4 <= 36'b0;
        tmp4_tw_xy_w16_d5 <= 36'b0;
        tmp4_tw_xy_w16_d6 <= 36'b0;
        tmp4_tw_xy_w16_d7 <= 36'b0;
        tmp4_tw_xy_w16_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w16_d1 <= tmp4_tw_xy_w16; 
        tmp4_tw_xy_w16_d2 <= tmp4_tw_xy_w16_d1; 
        tmp4_tw_xy_w16_d3 <= tmp4_tw_xy_w16_d2; 
        tmp4_tw_xy_w16_d4 <= tmp4_tw_xy_w16_d3; 
        tmp4_tw_xy_w16_d5 <= tmp4_tw_xy_w16_d4; 
        tmp4_tw_xy_w16_d6 <= tmp4_tw_xy_w16_d5; 
        tmp4_tw_xy_w16_d7 <= tmp4_tw_xy_w16_d6; 
        tmp4_tw_xy_w16_d8 <= tmp4_tw_xy_w16_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w17_d1 <= 36'b0;
        tmp4_tw_xy_w17_d2 <= 36'b0;
        tmp4_tw_xy_w17_d3 <= 36'b0;
        tmp4_tw_xy_w17_d4 <= 36'b0;
        tmp4_tw_xy_w17_d5 <= 36'b0;
        tmp4_tw_xy_w17_d6 <= 36'b0;
        tmp4_tw_xy_w17_d7 <= 36'b0;
        tmp4_tw_xy_w17_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w17_d1 <= tmp4_tw_xy_w17; 
        tmp4_tw_xy_w17_d2 <= tmp4_tw_xy_w17_d1; 
        tmp4_tw_xy_w17_d3 <= tmp4_tw_xy_w17_d2; 
        tmp4_tw_xy_w17_d4 <= tmp4_tw_xy_w17_d3; 
        tmp4_tw_xy_w17_d5 <= tmp4_tw_xy_w17_d4; 
        tmp4_tw_xy_w17_d6 <= tmp4_tw_xy_w17_d5; 
        tmp4_tw_xy_w17_d7 <= tmp4_tw_xy_w17_d6; 
        tmp4_tw_xy_w17_d8 <= tmp4_tw_xy_w17_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w18_d1 <= 36'b0;
        tmp4_tw_xy_w18_d2 <= 36'b0;
        tmp4_tw_xy_w18_d3 <= 36'b0;
        tmp4_tw_xy_w18_d4 <= 36'b0;
        tmp4_tw_xy_w18_d5 <= 36'b0;
        tmp4_tw_xy_w18_d6 <= 36'b0;
        tmp4_tw_xy_w18_d7 <= 36'b0;
        tmp4_tw_xy_w18_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w18_d1 <= tmp4_tw_xy_w18; 
        tmp4_tw_xy_w18_d2 <= tmp4_tw_xy_w18_d1; 
        tmp4_tw_xy_w18_d3 <= tmp4_tw_xy_w18_d2; 
        tmp4_tw_xy_w18_d4 <= tmp4_tw_xy_w18_d3; 
        tmp4_tw_xy_w18_d5 <= tmp4_tw_xy_w18_d4; 
        tmp4_tw_xy_w18_d6 <= tmp4_tw_xy_w18_d5; 
        tmp4_tw_xy_w18_d7 <= tmp4_tw_xy_w18_d6; 
        tmp4_tw_xy_w18_d8 <= tmp4_tw_xy_w18_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w19_d1 <= 36'b0;
        tmp4_tw_xy_w19_d2 <= 36'b0;
        tmp4_tw_xy_w19_d3 <= 36'b0;
        tmp4_tw_xy_w19_d4 <= 36'b0;
        tmp4_tw_xy_w19_d5 <= 36'b0;
        tmp4_tw_xy_w19_d6 <= 36'b0;
        tmp4_tw_xy_w19_d7 <= 36'b0;
        tmp4_tw_xy_w19_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w19_d1 <= tmp4_tw_xy_w19; 
        tmp4_tw_xy_w19_d2 <= tmp4_tw_xy_w19_d1; 
        tmp4_tw_xy_w19_d3 <= tmp4_tw_xy_w19_d2; 
        tmp4_tw_xy_w19_d4 <= tmp4_tw_xy_w19_d3; 
        tmp4_tw_xy_w19_d5 <= tmp4_tw_xy_w19_d4; 
        tmp4_tw_xy_w19_d6 <= tmp4_tw_xy_w19_d5; 
        tmp4_tw_xy_w19_d7 <= tmp4_tw_xy_w19_d6; 
        tmp4_tw_xy_w19_d8 <= tmp4_tw_xy_w19_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w20_d1 <= 36'b0;
        tmp4_tw_xy_w20_d2 <= 36'b0;
        tmp4_tw_xy_w20_d3 <= 36'b0;
        tmp4_tw_xy_w20_d4 <= 36'b0;
        tmp4_tw_xy_w20_d5 <= 36'b0;
        tmp4_tw_xy_w20_d6 <= 36'b0;
        tmp4_tw_xy_w20_d7 <= 36'b0;
        tmp4_tw_xy_w20_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w20_d1 <= tmp4_tw_xy_w20; 
        tmp4_tw_xy_w20_d2 <= tmp4_tw_xy_w20_d1; 
        tmp4_tw_xy_w20_d3 <= tmp4_tw_xy_w20_d2; 
        tmp4_tw_xy_w20_d4 <= tmp4_tw_xy_w20_d3; 
        tmp4_tw_xy_w20_d5 <= tmp4_tw_xy_w20_d4; 
        tmp4_tw_xy_w20_d6 <= tmp4_tw_xy_w20_d5; 
        tmp4_tw_xy_w20_d7 <= tmp4_tw_xy_w20_d6; 
        tmp4_tw_xy_w20_d8 <= tmp4_tw_xy_w20_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w21_d1 <= 36'b0;
        tmp4_tw_xy_w21_d2 <= 36'b0;
        tmp4_tw_xy_w21_d3 <= 36'b0;
        tmp4_tw_xy_w21_d4 <= 36'b0;
        tmp4_tw_xy_w21_d5 <= 36'b0;
        tmp4_tw_xy_w21_d6 <= 36'b0;
        tmp4_tw_xy_w21_d7 <= 36'b0;
        tmp4_tw_xy_w21_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w21_d1 <= tmp4_tw_xy_w21; 
        tmp4_tw_xy_w21_d2 <= tmp4_tw_xy_w21_d1; 
        tmp4_tw_xy_w21_d3 <= tmp4_tw_xy_w21_d2; 
        tmp4_tw_xy_w21_d4 <= tmp4_tw_xy_w21_d3; 
        tmp4_tw_xy_w21_d5 <= tmp4_tw_xy_w21_d4; 
        tmp4_tw_xy_w21_d6 <= tmp4_tw_xy_w21_d5; 
        tmp4_tw_xy_w21_d7 <= tmp4_tw_xy_w21_d6; 
        tmp4_tw_xy_w21_d8 <= tmp4_tw_xy_w21_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w22_d1 <= 36'b0;
        tmp4_tw_xy_w22_d2 <= 36'b0;
        tmp4_tw_xy_w22_d3 <= 36'b0;
        tmp4_tw_xy_w22_d4 <= 36'b0;
        tmp4_tw_xy_w22_d5 <= 36'b0;
        tmp4_tw_xy_w22_d6 <= 36'b0;
        tmp4_tw_xy_w22_d7 <= 36'b0;
        tmp4_tw_xy_w22_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w22_d1 <= tmp4_tw_xy_w22; 
        tmp4_tw_xy_w22_d2 <= tmp4_tw_xy_w22_d1; 
        tmp4_tw_xy_w22_d3 <= tmp4_tw_xy_w22_d2; 
        tmp4_tw_xy_w22_d4 <= tmp4_tw_xy_w22_d3; 
        tmp4_tw_xy_w22_d5 <= tmp4_tw_xy_w22_d4; 
        tmp4_tw_xy_w22_d6 <= tmp4_tw_xy_w22_d5; 
        tmp4_tw_xy_w22_d7 <= tmp4_tw_xy_w22_d6; 
        tmp4_tw_xy_w22_d8 <= tmp4_tw_xy_w22_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w23_d1 <= 36'b0;
        tmp4_tw_xy_w23_d2 <= 36'b0;
        tmp4_tw_xy_w23_d3 <= 36'b0;
        tmp4_tw_xy_w23_d4 <= 36'b0;
        tmp4_tw_xy_w23_d5 <= 36'b0;
        tmp4_tw_xy_w23_d6 <= 36'b0;
        tmp4_tw_xy_w23_d7 <= 36'b0;
        tmp4_tw_xy_w23_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w23_d1 <= tmp4_tw_xy_w23; 
        tmp4_tw_xy_w23_d2 <= tmp4_tw_xy_w23_d1; 
        tmp4_tw_xy_w23_d3 <= tmp4_tw_xy_w23_d2; 
        tmp4_tw_xy_w23_d4 <= tmp4_tw_xy_w23_d3; 
        tmp4_tw_xy_w23_d5 <= tmp4_tw_xy_w23_d4; 
        tmp4_tw_xy_w23_d6 <= tmp4_tw_xy_w23_d5; 
        tmp4_tw_xy_w23_d7 <= tmp4_tw_xy_w23_d6; 
        tmp4_tw_xy_w23_d8 <= tmp4_tw_xy_w23_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w24_d1 <= 36'b0;
        tmp4_tw_xy_w24_d2 <= 36'b0;
        tmp4_tw_xy_w24_d3 <= 36'b0;
        tmp4_tw_xy_w24_d4 <= 36'b0;
        tmp4_tw_xy_w24_d5 <= 36'b0;
        tmp4_tw_xy_w24_d6 <= 36'b0;
        tmp4_tw_xy_w24_d7 <= 36'b0;
        tmp4_tw_xy_w24_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w24_d1 <= tmp4_tw_xy_w24; 
        tmp4_tw_xy_w24_d2 <= tmp4_tw_xy_w24_d1; 
        tmp4_tw_xy_w24_d3 <= tmp4_tw_xy_w24_d2; 
        tmp4_tw_xy_w24_d4 <= tmp4_tw_xy_w24_d3; 
        tmp4_tw_xy_w24_d5 <= tmp4_tw_xy_w24_d4; 
        tmp4_tw_xy_w24_d6 <= tmp4_tw_xy_w24_d5; 
        tmp4_tw_xy_w24_d7 <= tmp4_tw_xy_w24_d6; 
        tmp4_tw_xy_w24_d8 <= tmp4_tw_xy_w24_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w25_d1 <= 36'b0;
        tmp4_tw_xy_w25_d2 <= 36'b0;
        tmp4_tw_xy_w25_d3 <= 36'b0;
        tmp4_tw_xy_w25_d4 <= 36'b0;
        tmp4_tw_xy_w25_d5 <= 36'b0;
        tmp4_tw_xy_w25_d6 <= 36'b0;
        tmp4_tw_xy_w25_d7 <= 36'b0;
        tmp4_tw_xy_w25_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w25_d1 <= tmp4_tw_xy_w25; 
        tmp4_tw_xy_w25_d2 <= tmp4_tw_xy_w25_d1; 
        tmp4_tw_xy_w25_d3 <= tmp4_tw_xy_w25_d2; 
        tmp4_tw_xy_w25_d4 <= tmp4_tw_xy_w25_d3; 
        tmp4_tw_xy_w25_d5 <= tmp4_tw_xy_w25_d4; 
        tmp4_tw_xy_w25_d6 <= tmp4_tw_xy_w25_d5; 
        tmp4_tw_xy_w25_d7 <= tmp4_tw_xy_w25_d6; 
        tmp4_tw_xy_w25_d8 <= tmp4_tw_xy_w25_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w26_d1 <= 36'b0;
        tmp4_tw_xy_w26_d2 <= 36'b0;
        tmp4_tw_xy_w26_d3 <= 36'b0;
        tmp4_tw_xy_w26_d4 <= 36'b0;
        tmp4_tw_xy_w26_d5 <= 36'b0;
        tmp4_tw_xy_w26_d6 <= 36'b0;
        tmp4_tw_xy_w26_d7 <= 36'b0;
        tmp4_tw_xy_w26_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w26_d1 <= tmp4_tw_xy_w26; 
        tmp4_tw_xy_w26_d2 <= tmp4_tw_xy_w26_d1; 
        tmp4_tw_xy_w26_d3 <= tmp4_tw_xy_w26_d2; 
        tmp4_tw_xy_w26_d4 <= tmp4_tw_xy_w26_d3; 
        tmp4_tw_xy_w26_d5 <= tmp4_tw_xy_w26_d4; 
        tmp4_tw_xy_w26_d6 <= tmp4_tw_xy_w26_d5; 
        tmp4_tw_xy_w26_d7 <= tmp4_tw_xy_w26_d6; 
        tmp4_tw_xy_w26_d8 <= tmp4_tw_xy_w26_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w27_d1 <= 36'b0;
        tmp4_tw_xy_w27_d2 <= 36'b0;
        tmp4_tw_xy_w27_d3 <= 36'b0;
        tmp4_tw_xy_w27_d4 <= 36'b0;
        tmp4_tw_xy_w27_d5 <= 36'b0;
        tmp4_tw_xy_w27_d6 <= 36'b0;
        tmp4_tw_xy_w27_d7 <= 36'b0;
        tmp4_tw_xy_w27_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w27_d1 <= tmp4_tw_xy_w27; 
        tmp4_tw_xy_w27_d2 <= tmp4_tw_xy_w27_d1; 
        tmp4_tw_xy_w27_d3 <= tmp4_tw_xy_w27_d2; 
        tmp4_tw_xy_w27_d4 <= tmp4_tw_xy_w27_d3; 
        tmp4_tw_xy_w27_d5 <= tmp4_tw_xy_w27_d4; 
        tmp4_tw_xy_w27_d6 <= tmp4_tw_xy_w27_d5; 
        tmp4_tw_xy_w27_d7 <= tmp4_tw_xy_w27_d6; 
        tmp4_tw_xy_w27_d8 <= tmp4_tw_xy_w27_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w28_d1 <= 36'b0;
        tmp4_tw_xy_w28_d2 <= 36'b0;
        tmp4_tw_xy_w28_d3 <= 36'b0;
        tmp4_tw_xy_w28_d4 <= 36'b0;
        tmp4_tw_xy_w28_d5 <= 36'b0;
        tmp4_tw_xy_w28_d6 <= 36'b0;
        tmp4_tw_xy_w28_d7 <= 36'b0;
        tmp4_tw_xy_w28_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w28_d1 <= tmp4_tw_xy_w28; 
        tmp4_tw_xy_w28_d2 <= tmp4_tw_xy_w28_d1; 
        tmp4_tw_xy_w28_d3 <= tmp4_tw_xy_w28_d2; 
        tmp4_tw_xy_w28_d4 <= tmp4_tw_xy_w28_d3; 
        tmp4_tw_xy_w28_d5 <= tmp4_tw_xy_w28_d4; 
        tmp4_tw_xy_w28_d6 <= tmp4_tw_xy_w28_d5; 
        tmp4_tw_xy_w28_d7 <= tmp4_tw_xy_w28_d6; 
        tmp4_tw_xy_w28_d8 <= tmp4_tw_xy_w28_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w29_d1 <= 36'b0;
        tmp4_tw_xy_w29_d2 <= 36'b0;
        tmp4_tw_xy_w29_d3 <= 36'b0;
        tmp4_tw_xy_w29_d4 <= 36'b0;
        tmp4_tw_xy_w29_d5 <= 36'b0;
        tmp4_tw_xy_w29_d6 <= 36'b0;
        tmp4_tw_xy_w29_d7 <= 36'b0;
        tmp4_tw_xy_w29_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w29_d1 <= tmp4_tw_xy_w29; 
        tmp4_tw_xy_w29_d2 <= tmp4_tw_xy_w29_d1; 
        tmp4_tw_xy_w29_d3 <= tmp4_tw_xy_w29_d2; 
        tmp4_tw_xy_w29_d4 <= tmp4_tw_xy_w29_d3; 
        tmp4_tw_xy_w29_d5 <= tmp4_tw_xy_w29_d4; 
        tmp4_tw_xy_w29_d6 <= tmp4_tw_xy_w29_d5; 
        tmp4_tw_xy_w29_d7 <= tmp4_tw_xy_w29_d6; 
        tmp4_tw_xy_w29_d8 <= tmp4_tw_xy_w29_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w30_d1 <= 36'b0;
        tmp4_tw_xy_w30_d2 <= 36'b0;
        tmp4_tw_xy_w30_d3 <= 36'b0;
        tmp4_tw_xy_w30_d4 <= 36'b0;
        tmp4_tw_xy_w30_d5 <= 36'b0;
        tmp4_tw_xy_w30_d6 <= 36'b0;
        tmp4_tw_xy_w30_d7 <= 36'b0;
        tmp4_tw_xy_w30_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w30_d1 <= tmp4_tw_xy_w30; 
        tmp4_tw_xy_w30_d2 <= tmp4_tw_xy_w30_d1; 
        tmp4_tw_xy_w30_d3 <= tmp4_tw_xy_w30_d2; 
        tmp4_tw_xy_w30_d4 <= tmp4_tw_xy_w30_d3; 
        tmp4_tw_xy_w30_d5 <= tmp4_tw_xy_w30_d4; 
        tmp4_tw_xy_w30_d6 <= tmp4_tw_xy_w30_d5; 
        tmp4_tw_xy_w30_d7 <= tmp4_tw_xy_w30_d6; 
        tmp4_tw_xy_w30_d8 <= tmp4_tw_xy_w30_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w31_d1 <= 36'b0;
        tmp4_tw_xy_w31_d2 <= 36'b0;
        tmp4_tw_xy_w31_d3 <= 36'b0;
        tmp4_tw_xy_w31_d4 <= 36'b0;
        tmp4_tw_xy_w31_d5 <= 36'b0;
        tmp4_tw_xy_w31_d6 <= 36'b0;
        tmp4_tw_xy_w31_d7 <= 36'b0;
        tmp4_tw_xy_w31_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w31_d1 <= tmp4_tw_xy_w31; 
        tmp4_tw_xy_w31_d2 <= tmp4_tw_xy_w31_d1; 
        tmp4_tw_xy_w31_d3 <= tmp4_tw_xy_w31_d2; 
        tmp4_tw_xy_w31_d4 <= tmp4_tw_xy_w31_d3; 
        tmp4_tw_xy_w31_d5 <= tmp4_tw_xy_w31_d4; 
        tmp4_tw_xy_w31_d6 <= tmp4_tw_xy_w31_d5; 
        tmp4_tw_xy_w31_d7 <= tmp4_tw_xy_w31_d6; 
        tmp4_tw_xy_w31_d8 <= tmp4_tw_xy_w31_d7; 
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tmp4_tw_xy_w32_d1 <= 36'b0;
        tmp4_tw_xy_w32_d2 <= 36'b0;
        tmp4_tw_xy_w32_d3 <= 36'b0;
        tmp4_tw_xy_w32_d4 <= 36'b0;
        tmp4_tw_xy_w32_d5 <= 36'b0;
        tmp4_tw_xy_w32_d6 <= 36'b0;
        tmp4_tw_xy_w32_d7 <= 36'b0;
        tmp4_tw_xy_w32_d8 <= 36'b0;
    end else begin
        tmp4_tw_xy_w32_d1 <= tmp4_tw_xy_w32; 
        tmp4_tw_xy_w32_d2 <= tmp4_tw_xy_w32_d1; 
        tmp4_tw_xy_w32_d3 <= tmp4_tw_xy_w32_d2; 
        tmp4_tw_xy_w32_d4 <= tmp4_tw_xy_w32_d3; 
        tmp4_tw_xy_w32_d5 <= tmp4_tw_xy_w32_d4; 
        tmp4_tw_xy_w32_d6 <= tmp4_tw_xy_w32_d5; 
        tmp4_tw_xy_w32_d7 <= tmp4_tw_xy_w32_d6; 
        tmp4_tw_xy_w32_d8 <= tmp4_tw_xy_w32_d7; 
    end
end

assign tmp4_tw_xy_w01_final = tmp4_tw_xy_w01_d8;
assign tmp4_tw_xy_w02_final = tmp4_tw_xy_w02_d8;
assign tmp4_tw_xy_w03_final = tmp4_tw_xy_w03_d8;
assign tmp4_tw_xy_w04_final = tmp4_tw_xy_w04_d8;
assign tmp4_tw_xy_w05_final = tmp4_tw_xy_w05_d8;
assign tmp4_tw_xy_w06_final = tmp4_tw_xy_w06_d8;
assign tmp4_tw_xy_w07_final = tmp4_tw_xy_w07_d8;
assign tmp4_tw_xy_w08_final = tmp4_tw_xy_w08_d8;
assign tmp4_tw_xy_w09_final = tmp4_tw_xy_w09_d8;
assign tmp4_tw_xy_w10_final = tmp4_tw_xy_w10_d8;
assign tmp4_tw_xy_w11_final = tmp4_tw_xy_w11_d8;
assign tmp4_tw_xy_w12_final = tmp4_tw_xy_w12_d8;
assign tmp4_tw_xy_w13_final = tmp4_tw_xy_w13_d8;
assign tmp4_tw_xy_w14_final = tmp4_tw_xy_w14_d8;
assign tmp4_tw_xy_w15_final = tmp4_tw_xy_w15_d8;
assign tmp4_tw_xy_w16_final = tmp4_tw_xy_w16_d8;
assign tmp4_tw_xy_w17_final = tmp4_tw_xy_w17_d8;
assign tmp4_tw_xy_w18_final = tmp4_tw_xy_w18_d8;
assign tmp4_tw_xy_w19_final = tmp4_tw_xy_w19_d8;
assign tmp4_tw_xy_w20_final = tmp4_tw_xy_w20_d8;
assign tmp4_tw_xy_w21_final = tmp4_tw_xy_w21_d8;
assign tmp4_tw_xy_w22_final = tmp4_tw_xy_w22_d8;
assign tmp4_tw_xy_w23_final = tmp4_tw_xy_w23_d8;
assign tmp4_tw_xy_w24_final = tmp4_tw_xy_w24_d8;
assign tmp4_tw_xy_w25_final = tmp4_tw_xy_w25_d8;
assign tmp4_tw_xy_w26_final = tmp4_tw_xy_w26_d8;
assign tmp4_tw_xy_w27_final = tmp4_tw_xy_w27_d8;
assign tmp4_tw_xy_w28_final = tmp4_tw_xy_w28_d8;
assign tmp4_tw_xy_w29_final = tmp4_tw_xy_w29_d8;
assign tmp4_tw_xy_w30_final = tmp4_tw_xy_w30_d8;
assign tmp4_tw_xy_w31_final = tmp4_tw_xy_w31_d8;
assign tmp4_tw_xy_w32_final = tmp4_tw_xy_w32_d8;

wire [`DW-1:0] mid01_tw_xy_w01;
wire [`DW-1:0] mid23_tw_xy_w01;
wire [`DW-1:0] mid01_mid23_tw_xy_w01;
wire [`DW-1:0] mid01_tw_xy_w02;
wire [`DW-1:0] mid23_tw_xy_w02;
wire [`DW-1:0] mid01_mid23_tw_xy_w02;
wire [`DW-1:0] mid01_tw_xy_w03;
wire [`DW-1:0] mid23_tw_xy_w03;
wire [`DW-1:0] mid01_mid23_tw_xy_w03;
wire [`DW-1:0] mid01_tw_xy_w04;
wire [`DW-1:0] mid23_tw_xy_w04;
wire [`DW-1:0] mid01_mid23_tw_xy_w04;
wire [`DW-1:0] mid01_tw_xy_w05;
wire [`DW-1:0] mid23_tw_xy_w05;
wire [`DW-1:0] mid01_mid23_tw_xy_w05;
wire [`DW-1:0] mid01_tw_xy_w06;
wire [`DW-1:0] mid23_tw_xy_w06;
wire [`DW-1:0] mid01_mid23_tw_xy_w06;
wire [`DW-1:0] mid01_tw_xy_w07;
wire [`DW-1:0] mid23_tw_xy_w07;
wire [`DW-1:0] mid01_mid23_tw_xy_w07;
wire [`DW-1:0] mid01_tw_xy_w08;
wire [`DW-1:0] mid23_tw_xy_w08;
wire [`DW-1:0] mid01_mid23_tw_xy_w08;
wire [`DW-1:0] mid01_tw_xy_w09;
wire [`DW-1:0] mid23_tw_xy_w09;
wire [`DW-1:0] mid01_mid23_tw_xy_w09;
wire [`DW-1:0] mid01_tw_xy_w10;
wire [`DW-1:0] mid23_tw_xy_w10;
wire [`DW-1:0] mid01_mid23_tw_xy_w10;
wire [`DW-1:0] mid01_tw_xy_w11;
wire [`DW-1:0] mid23_tw_xy_w11;
wire [`DW-1:0] mid01_mid23_tw_xy_w11;
wire [`DW-1:0] mid01_tw_xy_w12;
wire [`DW-1:0] mid23_tw_xy_w12;
wire [`DW-1:0] mid01_mid23_tw_xy_w12;
wire [`DW-1:0] mid01_tw_xy_w13;
wire [`DW-1:0] mid23_tw_xy_w13;
wire [`DW-1:0] mid01_mid23_tw_xy_w13;
wire [`DW-1:0] mid01_tw_xy_w14;
wire [`DW-1:0] mid23_tw_xy_w14;
wire [`DW-1:0] mid01_mid23_tw_xy_w14;
wire [`DW-1:0] mid01_tw_xy_w15;
wire [`DW-1:0] mid23_tw_xy_w15;
wire [`DW-1:0] mid01_mid23_tw_xy_w15;
wire [`DW-1:0] mid01_tw_xy_w16;
wire [`DW-1:0] mid23_tw_xy_w16;
wire [`DW-1:0] mid01_mid23_tw_xy_w16;
wire [`DW-1:0] mid01_tw_xy_w17;
wire [`DW-1:0] mid23_tw_xy_w17;
wire [`DW-1:0] mid01_mid23_tw_xy_w17;
wire [`DW-1:0] mid01_tw_xy_w18;
wire [`DW-1:0] mid23_tw_xy_w18;
wire [`DW-1:0] mid01_mid23_tw_xy_w18;
wire [`DW-1:0] mid01_tw_xy_w19;
wire [`DW-1:0] mid23_tw_xy_w19;
wire [`DW-1:0] mid01_mid23_tw_xy_w19;
wire [`DW-1:0] mid01_tw_xy_w20;
wire [`DW-1:0] mid23_tw_xy_w20;
wire [`DW-1:0] mid01_mid23_tw_xy_w20;
wire [`DW-1:0] mid01_tw_xy_w21;
wire [`DW-1:0] mid23_tw_xy_w21;
wire [`DW-1:0] mid01_mid23_tw_xy_w21;
wire [`DW-1:0] mid01_tw_xy_w22;
wire [`DW-1:0] mid23_tw_xy_w22;
wire [`DW-1:0] mid01_mid23_tw_xy_w22;
wire [`DW-1:0] mid01_tw_xy_w23;
wire [`DW-1:0] mid23_tw_xy_w23;
wire [`DW-1:0] mid01_mid23_tw_xy_w23;
wire [`DW-1:0] mid01_tw_xy_w24;
wire [`DW-1:0] mid23_tw_xy_w24;
wire [`DW-1:0] mid01_mid23_tw_xy_w24;
wire [`DW-1:0] mid01_tw_xy_w25;
wire [`DW-1:0] mid23_tw_xy_w25;
wire [`DW-1:0] mid01_mid23_tw_xy_w25;
wire [`DW-1:0] mid01_tw_xy_w26;
wire [`DW-1:0] mid23_tw_xy_w26;
wire [`DW-1:0] mid01_mid23_tw_xy_w26;
wire [`DW-1:0] mid01_tw_xy_w27;
wire [`DW-1:0] mid23_tw_xy_w27;
wire [`DW-1:0] mid01_mid23_tw_xy_w27;
wire [`DW-1:0] mid01_tw_xy_w28;
wire [`DW-1:0] mid23_tw_xy_w28;
wire [`DW-1:0] mid01_mid23_tw_xy_w28;
wire [`DW-1:0] mid01_tw_xy_w29;
wire [`DW-1:0] mid23_tw_xy_w29;
wire [`DW-1:0] mid01_mid23_tw_xy_w29;
wire [`DW-1:0] mid01_tw_xy_w30;
wire [`DW-1:0] mid23_tw_xy_w30;
wire [`DW-1:0] mid01_mid23_tw_xy_w30;
wire [`DW-1:0] mid01_tw_xy_w31;
wire [`DW-1:0] mid23_tw_xy_w31;
wire [`DW-1:0] mid01_mid23_tw_xy_w31;
wire [`DW-1:0] mid01_tw_xy_w32;
wire [`DW-1:0] mid23_tw_xy_w32;
wire [`DW-1:0] mid01_mid23_tw_xy_w32;


SC_mod_mul mod_mul_1_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w01),.y_mul_in(tmp1_tw_xy_w01),.z_mul_out(mid01_tw_xy_w01));
SC_mod_mul mod_mul_1_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w01),.y_mul_in(tmp3_tw_xy_w01),.z_mul_out(mid23_tw_xy_w01));
SC_mod_mul mod_mul_1_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w01),.y_mul_in(mid23_tw_xy_w01),.z_mul_out(mid01_mid23_tw_xy_w01));
SC_mod_mul mod_mul_1_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w01),.y_mul_in(tmp4_tw_xy_w01_final),.z_mul_out(tw_modmul_w1));
SC_mod_mul mod_mul_2_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w02),.y_mul_in(tmp1_tw_xy_w02),.z_mul_out(mid01_tw_xy_w02));
SC_mod_mul mod_mul_2_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w02),.y_mul_in(tmp3_tw_xy_w02),.z_mul_out(mid23_tw_xy_w02));
SC_mod_mul mod_mul_2_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w02),.y_mul_in(mid23_tw_xy_w02),.z_mul_out(mid01_mid23_tw_xy_w02));
SC_mod_mul mod_mul_2_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w02),.y_mul_in(tmp4_tw_xy_w02_final),.z_mul_out(tw_modmul_w2));
SC_mod_mul mod_mul_3_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w03),.y_mul_in(tmp1_tw_xy_w03),.z_mul_out(mid01_tw_xy_w03));
SC_mod_mul mod_mul_3_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w03),.y_mul_in(tmp3_tw_xy_w03),.z_mul_out(mid23_tw_xy_w03));
SC_mod_mul mod_mul_3_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w03),.y_mul_in(mid23_tw_xy_w03),.z_mul_out(mid01_mid23_tw_xy_w03));
SC_mod_mul mod_mul_3_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w03),.y_mul_in(tmp4_tw_xy_w03_final),.z_mul_out(tw_modmul_w3));
SC_mod_mul mod_mul_4_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w04),.y_mul_in(tmp1_tw_xy_w04),.z_mul_out(mid01_tw_xy_w04));
SC_mod_mul mod_mul_4_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w04),.y_mul_in(tmp3_tw_xy_w04),.z_mul_out(mid23_tw_xy_w04));
SC_mod_mul mod_mul_4_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w04),.y_mul_in(mid23_tw_xy_w04),.z_mul_out(mid01_mid23_tw_xy_w04));
SC_mod_mul mod_mul_4_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w04),.y_mul_in(tmp4_tw_xy_w04_final),.z_mul_out(tw_modmul_w4));
SC_mod_mul mod_mul_5_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w05),.y_mul_in(tmp1_tw_xy_w05),.z_mul_out(mid01_tw_xy_w05));
SC_mod_mul mod_mul_5_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w05),.y_mul_in(tmp3_tw_xy_w05),.z_mul_out(mid23_tw_xy_w05));
SC_mod_mul mod_mul_5_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w05),.y_mul_in(mid23_tw_xy_w05),.z_mul_out(mid01_mid23_tw_xy_w05));
SC_mod_mul mod_mul_5_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w05),.y_mul_in(tmp4_tw_xy_w05_final),.z_mul_out(tw_modmul_w5));
SC_mod_mul mod_mul_6_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w06),.y_mul_in(tmp1_tw_xy_w06),.z_mul_out(mid01_tw_xy_w06));
SC_mod_mul mod_mul_6_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w06),.y_mul_in(tmp3_tw_xy_w06),.z_mul_out(mid23_tw_xy_w06));
SC_mod_mul mod_mul_6_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w06),.y_mul_in(mid23_tw_xy_w06),.z_mul_out(mid01_mid23_tw_xy_w06));
SC_mod_mul mod_mul_6_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w06),.y_mul_in(tmp4_tw_xy_w06_final),.z_mul_out(tw_modmul_w6));
SC_mod_mul mod_mul_7_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w07),.y_mul_in(tmp1_tw_xy_w07),.z_mul_out(mid01_tw_xy_w07));
SC_mod_mul mod_mul_7_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w07),.y_mul_in(tmp3_tw_xy_w07),.z_mul_out(mid23_tw_xy_w07));
SC_mod_mul mod_mul_7_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w07),.y_mul_in(mid23_tw_xy_w07),.z_mul_out(mid01_mid23_tw_xy_w07));
SC_mod_mul mod_mul_7_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w07),.y_mul_in(tmp4_tw_xy_w07_final),.z_mul_out(tw_modmul_w7));
SC_mod_mul mod_mul_8_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w08),.y_mul_in(tmp1_tw_xy_w08),.z_mul_out(mid01_tw_xy_w08));
SC_mod_mul mod_mul_8_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w08),.y_mul_in(tmp3_tw_xy_w08),.z_mul_out(mid23_tw_xy_w08));
SC_mod_mul mod_mul_8_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w08),.y_mul_in(mid23_tw_xy_w08),.z_mul_out(mid01_mid23_tw_xy_w08));
SC_mod_mul mod_mul_8_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w08),.y_mul_in(tmp4_tw_xy_w08_final),.z_mul_out(tw_modmul_w8));
SC_mod_mul mod_mul_9_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w09),.y_mul_in(tmp1_tw_xy_w09),.z_mul_out(mid01_tw_xy_w09));
SC_mod_mul mod_mul_9_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w09),.y_mul_in(tmp3_tw_xy_w09),.z_mul_out(mid23_tw_xy_w09));
SC_mod_mul mod_mul_9_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w09),.y_mul_in(mid23_tw_xy_w09),.z_mul_out(mid01_mid23_tw_xy_w09));
SC_mod_mul mod_mul_9_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w09),.y_mul_in(tmp4_tw_xy_w09_final),.z_mul_out(tw_modmul_w9));
SC_mod_mul mod_mul_10_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w10),.y_mul_in(tmp1_tw_xy_w10),.z_mul_out(mid01_tw_xy_w10));
SC_mod_mul mod_mul_10_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w10),.y_mul_in(tmp3_tw_xy_w10),.z_mul_out(mid23_tw_xy_w10));
SC_mod_mul mod_mul_10_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w10),.y_mul_in(mid23_tw_xy_w10),.z_mul_out(mid01_mid23_tw_xy_w10));
SC_mod_mul mod_mul_10_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w10),.y_mul_in(tmp4_tw_xy_w10_final),.z_mul_out(tw_modmul_w10));
SC_mod_mul mod_mul_11_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w11),.y_mul_in(tmp1_tw_xy_w11),.z_mul_out(mid01_tw_xy_w11));
SC_mod_mul mod_mul_11_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w11),.y_mul_in(tmp3_tw_xy_w11),.z_mul_out(mid23_tw_xy_w11));
SC_mod_mul mod_mul_11_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w11),.y_mul_in(mid23_tw_xy_w11),.z_mul_out(mid01_mid23_tw_xy_w11));
SC_mod_mul mod_mul_11_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w11),.y_mul_in(tmp4_tw_xy_w11_final),.z_mul_out(tw_modmul_w11));
SC_mod_mul mod_mul_12_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w12),.y_mul_in(tmp1_tw_xy_w12),.z_mul_out(mid01_tw_xy_w12));
SC_mod_mul mod_mul_12_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w12),.y_mul_in(tmp3_tw_xy_w12),.z_mul_out(mid23_tw_xy_w12));
SC_mod_mul mod_mul_12_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w12),.y_mul_in(mid23_tw_xy_w12),.z_mul_out(mid01_mid23_tw_xy_w12));
SC_mod_mul mod_mul_12_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w12),.y_mul_in(tmp4_tw_xy_w12_final),.z_mul_out(tw_modmul_w12));
SC_mod_mul mod_mul_13_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w13),.y_mul_in(tmp1_tw_xy_w13),.z_mul_out(mid01_tw_xy_w13));
SC_mod_mul mod_mul_13_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w13),.y_mul_in(tmp3_tw_xy_w13),.z_mul_out(mid23_tw_xy_w13));
SC_mod_mul mod_mul_13_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w13),.y_mul_in(mid23_tw_xy_w13),.z_mul_out(mid01_mid23_tw_xy_w13));
SC_mod_mul mod_mul_13_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w13),.y_mul_in(tmp4_tw_xy_w13_final),.z_mul_out(tw_modmul_w13));
SC_mod_mul mod_mul_14_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w14),.y_mul_in(tmp1_tw_xy_w14),.z_mul_out(mid01_tw_xy_w14));
SC_mod_mul mod_mul_14_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w14),.y_mul_in(tmp3_tw_xy_w14),.z_mul_out(mid23_tw_xy_w14));
SC_mod_mul mod_mul_14_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w14),.y_mul_in(mid23_tw_xy_w14),.z_mul_out(mid01_mid23_tw_xy_w14));
SC_mod_mul mod_mul_14_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w14),.y_mul_in(tmp4_tw_xy_w14_final),.z_mul_out(tw_modmul_w14));
SC_mod_mul mod_mul_15_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w15),.y_mul_in(tmp1_tw_xy_w15),.z_mul_out(mid01_tw_xy_w15));
SC_mod_mul mod_mul_15_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w15),.y_mul_in(tmp3_tw_xy_w15),.z_mul_out(mid23_tw_xy_w15));
SC_mod_mul mod_mul_15_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w15),.y_mul_in(mid23_tw_xy_w15),.z_mul_out(mid01_mid23_tw_xy_w15));
SC_mod_mul mod_mul_15_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w15),.y_mul_in(tmp4_tw_xy_w15_final),.z_mul_out(tw_modmul_w15));
SC_mod_mul mod_mul_16_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w16),.y_mul_in(tmp1_tw_xy_w16),.z_mul_out(mid01_tw_xy_w16));
SC_mod_mul mod_mul_16_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w16),.y_mul_in(tmp3_tw_xy_w16),.z_mul_out(mid23_tw_xy_w16));
SC_mod_mul mod_mul_16_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w16),.y_mul_in(mid23_tw_xy_w16),.z_mul_out(mid01_mid23_tw_xy_w16));
SC_mod_mul mod_mul_16_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w16),.y_mul_in(tmp4_tw_xy_w16_final),.z_mul_out(tw_modmul_w16));
SC_mod_mul mod_mul_17_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w17),.y_mul_in(tmp1_tw_xy_w17),.z_mul_out(mid01_tw_xy_w17));
SC_mod_mul mod_mul_17_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w17),.y_mul_in(tmp3_tw_xy_w17),.z_mul_out(mid23_tw_xy_w17));
SC_mod_mul mod_mul_17_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w17),.y_mul_in(mid23_tw_xy_w17),.z_mul_out(mid01_mid23_tw_xy_w17));
SC_mod_mul mod_mul_17_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w17),.y_mul_in(tmp4_tw_xy_w17_final),.z_mul_out(tw_modmul_w17));
SC_mod_mul mod_mul_18_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w18),.y_mul_in(tmp1_tw_xy_w18),.z_mul_out(mid01_tw_xy_w18));
SC_mod_mul mod_mul_18_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w18),.y_mul_in(tmp3_tw_xy_w18),.z_mul_out(mid23_tw_xy_w18));
SC_mod_mul mod_mul_18_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w18),.y_mul_in(mid23_tw_xy_w18),.z_mul_out(mid01_mid23_tw_xy_w18));
SC_mod_mul mod_mul_18_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w18),.y_mul_in(tmp4_tw_xy_w18_final),.z_mul_out(tw_modmul_w18));
SC_mod_mul mod_mul_19_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w19),.y_mul_in(tmp1_tw_xy_w19),.z_mul_out(mid01_tw_xy_w19));
SC_mod_mul mod_mul_19_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w19),.y_mul_in(tmp3_tw_xy_w19),.z_mul_out(mid23_tw_xy_w19));
SC_mod_mul mod_mul_19_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w19),.y_mul_in(mid23_tw_xy_w19),.z_mul_out(mid01_mid23_tw_xy_w19));
SC_mod_mul mod_mul_19_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w19),.y_mul_in(tmp4_tw_xy_w19_final),.z_mul_out(tw_modmul_w19));
SC_mod_mul mod_mul_20_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w20),.y_mul_in(tmp1_tw_xy_w20),.z_mul_out(mid01_tw_xy_w20));
SC_mod_mul mod_mul_20_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w20),.y_mul_in(tmp3_tw_xy_w20),.z_mul_out(mid23_tw_xy_w20));
SC_mod_mul mod_mul_20_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w20),.y_mul_in(mid23_tw_xy_w20),.z_mul_out(mid01_mid23_tw_xy_w20));
SC_mod_mul mod_mul_20_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w20),.y_mul_in(tmp4_tw_xy_w20_final),.z_mul_out(tw_modmul_w20));
SC_mod_mul mod_mul_21_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w21),.y_mul_in(tmp1_tw_xy_w21),.z_mul_out(mid01_tw_xy_w21));
SC_mod_mul mod_mul_21_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w21),.y_mul_in(tmp3_tw_xy_w21),.z_mul_out(mid23_tw_xy_w21));
SC_mod_mul mod_mul_21_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w21),.y_mul_in(mid23_tw_xy_w21),.z_mul_out(mid01_mid23_tw_xy_w21));
SC_mod_mul mod_mul_21_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w21),.y_mul_in(tmp4_tw_xy_w21_final),.z_mul_out(tw_modmul_w21));
SC_mod_mul mod_mul_22_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w22),.y_mul_in(tmp1_tw_xy_w22),.z_mul_out(mid01_tw_xy_w22));
SC_mod_mul mod_mul_22_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w22),.y_mul_in(tmp3_tw_xy_w22),.z_mul_out(mid23_tw_xy_w22));
SC_mod_mul mod_mul_22_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w22),.y_mul_in(mid23_tw_xy_w22),.z_mul_out(mid01_mid23_tw_xy_w22));
SC_mod_mul mod_mul_22_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w22),.y_mul_in(tmp4_tw_xy_w22_final),.z_mul_out(tw_modmul_w22));
SC_mod_mul mod_mul_23_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w23),.y_mul_in(tmp1_tw_xy_w23),.z_mul_out(mid01_tw_xy_w23));
SC_mod_mul mod_mul_23_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w23),.y_mul_in(tmp3_tw_xy_w23),.z_mul_out(mid23_tw_xy_w23));
SC_mod_mul mod_mul_23_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w23),.y_mul_in(mid23_tw_xy_w23),.z_mul_out(mid01_mid23_tw_xy_w23));
SC_mod_mul mod_mul_23_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w23),.y_mul_in(tmp4_tw_xy_w23_final),.z_mul_out(tw_modmul_w23));
SC_mod_mul mod_mul_24_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w24),.y_mul_in(tmp1_tw_xy_w24),.z_mul_out(mid01_tw_xy_w24));
SC_mod_mul mod_mul_24_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w24),.y_mul_in(tmp3_tw_xy_w24),.z_mul_out(mid23_tw_xy_w24));
SC_mod_mul mod_mul_24_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w24),.y_mul_in(mid23_tw_xy_w24),.z_mul_out(mid01_mid23_tw_xy_w24));
SC_mod_mul mod_mul_24_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w24),.y_mul_in(tmp4_tw_xy_w24_final),.z_mul_out(tw_modmul_w24));
SC_mod_mul mod_mul_25_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w25),.y_mul_in(tmp1_tw_xy_w25),.z_mul_out(mid01_tw_xy_w25));
SC_mod_mul mod_mul_25_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w25),.y_mul_in(tmp3_tw_xy_w25),.z_mul_out(mid23_tw_xy_w25));
SC_mod_mul mod_mul_25_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w25),.y_mul_in(mid23_tw_xy_w25),.z_mul_out(mid01_mid23_tw_xy_w25));
SC_mod_mul mod_mul_25_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w25),.y_mul_in(tmp4_tw_xy_w25_final),.z_mul_out(tw_modmul_w25));
SC_mod_mul mod_mul_26_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w26),.y_mul_in(tmp1_tw_xy_w26),.z_mul_out(mid01_tw_xy_w26));
SC_mod_mul mod_mul_26_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w26),.y_mul_in(tmp3_tw_xy_w26),.z_mul_out(mid23_tw_xy_w26));
SC_mod_mul mod_mul_26_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w26),.y_mul_in(mid23_tw_xy_w26),.z_mul_out(mid01_mid23_tw_xy_w26));
SC_mod_mul mod_mul_26_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w26),.y_mul_in(tmp4_tw_xy_w26_final),.z_mul_out(tw_modmul_w26));
SC_mod_mul mod_mul_27_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w27),.y_mul_in(tmp1_tw_xy_w27),.z_mul_out(mid01_tw_xy_w27));
SC_mod_mul mod_mul_27_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w27),.y_mul_in(tmp3_tw_xy_w27),.z_mul_out(mid23_tw_xy_w27));
SC_mod_mul mod_mul_27_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w27),.y_mul_in(mid23_tw_xy_w27),.z_mul_out(mid01_mid23_tw_xy_w27));
SC_mod_mul mod_mul_27_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w27),.y_mul_in(tmp4_tw_xy_w27_final),.z_mul_out(tw_modmul_w27));
SC_mod_mul mod_mul_28_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w28),.y_mul_in(tmp1_tw_xy_w28),.z_mul_out(mid01_tw_xy_w28));
SC_mod_mul mod_mul_28_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w28),.y_mul_in(tmp3_tw_xy_w28),.z_mul_out(mid23_tw_xy_w28));
SC_mod_mul mod_mul_28_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w28),.y_mul_in(mid23_tw_xy_w28),.z_mul_out(mid01_mid23_tw_xy_w28));
SC_mod_mul mod_mul_28_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w28),.y_mul_in(tmp4_tw_xy_w28_final),.z_mul_out(tw_modmul_w28));
SC_mod_mul mod_mul_29_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w29),.y_mul_in(tmp1_tw_xy_w29),.z_mul_out(mid01_tw_xy_w29));
SC_mod_mul mod_mul_29_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w29),.y_mul_in(tmp3_tw_xy_w29),.z_mul_out(mid23_tw_xy_w29));
SC_mod_mul mod_mul_29_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w29),.y_mul_in(mid23_tw_xy_w29),.z_mul_out(mid01_mid23_tw_xy_w29));
SC_mod_mul mod_mul_29_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w29),.y_mul_in(tmp4_tw_xy_w29_final),.z_mul_out(tw_modmul_w29));
SC_mod_mul mod_mul_30_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w30),.y_mul_in(tmp1_tw_xy_w30),.z_mul_out(mid01_tw_xy_w30));
SC_mod_mul mod_mul_30_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w30),.y_mul_in(tmp3_tw_xy_w30),.z_mul_out(mid23_tw_xy_w30));
SC_mod_mul mod_mul_30_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w30),.y_mul_in(mid23_tw_xy_w30),.z_mul_out(mid01_mid23_tw_xy_w30));
SC_mod_mul mod_mul_30_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w30),.y_mul_in(tmp4_tw_xy_w30_final),.z_mul_out(tw_modmul_w30));
SC_mod_mul mod_mul_31_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w31),.y_mul_in(tmp1_tw_xy_w31),.z_mul_out(mid01_tw_xy_w31));
SC_mod_mul mod_mul_31_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w31),.y_mul_in(tmp3_tw_xy_w31),.z_mul_out(mid23_tw_xy_w31));
SC_mod_mul mod_mul_31_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w31),.y_mul_in(mid23_tw_xy_w31),.z_mul_out(mid01_mid23_tw_xy_w31));
SC_mod_mul mod_mul_31_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w31),.y_mul_in(tmp4_tw_xy_w31_final),.z_mul_out(tw_modmul_w31));
SC_mod_mul mod_mul_32_mid01(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp0_tw_xy_w32),.y_mul_in(tmp1_tw_xy_w32),.z_mul_out(mid01_tw_xy_w32));
SC_mod_mul mod_mul_32_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(tmp2_tw_xy_w32),.y_mul_in(tmp3_tw_xy_w32),.z_mul_out(mid23_tw_xy_w32));
SC_mod_mul mod_mul_32_mid01_mid23(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_tw_xy_w32),.y_mul_in(mid23_tw_xy_w32),.z_mul_out(mid01_mid23_tw_xy_w32));
SC_mod_mul mod_mul_32_final(.clk(clk),.rstn(rstn),.SC_singal(SC_singal),.x_mul_in(mid01_mid23_tw_xy_w32),.y_mul_in(tmp4_tw_xy_w32_final),.z_mul_out(tw_modmul_w32));







endmodule

