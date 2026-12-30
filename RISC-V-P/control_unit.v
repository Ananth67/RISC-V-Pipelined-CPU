`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 10:25:54 PM
// Design Name: 
// Module Name: control_unit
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


module control_unit(

input wire [6:0] opcode,
input wire [2:0] funct3,
input wire funct7,

output wire regwrite_d,
output wire memwrite_d,
output wire jump_d,
output wire branch_d,
output wire alusrc_d,
output wire [1:0] immsrc_d,
output wire [1:0] resultsrc_d,
output wire [2:0] alucontrol_d

);

wire [1:0] alu_op;

main_decoder main_dec_inst(
    .opcode(opcode),
    .regwrite_d(regwrite_d),
    .memwrite_d(memwrite_d),
    .jump_d(jump_d),
    .branch_d(branch_d),
    .alusrc_d(alusrc_d),
    .alu_op(alu_op),
    .immsrc_d(immsrc_d),
    .resultsrc_d(resultsrc_d)
);

alu_decoder alu_dec_inst(
    .alu_op(alu_op),
    .opcode5(opcode[5]),
    .funct3(funct3),
    .funct7(funct7),
    .alucontrol_d(alucontrol_d)
);

endmodule