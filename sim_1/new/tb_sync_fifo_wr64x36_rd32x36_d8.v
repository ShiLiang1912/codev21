`timescale 1ns /1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/18 13:34:57
// Design Name: 
// Module Name: tb_sync_fifo_wide_write_narrow_read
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

//first transposition

module tb_sync_fifo_wr64x36_rd32x36_d8();

    // 参数定义
    parameter WRITE_WIDTH = 64*36;
    parameter READ_WIDTH  = 32*36;
//    parameter WRITE_WIDTH = 64*17;
//    parameter READ_WIDTH  = 16*17;
    parameter DATA_DEPTH  = 8;

    // 信号定义
    reg                         clk;
    reg                         rst_n;
    reg  [WRITE_WIDTH-1:0]      wr_data;
    reg                         wr_en;
    wire                        full;
//    wire                        half_full;
    wire                        almost_full;

    reg                         rd_en;
    wire [READ_WIDTH-1:0]       rd_data;
    wire                        empty;
    wire                        almost_empty;

    // 实例化被测试模块
    sync_fifo_wr64x36_rd32x36_d8 #(
        .WRITE_WIDTH(WRITE_WIDTH),
        .READ_WIDTH(READ_WIDTH),
        .DATA_DEPTH(DATA_DEPTH)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_data(wr_data),
        .wr_en(wr_en),
        .full(full),
//        .half_full(half_full),
        .almost_full(almost_full),
        .rd_en(rd_en),
        .rd_data(rd_data),
        .empty(empty),
        .almost_empty(almost_empty)
    );

    // 生成时钟
    initial clk = 0;
    always #5 clk = ~clk;

    // 初始化 & 仿真过程
    initial begin
        rst_n = 0;
        wr_en <= 0;
        rd_en <= 0;
        wr_data <= 0;

        #20;
        rst_n = 1;

        // 写入第一个64*36bit数据
         
        @(posedge clk);
        wr_en <= 1;
//        wr_data = 576'b1; // 所有bit为1的数据块（你可以修改为更真实的内容）
//         wr_data = { {576{1'b1}}, {576{1'b0}}, {576{1'b1}}, {576{1'b0}} };
         wr_data <= { {272{1'b1}}, {272{1'b0}}, {272{1'b1}}, {272{1'b0}} };

////         wr_data ={576{1'b1},576{1'b0},576{1'b1},576{1'b1}};
//         wr_data = {576{1'b1}, 576{1'b0},576{1'b1},576{1'b1}};

        @(posedge clk);
        wr_en <= 1;
//         wr_data = { {576{1'b1}}, {576{1'b1}}, {576{1'b1}}, {576{1'b1}} };
          wr_data <= { {272{1'b1}}, {272{1'b1}}, {272{1'b1}}, {272{1'b1}} };
        // 写第二个
//        repeat(2) @(posedge clk);
//        wr_en = 1;
////        wr_data = 576'b101010; // 测试数据
//          wr_data = { {576{1'b1}}, {576{1'b1}}, {576{1'b0}}, {576{1'b0}} };
//        @(posedge clk);
//        wr_en = 0;
         // 写第二个
//        repeat(1) @(posedge clk);
//        wr_en = 1;
//        wr_data = 576'b10101; // 测试数据
//        @(posedge clk);
//        wr_en = 0;
//        repeat(1) @(posedge clk);
//        wr_en = 1;
//        wr_data = 576'b1110101; // 测试数据
//        @(posedge clk);
//        wr_en = 0;

//        wr_en=0;
        repeat(2) @(posedge clk);
       wr_en<=0;
        // 启动读出：每次读出16*36bit
        rd_en <= 1;
        repeat(8) @(posedge clk);
        rd_en <= 0;

        // 停止仿真
        #50;
        $stop;
    end

endmodule



