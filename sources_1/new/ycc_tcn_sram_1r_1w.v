`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/01/29 17:35:36
// Design Name: 
// Module Name: ycc_tcn_sram_1r_1w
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


//module ycc_tcn_sram_1r_1w
//#(
//    parameter DATA_WIDTH=39,
//    parameter DATA_DEPTH=512,
//    parameter ADDR_WIDTH=$clog2(DATA_DEPTH),
//    parameter DELAY=1
//)(
//    input clk,
//    input clk_mem,
//    input rd,
//    input wr,
//    input [ADDR_WIDTH-1:0] rd_addr,
//    input [ADDR_WIDTH-1:0] wr_addr,
//    input [DATA_WIDTH-1:0] data_in,
//    output [DATA_WIDTH-1:0] data_out
//    );
//endmodule

// ============================================================
// ycc_tcn_sram_1r_1w  (1-read 1-write, single-clock model)
// Verilog-2001 implementation (no SystemVerilog syntax)
// - 写：wr=1 当拍写入 mem[wr_addr]
// - 读：rd=1 时锁存 rd_addr，下一拍输出 mem[rd_addr_d1]
// - rd/wr 同拍可同时发生（双地址口）
// - data_out 为寄存器输出，非读周期保持上一次值（避免 X 扩散）
// - clk_mem 预留接口：默认与 clk 同频同相时等价
// ============================================================

module ycc_tcn_sram_1r_1w
#(
    parameter DATA_WIDTH = 150,
    parameter DATA_DEPTH = 64,
    parameter ADDR_WIDTH = $clog2(DATA_DEPTH),
    parameter DELAY      = 1   // 本实现按"下一拍读"=1 拍延迟
)(
    input                      clk,
    input                      clk_mem,
    input                      rd,
    input                      wr,
    input      [ADDR_WIDTH-1:0] rd_addr,
    input      [ADDR_WIDTH-1:0] wr_addr,
    input      [DATA_WIDTH-1:0] data_in,
    output     [DATA_WIDTH-1:0] data_out
);

    // 存储阵列
    reg [DATA_WIDTH-1:0] mem [0:DATA_DEPTH-1];

    // 读地址打一拍 + 读有效打一拍
    reg [ADDR_WIDTH-1:0] rd_addr_d1;
    reg                  rd_vld_d1;

    // 输出寄存器
    reg [DATA_WIDTH-1:0] data_out_r;
    assign data_out = data_out_r;

    // 可选：仿真初值（综合时一般忽略，不影响功能）
    initial begin
        data_out_r = {DATA_WIDTH{1'b0}};
        rd_addr_d1 = {ADDR_WIDTH{1'b0}};
        rd_vld_d1  = 1'b0;
    end

    // 主时序：用 clk 驱动（clk_mem 与 clk 同相同频时等价）
    // 如果你的 SRAM 宏要求 clk_mem 驱动读写，可把 always 的时钟改成 clk_mem
    always @(posedge clk) begin
        // 1) 写：当拍写入
        if (wr) begin
            mem[wr_addr] <= data_in;
        end

        // 2) 读请求：当拍锁存地址/有效
        rd_vld_d1  <= rd;
        rd_addr_d1 <= rd_addr;

        // 3) 读数据：下一拍输出
        if (rd_vld_d1) begin
            data_out_r <= mem[rd_addr_d1];
        end
        // else: 保持 data_out_r 不变，避免输出变 X
    end

endmodule
