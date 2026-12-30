`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 04:38:50 PM
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(

input wire [1:0] alu_op,
input wire opcode5,
input wire [2:0] funct3,
input wire funct7,

output wire [2:0] alucontrol_d

);

assign alucontrol_d = (alu_op == 2'b00) ? 3'b000:
                       (alu_op == 2'b01) ? 3'b001:
                       (alu_op == 2'b10) ? (
                        (funct3 == 3'b000) ? (
                         ({opcode5,funct7} == 2'b11) ? 3'b001:
                        3'b000):
                        (funct3 == 3'b010) ? 3'b101:
                        (funct3 == 3'b110) ? 3'b011:
                        (funct3 == 3'b111) ? 3'b010:
                       3'b000):
                         3'b000;

endmodule