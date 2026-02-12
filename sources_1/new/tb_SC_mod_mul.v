`timescale 1ns/1ps
`include "Four_step_NTT_parameter.vh"  // 保证宏定义被包含


module tb_SC_mod_mul;

    // DUT 输入端口
    reg clk;
    reg rstn;
    reg [`DW-1:0] x_mul_in;
    reg [`DW-1:0] y_mul_in;
    reg SC_singal;

    // DUT 输出端口
    wire [`DW-1:0] z_mul_out;

    // 实例化 DUT
    SC_mod_mul dut (
        .clk(clk),
        .rstn(rstn),
        .x_mul_in(x_mul_in),
        .y_mul_in(y_mul_in),
        .SC_singal(SC_singal),
        .z_mul_out(z_mul_out)
    );

    // 时钟生成：周期 10ns
    always #5 clk = ~clk;

    initial begin
        // 初始化
        clk       = 0;
        rstn      = 0;
        x_mul_in  = 0;
        y_mul_in  = 0;
        SC_singal = 0;

        // 释放复位
        #15 rstn = 1;

        // ---------- 测试用例 1：SC = 0 ----------
        @(posedge clk);
        x_mul_in  = 60'd123456789;
        y_mul_in  = 60'd987654321;
        SC_singal = 0;

        repeat (5) @(posedge clk);

        $display("SC = 0 --> z_mul_out = %d", z_mul_out);

        // ---------- 测试用例 2：SC = 1 ----------
        @(posedge clk);
        x_mul_in  = 60'd1122334455;
        y_mul_in  = 60'd5566778899;
        SC_singal = 1;

        repeat (5) @(posedge clk);

        $display("SC = 1 --> z_mul_out = %d", z_mul_out);

        // 结束仿真
        #20;
        $finish;
    end

endmodule

