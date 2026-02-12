`timescale 1ns / 1ps
`include "Four_step_NTT_parameter.vh"

module Stage3_Transpose(
    input  wire          clk,
    input  wire          rstn,
    input  wire          stage3_wr_enable,

    input  wire [`DW-1:0] data_step9_in_para01_00,
    input  wire [`DW-1:0] data_step9_in_para01_01,
    input  wire [`DW-1:0] data_step9_in_para01_02,
    input  wire [`DW-1:0] data_step9_in_para01_03,
    input  wire [`DW-1:0] data_step9_in_para01_04,
    input  wire [`DW-1:0] data_step9_in_para01_05,
    input  wire [`DW-1:0] data_step9_in_para01_06,
    input  wire [`DW-1:0] data_step9_in_para01_07,
    input  wire [`DW-1:0] data_step9_in_para01_08,
    input  wire [`DW-1:0] data_step9_in_para01_09,
    input  wire [`DW-1:0] data_step9_in_para01_10,
    input  wire [`DW-1:0] data_step9_in_para01_11,
    input  wire [`DW-1:0] data_step9_in_para01_12,
    input  wire [`DW-1:0] data_step9_in_para01_13,
    input  wire [`DW-1:0] data_step9_in_para01_14,
    input  wire [`DW-1:0] data_step9_in_para01_15,

    input  wire [`DW-1:0] data_step9_in_para02_00,
    input  wire [`DW-1:0] data_step9_in_para02_01,
    input  wire [`DW-1:0] data_step9_in_para02_02,
    input  wire [`DW-1:0] data_step9_in_para02_03,
    input  wire [`DW-1:0] data_step9_in_para02_04,
    input  wire [`DW-1:0] data_step9_in_para02_05,
    input  wire [`DW-1:0] data_step9_in_para02_06,
    input  wire [`DW-1:0] data_step9_in_para02_07,
    input  wire [`DW-1:0] data_step9_in_para02_08,
    input  wire [`DW-1:0] data_step9_in_para02_09,
    input  wire [`DW-1:0] data_step9_in_para02_10,
    input  wire [`DW-1:0] data_step9_in_para02_11,
    input  wire [`DW-1:0] data_step9_in_para02_12,
    input  wire [`DW-1:0] data_step9_in_para02_13,
    input  wire [`DW-1:0] data_step9_in_para02_14,
    input  wire [`DW-1:0] data_step9_in_para02_15,

    input  wire [`DW-1:0] data_step9_in_para03_00,
    input  wire [`DW-1:0] data_step9_in_para03_01,
    input  wire [`DW-1:0] data_step9_in_para03_02,
    input  wire [`DW-1:0] data_step9_in_para03_03,
    input  wire [`DW-1:0] data_step9_in_para03_04,
    input  wire [`DW-1:0] data_step9_in_para03_05,
    input  wire [`DW-1:0] data_step9_in_para03_06,
    input  wire [`DW-1:0] data_step9_in_para03_07,
    input  wire [`DW-1:0] data_step9_in_para03_08,
    input  wire [`DW-1:0] data_step9_in_para03_09,
    input  wire [`DW-1:0] data_step9_in_para03_10,
    input  wire [`DW-1:0] data_step9_in_para03_11,
    input  wire [`DW-1:0] data_step9_in_para03_12,
    input  wire [`DW-1:0] data_step9_in_para03_13,
    input  wire [`DW-1:0] data_step9_in_para03_14,
    input  wire [`DW-1:0] data_step9_in_para03_15,

    input  wire [`DW-1:0] data_step9_in_para04_00,
    input  wire [`DW-1:0] data_step9_in_para04_01,
    input  wire [`DW-1:0] data_step9_in_para04_02,
    input  wire [`DW-1:0] data_step9_in_para04_03,
    input  wire [`DW-1:0] data_step9_in_para04_04,
    input  wire [`DW-1:0] data_step9_in_para04_05,
    input  wire [`DW-1:0] data_step9_in_para04_06,
    input  wire [`DW-1:0] data_step9_in_para04_07,
    input  wire [`DW-1:0] data_step9_in_para04_08,
    input  wire [`DW-1:0] data_step9_in_para04_09,
    input  wire [`DW-1:0] data_step9_in_para04_10,
    input  wire [`DW-1:0] data_step9_in_para04_11,
    input  wire [`DW-1:0] data_step9_in_para04_12,
    input  wire [`DW-1:0] data_step9_in_para04_13,
    input  wire [`DW-1:0] data_step9_in_para04_14,
    input  wire [`DW-1:0] data_step9_in_para04_15,

    output wire [`DW-1:0] data_step9_out_para001_0,
    output wire [`DW-1:0] data_step9_out_para002_0,
    output wire [`DW-1:0] data_step9_out_para003_0,
    output wire [`DW-1:0] data_step9_out_para004_0,
    output wire [`DW-1:0] data_step9_out_para005_0,
    output wire [`DW-1:0] data_step9_out_para006_0,
    output wire [`DW-1:0] data_step9_out_para007_0,
    output wire [`DW-1:0] data_step9_out_para008_0,
    output wire [`DW-1:0] data_step9_out_para009_0,
    output wire [`DW-1:0] data_step9_out_para010_0,
    output wire [`DW-1:0] data_step9_out_para011_0,
    output wire [`DW-1:0] data_step9_out_para012_0,
    output wire [`DW-1:0] data_step9_out_para013_0,
    output wire [`DW-1:0] data_step9_out_para014_0,
    output wire [`DW-1:0] data_step9_out_para015_0,
    output wire [`DW-1:0] data_step9_out_para016_0,
    output wire [`DW-1:0] data_step9_out_para017_0,
    output wire [`DW-1:0] data_step9_out_para018_0,
    output wire [`DW-1:0] data_step9_out_para019_0,
    output wire [`DW-1:0] data_step9_out_para020_0,
    output wire [`DW-1:0] data_step9_out_para021_0,
    output wire [`DW-1:0] data_step9_out_para022_0,
    output wire [`DW-1:0] data_step9_out_para023_0,
    output wire [`DW-1:0] data_step9_out_para024_0,
    output wire [`DW-1:0] data_step9_out_para025_0,
    output wire [`DW-1:0] data_step9_out_para026_0,
    output wire [`DW-1:0] data_step9_out_para027_0,
    output wire [`DW-1:0] data_step9_out_para028_0,
    output wire [`DW-1:0] data_step9_out_para029_0,
    output wire [`DW-1:0] data_step9_out_para030_0,
    output wire [`DW-1:0] data_step9_out_para031_0,
    output wire [`DW-1:0] data_step9_out_para032_0,
    output wire [`DW-1:0] data_step9_out_para033_0,
    output wire [`DW-1:0] data_step9_out_para034_0,
    output wire [`DW-1:0] data_step9_out_para035_0,
    output wire [`DW-1:0] data_step9_out_para036_0,
    output wire [`DW-1:0] data_step9_out_para037_0,
    output wire [`DW-1:0] data_step9_out_para038_0,
    output wire [`DW-1:0] data_step9_out_para039_0,
    output wire [`DW-1:0] data_step9_out_para040_0,
    output wire [`DW-1:0] data_step9_out_para041_0,
    output wire [`DW-1:0] data_step9_out_para042_0,
    output wire [`DW-1:0] data_step9_out_para043_0,
    output wire [`DW-1:0] data_step9_out_para044_0,
    output wire [`DW-1:0] data_step9_out_para045_0,
    output wire [`DW-1:0] data_step9_out_para046_0,
    output wire [`DW-1:0] data_step9_out_para047_0,
    output wire [`DW-1:0] data_step9_out_para048_0,
    output wire [`DW-1:0] data_step9_out_para049_0,
    output wire [`DW-1:0] data_step9_out_para050_0,
    output wire [`DW-1:0] data_step9_out_para051_0,
    output wire [`DW-1:0] data_step9_out_para052_0,
    output wire [`DW-1:0] data_step9_out_para053_0,
    output wire [`DW-1:0] data_step9_out_para054_0,
    output wire [`DW-1:0] data_step9_out_para055_0,
    output wire [`DW-1:0] data_step9_out_para056_0,
    output wire [`DW-1:0] data_step9_out_para057_0,
    output wire [`DW-1:0] data_step9_out_para058_0,
    output wire [`DW-1:0] data_step9_out_para059_0,
    output wire [`DW-1:0] data_step9_out_para060_0,
    output wire [`DW-1:0] data_step9_out_para061_0,
    output wire [`DW-1:0] data_step9_out_para062_0,
    output wire [`DW-1:0] data_step9_out_para063_0,
    output wire [`DW-1:0] data_step9_out_para064_0,

    output wire stage3_write_cycle_msb
);

    // -----------------------------
    // 写/读相位计数：0~1023
    // msb=0 写 512 拍，msb=1 读 512 拍（地址自动回绕）
    // -----------------------------
    reg [9:0] stage3_write_cycle;
    assign stage3_write_cycle_msb = stage3_write_cycle[9];

    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            stage3_write_cycle <= 10'd0;
        else if (stage3_wr_enable)
            stage3_write_cycle <= stage3_write_cycle + 10'd1;
    end

    reg [9:0] stage3_read_cycle;
    
    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            stage3_read_cycle <= 10'd2;
        else if (stage3_wr_enable)
            stage3_read_cycle <= stage3_read_cycle + 10'd1;
    end

    wire [8:0] ram_rd_addr = stage3_read_cycle[8:0];
    wire [8:0] ram_wr_addr = stage3_write_cycle[8:0];
    // 单端口 RAM 控制：stage3_wr_enable=1 时才访问 RAM

    wire ram_wr = stage3_wr_enable & (~stage3_write_cycle_msb);
    //wire ram_rd = stage3_wr_enable & ( stage3_write_cycle_msb | (stage3_write_cycle == 10'b01_1111_1110) );
    wire ram_rd = stage3_wr_enable & ( stage3_write_cycle_msb | (stage3_write_cycle >= 10'b01_1111_1110&&stage3_write_cycle<=10'b11_1111_1110));

    // -----------------------------
    // 将 4 组输入各自拼成 16*DW 的向量，便于 generate slice
    // 拼接顺序保持和你 FIFO 版本一致：{15,...,0}
    // -----------------------------



wire [`DW-1:0] in_p1   [0:15];
wire [`DW-1:0] in_p2   [0:15];
wire [`DW-1:0] in_p3   [0:15];
wire [`DW-1:0] in_p4   [0:15];


assign in_p1[0] = data_step9_in_para01_00;
assign in_p1[1] = data_step9_in_para01_01;
assign in_p1[2] = data_step9_in_para01_02;
assign in_p1[3] = data_step9_in_para01_03;
assign in_p1[4] = data_step9_in_para01_04;
assign in_p1[5] = data_step9_in_para01_05;
assign in_p1[6] = data_step9_in_para01_06;
assign in_p1[7] = data_step9_in_para01_07;
assign in_p1[8] = data_step9_in_para01_08;
assign in_p1[9] = data_step9_in_para01_09;
assign in_p1[10] = data_step9_in_para01_10;
assign in_p1[11] = data_step9_in_para01_11;
assign in_p1[12] = data_step9_in_para01_12;
assign in_p1[13] = data_step9_in_para01_13;
assign in_p1[14] = data_step9_in_para01_14;
assign in_p1[15] = data_step9_in_para01_15;

assign in_p2[0] = data_step9_in_para02_00;
assign in_p2[1] = data_step9_in_para02_01;
assign in_p2[2] = data_step9_in_para02_02;
assign in_p2[3] = data_step9_in_para02_03;
assign in_p2[4] = data_step9_in_para02_04;
assign in_p2[5] = data_step9_in_para02_05;
assign in_p2[6] = data_step9_in_para02_06;
assign in_p2[7] = data_step9_in_para02_07;
assign in_p2[8] = data_step9_in_para02_08;
assign in_p2[9] = data_step9_in_para02_09;
assign in_p2[10] = data_step9_in_para02_10;
assign in_p2[11] = data_step9_in_para02_11;
assign in_p2[12] = data_step9_in_para02_12;
assign in_p2[13] = data_step9_in_para02_13;
assign in_p2[14] = data_step9_in_para02_14;
assign in_p2[15] = data_step9_in_para02_15;


assign in_p3[0] = data_step9_in_para03_00;
assign in_p3[1] = data_step9_in_para03_01;
assign in_p3[2] = data_step9_in_para03_02;
assign in_p3[3] = data_step9_in_para03_03;
assign in_p3[4] = data_step9_in_para03_04;
assign in_p3[5] = data_step9_in_para03_05;
assign in_p3[6] = data_step9_in_para03_06;
assign in_p3[7] = data_step9_in_para03_07;
assign in_p3[8] = data_step9_in_para03_08;
assign in_p3[9] = data_step9_in_para03_09;
assign in_p3[10] = data_step9_in_para03_10;
assign in_p3[11] = data_step9_in_para03_11;
assign in_p3[12] = data_step9_in_para03_12;
assign in_p3[13] = data_step9_in_para03_13;
assign in_p3[14] = data_step9_in_para03_14;
assign in_p3[15] = data_step9_in_para03_15;



assign in_p4[0] = data_step9_in_para04_00;
assign in_p4[1] = data_step9_in_para04_01;
assign in_p4[2] = data_step9_in_para04_02;
assign in_p4[3] = data_step9_in_para04_03;
assign in_p4[4] = data_step9_in_para04_04;
assign in_p4[5] = data_step9_in_para04_05;
assign in_p4[6] = data_step9_in_para04_06;
assign in_p4[7] = data_step9_in_para04_07;
assign in_p4[8] = data_step9_in_para04_08;
assign in_p4[9] = data_step9_in_para04_09;
assign in_p4[10] = data_step9_in_para04_10;
assign in_p4[11] = data_step9_in_para04_11;
assign in_p4[12] = data_step9_in_para04_12;
assign in_p4[13] = data_step9_in_para04_13;
assign in_p4[14] = data_step9_in_para04_14;
assign in_p4[15] = data_step9_in_para04_15;

    // -----------------------------
    // 64 个 RAM：每个 RAM 存一个 DW（pad 到 39bit）
    // -----------------------------
    localparam integer RAM_W = 42;

    // RAM 输出（39bit），再截取低 DW 位组成 out_concat
    wire [RAM_W-1:0] ram_dout_p1 [0:15];
    wire [RAM_W-1:0] ram_dout_p2 [0:15];
    wire [RAM_W-1:0] ram_dout_p3 [0:15];
    wire [RAM_W-1:0] ram_dout_p4 [0:15];

    wire [`DW-1:0] out_w_p1 [0:15];
    wire [`DW-1:0] out_w_p2 [0:15];
    wire [`DW-1:0] out_w_p3 [0:15];
    wire [`DW-1:0] out_w_p4 [0:15];

    genvar k;
    generate
        for (k = 0; k < 16; k = k + 1) begin : GEN_P1
//            wire [`DW-1:0] din_dw = in_p1[(k+1)*`DW-1 -: `DW];
            wire [`DW-1:0] din_dw = in_p1[k];
            wire [RAM_W-1:0] din_pad = { {(RAM_W-`DW){1'b0}}, din_dw };
///*
            ycc_tcn_sram_1r_1w #(
                .DATA_WIDTH(RAM_W),
                .DATA_DEPTH(512),
                .ADDR_WIDTH($clog2(512)),
                .DELAY(1)
            ) u_ram_p1 (
                .clk     (clk),
                .clk_mem (clk),
                .rd      (ram_rd),
                .wr      (ram_wr),
                .rd_addr (ram_rd_addr),
                .wr_addr (ram_wr_addr),
                .data_in (din_pad),
                .data_out(ram_dout_p1[k])
            );
//    */     
    /*   
            FHE_tpmem_wrap#(
                .SRAM_WRAP_ID(1'b1),
                .DATA_WIDTH(42),
                .DATA_DEPTH(512)
            ) FHE_tpmem_wrap (
                .clk                (clk),
                .rst_n              (rstn),
                .config_bus         (32'h0),
                .rd                 (ram_rd),
                .wr                 (ram_wr),
                .rd_addr            (ram_rd_addr),
                .wr_addr            (ram_wr_addr),
                .data_in            (din_pad),
                .data_out           (ram_dout_p1[k]),
                .ecc_err_inj_1bit   (1'b0),
                .ecc_err_inj_2bit   (1'b0),
                .ecc_err            ()
            );
            */
            assign out_w_p1[k] = ram_dout_p1[k][`DW-1:0];
        end
    endgenerate

    generate
        for (k = 0; k < 16; k = k + 1) begin : GEN_P2
//            wire [`DW-1:0] din_dw = in_p2[(k+1)*`DW-1 -: `DW];
            wire [`DW-1:0] din_dw = in_p2[k];
            wire [RAM_W-1:0] din_pad = { {(RAM_W-`DW){1'b0}}, din_dw };
///*
            ycc_tcn_sram_1r_1w #(
                .DATA_WIDTH(RAM_W),
                .DATA_DEPTH(512),
                .ADDR_WIDTH($clog2(512)),
                .DELAY(1)
            ) u_ram_p1 (
                .clk     (clk),
                .clk_mem (clk),
                .rd      (ram_rd),
                .wr      (ram_wr),
                .rd_addr (ram_rd_addr),
                .wr_addr (ram_wr_addr),
                .data_in (din_pad),
                .data_out(ram_dout_p2[k])
            );
//*/
/*
            FHE_tpmem_wrap#(
                .SRAM_WRAP_ID(1'b1),
                .DATA_WIDTH(42),
                .DATA_DEPTH(512)
            ) FHE_tpmem_wrap (
                .clk                (clk),
                .rst_n              (rstn),
                .config_bus         (32'h0),
                .rd                 (ram_rd),
                .wr                 (ram_wr),
                .rd_addr            (ram_rd_addr),
                .wr_addr            (ram_wr_addr),
                .data_in            (din_pad),
                .data_out           (ram_dout_p2[k]),
                .ecc_err_inj_1bit   (1'b0),
                .ecc_err_inj_2bit   (1'b0),
                .ecc_err            ()
            );
            */
            assign out_w_p2[k] = ram_dout_p2[k][`DW-1:0];
        end
    endgenerate

    generate
        for (k = 0; k < 16; k = k + 1) begin : GEN_P3
//            wire [`DW-1:0] din_dw = in_p3[(k+1)*`DW-1 -: `DW];
            wire [`DW-1:0] din_dw = in_p3[k];
            wire [RAM_W-1:0] din_pad = { {(RAM_W-`DW){1'b0}}, din_dw };
///*
            ycc_tcn_sram_1r_1w #(
                .DATA_WIDTH(RAM_W),
                .DATA_DEPTH(512),
                .ADDR_WIDTH($clog2(512)),
                .DELAY(1)
            ) u_ram_p1 (
                .clk     (clk),
                .clk_mem (clk),
                .rd      (ram_rd),
                .wr      (ram_wr),
                .rd_addr (ram_rd_addr),
                .wr_addr (ram_wr_addr),
                .data_in (din_pad),
                .data_out(ram_dout_p3[k])
            );
//*/
/*
            FHE_tpmem_wrap#(
                .SRAM_WRAP_ID(1'b1),
                .DATA_WIDTH(42),
                .DATA_DEPTH(512)
            ) FHE_tpmem_wrap (
                .clk                (clk),
                .rst_n              (rstn),
                .config_bus         (32'h0),
                .rd                 (ram_rd),
                .wr                 (ram_wr),
                .rd_addr            (ram_rd_addr),
                .wr_addr            (ram_wr_addr),
                .data_in            (din_pad),
                .data_out           (ram_dout_p3[k]),
                .ecc_err_inj_1bit   (1'b0),
                .ecc_err_inj_2bit   (1'b0),
                .ecc_err            ()
            );
            */
            assign out_w_p3[k] = ram_dout_p3[k][`DW-1:0];
        end
    endgenerate

    generate
        for (k = 0; k < 16; k = k + 1) begin : GEN_P4
//            wire [`DW-1:0] din_dw = in_p4[(k+1)*`DW-1 -: `DW];
            wire [`DW-1:0] din_dw = in_p4[k];
            wire [RAM_W-1:0] din_pad = { {(RAM_W-`DW){1'b0}}, din_dw };
///*
            ycc_tcn_sram_1r_1w #(
                .DATA_WIDTH(RAM_W),
                .DATA_DEPTH(512),
                .ADDR_WIDTH($clog2(512)),
                .DELAY(1)
            ) u_ram_p4 (
                .clk     (clk),
                .clk_mem (clk),
                .rd      (ram_rd),
                .wr      (ram_wr),
                .rd_addr (ram_rd_addr),
                .wr_addr (ram_wr_addr),
                .data_in (din_pad),
                .data_out(ram_dout_p4[k])
            );
//*/
/*
            FHE_tpmem_wrap#(
                .SRAM_WRAP_ID(1'b1),
                .DATA_WIDTH(42),
                .DATA_DEPTH(512)
            ) FHE_tpmem_wrap (
                .clk                (clk),
                .rst_n              (rstn),
                .config_bus         (32'h0),
                .rd                 (ram_rd),
                .wr                 (ram_wr),
                .rd_addr            (ram_rd_addr),
                .wr_addr            (ram_wr_addr),
                .data_in            (din_pad),
                .data_out           (ram_dout_p4[k]),
                .ecc_err_inj_1bit   (1'b0),
                .ecc_err_inj_2bit   (1'b0),
                .ecc_err            ()
            );
            */
            assign out_w_p4[k] = ram_dout_p4[k][`DW-1:0];
        end
    endgenerate


    
    assign data_step9_out_para001_0=out_w_p1[0] ;
    assign data_step9_out_para002_0=out_w_p1[1] ;
    assign data_step9_out_para003_0=out_w_p1[2] ;
    assign data_step9_out_para004_0=out_w_p1[3] ;
    assign data_step9_out_para005_0=out_w_p1[4] ;
    assign data_step9_out_para006_0=out_w_p1[5] ;
    assign data_step9_out_para007_0=out_w_p1[6] ;
    assign data_step9_out_para008_0=out_w_p1[7] ;
    assign data_step9_out_para009_0=out_w_p1[8] ;
    assign data_step9_out_para010_0=out_w_p1[9] ;
    assign data_step9_out_para011_0=out_w_p1[10];
    assign data_step9_out_para012_0=out_w_p1[11];
    assign data_step9_out_para013_0=out_w_p1[12];
    assign data_step9_out_para014_0=out_w_p1[13];
    assign data_step9_out_para015_0=out_w_p1[14];
    assign data_step9_out_para016_0=out_w_p1[15];
    
    assign data_step9_out_para017_0=out_w_p2[0] ;
    assign data_step9_out_para018_0=out_w_p2[1] ;
    assign data_step9_out_para019_0=out_w_p2[2] ;
    assign data_step9_out_para020_0=out_w_p2[3] ;
    assign data_step9_out_para021_0=out_w_p2[4] ;
    assign data_step9_out_para022_0=out_w_p2[5] ;
    assign data_step9_out_para023_0=out_w_p2[6] ;
    assign data_step9_out_para024_0=out_w_p2[7] ;
    assign data_step9_out_para025_0=out_w_p2[8] ;
    assign data_step9_out_para026_0=out_w_p2[9] ;
    assign data_step9_out_para027_0=out_w_p2[10];
    assign data_step9_out_para028_0=out_w_p2[11];
    assign data_step9_out_para029_0=out_w_p2[12];
    assign data_step9_out_para030_0=out_w_p2[13];
    assign data_step9_out_para031_0=out_w_p2[14];
    assign data_step9_out_para032_0=out_w_p2[15];
    
    assign data_step9_out_para033_0=out_w_p3[0] ;
    assign data_step9_out_para034_0=out_w_p3[1] ;
    assign data_step9_out_para035_0=out_w_p3[2] ;
    assign data_step9_out_para036_0=out_w_p3[3] ;
    assign data_step9_out_para037_0=out_w_p3[4] ;
    assign data_step9_out_para038_0=out_w_p3[5] ;
    assign data_step9_out_para039_0=out_w_p3[6] ;
    assign data_step9_out_para040_0=out_w_p3[7] ;
    assign data_step9_out_para041_0=out_w_p3[8] ;
    assign data_step9_out_para042_0=out_w_p3[9] ;
    assign data_step9_out_para043_0=out_w_p3[10];
    assign data_step9_out_para044_0=out_w_p3[11];
    assign data_step9_out_para045_0=out_w_p3[12];
    assign data_step9_out_para046_0=out_w_p3[13];
    assign data_step9_out_para047_0=out_w_p3[14];
    assign data_step9_out_para048_0=out_w_p3[15];
    
    assign data_step9_out_para049_0=out_w_p4[0] ;
    assign data_step9_out_para050_0=out_w_p4[1] ;
    assign data_step9_out_para051_0=out_w_p4[2] ;
    assign data_step9_out_para052_0=out_w_p4[3] ;
    assign data_step9_out_para053_0=out_w_p4[4] ;
    assign data_step9_out_para054_0=out_w_p4[5] ;
    assign data_step9_out_para055_0=out_w_p4[6] ;
    assign data_step9_out_para056_0=out_w_p4[7] ;
    assign data_step9_out_para057_0=out_w_p4[8] ;
    assign data_step9_out_para058_0=out_w_p4[9] ;
    assign data_step9_out_para059_0=out_w_p4[10];
    assign data_step9_out_para060_0=out_w_p4[11];
    assign data_step9_out_para061_0=out_w_p4[12];
    assign data_step9_out_para062_0=out_w_p4[13];
    assign data_step9_out_para063_0=out_w_p4[14];
    assign data_step9_out_para064_0=out_w_p4[15];



endmodule



