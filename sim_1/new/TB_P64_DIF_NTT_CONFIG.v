`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

/*

Date     : 2023/07/11
Author   : XY
Function : 验证64点NTT的功能

功能初步测试正确    

	
*/

module TB_P64_DIF_NTT_CONFIG();


// 上支输入 a1,b1,a2,b2
reg  clk                 ;
reg  rstn                ;
reg  enable            ;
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
reg  [`DW-1:0] a_in_S1_17; 
reg  [`DW-1:0] b_in_S1_17;
reg  [`DW-1:0] a_in_S1_18;
reg  [`DW-1:0] b_in_S1_18;
reg  [`DW-1:0] a_in_S1_19;
reg  [`DW-1:0] b_in_S1_19;
reg  [`DW-1:0] a_in_S1_20;
reg  [`DW-1:0] b_in_S1_20;
reg  [`DW-1:0] a_in_S1_21;
reg  [`DW-1:0] b_in_S1_21;
reg  [`DW-1:0] a_in_S1_22;
reg  [`DW-1:0] b_in_S1_22;
reg  [`DW-1:0] a_in_S1_23;
reg  [`DW-1:0] b_in_S1_23;
reg  [`DW-1:0] a_in_S1_24;
reg  [`DW-1:0] b_in_S1_24;
reg  [`DW-1:0] a_in_S1_25;
reg  [`DW-1:0] b_in_S1_25;
reg  [`DW-1:0] a_in_S1_26;
reg  [`DW-1:0] b_in_S1_26;
reg  [`DW-1:0] a_in_S1_27;
reg  [`DW-1:0] b_in_S1_27;
reg  [`DW-1:0] a_in_S1_28;
reg  [`DW-1:0] b_in_S1_28;
reg  [`DW-1:0] a_in_S1_29;
reg  [`DW-1:0] b_in_S1_29;
reg  [`DW-1:0] a_in_S1_30;
reg  [`DW-1:0] b_in_S1_30;
reg  [`DW-1:0] a_in_S1_31;
reg  [`DW-1:0] b_in_S1_31;
reg  [`DW-1:0] a_in_S1_32;
reg  [`DW-1:0] b_in_S1_32;





// 下支输出先排完a，再排b
wire [`DW-1:0] a_out_S6_1  ;
wire [`DW-1:0] a_out_S6_2  ;
wire [`DW-1:0] a_out_S6_3  ;
wire [`DW-1:0] a_out_S6_4  ;
wire [`DW-1:0] a_out_S6_5  ;
wire [`DW-1:0] a_out_S6_6  ;
wire [`DW-1:0] a_out_S6_7  ;
wire [`DW-1:0] a_out_S6_8  ;
wire [`DW-1:0] a_out_S6_9  ;
wire [`DW-1:0] a_out_S6_10 ;
wire [`DW-1:0] a_out_S6_11 ;
wire [`DW-1:0] a_out_S6_12 ;
wire [`DW-1:0] a_out_S6_13 ;
wire [`DW-1:0] a_out_S6_14 ;
wire [`DW-1:0] a_out_S6_15 ;
wire [`DW-1:0] a_out_S6_16 ;
wire [`DW-1:0] a_out_S6_17 ;
wire [`DW-1:0] a_out_S6_18 ;
wire [`DW-1:0] a_out_S6_19 ;
wire [`DW-1:0] a_out_S6_20 ;
wire [`DW-1:0] a_out_S6_21 ;
wire [`DW-1:0] a_out_S6_22 ;
wire [`DW-1:0] a_out_S6_23 ;
wire [`DW-1:0] a_out_S6_24 ;
wire [`DW-1:0] a_out_S6_25 ;
wire [`DW-1:0] a_out_S6_26 ;
wire [`DW-1:0] a_out_S6_27 ;
wire [`DW-1:0] a_out_S6_28 ;
wire [`DW-1:0] a_out_S6_29 ;
wire [`DW-1:0] a_out_S6_30 ;
wire [`DW-1:0] a_out_S6_31 ;
wire [`DW-1:0] a_out_S6_32 ;


wire [`DW-1:0] b_out_S6_1  ;
wire [`DW-1:0] b_out_S6_2  ;
wire [`DW-1:0] b_out_S6_3  ;
wire [`DW-1:0] b_out_S6_4  ;
wire [`DW-1:0] b_out_S6_5  ;
wire [`DW-1:0] b_out_S6_6  ;
wire [`DW-1:0] b_out_S6_7  ;
wire [`DW-1:0] b_out_S6_8  ;
wire [`DW-1:0] b_out_S6_9  ;
wire [`DW-1:0] b_out_S6_10 ;
wire [`DW-1:0] b_out_S6_11 ;
wire [`DW-1:0] b_out_S6_12 ;
wire [`DW-1:0] b_out_S6_13 ;
wire [`DW-1:0] b_out_S6_14 ;
wire [`DW-1:0] b_out_S6_15 ;
wire [`DW-1:0] b_out_S6_16 ;
wire [`DW-1:0] b_out_S6_17 ;
wire [`DW-1:0] b_out_S6_18 ;
wire [`DW-1:0] b_out_S6_19 ;
wire [`DW-1:0] b_out_S6_20 ;
wire [`DW-1:0] b_out_S6_21 ;
wire [`DW-1:0] b_out_S6_22 ;
wire [`DW-1:0] b_out_S6_23 ;
wire [`DW-1:0] b_out_S6_24 ;
wire [`DW-1:0] b_out_S6_25 ;
wire [`DW-1:0] b_out_S6_26 ;
wire [`DW-1:0] b_out_S6_27 ;
wire [`DW-1:0] b_out_S6_28 ;
wire [`DW-1:0] b_out_S6_29 ;
wire [`DW-1:0] b_out_S6_30 ;
wire [`DW-1:0] b_out_S6_31 ;
wire [`DW-1:0] b_out_S6_32 ;

















// 周期为10ns
always #5 clk = ~clk;


initial
begin
clk          <= 1'b1   ;
rstn         <= 1'b0   ;
enable    <=1'b0;
a_in_S1_1    <=9'd0  ;
b_in_S1_1    <=9'd0  ;
a_in_S1_2    <=9'd0  ;
b_in_S1_2    <=9'd0  ;
a_in_S1_3    <=9'd0  ;
b_in_S1_3    <=9'd0  ;
a_in_S1_4    <=9'd0  ;
b_in_S1_4    <=9'd0  ;
a_in_S1_5    <=9'd0  ;
b_in_S1_5    <=9'd0  ;
a_in_S1_6    <=9'd0  ;
b_in_S1_6    <=9'd0  ;
a_in_S1_7    <=9'd0  ;
b_in_S1_7    <=9'd0  ;
a_in_S1_8    <=9'd0  ;
b_in_S1_8    <=9'd0  ;
a_in_S1_9    <=9'd0  ;
b_in_S1_9    <=9'd0  ;
a_in_S1_10   <=9'd0  ;
b_in_S1_10   <=9'd0  ;
a_in_S1_11   <=9'd0  ;
b_in_S1_11   <=9'd0  ;
a_in_S1_12   <=9'd0  ;
b_in_S1_12   <=9'd0  ;
a_in_S1_13   <=9'd0  ;
b_in_S1_13   <=9'd0  ;
a_in_S1_14   <=9'd0  ;
b_in_S1_14   <=9'd0  ;
a_in_S1_15   <=9'd0  ;
b_in_S1_15   <=9'd0  ;
a_in_S1_16   <=9'd0  ;
b_in_S1_16   <=9'd0  ;
a_in_S1_17   <=9'd0  ;
b_in_S1_17   <=9'd0  ;
a_in_S1_18   <=9'd0  ;
b_in_S1_18   <=9'd0  ;
a_in_S1_19   <=9'd0  ;
b_in_S1_19   <=9'd0  ;
a_in_S1_20   <=9'd0  ;
b_in_S1_20   <=9'd0  ;
a_in_S1_21   <=9'd0  ;
b_in_S1_21   <=9'd0  ;
a_in_S1_22   <=9'd0  ;
b_in_S1_22   <=9'd0  ;
a_in_S1_23   <=9'd0  ;
b_in_S1_23   <=9'd0  ;
a_in_S1_24   <=9'd0  ;
b_in_S1_24   <=9'd0  ;
a_in_S1_25   <=9'd0  ;
b_in_S1_25   <=9'd0  ;
a_in_S1_26   <=9'd0  ;
b_in_S1_26   <=9'd0  ;
a_in_S1_27   <=9'd0  ;
b_in_S1_27   <=9'd0  ;
a_in_S1_28   <=9'd0  ;
b_in_S1_28   <=9'd0  ;
a_in_S1_29   <=9'd0  ;
b_in_S1_29   <=9'd0  ;
a_in_S1_30   <=9'd0  ;
b_in_S1_30   <=9'd0  ;
a_in_S1_31   <=9'd0  ;
b_in_S1_31   <=9'd0  ;
a_in_S1_32   <=9'd0  ;
b_in_S1_32   <=9'd0  ;

#15
rstn   <=1'd1   ;

#5
enable   <=1'b1;

a_in_S1_1    <= 9'd0   ;
a_in_S1_2    <= 9'd1   ;
a_in_S1_3    <= 9'd2   ;
a_in_S1_4    <= 9'd3   ;
a_in_S1_5    <= 9'd4   ;
a_in_S1_6    <= 9'd5   ;
a_in_S1_7    <= 9'd6   ;
a_in_S1_8    <= 9'd7   ;
a_in_S1_9    <= 9'd8   ;
a_in_S1_10   <= 9'd9   ;
a_in_S1_11   <= 9'd10  ;
a_in_S1_12   <= 9'd11  ;
a_in_S1_13   <= 9'd12  ;
a_in_S1_14   <= 9'd13  ;
a_in_S1_15   <= 9'd14  ;
a_in_S1_16   <= 9'd15  ;
a_in_S1_17   <= 9'd16  ;
a_in_S1_18   <= 9'd17  ;
a_in_S1_19   <= 9'd18  ;
a_in_S1_20   <= 9'd19  ;
a_in_S1_21   <= 9'd20  ;
a_in_S1_22   <= 9'd21  ;
a_in_S1_23   <= 9'd22  ;
a_in_S1_24   <= 9'd23  ;
a_in_S1_25   <= 9'd24  ;
a_in_S1_26   <= 9'd25  ;
a_in_S1_27   <= 9'd26  ;
a_in_S1_28   <= 9'd27  ;
a_in_S1_29   <= 9'd28  ;
a_in_S1_30   <= 9'd29  ;
a_in_S1_31   <= 9'd30  ;
a_in_S1_32   <= 9'd31  ;




b_in_S1_1    <= 9'd32 ;
b_in_S1_2    <= 9'd33 ;
b_in_S1_3    <= 9'd34;
b_in_S1_4    <= 9'd35;
b_in_S1_5    <= 9'd36 ;
b_in_S1_6    <= 9'd37 ;
b_in_S1_7    <= 9'd38 ;
b_in_S1_8    <= 9'd39;
b_in_S1_9    <= 9'd40;
b_in_S1_10   <= 9'd41;
b_in_S1_11   <= 9'd42;
b_in_S1_12   <= 9'd43;
b_in_S1_13   <= 9'd44;
b_in_S1_14   <= 9'd45;
b_in_S1_15   <= 9'd46;
b_in_S1_16   <= 9'd47;
b_in_S1_17   <= 9'd48;
b_in_S1_18   <= 9'd49;
b_in_S1_19   <= 9'd50;
b_in_S1_20   <= 9'd51;
b_in_S1_21   <= 9'd52;
b_in_S1_22   <= 9'd53;
b_in_S1_23   <= 9'd54;
b_in_S1_24   <= 9'd55;
b_in_S1_25   <= 9'd56;
b_in_S1_26   <= 9'd57;
b_in_S1_27   <= 9'd58;
b_in_S1_28   <= 9'd59;
b_in_S1_29   <= 9'd60;
b_in_S1_30   <= 9'd61;
b_in_S1_31   <= 9'd62;
b_in_S1_32   <= 9'd63;



//a_in_S1_1    = 17'd0;
//b_in_S1_1    = 17'd32 ;
//a_in_S1_2    = 17'd16 ;
//b_in_S1_2    = 17'd48 ;
//a_in_S1_3    = 17'd8 ;
//b_in_S1_3    = 17'd40;
//a_in_S1_4    = 17'd24 ;
//b_in_S1_4    = 17'd56;
//a_in_S1_5    = 17'd4;
//b_in_S1_5    = 17'd36 ;
//a_in_S1_6    = 17'd20;
//b_in_S1_6    = 17'd52;
//a_in_S1_7    = 17'd12;
//b_in_S1_7    = 17'd44;
//a_in_S1_8    = 17'd28;
//b_in_S1_8    = 17'd60 ;
//a_in_S1_9    = 17'd2;
//b_in_S1_9    = 17'd34;
//a_in_S1_10   = 17'd18;
//b_in_S1_10   = 17'd50;
//a_in_S1_11   = 17'd10;
//b_in_S1_11   = 17'd42;
//a_in_S1_12   = 17'd26;
//b_in_S1_12   = 17'd58;
//a_in_S1_13   = 17'd6 ;
//b_in_S1_13   = 17'd38 ;
//a_in_S1_14   = 17'd22;
//b_in_S1_14   = 17'd54 ;
//a_in_S1_15   = 17'd14 ;
//b_in_S1_15   = 17'd46;
//a_in_S1_16   = 17'd30;
//b_in_S1_16   = 17'd62 ;
//a_in_S1_17   = 17'd1;
//b_in_S1_17   = 17'd33 ;
//a_in_S1_18   = 17'd17;
//b_in_S1_18   = 17'd49;
//a_in_S1_19   = 17'd9;
//b_in_S1_19   = 17'd41;
//a_in_S1_20   = 17'd25 ;
//b_in_S1_20   = 17'd57 ;
//a_in_S1_21   = 17'd5;
//b_in_S1_21   = 17'd37 ;
//a_in_S1_22   = 17'd21 ;
//b_in_S1_22   = 17'd53;
//a_in_S1_23   = 17'd13;
//b_in_S1_23   = 17'd45 ;
//a_in_S1_24   = 17'd29 ;
//b_in_S1_24   = 17'd61 ;
//a_in_S1_25   = 17'd3;
//b_in_S1_25   = 17'd35 ;
//a_in_S1_26   = 17'd19;
//b_in_S1_26   = 17'd51;
//a_in_S1_27   = 17'd11 ;
//b_in_S1_27   = 17'd43;
//a_in_S1_28   = 17'd27;
//b_in_S1_28   = 17'd59;
//a_in_S1_29   = 17'd7 ;
//b_in_S1_29   = 17'd39;
//a_in_S1_30   = 17'd23;
//b_in_S1_30   = 17'd55 ;
//a_in_S1_31   = 17'd15;
//b_in_S1_31   = 17'd47;
//a_in_S1_32   = 17'd31;
//b_in_S1_32   = 17'd63;


#100

//a_in_S1_1    = 17'd0;
//b_in_S1_1    = 17'd32768;
//a_in_S1_2    = 17'd16384;
//b_in_S1_2    = 17'd49152;
//a_in_S1_3    = 17'd8192;
//b_in_S1_3    = 17'd40960;
//a_in_S1_4    = 17'd24576;
//b_in_S1_4    = 17'd57344;
//a_in_S1_5    = 17'd4096;
//b_in_S1_5    = 17'd36864;
//a_in_S1_6    = 17'd20480;
//b_in_S1_6    = 17'd53248;
//a_in_S1_7    = 17'd12288;
//b_in_S1_7    = 17'd45056;
//a_in_S1_8    = 17'd28672;
//b_in_S1_8    = 17'd61440;
//a_in_S1_9    = 17'd2048;
//b_in_S1_9    = 17'd34816;
//a_in_S1_10   = 17'd18432;
//b_in_S1_10   = 17'd51200;
//a_in_S1_11   = 17'd10240;
//b_in_S1_11   = 17'd43008;
//a_in_S1_12   = 17'd26624;
//b_in_S1_12   = 17'd59392;
//a_in_S1_13   = 17'd6144;
//b_in_S1_13   = 17'd38912;
//a_in_S1_14   = 17'd22528;
//b_in_S1_14   = 17'd55296;
//a_in_S1_15   = 17'd14336;
//b_in_S1_15   = 17'd47104;
//a_in_S1_16   = 17'd30720;
//b_in_S1_16   = 17'd63488;
//a_in_S1_17   = 17'd1024;
//b_in_S1_17   = 17'd33792;
//a_in_S1_18   = 17'd17408;
//b_in_S1_18   = 17'd50176;
//a_in_S1_19   = 17'd9216;
//b_in_S1_19   = 17'd41984;
//a_in_S1_20   = 17'd25600;
//b_in_S1_20   = 17'd58368;
//a_in_S1_21   = 17'd5120;
//b_in_S1_21   = 17'd37888;
//a_in_S1_22   = 17'd21504;
//b_in_S1_22   = 17'd54272;
//a_in_S1_23   = 17'd13312;
//b_in_S1_23   = 17'd46080;
//a_in_S1_24   = 17'd29696;
//b_in_S1_24   = 17'd62464;
//a_in_S1_25   = 17'd3072;
//b_in_S1_25   = 17'd35840;
//a_in_S1_26   = 17'd19456;
//b_in_S1_26   = 17'd52224;
//a_in_S1_27   = 17'd11264;
//b_in_S1_27   = 17'd44032;
//a_in_S1_28   = 17'd27648;
//b_in_S1_28   = 17'd60416;
//a_in_S1_29   = 17'd7168;
//b_in_S1_29   = 17'd39936;
//a_in_S1_30   = 17'd23552;
//b_in_S1_30   = 17'd56320;
//a_in_S1_31   = 17'd15360;
//b_in_S1_31   = 17'd48128;
//a_in_S1_32   = 17'd31744;
//b_in_S1_32   = 17'd64512;

#400
a_in_S1_1   <=17'd156;
b_in_S1_1   <=17'd9 ;
a_in_S1_2   <=17'd36 ;
b_in_S1_2   <=17'd55 ;
a_in_S1_3   <=17'd31 ;
b_in_S1_3   <=17'd250;
a_in_S1_4   <=17'd90 ;
b_in_S1_4   <=17'd214;
a_in_S1_5   <=17'd247;
b_in_S1_5   <=17'd94 ;
a_in_S1_6   <=17'd0 ;
b_in_S1_6   <=17'd240;
a_in_S1_7   <=17'd168;
b_in_S1_7   <=17'd128;
a_in_S1_8   <=17'd151;
b_in_S1_8   <=17'd54 ;
a_in_S1_9   <=17'd251;
b_in_S1_9   <=17'd224;
a_in_S1_10  <=17'd117;
b_in_S1_10  <=17'd230;
a_in_S1_11  <=17'd193;
b_in_S1_11  <=17'd103;
a_in_S1_12  <=17'd100;
b_in_S1_12  <=17'd109;
a_in_S1_13  <=17'd70 ;
b_in_S1_13  <=17'd47 ;
a_in_S1_14  <=17'd118;
b_in_S1_14  <=17'd20 ;
a_in_S1_15  <=17'd16 ;
b_in_S1_15  <=17'd192;
a_in_S1_16  <=17'd201;
b_in_S1_16  <=17'd28 ;
a_in_S1_17  <=17'd252;
b_in_S1_17  <=17'd28 ;
a_in_S1_18  <=17'd203;
b_in_S1_18  <=17'd130;
a_in_S1_19  <=17'd211;
b_in_S1_19  <=17'd136;
a_in_S1_20  <=17'd7 ;
b_in_S1_20  <=17'd57 ;
a_in_S1_21  <=17'd144;
b_in_S1_21  <=17'd6 ;
a_in_S1_22  <=17'd67 ;
b_in_S1_22  <=17'd226;
a_in_S1_23  <=17'd164;
b_in_S1_23  <=17'd36 ;
a_in_S1_24  <=17'd25 ;
b_in_S1_24  <=17'd2 ;
a_in_S1_25  <=17'd240;
b_in_S1_25  <=17'd31 ;
a_in_S1_26  <=17'd141;
b_in_S1_26  <=17'd218;
a_in_S1_27  <=17'd34 ;
b_in_S1_27  <=17'd123;
a_in_S1_28  <=17'd120;
b_in_S1_28  <=17'd133;
a_in_S1_29  <=17'd60 ;
b_in_S1_29  <=17'd127;
a_in_S1_30  <=17'd156;
b_in_S1_30  <=17'd62 ;
a_in_S1_31  <=17'd184;
b_in_S1_31  <=17'd186;
a_in_S1_32  <=17'd207;
b_in_S1_32  <=17'd119;
#400

$finish;


end



P64_DIF_NTT_CONFIG P64_DIF_NTT_CONFIG(
.clk          (clk          ),
.rstn         (rstn         ),
.enable     (enable    ),
.a_in_S1_1    (a_in_S1_1    ), // 上支输入 
.a_in_S1_2    (a_in_S1_2    ),
.a_in_S1_3    (a_in_S1_3    ),
.a_in_S1_4    (a_in_S1_4    ),
.a_in_S1_5    (a_in_S1_5    ),
.a_in_S1_6    (a_in_S1_6    ),
.a_in_S1_7    (a_in_S1_7    ),
.a_in_S1_8    (a_in_S1_8    ),
.a_in_S1_9    (a_in_S1_9    ),
.a_in_S1_10   (a_in_S1_10   ),
.a_in_S1_11   (a_in_S1_11   ),
.a_in_S1_12   (a_in_S1_12   ),
.a_in_S1_13   (a_in_S1_13   ),
.a_in_S1_14   (a_in_S1_14   ),
.a_in_S1_15   (a_in_S1_15   ),
.a_in_S1_16   (a_in_S1_16   ),
.a_in_S1_17   (a_in_S1_17   ),
.a_in_S1_18   (a_in_S1_18   ),
.a_in_S1_19   (a_in_S1_19   ),
.a_in_S1_20   (a_in_S1_20   ),
.a_in_S1_21   (a_in_S1_21   ),
.a_in_S1_22   (a_in_S1_22   ),
.a_in_S1_23   (a_in_S1_23   ),
.a_in_S1_24   (a_in_S1_24   ),
.a_in_S1_25   (a_in_S1_25   ),
.a_in_S1_26   (a_in_S1_26   ),
.a_in_S1_27   (a_in_S1_27   ),
.a_in_S1_28   (a_in_S1_28   ),
.a_in_S1_29   (a_in_S1_29   ),
.a_in_S1_30   (a_in_S1_30   ),
.a_in_S1_31   (a_in_S1_31   ),
.a_in_S1_32   (a_in_S1_32   ),
.b_in_S1_1    (b_in_S1_1    ), // 下支输入 
.b_in_S1_2    (b_in_S1_2    ),
.b_in_S1_3    (b_in_S1_3    ),
.b_in_S1_4    (b_in_S1_4    ),
.b_in_S1_5    (b_in_S1_5    ),
.b_in_S1_6    (b_in_S1_6    ),
.b_in_S1_7    (b_in_S1_7    ),
.b_in_S1_8    (b_in_S1_8    ),
.b_in_S1_9    (b_in_S1_9    ),
.b_in_S1_10   (b_in_S1_10   ),
.b_in_S1_11   (b_in_S1_11   ),
.b_in_S1_12   (b_in_S1_12   ),
.b_in_S1_13   (b_in_S1_13   ),
.b_in_S1_14   (b_in_S1_14   ),
.b_in_S1_15   (b_in_S1_15   ),
.b_in_S1_16   (b_in_S1_16   ),
.b_in_S1_17   (b_in_S1_17   ),
.b_in_S1_18   (b_in_S1_18   ),
.b_in_S1_19   (b_in_S1_19   ),
.b_in_S1_20   (b_in_S1_20   ),
.b_in_S1_21   (b_in_S1_21   ),
.b_in_S1_22   (b_in_S1_22   ),
.b_in_S1_23   (b_in_S1_23   ),
.b_in_S1_24   (b_in_S1_24   ),
.b_in_S1_25   (b_in_S1_25   ),
.b_in_S1_26   (b_in_S1_26   ),
.b_in_S1_27   (b_in_S1_27   ),
.b_in_S1_28   (b_in_S1_28   ),
.b_in_S1_29   (b_in_S1_29   ),
.b_in_S1_30   (b_in_S1_30   ),
.b_in_S1_31   (b_in_S1_31   ),
.b_in_S1_32   (b_in_S1_32   ),
.a_out_S6_1   (a_out_S6_1   ), // 上支输出
.a_out_S6_2   (a_out_S6_2   ),
.a_out_S6_3   (a_out_S6_3   ),
.a_out_S6_4   (a_out_S6_4   ),
.a_out_S6_5   (a_out_S6_5   ),
.a_out_S6_6   (a_out_S6_6   ),
.a_out_S6_7   (a_out_S6_7   ),
.a_out_S6_8   (a_out_S6_8   ),
.a_out_S6_9   (a_out_S6_9   ),
.a_out_S6_10  (a_out_S6_10  ),
.a_out_S6_11  (a_out_S6_11  ),
.a_out_S6_12  (a_out_S6_12  ),
.a_out_S6_13  (a_out_S6_13  ),
.a_out_S6_14  (a_out_S6_14  ),
.a_out_S6_15  (a_out_S6_15  ),
.a_out_S6_16  (a_out_S6_16  ),
.a_out_S6_17  (a_out_S6_17  ),
.a_out_S6_18  (a_out_S6_18  ),
.a_out_S6_19  (a_out_S6_19  ),
.a_out_S6_20  (a_out_S6_20  ),
.a_out_S6_21  (a_out_S6_21  ),
.a_out_S6_22  (a_out_S6_22  ),
.a_out_S6_23  (a_out_S6_23  ),
.a_out_S6_24  (a_out_S6_24  ),
.a_out_S6_25  (a_out_S6_25  ),
.a_out_S6_26  (a_out_S6_26  ),
.a_out_S6_27  (a_out_S6_27  ),
.a_out_S6_28  (a_out_S6_28  ),
.a_out_S6_29  (a_out_S6_29  ),
.a_out_S6_30  (a_out_S6_30  ),
.a_out_S6_31  (a_out_S6_31  ),
.a_out_S6_32  (a_out_S6_32  ),
.b_out_S6_1   (b_out_S6_1   ),
.b_out_S6_2   (b_out_S6_2   ),
.b_out_S6_3   (b_out_S6_3   ),
.b_out_S6_4   (b_out_S6_4   ),
.b_out_S6_5   (b_out_S6_5   ),
.b_out_S6_6   (b_out_S6_6   ),
.b_out_S6_7   (b_out_S6_7   ),
.b_out_S6_8   (b_out_S6_8   ),
.b_out_S6_9   (b_out_S6_9   ),
.b_out_S6_10  (b_out_S6_10  ),
.b_out_S6_11  (b_out_S6_11  ),
.b_out_S6_12  (b_out_S6_12  ),
.b_out_S6_13  (b_out_S6_13  ),
.b_out_S6_14  (b_out_S6_14  ),
.b_out_S6_15  (b_out_S6_15  ),
.b_out_S6_16  (b_out_S6_16  ),
.b_out_S6_17  (b_out_S6_17  ),
.b_out_S6_18  (b_out_S6_18  ),
.b_out_S6_19  (b_out_S6_19  ),
.b_out_S6_20  (b_out_S6_20  ),
.b_out_S6_21  (b_out_S6_21  ),
.b_out_S6_22  (b_out_S6_22  ),
.b_out_S6_23  (b_out_S6_23  ),
.b_out_S6_24  (b_out_S6_24  ),
.b_out_S6_25  (b_out_S6_25  ),
.b_out_S6_26  (b_out_S6_26  ),
.b_out_S6_27  (b_out_S6_27  ),
.b_out_S6_28  (b_out_S6_28  ),
.b_out_S6_29  (b_out_S6_29  ),
.b_out_S6_30  (b_out_S6_30  ),
.b_out_S6_31  (b_out_S6_31  ),
.b_out_S6_32  (b_out_S6_32  ),
.step_done       (step_done),
.step_done_backup(step_done_backup)



);



/*
67   x
205
15
198
22   x
246
5
179
189  x
188
9    
70   
178  x
213  
235
118 
117  x
205  
108  
135  
23   x
15  
73   
202  
235  x
120 
80
36 
64    x
96   
86   
248  
107   x
150
29
173
157   x
167   
152   
160
83    x
224
162
251
239   x
123
51
200
205   x
186
144
229
44     x
23
119
139
71     x
85
162
144
239    x
87
11
146

*/













endmodule


