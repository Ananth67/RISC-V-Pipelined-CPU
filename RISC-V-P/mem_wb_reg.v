`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 12:38:02 AM
// Design Name: 
// Module Name: mem_wb_reg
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


module mem_wb_reg(

input clk,
input rst,

input wire regwrite_m,
input wire [1:0] resultsrc_m,
input wire [31:0] alu_result_m,
input wire [31:0] read_data_m,
input wire [11:7] rd_m,
input wire [31:0] pcplus4_m,

output reg regwrite_w,
output reg [1:0] resultsrc_w,
output reg [31:0] alu_result_w,
output reg [31:0] read_data_w,
output reg [11:7] rd_w,
output reg [31:0] pcplus4_w

);

always @(posedge clk, posedge rst) begin
    if(rst) begin
        regwrite_w <= 1'b0;
        resultsrc_w <= 2'b00;
        alu_result_w <= 32'b0;
        read_data_w <= 32'b0;
        rd_w <= 5'b0;
        pcplus4_w <= 32'b0;
    end
    
    else begin
        regwrite_w <= regwrite_m;
        resultsrc_w <= resultsrc_m;
        alu_result_w <= alu_result_m;
        read_data_w <= read_data_m;
        rd_w <= rd_m;
        pcplus4_w <= pcplus4_m;
    end
end

endmodule