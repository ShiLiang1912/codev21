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

module stage3_twiddle_modmul(
input wire  clk,
input wire rstn,
input wire enable,
input wire [3:0] parallel,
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
output wire step_done,
output wire step_done_backup
    );
	

wire vld;	
assign vld=enable;

reg [9:0] stage3_modmul_cnt;
always@(posedge clk or negedge rstn)begin
    if(!rstn)
    stage3_modmul_cnt<=0;
    else if(enable)begin
    stage3_modmul_cnt<=stage3_modmul_cnt+1'b1;
    end
    else begin
    stage3_modmul_cnt<=0;
    end
    end  





reg [9:0] stage3_modmul_cnt_d01;
reg [9:0] stage3_modmul_cnt_d02;
reg [9:0] stage3_modmul_cnt_d03;
reg [9:0] stage3_modmul_cnt_d04;
reg [9:0] stage3_modmul_cnt_d05;
reg [9:0] stage3_modmul_cnt_d06;
reg [9:0] stage3_modmul_cnt_d07;
reg [9:0] stage3_modmul_cnt_d08;
reg [9:0] stage3_modmul_cnt_d09;
reg [9:0] stage3_modmul_cnt_d10;
reg [9:0] stage3_modmul_cnt_d11;
reg [9:0] stage3_modmul_cnt_d12;
reg [9:0] stage3_modmul_cnt_d13;
reg [9:0] stage3_modmul_cnt_d14;
reg [9:0] stage3_modmul_cnt_d15;
reg [9:0] stage3_modmul_cnt_d16;
reg [9:0] stage3_modmul_cnt_d17;
reg [9:0] stage3_modmul_cnt_d18;
reg [9:0] stage3_modmul_cnt_d19;
reg [9:0] stage3_modmul_cnt_d20;
reg [9:0] stage3_modmul_cnt_d21;
reg [9:0] stage3_modmul_cnt_d22;




always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    stage3_modmul_cnt_d01 <= 10'd0;
    stage3_modmul_cnt_d02 <= 10'd0;
    stage3_modmul_cnt_d03 <= 10'd0;
    stage3_modmul_cnt_d04 <= 10'd0;
    stage3_modmul_cnt_d05 <= 10'd0;
    stage3_modmul_cnt_d06 <= 10'd0;
    stage3_modmul_cnt_d07 <= 10'd0;
    stage3_modmul_cnt_d08 <= 10'd0;
    stage3_modmul_cnt_d09 <= 10'd0;
    stage3_modmul_cnt_d10 <= 10'd0;
    stage3_modmul_cnt_d11 <= 10'd0;
    stage3_modmul_cnt_d12 <= 10'd0;
    stage3_modmul_cnt_d13 <= 10'd0;
    stage3_modmul_cnt_d14 <= 10'd0;
    stage3_modmul_cnt_d15 <= 10'd0;
    stage3_modmul_cnt_d16 <= 10'd0;
    stage3_modmul_cnt_d17 <= 10'd0;
    stage3_modmul_cnt_d18 <= 10'd0;
    stage3_modmul_cnt_d19 <= 10'd0;
    stage3_modmul_cnt_d20 <= 10'd0;
    stage3_modmul_cnt_d21 <= 10'd0;
    stage3_modmul_cnt_d22 <= 10'd0;

    
    
    
  end else begin
    stage3_modmul_cnt_d01 <= stage3_modmul_cnt;
    stage3_modmul_cnt_d02 <= stage3_modmul_cnt_d01;
    stage3_modmul_cnt_d03 <= stage3_modmul_cnt_d02;
    stage3_modmul_cnt_d04 <= stage3_modmul_cnt_d03;
    stage3_modmul_cnt_d05 <= stage3_modmul_cnt_d04;
    stage3_modmul_cnt_d06 <= stage3_modmul_cnt_d05;
    stage3_modmul_cnt_d07 <= stage3_modmul_cnt_d06;
    stage3_modmul_cnt_d08 <= stage3_modmul_cnt_d07;
    stage3_modmul_cnt_d09 <= stage3_modmul_cnt_d08;
    stage3_modmul_cnt_d10 <= stage3_modmul_cnt_d09;
    stage3_modmul_cnt_d11 <= stage3_modmul_cnt_d10;
    stage3_modmul_cnt_d12 <= stage3_modmul_cnt_d11;
    stage3_modmul_cnt_d13 <= stage3_modmul_cnt_d12;
    stage3_modmul_cnt_d14 <= stage3_modmul_cnt_d13;
    stage3_modmul_cnt_d15 <= stage3_modmul_cnt_d14;
    stage3_modmul_cnt_d16 <= stage3_modmul_cnt_d15;
    stage3_modmul_cnt_d17 <= stage3_modmul_cnt_d16;
    stage3_modmul_cnt_d18 <= stage3_modmul_cnt_d17;
    stage3_modmul_cnt_d19 <= stage3_modmul_cnt_d18;
    stage3_modmul_cnt_d20 <= stage3_modmul_cnt_d19;
    stage3_modmul_cnt_d21 <= stage3_modmul_cnt_d20;
    stage3_modmul_cnt_d22 <= stage3_modmul_cnt_d21;
    
    
  end
end
	
	


//wire  stage3_modmul_phase_t = stage3_modmul_cnt_d22[7]; // 0~15 æµ ï½ˆã€?16ç¼??
wire  stage3_modmul_phase_t = stage3_modmul_cnt_d09[9]; // 0~15 æµ ï½ˆã€?16ç¼??
wire [4:0] stage3_modmul_phase_x = stage3_modmul_cnt[8:4]; // å§£å¿•ç²?4é›ã„¦æ¹?
wire  [3:0] stage3_modmul_phase_y = stage3_modmul_cnt[3:0]; // 

wire [`DW-1:0] tw_z_w01;
wire [`DW-1:0] tw_z_w02;
wire [`DW-1:0] tw_z_w03;
wire [`DW-1:0] tw_z_w04;
wire [`DW-1:0] tw_z_w05;
wire [`DW-1:0] tw_z_w06;
wire [`DW-1:0] tw_z_w07;
wire [`DW-1:0] tw_z_w08;
wire [`DW-1:0] tw_z_w09;
wire [`DW-1:0] tw_z_w10;
wire [`DW-1:0] tw_z_w11;
wire [`DW-1:0] tw_z_w12;
wire [`DW-1:0] tw_z_w13;
wire [`DW-1:0] tw_z_w14;
wire [`DW-1:0] tw_z_w15;
wire [`DW-1:0] tw_z_w16;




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


wire [`DW-1:0] tw_xyz_w01  ;
wire [`DW-1:0] tw_xyz_w02  ;
wire [`DW-1:0] tw_xyz_w03  ;
wire [`DW-1:0] tw_xyz_w04  ;
wire [`DW-1:0] tw_xyz_w05  ;
wire [`DW-1:0] tw_xyz_w06  ;
wire [`DW-1:0] tw_xyz_w07  ;
wire [`DW-1:0] tw_xyz_w08  ;
wire [`DW-1:0] tw_xyz_w09  ;
wire [`DW-1:0] tw_xyz_w10  ;
wire [`DW-1:0] tw_xyz_w11  ;
wire [`DW-1:0] tw_xyz_w12  ;
wire [`DW-1:0] tw_xyz_w13  ;
wire [`DW-1:0] tw_xyz_w14  ;
wire [`DW-1:0] tw_xyz_w15  ;
wire [`DW-1:0] tw_xyz_w16  ;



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


    end
end

//assign step_done = step_done_r23; // å¯æ ¹æ®éœ€æ±‚ä¿®æ”¹è¾“å‡ºå»¶è¿Ÿçº§
//assign step_done = step_done_r23; // å?

//assign step_done = step_done_r11; // å?
//assign step_done = step_done_r10; // å?
////assign step_done = step_done_r09; // å?

//assign step_done_backup = step_done_r07; // å?


//assign step_done = step_done_r21; // å?

//assign step_done_backup = step_done_r19; // å?

assign step_done = step_done_r09; // å?

assign step_done_backup = step_done_r07; // å?

wire [`DW-1:0] stage3_tw_x_rd_data;
wire [`DW-1:0] stage3_tw_y_rd_data;
wire [`DW*16-1:0] stage3_tw_z_rd_data;

wire [4:0]stage3_rom_tw_x_addr;
wire [5:0]stage3_rom_tw_y_addr;
wire stage3_rom_tw_z_addr;

assign stage3_rom_tw_x_addr=stage3_modmul_phase_x;
assign stage3_rom_tw_y_addr=parallel+(stage3_modmul_phase_y << 2);
assign stage3_rom_tw_z_addr=1'b0;



//////65536 NTT/INTT  DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(36),
    .DATA_DEPTH(32)
) stage3_ram_tw_x_w36_d32  (
    .clka(clk),
    .ena(enable),
    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
    .addra(stage3_rom_tw_x_addr),
    .dina(36'd0),
    .douta(stage3_tw_x_rd_data)
);

////65536 NTT/INTT  DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(36),
    .DATA_DEPTH(64)
) stage3_ram_tw_y_w36_d64  (
    .clka(clk),
    .ena(enable),
    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
    .addra(stage3_rom_tw_y_addr),
    .dina(36'd0),
    .douta(stage3_tw_y_rd_data)
);
////65536 NTT/INTT  DATA_WIDTH_36

single_port_ram #(
    .DATA_WIDTH(576),
    .DATA_DEPTH(2)
) stage3_ram_tw_z_w16x36_d1  (
    .clka(clk),
    .ena(enable),
    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
    .addra(stage3_rom_tw_z_addr),
    .dina(576'd0),
    .douta(stage3_tw_z_rd_data)
);



////////65536 NTT/INTT  DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(45),
//    .DATA_DEPTH(32)
//) stage3_ram_tw_x_w45_d32  (
//    .clka(clk),
//    .ena(enable),
//    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
//    .addra(stage3_rom_tw_x_addr),
//    .dina(45'd0),
//    .douta(stage3_tw_x_rd_data)
//);
////////65536 NTT/INTT  DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(45),
//    .DATA_DEPTH(64)
//) stage3_ram_tw_y_w45_d64  (
//    .clka(clk),
//    .ena(enable),
//    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
//    .addra(stage3_rom_tw_y_addr),
//    .dina(45'd0),
//    .douta(stage3_tw_y_rd_data)
//);
////////65536 NTT/INTT  DATA_WIDTH_45

//single_port_ram #(
//    .DATA_WIDTH(720),
//    .DATA_DEPTH(2)
//) stage3_ram_tw_z_w16x45_d1  (
//    .clka(clk),
//    .ena(enable),
//    .wea(1'b0),   // ÔËÐÐÊ±Ö»¶Á
//    .addra(stage3_rom_tw_z_addr),
//    .dina(720'd0),
//    .douta(stage3_tw_z_rd_data)
//);






assign {tw_z_w01, tw_z_w02, tw_z_w03, tw_z_w04, tw_z_w05, tw_z_w06, tw_z_w07, tw_z_w08,tw_z_w09, tw_z_w10, tw_z_w11, tw_z_w12, tw_z_w13, tw_z_w14, tw_z_w15, tw_z_w16}= stage3_tw_z_rd_data;

SC_mod_mul mod_mul_1(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w01));
SC_mod_mul mod_mul_2(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w02));
SC_mod_mul mod_mul_3(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w03));
SC_mod_mul mod_mul_4(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w04));
SC_mod_mul mod_mul_5(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w05));
SC_mod_mul mod_mul_6(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w06));
SC_mod_mul mod_mul_7(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w07));
SC_mod_mul mod_mul_8(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w08));
SC_mod_mul mod_mul_9(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w09));
SC_mod_mul mod_mul_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w10));
SC_mod_mul mod_mul_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w11));
SC_mod_mul mod_mul_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w12));
SC_mod_mul mod_mul_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w13));
SC_mod_mul mod_mul_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w14));
SC_mod_mul mod_mul_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w15));
SC_mod_mul mod_mul_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(stage3_tw_x_rd_data),.y_mul_in(stage3_tw_y_rd_data),.z_mul_out(tw_xy_w16));

reg [`DW-1:0] tw_z_w01_d1, tw_z_w01_d2, tw_z_w01_d3, tw_z_w01_d4;
wire [`DW-1:0] tw_z_w01_final;

reg [`DW-1:0] tw_z_w02_d1, tw_z_w02_d2, tw_z_w02_d3, tw_z_w02_d4;
wire [`DW-1:0] tw_z_w02_final;

reg [`DW-1:0] tw_z_w03_d1, tw_z_w03_d2, tw_z_w03_d3, tw_z_w03_d4;
wire [`DW-1:0] tw_z_w03_final;

reg [`DW-1:0] tw_z_w04_d1, tw_z_w04_d2, tw_z_w04_d3, tw_z_w04_d4;
wire [`DW-1:0] tw_z_w04_final;

reg [`DW-1:0] tw_z_w05_d1, tw_z_w05_d2, tw_z_w05_d3, tw_z_w05_d4;
wire [`DW-1:0] tw_z_w05_final;

reg [`DW-1:0] tw_z_w06_d1, tw_z_w06_d2, tw_z_w06_d3, tw_z_w06_d4;
wire [`DW-1:0] tw_z_w06_final;

reg [`DW-1:0] tw_z_w07_d1, tw_z_w07_d2, tw_z_w07_d3, tw_z_w07_d4;
wire [`DW-1:0] tw_z_w07_final;

reg [`DW-1:0] tw_z_w08_d1, tw_z_w08_d2, tw_z_w08_d3, tw_z_w08_d4;
wire [`DW-1:0] tw_z_w08_final;

reg [`DW-1:0] tw_z_w09_d1, tw_z_w09_d2, tw_z_w09_d3, tw_z_w09_d4;
wire [`DW-1:0] tw_z_w09_final;

reg [`DW-1:0] tw_z_w10_d1, tw_z_w10_d2, tw_z_w10_d3, tw_z_w10_d4;
wire [`DW-1:0] tw_z_w10_final;

reg [`DW-1:0] tw_z_w11_d1, tw_z_w11_d2, tw_z_w11_d3, tw_z_w11_d4;
wire [`DW-1:0] tw_z_w11_final;

reg [`DW-1:0] tw_z_w12_d1, tw_z_w12_d2, tw_z_w12_d3, tw_z_w12_d4;
wire [`DW-1:0] tw_z_w12_final;

reg [`DW-1:0] tw_z_w13_d1, tw_z_w13_d2, tw_z_w13_d3, tw_z_w13_d4;
wire [`DW-1:0] tw_z_w13_final;

reg [`DW-1:0] tw_z_w14_d1, tw_z_w14_d2, tw_z_w14_d3, tw_z_w14_d4;
wire [`DW-1:0] tw_z_w14_final;

reg [`DW-1:0] tw_z_w15_d1, tw_z_w15_d2, tw_z_w15_d3, tw_z_w15_d4;
wire [`DW-1:0] tw_z_w15_final;

reg [`DW-1:0] tw_z_w16_d1, tw_z_w16_d2, tw_z_w16_d3, tw_z_w16_d4;
wire [`DW-1:0] tw_z_w16_final;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w01_d1 <= 36'b0;
        tw_z_w01_d2 <= 36'b0;
        tw_z_w01_d3 <= 36'b0;
        tw_z_w01_d4 <= 36'b0;
    end else begin
        tw_z_w01_d1 <= tw_z_w01; // µÚ1ÅÄ
        tw_z_w01_d2 <= tw_z_w01_d1; // µÚ2ÅÄ
        tw_z_w01_d3 <= tw_z_w01_d2; // µÚ3ÅÄ
        tw_z_w01_d4 <= tw_z_w01_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w02_d1 <= 36'b0;
        tw_z_w02_d2 <= 36'b0;
        tw_z_w02_d3 <= 36'b0;
        tw_z_w02_d4 <= 36'b0;
    end else begin
        tw_z_w02_d1 <= tw_z_w02; // µÚ1ÅÄ
        tw_z_w02_d2 <= tw_z_w02_d1; // µÚ2ÅÄ
        tw_z_w02_d3 <= tw_z_w02_d2; // µÚ3ÅÄ
        tw_z_w02_d4 <= tw_z_w02_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w03_d1 <= 36'b0;
        tw_z_w03_d2 <= 36'b0;
        tw_z_w03_d3 <= 36'b0;
        tw_z_w03_d4 <= 36'b0;
    end else begin
        tw_z_w03_d1 <= tw_z_w03; // µÚ1ÅÄ
        tw_z_w03_d2 <= tw_z_w03_d1; // µÚ2ÅÄ
        tw_z_w03_d3 <= tw_z_w03_d2; // µÚ3ÅÄ
        tw_z_w03_d4 <= tw_z_w03_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w04_d1 <= 36'b0;
        tw_z_w04_d2 <= 36'b0;
        tw_z_w04_d3 <= 36'b0;
        tw_z_w04_d4 <= 36'b0;
    end else begin
        tw_z_w04_d1 <= tw_z_w04; // µÚ1ÅÄ
        tw_z_w04_d2 <= tw_z_w04_d1; // µÚ2ÅÄ
        tw_z_w04_d3 <= tw_z_w04_d2; // µÚ3ÅÄ
        tw_z_w04_d4 <= tw_z_w04_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w05_d1 <= 36'b0;
        tw_z_w05_d2 <= 36'b0;
        tw_z_w05_d3 <= 36'b0;
        tw_z_w05_d4 <= 36'b0;
    end else begin
        tw_z_w05_d1 <= tw_z_w05; // µÚ1ÅÄ
        tw_z_w05_d2 <= tw_z_w05_d1; // µÚ2ÅÄ
        tw_z_w05_d3 <= tw_z_w05_d2; // µÚ3ÅÄ
        tw_z_w05_d4 <= tw_z_w05_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w06_d1 <= 36'b0;
        tw_z_w06_d2 <= 36'b0;
        tw_z_w06_d3 <= 36'b0;
        tw_z_w06_d4 <= 36'b0;
    end else begin
        tw_z_w06_d1 <= tw_z_w06; // µÚ1ÅÄ
        tw_z_w06_d2 <= tw_z_w06_d1; // µÚ2ÅÄ
        tw_z_w06_d3 <= tw_z_w06_d2; // µÚ3ÅÄ
        tw_z_w06_d4 <= tw_z_w06_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w07_d1 <= 36'b0;
        tw_z_w07_d2 <= 36'b0;
        tw_z_w07_d3 <= 36'b0;
        tw_z_w07_d4 <= 36'b0;
    end else begin
        tw_z_w07_d1 <= tw_z_w07; // µÚ1ÅÄ
        tw_z_w07_d2 <= tw_z_w07_d1; // µÚ2ÅÄ
        tw_z_w07_d3 <= tw_z_w07_d2; // µÚ3ÅÄ
        tw_z_w07_d4 <= tw_z_w07_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w08_d1 <= 36'b0;
        tw_z_w08_d2 <= 36'b0;
        tw_z_w08_d3 <= 36'b0;
        tw_z_w08_d4 <= 36'b0;
    end else begin
        tw_z_w08_d1 <= tw_z_w08; // µÚ1ÅÄ
        tw_z_w08_d2 <= tw_z_w08_d1; // µÚ2ÅÄ
        tw_z_w08_d3 <= tw_z_w08_d2; // µÚ3ÅÄ
        tw_z_w08_d4 <= tw_z_w08_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w09_d1 <= 36'b0;
        tw_z_w09_d2 <= 36'b0;
        tw_z_w09_d3 <= 36'b0;
        tw_z_w09_d4 <= 36'b0;
    end else begin
        tw_z_w09_d1 <= tw_z_w09; // µÚ1ÅÄ
        tw_z_w09_d2 <= tw_z_w09_d1; // µÚ2ÅÄ
        tw_z_w09_d3 <= tw_z_w09_d2; // µÚ3ÅÄ
        tw_z_w09_d4 <= tw_z_w09_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w10_d1 <= 36'b0;
        tw_z_w10_d2 <= 36'b0;
        tw_z_w10_d3 <= 36'b0;
        tw_z_w10_d4 <= 36'b0;
    end else begin
        tw_z_w10_d1 <= tw_z_w10; // µÚ1ÅÄ
        tw_z_w10_d2 <= tw_z_w10_d1; // µÚ2ÅÄ
        tw_z_w10_d3 <= tw_z_w10_d2; // µÚ3ÅÄ
        tw_z_w10_d4 <= tw_z_w10_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w11_d1 <= 36'b0;
        tw_z_w11_d2 <= 36'b0;
        tw_z_w11_d3 <= 36'b0;
        tw_z_w11_d4 <= 36'b0;
    end else begin
        tw_z_w11_d1 <= tw_z_w11; // µÚ1ÅÄ
        tw_z_w11_d2 <= tw_z_w11_d1; // µÚ2ÅÄ
        tw_z_w11_d3 <= tw_z_w11_d2; // µÚ3ÅÄ
        tw_z_w11_d4 <= tw_z_w11_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w12_d1 <= 36'b0;
        tw_z_w12_d2 <= 36'b0;
        tw_z_w12_d3 <= 36'b0;
        tw_z_w12_d4 <= 36'b0;
    end else begin
        tw_z_w12_d1 <= tw_z_w12; // µÚ1ÅÄ
        tw_z_w12_d2 <= tw_z_w12_d1; // µÚ2ÅÄ
        tw_z_w12_d3 <= tw_z_w12_d2; // µÚ3ÅÄ
        tw_z_w12_d4 <= tw_z_w12_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w13_d1 <= 36'b0;
        tw_z_w13_d2 <= 36'b0;
        tw_z_w13_d3 <= 36'b0;
        tw_z_w13_d4 <= 36'b0;
    end else begin
        tw_z_w13_d1 <= tw_z_w13; // µÚ1ÅÄ
        tw_z_w13_d2 <= tw_z_w13_d1; // µÚ2ÅÄ
        tw_z_w13_d3 <= tw_z_w13_d2; // µÚ3ÅÄ
        tw_z_w13_d4 <= tw_z_w13_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w14_d1 <= 36'b0;
        tw_z_w14_d2 <= 36'b0;
        tw_z_w14_d3 <= 36'b0;
        tw_z_w14_d4 <= 36'b0;
    end else begin
        tw_z_w14_d1 <= tw_z_w14; // µÚ1ÅÄ
        tw_z_w14_d2 <= tw_z_w14_d1; // µÚ2ÅÄ
        tw_z_w14_d3 <= tw_z_w14_d2; // µÚ3ÅÄ
        tw_z_w14_d4 <= tw_z_w14_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w15_d1 <= 36'b0;
        tw_z_w15_d2 <= 36'b0;
        tw_z_w15_d3 <= 36'b0;
        tw_z_w15_d4 <= 36'b0;
    end else begin
        tw_z_w15_d1 <= tw_z_w15; // µÚ1ÅÄ
        tw_z_w15_d2 <= tw_z_w15_d1; // µÚ2ÅÄ
        tw_z_w15_d3 <= tw_z_w15_d2; // µÚ3ÅÄ
        tw_z_w15_d4 <= tw_z_w15_d3; // µÚ4ÅÄ
    end
end

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        tw_z_w16_d1 <= 36'b0;
        tw_z_w16_d2 <= 36'b0;
        tw_z_w16_d3 <= 36'b0;
        tw_z_w16_d4 <= 36'b0;
    end else begin
        tw_z_w16_d1 <= tw_z_w16; // µÚ1ÅÄ
        tw_z_w16_d2 <= tw_z_w16_d1; // µÚ2ÅÄ
        tw_z_w16_d3 <= tw_z_w16_d2; // µÚ3ÅÄ
        tw_z_w16_d4 <= tw_z_w16_d3; // µÚ4ÅÄ
    end
end

assign tw_z_w01_final = tw_z_w01_d4;
assign tw_z_w02_final = tw_z_w02_d4;
assign tw_z_w03_final = tw_z_w03_d4;
assign tw_z_w04_final = tw_z_w04_d4;
assign tw_z_w05_final = tw_z_w05_d4;
assign tw_z_w06_final = tw_z_w06_d4;
assign tw_z_w07_final = tw_z_w07_d4;
assign tw_z_w08_final = tw_z_w08_d4;
assign tw_z_w09_final = tw_z_w09_d4;
assign tw_z_w10_final = tw_z_w10_d4;
assign tw_z_w11_final = tw_z_w11_d4;
assign tw_z_w12_final = tw_z_w12_d4;
assign tw_z_w13_final = tw_z_w13_d4;
assign tw_z_w14_final = tw_z_w14_d4;
assign tw_z_w15_final = tw_z_w15_d4;
assign tw_z_w16_final = tw_z_w16_d4;
//reg [`DW-1:0] tw_z_w01_d1, tw_z_w01_d2, tw_z_w01_d3, tw_z_w01_d4;
//wire [`DW-1:0] tw_z_w01_final;

//reg [`DW-1:0] tw_z_w02_d1, tw_z_w02_d2, tw_z_w02_d3, tw_z_w02_d4;
//wire [`DW-1:0] tw_z_w02_final;

//reg [`DW-1:0] tw_z_w03_d1, tw_z_w03_d2, tw_z_w03_d3, tw_z_w03_d4;
//wire [`DW-1:0] tw_z_w03_final;

//reg [`DW-1:0] tw_z_w04_d1, tw_z_w04_d2, tw_z_w04_d3, tw_z_w04_d4;
//wire [`DW-1:0] tw_z_w04_final;

//reg [`DW-1:0] tw_z_w05_d1, tw_z_w05_d2, tw_z_w05_d3, tw_z_w05_d4;
//wire [`DW-1:0] tw_z_w05_final;

//reg [`DW-1:0] tw_z_w06_d1, tw_z_w06_d2, tw_z_w06_d3, tw_z_w06_d4;
//wire [`DW-1:0] tw_z_w06_final;

//reg [`DW-1:0] tw_z_w07_d1, tw_z_w07_d2, tw_z_w07_d3, tw_z_w07_d4;
//wire [`DW-1:0] tw_z_w07_final;

//reg [`DW-1:0] tw_z_w08_d1, tw_z_w08_d2, tw_z_w08_d3, tw_z_w08_d4;
//wire [`DW-1:0] tw_z_w08_final;

//reg [`DW-1:0] tw_z_w09_d1, tw_z_w09_d2, tw_z_w09_d3, tw_z_w09_d4;
//wire [`DW-1:0] tw_z_w09_final;

//reg [`DW-1:0] tw_z_w10_d1, tw_z_w10_d2, tw_z_w10_d3, tw_z_w10_d4;
//wire [`DW-1:0] tw_z_w10_final;

//reg [`DW-1:0] tw_z_w11_d1, tw_z_w11_d2, tw_z_w11_d3, tw_z_w11_d4;
//wire [`DW-1:0] tw_z_w11_final;

//reg [`DW-1:0] tw_z_w12_d1, tw_z_w12_d2, tw_z_w12_d3, tw_z_w12_d4;
//wire [`DW-1:0] tw_z_w12_final;

//reg [`DW-1:0] tw_z_w13_d1, tw_z_w13_d2, tw_z_w13_d3, tw_z_w13_d4;
//wire [`DW-1:0] tw_z_w13_final;

//reg [`DW-1:0] tw_z_w14_d1, tw_z_w14_d2, tw_z_w14_d3, tw_z_w14_d4;
//wire [`DW-1:0] tw_z_w14_final;

//reg [`DW-1:0] tw_z_w15_d1, tw_z_w15_d2, tw_z_w15_d3, tw_z_w15_d4;
//wire [`DW-1:0] tw_z_w15_final;

//reg [`DW-1:0] tw_z_w16_d1, tw_z_w16_d2, tw_z_w16_d3, tw_z_w16_d4;
//wire [`DW-1:0] tw_z_w16_final;

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w01_d1 <= 36'b0;
//        tw_z_w01_d2 <= 36'b0;
//        tw_z_w01_d3 <= 36'b0;
//        tw_z_w01_d4 <= 36'b0;
//    end else begin
//        tw_z_w01_d1 <= tw_z_w01; // ç¬?1æ‹?
//        tw_z_w01_d2 <= tw_z_w01_d1; // ç¬?2æ‹?
//        tw_z_w01_d3 <= tw_z_w01_d2; // ç¬?3æ‹?
//        tw_z_w01_d4 <= tw_z_w01_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w02_d1 <= 36'b0;
//        tw_z_w02_d2 <= 36'b0;
//        tw_z_w02_d3 <= 36'b0;
//        tw_z_w02_d4 <= 36'b0;
//    end else begin
//        tw_z_w02_d1 <= tw_z_w02; // ç¬?1æ‹?
//        tw_z_w02_d2 <= tw_z_w02_d1; // ç¬?2æ‹?
//        tw_z_w02_d3 <= tw_z_w02_d2; // ç¬?3æ‹?
//        tw_z_w02_d4 <= tw_z_w02_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w03_d1 <= 36'b0;
//        tw_z_w03_d2 <= 36'b0;
//        tw_z_w03_d3 <= 36'b0;
//        tw_z_w03_d4 <= 36'b0;
//    end else begin
//        tw_z_w03_d1 <= tw_z_w03; // ç¬?1æ‹?
//        tw_z_w03_d2 <= tw_z_w03_d1; // ç¬?2æ‹?
//        tw_z_w03_d3 <= tw_z_w03_d2; // ç¬?3æ‹?
//        tw_z_w03_d4 <= tw_z_w03_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w04_d1 <= 36'b0;
//        tw_z_w04_d2 <= 36'b0;
//        tw_z_w04_d3 <= 36'b0;
//        tw_z_w04_d4 <= 36'b0;
//    end else begin
//        tw_z_w04_d1 <= tw_z_w04; // ç¬?1æ‹?
//        tw_z_w04_d2 <= tw_z_w04_d1; // ç¬?2æ‹?
//        tw_z_w04_d3 <= tw_z_w04_d2; // ç¬?3æ‹?
//        tw_z_w04_d4 <= tw_z_w04_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w05_d1 <= 36'b0;
//        tw_z_w05_d2 <= 36'b0;
//        tw_z_w05_d3 <= 36'b0;
//        tw_z_w05_d4 <= 36'b0;
//    end else begin
//        tw_z_w05_d1 <= tw_z_w05; // ç¬?1æ‹?
//        tw_z_w05_d2 <= tw_z_w05_d1; // ç¬?2æ‹?
//        tw_z_w05_d3 <= tw_z_w05_d2; // ç¬?3æ‹?
//        tw_z_w05_d4 <= tw_z_w05_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w06_d1 <= 36'b0;
//        tw_z_w06_d2 <= 36'b0;
//        tw_z_w06_d3 <= 36'b0;
//        tw_z_w06_d4 <= 36'b0;
//    end else begin
//        tw_z_w06_d1 <= tw_z_w06; // ç¬?1æ‹?
//        tw_z_w06_d2 <= tw_z_w06_d1; // ç¬?2æ‹?
//        tw_z_w06_d3 <= tw_z_w06_d2; // ç¬?3æ‹?
//        tw_z_w06_d4 <= tw_z_w06_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w07_d1 <= 36'b0;
//        tw_z_w07_d2 <= 36'b0;
//        tw_z_w07_d3 <= 36'b0;
//        tw_z_w07_d4 <= 36'b0;
//    end else begin
//        tw_z_w07_d1 <= tw_z_w07; // ç¬?1æ‹?
//        tw_z_w07_d2 <= tw_z_w07_d1; // ç¬?2æ‹?
//        tw_z_w07_d3 <= tw_z_w07_d2; // ç¬?3æ‹?
//        tw_z_w07_d4 <= tw_z_w07_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w08_d1 <= 36'b0;
//        tw_z_w08_d2 <= 36'b0;
//        tw_z_w08_d3 <= 36'b0;
//        tw_z_w08_d4 <= 36'b0;
//    end else begin
//        tw_z_w08_d1 <= tw_z_w08; // ç¬?1æ‹?
//        tw_z_w08_d2 <= tw_z_w08_d1; // ç¬?2æ‹?
//        tw_z_w08_d3 <= tw_z_w08_d2; // ç¬?3æ‹?
//        tw_z_w08_d4 <= tw_z_w08_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w09_d1 <= 36'b0;
//        tw_z_w09_d2 <= 36'b0;
//        tw_z_w09_d3 <= 36'b0;
//        tw_z_w09_d4 <= 36'b0;
//    end else begin
//        tw_z_w09_d1 <= tw_z_w09; // ç¬?1æ‹?
//        tw_z_w09_d2 <= tw_z_w09_d1; // ç¬?2æ‹?
//        tw_z_w09_d3 <= tw_z_w09_d2; // ç¬?3æ‹?
//        tw_z_w09_d4 <= tw_z_w09_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w10_d1 <= 36'b0;
//        tw_z_w10_d2 <= 36'b0;
//        tw_z_w10_d3 <= 36'b0;
//        tw_z_w10_d4 <= 36'b0;
//    end else begin
//        tw_z_w10_d1 <= tw_z_w10; // ç¬?1æ‹?
//        tw_z_w10_d2 <= tw_z_w10_d1; // ç¬?2æ‹?
//        tw_z_w10_d3 <= tw_z_w10_d2; // ç¬?3æ‹?
//        tw_z_w10_d4 <= tw_z_w10_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w11_d1 <= 36'b0;
//        tw_z_w11_d2 <= 36'b0;
//        tw_z_w11_d3 <= 36'b0;
//        tw_z_w11_d4 <= 36'b0;
//    end else begin
//        tw_z_w11_d1 <= tw_z_w11; // ç¬?1æ‹?
//        tw_z_w11_d2 <= tw_z_w11_d1; // ç¬?2æ‹?
//        tw_z_w11_d3 <= tw_z_w11_d2; // ç¬?3æ‹?
//        tw_z_w11_d4 <= tw_z_w11_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w12_d1 <= 36'b0;
//        tw_z_w12_d2 <= 36'b0;
//        tw_z_w12_d3 <= 36'b0;
//        tw_z_w12_d4 <= 36'b0;
//    end else begin
//        tw_z_w12_d1 <= tw_z_w12; // ç¬?1æ‹?
//        tw_z_w12_d2 <= tw_z_w12_d1; // ç¬?2æ‹?
//        tw_z_w12_d3 <= tw_z_w12_d2; // ç¬?3æ‹?
//        tw_z_w12_d4 <= tw_z_w12_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w13_d1 <= 36'b0;
//        tw_z_w13_d2 <= 36'b0;
//        tw_z_w13_d3 <= 36'b0;
//        tw_z_w13_d4 <= 36'b0;
//    end else begin
//        tw_z_w13_d1 <= tw_z_w13; // ç¬?1æ‹?
//        tw_z_w13_d2 <= tw_z_w13_d1; // ç¬?2æ‹?
//        tw_z_w13_d3 <= tw_z_w13_d2; // ç¬?3æ‹?
//        tw_z_w13_d4 <= tw_z_w13_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w14_d1 <= 36'b0;
//        tw_z_w14_d2 <= 36'b0;
//        tw_z_w14_d3 <= 36'b0;
//        tw_z_w14_d4 <= 36'b0;
//    end else begin
//        tw_z_w14_d1 <= tw_z_w14; // ç¬?1æ‹?
//        tw_z_w14_d2 <= tw_z_w14_d1; // ç¬?2æ‹?
//        tw_z_w14_d3 <= tw_z_w14_d2; // ç¬?3æ‹?
//        tw_z_w14_d4 <= tw_z_w14_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w15_d1 <= 36'b0;
//        tw_z_w15_d2 <= 36'b0;
//        tw_z_w15_d3 <= 36'b0;
//        tw_z_w15_d4 <= 36'b0;
//    end else begin
//        tw_z_w15_d1 <= tw_z_w15; // ç¬?1æ‹?
//        tw_z_w15_d2 <= tw_z_w15_d1; // ç¬?2æ‹?
//        tw_z_w15_d3 <= tw_z_w15_d2; // ç¬?3æ‹?
//        tw_z_w15_d4 <= tw_z_w15_d3; // ç¬?4æ‹?
//    end
//end

//always @(posedge clk or negedge rstn) begin
//    if (!rstn) begin
//        tw_z_w16_d1 <= 36'b0;
//        tw_z_w16_d2 <= 36'b0;
//        tw_z_w16_d3 <= 36'b0;
//        tw_z_w16_d4 <= 36'b0;
//    end else begin
//        tw_z_w16_d1 <= tw_z_w16; // ç¬?1æ‹?
//        tw_z_w16_d2 <= tw_z_w16_d1; // ç¬?2æ‹?
//        tw_z_w16_d3 <= tw_z_w16_d2; // ç¬?3æ‹?
//        tw_z_w16_d4 <= tw_z_w16_d3; // ç¬?4æ‹?
//    end
//end

//assign tw_z_w01_final = tw_z_w01_d4;
//assign tw_z_w02_final = tw_z_w02_d4;
//assign tw_z_w03_final = tw_z_w03_d4;
//assign tw_z_w04_final = tw_z_w04_d4;
//assign tw_z_w05_final = tw_z_w05_d4;
//assign tw_z_w06_final = tw_z_w06_d4;
//assign tw_z_w07_final = tw_z_w07_d4;
//assign tw_z_w08_final = tw_z_w08_d4;
//assign tw_z_w09_final = tw_z_w09_d4;
//assign tw_z_w10_final = tw_z_w10_d4;
//assign tw_z_w11_final = tw_z_w11_d4;
//assign tw_z_w12_final = tw_z_w12_d4;
//assign tw_z_w13_final = tw_z_w13_d4;
//assign tw_z_w14_final = tw_z_w14_d4;
//assign tw_z_w15_final = tw_z_w15_d4;
//assign tw_z_w16_final = tw_z_w16_d4;

// =====================================================
// tw_z delay pipeline (16 lanes, depth=4)
// shift only when vld=1, hold when vld=0 (low power)
// =====================================================
/*
// 1) pack inputs tw_z_w01~tw_z_w16 into an array
wire [`DW-1:0] tw_z_w [1:16];

assign tw_z_w[ 1] = tw_z_w01;
assign tw_z_w[ 2] = tw_z_w02;
assign tw_z_w[ 3] = tw_z_w03;
assign tw_z_w[ 4] = tw_z_w04;
assign tw_z_w[ 5] = tw_z_w05;
assign tw_z_w[ 6] = tw_z_w06;
assign tw_z_w[ 7] = tw_z_w07;
assign tw_z_w[ 8] = tw_z_w08;
assign tw_z_w[ 9] = tw_z_w09;
assign tw_z_w[10] = tw_z_w10;
assign tw_z_w[11] = tw_z_w11;
assign tw_z_w[12] = tw_z_w12;
assign tw_z_w[13] = tw_z_w13;
assign tw_z_w[14] = tw_z_w14;
assign tw_z_w[15] = tw_z_w15;
assign tw_z_w[16] = tw_z_w16;

// 2) delay array: [lane][stage]
reg [`DW-1:0] tw_z_dly [1:16][1:4];

integer twz_i;
integer twz_d;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        for (twz_i = 1; twz_i <= 16; twz_i = twz_i + 1) begin
            for (twz_d = 1; twz_d <= 4; twz_d = twz_d + 1) begin
                tw_z_dly[twz_i][twz_d] <= {(`DW){1'b0}};
            end
        end
    end
    else if (vld) begin
        // shift when valid
        for (twz_i = 1; twz_i <= 16; twz_i = twz_i + 1) begin
            tw_z_dly[twz_i][1] <= tw_z_w[twz_i];
            for (twz_d = 2; twz_d <= 4; twz_d = twz_d + 1) begin
                tw_z_dly[twz_i][twz_d] <= tw_z_dly[twz_i][twz_d-1];
            end
        end
    end
    // else: vld=0 -> hold value (no assignment, minimum toggle)
end

// 3) outputs (stage 4)
wire [`DW-1:0] tw_z_w01_final;
wire [`DW-1:0] tw_z_w02_final;
wire [`DW-1:0] tw_z_w03_final;
wire [`DW-1:0] tw_z_w04_final;
wire [`DW-1:0] tw_z_w05_final;
wire [`DW-1:0] tw_z_w06_final;
wire [`DW-1:0] tw_z_w07_final;
wire [`DW-1:0] tw_z_w08_final;
wire [`DW-1:0] tw_z_w09_final;
wire [`DW-1:0] tw_z_w10_final;
wire [`DW-1:0] tw_z_w11_final;
wire [`DW-1:0] tw_z_w12_final;
wire [`DW-1:0] tw_z_w13_final;
wire [`DW-1:0] tw_z_w14_final;
wire [`DW-1:0] tw_z_w15_final;
wire [`DW-1:0] tw_z_w16_final;

assign tw_z_w01_final = tw_z_dly[ 1][4];
assign tw_z_w02_final = tw_z_dly[ 2][4];
assign tw_z_w03_final = tw_z_dly[ 3][4];
assign tw_z_w04_final = tw_z_dly[ 4][4];
assign tw_z_w05_final = tw_z_dly[ 5][4];
assign tw_z_w06_final = tw_z_dly[ 6][4];
assign tw_z_w07_final = tw_z_dly[ 7][4];
assign tw_z_w08_final = tw_z_dly[ 8][4];
assign tw_z_w09_final = tw_z_dly[ 9][4];
assign tw_z_w10_final = tw_z_dly[10][4];
assign tw_z_w11_final = tw_z_dly[11][4];
assign tw_z_w12_final = tw_z_dly[12][4];
assign tw_z_w13_final = tw_z_dly[13][4];
assign tw_z_w14_final = tw_z_dly[14][4];
assign tw_z_w15_final = tw_z_dly[15][4];
assign tw_z_w16_final = tw_z_dly[16][4];
*/

SC_mod_mul mod_mul_final_1(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w01),.y_mul_in(tw_z_w01_final),.z_mul_out(tw_xyz_w01));
SC_mod_mul mod_mul_final_2(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w02),.y_mul_in(tw_z_w02_final),.z_mul_out(tw_xyz_w02));
SC_mod_mul mod_mul_final_3(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w03),.y_mul_in(tw_z_w03_final),.z_mul_out(tw_xyz_w03));
SC_mod_mul mod_mul_final_4(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w04),.y_mul_in(tw_z_w04_final),.z_mul_out(tw_xyz_w04));
SC_mod_mul mod_mul_final_5(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w05),.y_mul_in(tw_z_w05_final),.z_mul_out(tw_xyz_w05));
SC_mod_mul mod_mul_final_6(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w06),.y_mul_in(tw_z_w06_final),.z_mul_out(tw_xyz_w06));
SC_mod_mul mod_mul_final_7(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w07),.y_mul_in(tw_z_w07_final),.z_mul_out(tw_xyz_w07));
SC_mod_mul mod_mul_final_8(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w08),.y_mul_in(tw_z_w08_final),.z_mul_out(tw_xyz_w08));
SC_mod_mul mod_mul_final_9(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w09),.y_mul_in(tw_z_w09_final),.z_mul_out(tw_xyz_w09));
SC_mod_mul mod_mul_final_10(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w10),.y_mul_in(tw_z_w10_final),.z_mul_out(tw_xyz_w10));
SC_mod_mul mod_mul_final_11(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w11),.y_mul_in(tw_z_w11_final),.z_mul_out(tw_xyz_w11));
SC_mod_mul mod_mul_final_12(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w12),.y_mul_in(tw_z_w12_final),.z_mul_out(tw_xyz_w12));
SC_mod_mul mod_mul_final_13(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w13),.y_mul_in(tw_z_w13_final),.z_mul_out(tw_xyz_w13));
SC_mod_mul mod_mul_final_14(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w14),.y_mul_in(tw_z_w14_final),.z_mul_out(tw_xyz_w14));
SC_mod_mul mod_mul_final_15(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w15),.y_mul_in(tw_z_w15_final),.z_mul_out(tw_xyz_w15));
SC_mod_mul mod_mul_final_16(.clk(clk),.rstn(rstn),.SC_singal (SC_singal ),.x_mul_in(tw_xy_w16),.y_mul_in(tw_z_w16_final),.z_mul_out(tw_xyz_w16));




assign tw_modmul_w1 = (stage3_modmul_phase_t) ? tw_xyz_w01 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w2 = (stage3_modmul_phase_t) ? tw_xyz_w02 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w3 = (stage3_modmul_phase_t) ? tw_xyz_w03 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w4 = (stage3_modmul_phase_t) ? tw_xyz_w04 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w5 = (stage3_modmul_phase_t) ? tw_xyz_w05 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w6 = (stage3_modmul_phase_t) ? tw_xyz_w06 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w7 = (stage3_modmul_phase_t) ? tw_xyz_w07 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w8 = (stage3_modmul_phase_t) ? tw_xyz_w08 : {{(`DW-1){1'b0}}, 1'b1};



assign tw_modmul_w9 = (stage3_modmul_phase_t) ? tw_xyz_w09 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w10 = (stage3_modmul_phase_t) ? tw_xyz_w10 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w11 = (stage3_modmul_phase_t) ? tw_xyz_w11 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w12 = (stage3_modmul_phase_t) ? tw_xyz_w12 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w13 = (stage3_modmul_phase_t) ? tw_xyz_w13 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w14 = (stage3_modmul_phase_t) ? tw_xyz_w14 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w15 = (stage3_modmul_phase_t) ? tw_xyz_w15 : {{(`DW-1){1'b0}}, 1'b1};

assign tw_modmul_w16 = (stage3_modmul_phase_t) ? tw_xyz_w16 : {{(`DW-1){1'b0}}, 1'b1};






endmodule

