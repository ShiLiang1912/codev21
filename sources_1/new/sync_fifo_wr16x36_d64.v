`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/17 22:40:38
// Design Name: 
// Module Name: sync_fifo_cnt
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
//second transposition


module	sync_fifo_wr16x36_d128
#(
	parameter   WIDTH = `DW  ,	
//    parameter   WIDTH = 45  ,	
	parameter   DATA_WIDTH = 16*WIDTH  ,						// FIFO数据位宽
    parameter   DATA_DEPTH = 512					// FIFO深度
)
(
// 系统端口
	input							clk			,		
	input							rst_n		,		
// 写端�?					
	input	[DATA_WIDTH-1:0]		wr_data		,   	
	input							wr_en		,   	
	output							full		,		
//	output							almost_full	,		
//    output                                 half_full,
	input							rd_en		,   	
	output	reg	[DATA_WIDTH-1:0]	rd_data 	,		
//	output							almost_empty,
    output							empty	
);

integer i;											

// 参数定义
localparam ADDR_WIDTH = $clog2(DATA_DEPTH);			
localparam CNT_WIDTH  = ADDR_WIDTH + 1;					
localparam AFULL  	  = DATA_DEPTH - 1;					
localparam AEMPTY  	  = 0 + 1;							
// reg定义
reg [DATA_WIDTH - 1 : 0]	mem [DATA_DEPTH - 1 : 0];	
reg [ADDR_WIDTH - 1 : 0]	wr_addr;					
reg [ADDR_WIDTH - 1 : 0]	rd_addr;				
reg	[CNT_WIDTH  - 1 : 0]	data_cnt;					

/***************************读写控制逻辑************************************************/

always @ (posedge clk or negedge rst_n) begin
	if (!rst_n)
		rd_addr <= {(ADDR_WIDTH){1'b0}};
	else if (!empty && rd_en)					
		rd_addr <= rd_addr + 1'd1;			
end												


always @ (posedge clk or negedge rst_n) begin
	if (!rst_n)
		wr_addr <= {(ADDR_WIDTH){1'b0}};
	else if (!full && wr_en)					
		wr_addr <= wr_addr + 1'd1;			
end

/***************************RAM读写逻辑************************************************/
// RAM写操�?
always @ (posedge clk or negedge rst_n) begin
	if (!rst_n)												
		for(i=0;i<DATA_DEPTH;i=i+1)
			mem[i] <= {(DATA_WIDTH){1'b0}};		
	else if (!full && wr_en)					
		mem[wr_addr] <= wr_data;				
end

// RAM读操�?
always @ (posedge clk or negedge rst_n) begin
	if (!rst_n)												
		rd_data <= 	{(DATA_WIDTH){1'b0}};	
	else if (!empty && rd_en)					
		rd_data <= mem[rd_addr];				
end

/***************************状�?�生成�?�辑************************************************/
// 更新计数�?
always @ (posedge clk or negedge rst_n) begin
	if (!rst_n)
		data_cnt <= 0;
	else begin
		case({wr_en,rd_en})							
			2'b00:data_cnt <= data_cnt;				
			2'b01:	                              
				if(data_cnt != 0)				  
					data_cnt <= data_cnt - 1'b1;   	
			2'b10:                                
				if(data_cnt != DATA_DEPTH)         
					data_cnt <= data_cnt + 1'b1;	
			2'b11:data_cnt <= data_cnt;				
			default:;                              	
		endcase
	end
end


assign full = (data_cnt == DATA_DEPTH) ? 1'b1 : 1'b0;		// 满信�?

assign empty = (data_cnt == 0) ? 1'b1 : 1'b0;				// 空信�?


endmodule

