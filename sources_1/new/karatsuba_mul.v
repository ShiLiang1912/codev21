`timescale 1ns / 1ns
`include "Four_step_NTT_parameter.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/03/2025 07:21:43 PM
// Design Name: 
// Module Name: karatsuba_mul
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


//module karatsuba_mul #(
//    parameter DATA_WIDTH = 64
//)(
//    input  wire                  clk,
//    input  wire                  rstn,
//    input  wire [DATA_WIDTH-1:0]         a,
//    input  wire [DATA_WIDTH-1:0]         b,
//    output reg  [2*DATA_WIDTH-1:0]       out
//);
//    localparam HALF = DATA_WIDTH/2;
//    wire [HALF-1:0] a0 = a[HALF-1:0];
//    wire [HALF-1:0] a1 = a[DATA_WIDTH-1:HALF];
//    wire [HALF-1:0] b0 = b[HALF-1:0];
//    wire [HALF-1:0] b1 = b[DATA_WIDTH-1:HALF];

//    reg [2*HALF-1:0] z0, z2;
//     reg [2*HALF-1:0] z0_d1, z2_d1;
////    reg [2*HALF:0]   sum_a, sum_b, z1_tmp;
    
//        reg [HALF:0]   sum_a, sum_b;
//        reg [2*HALF-1:0]   z1_tmp;
    
    
      
//    always @(posedge clk or negedge rstn) begin
//        if(!rstn) begin
//            z0 <= 0; 
//            z2 <= 0; 
//            sum_a <= 0; 
//            sum_b <= 0;
//        end 
//        else begin
//            z0    <= a0 * b0;
//            z2    <= a1 * b1;
//            sum_a <= a0 + a1;
//            sum_b <= b0 + b1;
//        end
//    end
 
 
//     always @(posedge clk or negedge rstn) begin
//        if(!rstn) begin
//            z0_d1 <= 0; 
//            z2_d1 <= 0; 
//        end 
//        else begin
//            z0_d1    <= z0;
//            z2_d1    <= z2;
//        end
//    end
    
      
//    always @(posedge clk or negedge rstn) begin
//        if(!rstn)
//            z1_tmp <= 0;
//        else
//            z1_tmp <= (sum_a * sum_b) - z0 - z2;
//    end
    
      
//    always @(posedge clk or negedge rstn) begin
//        if(!rstn)
//            out <= 0;
//        else
//            out <= (z2_d1 << (2*HALF)) + (z1_tmp << HALF) + z0_d1;
//    end


//endmodule

module karatsuba_mul #(
    parameter DATA_WIDTH = 64
)(
    input  wire                    clk,
    input  wire                    rstn,
    input  wire [DATA_WIDTH-1:0]   a,
    input  wire [DATA_WIDTH-1:0]   b,
    output reg  [2*DATA_WIDTH-1:0] out
);

    localparam HALF = DATA_WIDTH/2;

    wire [HALF-1:0] a0 = a[HALF-1:0];
    wire [HALF-1:0] a1 = a[DATA_WIDTH-1:HALF];
    wire [HALF-1:0] b0 = b[HALF-1:0];
    wire [HALF-1:0] b1 = b[DATA_WIDTH-1:HALF];

    reg  [2*HALF-1:0] z0, z2;
    reg  [2*HALF-1:0] z0_d1, z2_d1;

    reg  [HALF:0]     sum_a, sum_b;                 // HALF+1
    reg  [2*HALF+1:0] z1_tmp;                       // (HALF+1)*(HALF+1) => 2*HALF+2 bits

    wire [2*HALF+1:0] sum_mul = sum_a * sum_b;      // 2*HALF+2 bits
    wire [2*HALF+1:0] z0_ext  = {{2{1'b0}}, z0};    // 扩展到 2*HALF+2
    wire [2*HALF+1:0] z2_ext  = {{2{1'b0}}, z2};    // 扩展到 2*HALF+2

    // -----------------------------
    // stage0: z0,z2,sum
    // -----------------------------
    always @(posedge clk or negedge rstn) begin
        if(!rstn) begin
            z0    <= { (2*HALF){1'b0} };
            z2    <= { (2*HALF){1'b0} };
            sum_a <= { (HALF+1){1'b0} };
            sum_b <= { (HALF+1){1'b0} };
        end else begin
            z0    <= a0 * b0;
            z2    <= a1 * b1;
            sum_a <= a0 + a1;
            sum_b <= b0 + b1;
        end
    end

    // -----------------------------
    // stage1: delay z0,z2
    // -----------------------------
    always @(posedge clk or negedge rstn) begin
        if(!rstn) begin
            z0_d1 <= { (2*HALF){1'b0} };
            z2_d1 <= { (2*HALF){1'b0} };
        end else begin
            z0_d1 <= z0;
            z2_d1 <= z2;
        end
    end

    // -----------------------------
    // stage1: z1 = (a0+a1)(b0+b1) - z0 - z2
    // （这里用扩展后的位宽，避免截断）
    // -----------------------------
    always @(posedge clk or negedge rstn) begin
        if(!rstn) begin
            z1_tmp <= { (2*HALF+2){1'b0} };
        end else begin
            z1_tmp <= sum_mul - z0_ext - z2_ext;
        end
    end

    // -----------------------------
    // stage2: assemble output
    // out = z2<<DATA_WIDTH + z1<<HALF + z0
    // -----------------------------
    wire [2*DATA_WIDTH-1:0] z2_part = {z2_d1, {DATA_WIDTH{1'b0}}};
    // z1_tmp<<HALF：先拼接成 2*DATA_WIDTH 位再加，避免位宽推导带来的告警
    wire [2*DATA_WIDTH-1:0] z1_part = {{(HALF-2){1'b0}}, z1_tmp, {HALF{1'b0}}};
    wire [2*DATA_WIDTH-1:0] z0_part = {{DATA_WIDTH{1'b0}}, z0_d1};

    always @(posedge clk or negedge rstn) begin
        if(!rstn) begin
            out <= { (2*DATA_WIDTH){1'b0} };
        end else begin
            out <= z2_part + z1_part + z0_part;
        end
    end

endmodule

//module karatsuba_mul #(
//    parameter DATA_WIDTH = 64
//)(
//    input  wire                   clk,
//    input  wire                   rstn,
//    input  wire [DATA_WIDTH-1:0]  a,
//    input  wire [DATA_WIDTH-1:0]  b,
//    output reg  [2*DATA_WIDTH-1:0] out
//);

//    localparam HALF = DATA_WIDTH/2;

//    wire [HALF-1:0] a0 = a[HALF-1:0];
//    wire [HALF-1:0] a1 = a[DATA_WIDTH-1:HALF];
//    wire [HALF-1:0] b0 = b[HALF-1:0];
//    wire [HALF-1:0] b1 = b[DATA_WIDTH-1:HALF];

//    // -----------------------------
//    // 乘法器接口（只用一个）
//    // -----------------------------
//    reg  [HALF-1:0]     mul_a, mul_b;
////        wire  [HALF-1:0]     mul_a, mul_b;
//    wire [2*HALF-1:0]   mul_res;

////    reg [2*HALF-1:0]   mul_res;

//    assign mul_res = mul_a * mul_b;


////    always @(posedge clk or negedge rstn) begin
////        if(!rstn) begin
////            mul_res <= 0; 
////        end 
////        else begin
////            mul_res <= mul_a* mul_b;
////        end
////    end
//    // -----------------------------
//    // 中间寄存器
//    // -----------------------------
//    reg phase;  // 0: z0, 1: z2

//    reg [2*HALF-1:0] z0, z2;
//    reg [2*HALF-1:0] z0_d1;

//    wire [HALF-1:0] sum_a, sum_b;
//    reg [2*HALF-1:0] sum;
//    reg [2*HALF-1:0] sum_d1;
//    wire [2*HALF-1:0] z1_tmp;
//    wire [2*DATA_WIDTH-1:0] out_tmp;

//    // -----------------------------
//    // phase 控制 & 乘法输入选择
//    // -----------------------------
////    always @(*) begin
//    always @(posedge clk or negedge rstn) begin
//        if (!rstn) begin
//            phase <= 1'b0;

//        end else begin

//            phase <= ~phase;


//        end
//    end


////    always @(posedge clk or negedge rstn) begin
////        if (!rstn) begin
////            mul_a = 0;
////            mul_b = 0;
////        end else begin

////            if (phase == 1'b0) begin
////                mul_a = a0;
////                mul_b = b0;
////            end else begin
////                mul_a = a1;
////                mul_b = b1;
////            end
////        end
////    end
//    always @(*) begin
//        if (phase == 1'b1) begin
//            mul_a = a0;
//            mul_b = b0;
//        end else begin
//            mul_a = a1;
//            mul_b = b1;
//        end
//    end

//    // -----------------------------
//    // 接收乘法结果
//    // -----------------------------
////    always @(*) begin
//    always @(posedge clk or negedge rstn) begin
//        if (!rstn) begin
//            z0 <= 0;
//            z2 <= 0;
//        end else begin
//            if (phase == 1'b1)
//                z0 <= mul_res;
//            else
//                z2 <= mul_res;
//        end
//    end
    


//      assign      sum_a = a0 + a1;
//      assign      sum_b = b0 + b1;

//    always @(posedge clk or negedge rstn) begin
//        if(!rstn) begin
//            sum <= 0; 
//        end 
//        else begin
//            sum <= sum_a* sum_b;
//        end
//    end
//    // -----------------------------
//    // pipeline 对齐
//    // -----------------------------
//    always @(posedge clk or negedge rstn) begin
//        if (!rstn) begin
//            z0_d1 <= 0;
////            z2_d1 <= 0;
//            sum_d1<= 0;

//        end else begin
//            z0_d1 <= z0;
////            z2_d1 <= z2;
//            sum_d1<= sum;

//        end
//    end

//    // -----------------------------
//    // z1 = (a0+a1)*(b0+b1) - z0 - z2
//    // -----------------------------

//       assign     z1_tmp = sum_d1 - z0_d1 - z2;

////    assign  z1_tmp = (sum_a_d1 * sum_b_d1) - z0_d1 - z2;
//    // -----------------------------
//    // 最终合成
//    // -----------------------------
//    assign out_tmp = (z2 << (2*HALF)) +(z1_tmp << HALF) +z0_d1;
    
//    always @(posedge clk or negedge rstn) begin
//        if (!rstn)
//            out <= 0;
//        else
//            out <= out_tmp;
//    end

//endmodule


