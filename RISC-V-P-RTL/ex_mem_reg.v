`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 12:24:12 AM
// Design Name: 
// Module Name: ex_mem_reg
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


module ex_mem_reg(

input clk,
input rst,

input wire regwrite_e,
input wire memwrite_e,
input wire [1:0] resultsrc_e,
input wire [31:0] alu_result_e,
input wire [31:0] writedata_e,
input wire [11:7] rd_e,
input wire [31:0] pcplus4_e,

output reg regwrite_m,
output reg memwrite_m,
output reg [1:0] resultsrc_m,
output reg [31:0] alu_result_m,
output reg [31:0] writedata_m,
output reg [11:7] rd_m,
output reg [31:0] pcplus4_m
);

always @(posedge clk, posedge rst) begin
    if(rst) begin
        regwrite_m <= 1'b0;
        memwrite_m <= 1'b0;
        resultsrc_m <= 2'b00;
        alu_result_m <= 32'b0;
        writedata_m <= 32'b0;
        rd_m <= 5'b0;
        pcplus4_m <= 32'b0;
    end
    
    else begin
        regwrite_m <= regwrite_e;
        memwrite_m <= memwrite_e;
        resultsrc_m <= resultsrc_e;
        alu_result_m <= alu_result_e;
        writedata_m <= writedata_e;
        rd_m <= rd_e;
        pcplus4_m <= pcplus4_e;
    end
end

endmodule
