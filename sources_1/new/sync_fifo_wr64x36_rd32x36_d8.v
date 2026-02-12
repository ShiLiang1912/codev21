`timescale 1ns /1ns
`include "Four_step_NTT_parameter.vh"

module sync_fifo_wr64x36_rd16x36_d16 #(
    parameter   WIDTH       = `DW,
    parameter   WRITE_WIDTH = 64*WIDTH,      // write 端：64*DW
    parameter   READ_WIDTH  = 4*WIDTH,       // read 端：4*DW
    parameter   DATA_DEPTH  = 64             // 每个 RAM 深度 64
)(
    input                           clk,
    input                           rst_n,

    // write
    input  [WRITE_WIDTH-1:0]        wr_data,
    input                           wr_en,
//    output                          full,

    // read
    input                           rd_en,
//    output reg [READ_WIDTH-1:0]     rd_data,
        output wire [READ_WIDTH-1:0]     rd_data,
    output                          empty
);
wire full;
    // =====================================================
    // localparams / counters
    // =====================================================
    localparam integer RAM_W            = 150;
    localparam integer WRITE_CNT_WIDTH  = $clog2(DATA_DEPTH);
    localparam integer READ_CNT_WIDTH   = WRITE_CNT_WIDTH + 4;   // *16
    localparam integer CNT_WIDTH        = READ_CNT_WIDTH + 1;

    reg [WRITE_CNT_WIDTH-1:0] wr_addr;
    reg [READ_CNT_WIDTH-1:0]  rd_addr;
    reg [CNT_WIDTH-1:0]       data_cnt;

    wire wr_fire;
    wire rd_fire;


    assign wr_fire = wr_en & (~full);
    assign rd_fire = rd_en & (~empty);

    // =====================================================
    // 写：一拍写入 16 个 RAM（同一 wr_addr）
    // =====================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_addr <= 1'b0;
        end
        else if (wr_fire) begin
            wr_addr <= wr_addr + 1'b1;
        end
    end

    // =====================================================
    // 读：每拍读 1 个 RAM（由 rd_addr[3:0] 选择），地址 rd_addr[...:4]
    // 注意：SRAM 自带 1 拍读延迟，所以 rd_data 也会对齐到下一拍
    // =====================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_addr <= 1'b0;
        end
        else if (rd_fire) begin
            rd_addr <= rd_addr + 1'b1;
        end
    end

    wire [3:0]                  rd_ram_sel  = rd_addr[3:0];
    wire [WRITE_CNT_WIDTH-1:0]  rd_ram_addr = rd_addr[READ_CNT_WIDTH-1:4];



    // =====================================================
    // 16 个 1R1W RAM：每个 RAM 存 1 路 READ_WIDTH（4*DW）
    // - 写：wr_fire 时 16 个 RAM 同时写 wr_addr
    // - 读：rd_fire 时只有 rd_ram_sel 对应的 RAM 读 rd_ram_addr
    // - RAM 宽 150：高位补 0；输出截低 READ_WIDTH
    // =====================================================
    wire [RAM_W-1:0] ram_dout [0:15];

    reg  [3:0]  rd_sel_d1;
    reg  [3:0]  rd_sel_d2;
    reg         rd_vld_d1;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_sel_d1 <= 4'd0;
            rd_vld_d1 <= 1'b0;
        end
        else begin
            rd_sel_d1 <= rd_ram_sel;
            rd_sel_d2 <= rd_sel_d1;
            rd_vld_d1 <= rd_fire;
        end
    end

    genvar k;
    generate
        for (k = 0; k < 16; k = k + 1) begin : GEN_16RAM
            wire [READ_WIDTH-1:0] din_slice;
            wire [RAM_W-1:0]      din_pad;

            assign din_slice = wr_data[k*READ_WIDTH +: READ_WIDTH];
            assign din_pad   = { {(RAM_W-READ_WIDTH){1'b0}}, din_slice };

            wire this_wr = wr_fire;
            wire this_rd = rd_fire & (rd_ram_sel == k[3:0]);
///*
            ycc_tcn_sram_1r_1w #(
                .DATA_WIDTH (RAM_W),
                .DATA_DEPTH (DATA_DEPTH),
                .ADDR_WIDTH (WRITE_CNT_WIDTH),
                .DELAY      (1)
            ) u_ram (
                .clk      (clk),
                .clk_mem  (clk),
                .rd       (this_rd),
                .wr       (this_wr),
                .rd_addr  (rd_ram_addr),
                .wr_addr  (wr_addr),
                .data_in  (din_pad),
                .data_out (ram_dout[k])
            );
// */      
 /*     
        FHE_tpmem_wrap#(
            .SRAM_WRAP_ID(1'b0),
            .DATA_WIDTH(150),
            .DATA_DEPTH(64)
        ) FHE_tpmem_wrap (
            .clk                (clk),
            .rst_n              (rst_n),
            .config_bus         (32'h0),
            .rd                 (this_rd),
            .wr                 (this_wr),
            .rd_addr            (rd_ram_addr),
            .wr_addr            (wr_addr),
            .data_in            (din_pad),
            .data_out           (ram_dout[k]),
            .ecc_err_inj_1bit   (1'b0),
            .ecc_err_inj_2bit   (1'b0),
            .ecc_err            ()
        );   
        */
        end
    endgenerate

    // =====================================================
    // rd_data：对齐 SRAM 的 1 拍读延迟，输出低 READ_WIDTH
    // =====================================================
//    always @(posedge clk or negedge rst_n) begin
//        if (!rst_n) begin
//            rd_data <= {READ_WIDTH{1'b0}};
//        end
//        else if (rd_fire) begin
////        else if (rd_vld_d1) begin        
////            rd_data <= ram_dout[rd_sel_d1][READ_WIDTH-1:0];
//               rd_data <= ram_dout[rd_ram_sel][READ_WIDTH-1:0];
//        end
//        else begin
//            rd_data <= rd_data; // 保持，避免 X
//        end
//    end


  assign              rd_data = ram_dout[rd_sel_d2][READ_WIDTH-1:0];

    // =====================================================
    // data_cnt：以"实际接受的 wr/rd"为准（wr_fire/rd_fire）
    // =====================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_cnt <= {CNT_WIDTH{1'b0}};
        end
        else begin
            case ({wr_fire, rd_fire})
                2'b00: data_cnt <= data_cnt;
                2'b01: data_cnt <= data_cnt - 1;
                2'b10: data_cnt <= data_cnt + 16;
                2'b11: data_cnt <= data_cnt + 15;
                default: data_cnt <= data_cnt;
            endcase
        end
    end

    assign full  = (data_cnt == (DATA_DEPTH*16)) ? 1'b1 : 1'b0;
    assign empty = (data_cnt == 0)               ? 1'b1 : 1'b0;




endmodule
