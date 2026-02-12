`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/29 17:34:56
// Design Name: 
// Module Name: tunan_tcn_sram_1rw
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


//module tunan_tcn_sram_1rw 
//#(
//    parameter DATA_WIDTH=39,
//    parameter DATA_DEPTH=512,
//    parameter ADDR_WIDTH=$clog2(DATA_DEPTH),
//    parameter DELAY=1
//)(
//    input clk,
//    input clk_mem,
//    input cs,
//    input wr,
//    input [ADDR_WIDTH-1:0] addr,
//    input [DATA_WIDTH-1:0] data_in,
//    output [DATA_WIDTH-1:0] data_out
//    );
    
//endmodule


//`timescale 1ns / 1ps

//module tunan_tcn_sram_1rw
//#(
//    parameter DATA_WIDTH = 39,
//    parameter DATA_DEPTH = 512,
//    parameter ADDR_WIDTH = $clog2(DATA_DEPTH),
//    parameter DELAY      = 1
//)
//(
//    input                     clk,
//    input                     clk_mem,
//    input                     cs,
//    input                     wr,
//    input      [ADDR_WIDTH-1:0] addr,
//    input      [DATA_WIDTH-1:0] data_in,
//    output reg [DATA_WIDTH-1:0] data_out
//);

//    // -----------------------------
//    // 存储阵列
//    // -----------------------------
//    reg [DATA_WIDTH-1:0] mem [0:DATA_DEPTH-1];

//    integer i;

//    // -----------------------------
//    // 读请求管线：把地址/有效信号打拍
//    // 目标：cs=1,wr=0 的读请求在下一拍输出
//    // DELAY=1 -> 1 级 pipeline
//    // -----------------------------
//    reg [ADDR_WIDTH-1:0] rd_addr_pipe [0:DELAY-1];
//    reg                 rd_vld_pipe  [0:DELAY-1];

//    integer d;

//    // 可选：仿真初始化，避免 X
//    initial begin
//        data_out = {DATA_WIDTH{1'b0}};
//        for (i = 0; i < DATA_DEPTH; i = i + 1)
//            mem[i] = {DATA_WIDTH{1'b0}};
//        for (d = 0; d < DELAY; d = d + 1) begin
//            rd_addr_pipe[d] = {ADDR_WIDTH{1'b0}};
//            rd_vld_pipe[d]  = 1'b0;
//        end
//    end

//    // -----------------------------
//    // 主时序：写当拍生效；读下一拍出
//    // 说明：这里用 clk 驱动；clk_mem 与 clk 同频同相时等价
//    // -----------------------------
//    always @(posedge clk) begin
//        // 1) 写：cs=1 & wr=1 -> 当拍写入
//        if (cs && wr) begin
//            mem[addr] <= data_in;
//        end

//        // 2) 读请求进入 pipe：cs=1 & wr=0
//        rd_vld_pipe[0]  <= (cs && (~wr));
//        rd_addr_pipe[0] <= addr;

//        // 3) pipe 级联（当 DELAY>1 才有意义）
//        for (d = 1; d < DELAY; d = d + 1) begin
//            rd_vld_pipe[d]  <= rd_vld_pipe[d-1];
//            rd_addr_pipe[d] <= rd_addr_pipe[d-1];
//        end

//        // 4) 输出：最后一级 vld 为 1 时更新 data_out
//        //    DELAY=1 -> 用 rd_*_pipe[0]，实现"下一拍输出"
//        if (rd_vld_pipe[DELAY-1]) begin
//            data_out <= mem[rd_addr_pipe[DELAY-1]];
//        end
//        else begin
//            // 不读时保持上一次输出，避免 X 扩散
//            data_out <= data_out;
//        end
//    end

//endmodule

module tunan_tcn_sram_1rw
#(
    parameter DATA_WIDTH = 39,
    parameter DATA_DEPTH = 512,
    parameter ADDR_WIDTH = $clog2(DATA_DEPTH),
    parameter DELAY      = 1   // 这里只支持/推荐 DELAY=1
)
(
    input                      clk,
    input                      clk_mem,
    input                      cs,
    input                      wr,
    input      [ADDR_WIDTH-1:0] addr,
    input      [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out
);

    reg [DATA_WIDTH-1:0] mem [0:DATA_DEPTH-1];

    // 读请求打一拍
    reg [ADDR_WIDTH-1:0] rd_addr_d1;
    reg                  rd_vld_d1;

    // 可选：如果你希望仿真时 data_out 不为 X，给 data_out/rd_* 初值即可
    // （不建议对 mem 全量 initial 初始化，影响 RAM 推导）
    initial begin
        data_out   = {DATA_WIDTH{1'b0}};
        rd_addr_d1 = {ADDR_WIDTH{1'b0}};
        rd_vld_d1  = 1'b0;
    end

    // 使用 clk（clk_mem 同 clk 时等价）
    always @(posedge clk) begin
        // 写：当拍写入
        if (cs && wr) begin
            mem[addr] <= data_in;
        end

        // 读请求：当拍捕获地址/有效
        rd_vld_d1  <= (cs && (~wr));
        rd_addr_d1 <= addr;

        // 读数据：下一拍输出
        if (rd_vld_d1) begin
            data_out <= mem[rd_addr_d1];
        end
        // else: 保持 data_out 不变
    end

    // 如果你强制要用 clk_mem，也可以改成 always @(posedge clk_mem)
    // 但请确保 clk_mem 与 clk 同步，否则写读时序要重新定义。

endmodule
