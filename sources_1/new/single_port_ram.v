`timescale 1ns / 1ps
module single_port_ram
#(
    parameter DATA_WIDTH = 32,
    parameter DATA_DEPTH = 16
)
(
    input  wire                        clka,
    input  wire                        ena,
    input  wire                        wea,     // Ð´Ê¹ÄÜ
    input  wire [$clog2(DATA_DEPTH)-1:0] addra,
    input  wire [DATA_WIDTH-1:0]       dina,
    output reg  [DATA_WIDTH-1:0]       douta
);

    reg [DATA_WIDTH-1:0] ram [0:DATA_DEPTH-1];

    always @(posedge clka) begin
        if (ena) begin
            if (wea)
                ram[addra] <= dina;
            douta <= ram[addra];
        end
    end

endmodule
