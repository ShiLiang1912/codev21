`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/18 13:32:28
// Design Name: 
// Module Name: sync_fifo_wide_write_narrow_read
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



//////////////////////////////////////////////////////////////////////////////////
// Modified: sync_fifo_wide_write_narrow_read
//////////////////////////////////////////////////////////////////////////////////
//拼接时记得数据排列为63,62，···，3,2,1,0
module sync_fifo_wr32x36_rd4x36_d2 #(
    parameter   WIDTH = `DW , 
//    parameter   WIDTH = 45 , 
    parameter   WRITE_WIDTH = 32*WIDTH ,                // 写端数据位宽
    parameter   READ_WIDTH  = 1*WIDTH    ,                // 读端数据位宽
    parameter   DATA_DEPTH  = 2                     // FIFO写端深度�?64x36为单位）
)(
    input                           clk,
    input                           rst_n,

    // 写接�?
    input  [WRITE_WIDTH-1:0]        wr_data,          // 64*36bit写入
    input                           wr_en,
//    output                          full,
//    output                          half_full,
//    output                          almost_full,

    // 读接�?
    input                           rd_en,
    output reg [READ_WIDTH-1:0]     rd_data,
//    output                          almost_empty,
    output                          empty
);
wire full;

localparam WRITE_CNT_WIDTH = $clog2(DATA_DEPTH);         // 写地�?宽度
localparam READ_CNT_WIDTH  = WRITE_CNT_WIDTH + 5;         // 读地�?宽度�?64倍）
localparam CNT_WIDTH       = READ_CNT_WIDTH + 1;          // FIFO计数器宽度（�?�?64*深度�?

// 内存定义：按64*36位宽写入，拆成二维数组单�?36bit块存�?
reg [READ_WIDTH-1:0] mem [0:(DATA_DEPTH*32)-1];
//reg [READ_WIDTH-1:0] mem [(DATA_DEPTH*64)-1:0];

reg [WRITE_CNT_WIDTH-1:0] wr_addr;//1 bit max 2
reg [READ_CNT_WIDTH-1:0]  rd_addr;//3 bit max 4
reg [CNT_WIDTH-1:0]       data_cnt;

integer i;

// 写�?�辑：一次写�?64�?36bit�?
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        wr_addr <= 0;
//        for (i = 0; i < DATA_DEPTH*64; i = i + 1)
          for (i = 0; i < DATA_DEPTH*32; i = i + 1)
            mem[i] <= 0;
//             mem[i] <={(READ_WIDTH){1'b0}};
    end else if (!full && wr_en) begin
        for (i = 0; i < 32; i = i + 1) begin
        //i*576 +: 576 �? 位切片�?�择（part-select�? �? wr_data �? 起始�? begin in i*576 �?始，�? 576 �?
//            mem[wr_addr*4 + i] <= wr_data[i*576 +: 576];//�?次写�?64*36个数�?
//              mem[wr_addr*8 + i] <= wr_data[i*288 +: 288];//�?次写�?64*36个数�?
              mem[wr_addr*32 + i] <= wr_data[i*READ_WIDTH +: READ_WIDTH];//�?次写�?64*36个数�?
//            mem[wr_addr*4 + i] <= wr_data[i*272 +: 272];//�?次写�?64*17数据
        end
        wr_addr <= wr_addr + 1;
    end
end

// 读�?�辑：每次输出一�?36bit
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        rd_data <= 0;
        rd_addr <= 0;
    end else if (!empty && rd_en) begin
        rd_data <= mem[rd_addr];//�?次读�?16*36个数�?
        rd_addr <= rd_addr + 1;
    end
end

///***************************读写控制逻辑************************************************/
//// 读操作，更新读地�?
//always @ (posedge clk or negedge rst_n) begin
//	if (!rst_n)
//		rd_addr <= {(ADDR_WIDTH){1'b0}};
//	else if (!empty && rd_en)					// 读使能有效且非空
//		rd_addr <= rd_addr + 1'd1;				// 深度仅支�? 2^N，这样地�?会自动跳转到0，节省了面积
//end												// （续上）因为FPGA中构建FIFO的BRAM，其深度也是 2^N，所以这样使用是效率�?高的

//// 写操�?,更新写地�?
//always @ (posedge clk or negedge rst_n) begin
//	if (!rst_n)
//		wr_addr <= {(ADDR_WIDTH){1'b0}};
//	else if (!full && wr_en)					// 写使能有效且非满
//		wr_addr <= wr_addr + 1'd1;				// 深度仅支�? 2^N，这样地�?会自动跳转到0
//end


///***************************RAM读写逻辑************************************************/
//// RAM写操�?
//always @ (posedge clk or negedge rst_n) begin
//	if (!rst_n)												
//		for(i=0;i<DATA_DEPTH;i=i+1)
//			mem[i] <= {(DATA_WIDTH){1'b0}};		// 复位时先对RAM进行初始化，全部设置�?0
//	else if (!full && wr_en)					// 写使能有效且非满
//		mem[wr_addr] <= wr_data;				// 把数据写入对应的RAM单元
//end

//// RAM读操�?
//always @ (posedge clk or negedge rst_n) begin
//	if (!rst_n)												
//		rd_data <= 	{(DATA_WIDTH){1'b0}};	
//	else if (!empty && rd_en)					// 写使能有效且非满
//		rd_data <= mem[rd_addr];				// 把数据写入对应的RAM单元
//end



// 计数器�?�辑：单位为36bit
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        data_cnt <= 0;
    end else begin
        case ({wr_en, rd_en})
            2'b00: if (data_cnt != 0) data_cnt <= data_cnt ;
            2'b01: if (data_cnt != 0) data_cnt <= data_cnt - 1;
            2'b10: if (data_cnt <= (DATA_DEPTH*32 - 32)) data_cnt <= data_cnt + 32;
//            2'b10: if (data_cnt != (DATA_DEPTH*4)) data_cnt <= data_cnt + 4;
            2'b11: data_cnt <= data_cnt + 31; // �?4，读1，等价于+3
            default: ;
        endcase
    end
end

// 状�?�信�?
//assign full          = (data_cnt >= DATA_DEPTH*4);
//assign almost_full   = (data_cnt >= DATA_DEPTH*4 - 1);
//assign empty         = (data_cnt == 0);
//assign almost_empty  = (data_cnt == 1);

assign full          = (data_cnt == DATA_DEPTH*32)?1'b1:1'b0;
//assign half_full          = (data_cnt >= DATA_DEPTH*2)?1'b1:1'b0;
//assign almost_full   = (data_cnt == DATA_DEPTH*8 - 8)?1'b1:1'b0;
assign empty         = (data_cnt == 0)?1'b1:1'b0;
//assign almost_empty  = (data_cnt == 1)?1'b1:1'b0;

endmodule
