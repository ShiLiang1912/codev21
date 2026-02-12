`timescale 1ns / 1ns
`include"Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/01/2025 09:44:14 PM
// Design Name: 
// Module Name: tb_stage2_twiddle_modmul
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


module tb_stage3_twiddle_modmul();

reg  clk;
reg rstn;
reg enable;
reg [5:0] parallel;
//reg [5:0] stage2_modmul_cnt;
wire [`DW-1:0] tw_modmul_w1  ;
wire [`DW-1:0] tw_modmul_w2  ;
wire [`DW-1:0] tw_modmul_w3  ;
wire [`DW-1:0] tw_modmul_w4  ;
wire [`DW-1:0] tw_modmul_w5  ;
wire [`DW-1:0] tw_modmul_w6  ;
wire [`DW-1:0] tw_modmul_w7  ;
wire [`DW-1:0] tw_modmul_w8  ;

wire step_done;

stage3_twiddle_modmul stage3_twiddle_modmul_para_01(
    .clk(clk),
    .rstn(rstn),
    .enable(enable),
    .parallel(parallel),
//    .stage2_modmul_cnt(stage2_modmul_cnt),
    .tw_modmul_w1   (tw_modmul_w1),
    .tw_modmul_w2   (tw_modmul_w2),
    .tw_modmul_w3   (tw_modmul_w3),
    .tw_modmul_w4   (tw_modmul_w4),
    .tw_modmul_w5   (tw_modmul_w5),
    .tw_modmul_w6   (tw_modmul_w6),
    .tw_modmul_w7   (tw_modmul_w7),
    .tw_modmul_w8   (tw_modmul_w8),
   
    .step_done(step_done)
);



initial
begin
clk          = 1'b1   ;
rstn         = 1'b0   ;
enable    =1'b0;
parallel= 6'b0000_01;



//#19
//enable=1'b1;
//#1
//the following situation where both the clk and enable of the incentive simulation total module change simultaneously is adopted
#20
rstn         = 1'd1   ;
#1
enable=1'b1;



#1000  $stop();

end

always #5 clk=~clk;





endmodule
