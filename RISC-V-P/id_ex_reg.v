`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 11:23:19 PM
// Design Name: 
// Module Name: id_ex_reg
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


module id_ex_reg(

input clk,
input rst,
input clr,

input wire regwrite_d,
input wire memwrite_d,
input wire jump_d,
input wire branch_d,
input wire alusrc_d,
input wire [1:0] resultsrc_d,
input wire [2:0] alucontrol_d,

input wire [31:0] rd1_d,
input wire [31:0] rd2_d,
input wire [31:0] pc_d,
input wire [19:15] rs1_d,
input wire [24:20] rs2_d,
input wire [11:7] rd_d,
input wire [31:0] extend_out_d,
input wire [31:0] pcplus4_d,

output reg regwrite_e,
output reg memwrite_e,
output reg jump_e,
output reg branch_e,
output reg alusrc_e,
output reg [1:0] resultsrc_e,
output reg [2:0] alucontrol_e,

output reg [31:0] rd1_e,
output reg [31:0] rd2_e,
output reg [31:0] pc_e,
output reg [19:15] rs1_e,
output reg [24:20] rs2_e,
output reg [11:7] rd_e,
output reg [31:0] extend_out_e,
output reg [31:0] pcplus4_e

);

always @(posedge clk or posedge rst) begin
    if(rst) begin
        regwrite_e <= 1'b0;
        memwrite_e <= 1'b0;
        jump_e <= 1'b0;
        branch_e <= 1'b0;
        alusrc_e <= 1'b0;
        resultsrc_e <= 2'b00;
        alucontrol_e <= 3'b000;
        
        rd1_e <= 32'b0;
        rd2_e <= 32'b0;
        pc_e <= 32'b0;
        rs1_e <= 5'b0;
        rs2_e <= 5'b0;
        rd_e <= 5'b0;
        extend_out_e <= 32'b0;
        pcplus4_e <= 32'b0;
    end
    
    else if(clr) begin
        regwrite_e <= 1'b0;
        memwrite_e <= 1'b0;
        jump_e <= 1'b0;
        branch_e <= 1'b0;
        alusrc_e <= 1'b0;
        resultsrc_e <= 2'b00;
        alucontrol_e <= 3'b000;
        
        rd_e <= 5'b0;
    end
    
    else begin
        regwrite_e <= regwrite_d;
        memwrite_e <= memwrite_d;
        jump_e <= jump_d;
        branch_e <= branch_d;
        alusrc_e <= alusrc_d;
        resultsrc_e <= resultsrc_d;
        alucontrol_e <= alucontrol_d;
        
        rd1_e <= rd1_d;
        rd2_e <= rd2_d;
        pc_e <= pc_d;
        rs1_e <= rs1_d;
        rs2_e <= rs2_d;
        rd_e <= rd_d;
        extend_out_e <= extend_out_d;
        pcplus4_e <= pcplus4_d;
    end
end

endmodule