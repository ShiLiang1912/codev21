`timescale 1ns /1ns
`include"Four_step_NTT_parameter.vh"

module tb_stage1_rom_01;

// =======================================================
// 参数设置
// =======================================================

parameter CLK_PERIOD = 10;

// =======================================================
// 信号定义
// =======================================================
reg  clk;
reg  rstn;
reg  stage1_tw_en;
reg  [1:0] stage1_addr;
wire [`DW*64-1:0] stage1_tw_rd_data_01;

// =======================================================
// DUT 实例化
// =======================================================
stage1_rom_01_w64x17_d4 u_stage1_rom_01 (
    .clka(clk),            // input wire clka
    .ena(stage1_tw_en),    // input wire ena
    .addra(stage1_addr),   // input wire [1 : 0] addra
    .douta(stage1_tw_rd_data_01)  // output wire [1087 : 0] douta
);

// =======================================================
// 产生时钟
// =======================================================
initial clk = 0;
always #(CLK_PERIOD/2) clk = ~clk;

// =======================================================
// 产生复位
// =======================================================
initial begin
    rstn = 0;
    stage1_tw_en = 0;
    stage1_addr = 0;
    #(5*CLK_PERIOD);
    rstn = 1;
end

// =======================================================
// 激励
// =======================================================
initial begin
    @(posedge rstn);
    @(posedge clk);

    // 依次读取地址 0,1,2,3
    stage1_tw_en = 1;
    stage1_addr  = 0;
    repeat (4) begin
        @(posedge clk);
        stage1_addr = stage1_addr + 1;
    end

    stage1_tw_en = 0;

    // 结束仿真
    #(10*CLK_PERIOD);
    $stop;
end

// =======================================================
// 打印输出数据
// =======================================================
always @(posedge clk) begin
    if (stage1_tw_en) begin
        $display($time, " ns -> addr = %d, data = %h", stage1_addr, stage1_tw_rd_data_01);
    end
end

endmodule

