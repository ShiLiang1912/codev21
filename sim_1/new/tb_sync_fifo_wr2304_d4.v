`timescale 1ns /1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/17 22:42:28
// Design Name: 
// Module Name: tb_sync_fifo_cnt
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

//second transpotion

//------------<模块及端口声明>----------------------------------------
module tb_sync_fifo_wr2304_d16();

parameter   DATA_WIDTH = 64*36 ;			//FIFO位宽
parameter   DATA_DEPTH = 16 ;			//FIFO深度

reg						clk			;
reg						rst_n		;

reg	[DATA_WIDTH-1:0]	wr_data		;	
reg						wr_en		;		
wire					full		;		
wire					almost_full	;		

reg						rd_en		;  	
wire[DATA_WIDTH-1:0]	rd_data 	;	
wire					empty		;	
wire					almost_empty;


//------------<例化被测试模块>----------------------------------------
sync_fifo_wr2304_d8
#(
	.DATA_WIDTH	(DATA_WIDTH),			//FIFO位宽
    .DATA_DEPTH	(DATA_DEPTH)			//FIFO深度
)
sync_fifo_wr2304_d8_inst
(
	.clk			(clk			),
	.rst_n			(rst_n			),	
	.wr_data		(wr_data		),   	
	.wr_en			(wr_en			),   	
	.full			(full			),		
	.almost_full	(almost_full	),			
	.rd_en			(rd_en			),   	
	.rd_data 		(rd_data 		),		
	.empty			(empty			),		
	.almost_empty	(almost_empty	)		
);

//------------<设置初始测试条件>----------------------------------------
initial begin
	clk = 1'b0;							//初始时钟为0
	rst_n <= 1'b0;						//初始复位
	wr_data <= 'd0;		
	wr_en <= 1'b0;		
	rd_en <= 1'b0;
	@(negedge clk);
	rst_n <= 1'b1;
//重复8次写操作，让FIFO写满 	
	repeat(4) begin		
		@(posedge clk)begin									
			wr_en <= 1'b1;		
			wr_data <= $random;			//生成8位随机数
		end
	end
//重复8次读操作，让FIFO读空	
	repeat(4) begin
		@(posedge clk)begin		
			wr_en <= 1'b0;
			rd_en <= 1'd1;
		end
	end
//重复4次写操作，写入4个随机数据	
	repeat(2) begin
		@(posedge clk)begin		
			wr_en <= 1'b1;
			wr_data <= $random;		//生成8位随机数
			rd_en <= 1'b0;
		end
	end
// 重复8次同时对FIFO读写，写入数据为随机数据	
	repeat(4)  begin
		@(posedge clk)begin		
			wr_en <= 1'b1;
			wr_data <= $random;		//生成8位随机数
			rd_en <= 1'b1;
		end
	end
	
	#40 $stop();
end

//------------<设置时钟>----------------------------------------------
always #10 clk = ~clk;				//系统时钟周期20ns

endmodule
