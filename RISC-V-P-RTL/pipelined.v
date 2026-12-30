`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 09:48:20 PM
// Design Name: 
// Module Name: pipelined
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


module pipelined(

input clk,
input rst,

output wire [31:0] result

);

wire [1:0] forwarda_e, forwardb_e;
wire stall_f, stall_d, flush_d, flush_e;

//fetch
wire [31:0] pc_f, pc_next_f, pcplus4_f, instr_f;
wire [31:0] pctarget_e;
wire pcsrc_e;

assign pcplus4_f = pc_f + 32'd4;
assign pc_next_f = pcsrc_e ? pctarget_e : pcplus4_f;

program_counter pc_inst(
    .clk(clk),
    .rst(rst),
    .clk_en(~stall_f),
    .pc_next(pc_next_f),
    .pc_f(pc_f)
);

instruction_memory im_inst(
    .pc_f(pc_f),
    .instr_f(instr_f)
);

//if_id reg
wire [31:0] instr_d, pc_d, pcplus4_d;

if_id_reg if_if_inst(
    .clk(clk),
    .rst(rst),
    .en(~stall_d),
    .clr(flush_d),
    .instr_f(instr_f),
    .pc_f(pc_f),
    .pcplus4_f(pcplus4_f),
    .instr_d(instr_d),
    .pc_d(pc_d),
    .pcplus4_d(pcplus4_d)
);

//decode
wire regwrite_d, memwrite_d, jump_d, branch_d, alusrc_d;
wire [1:0] immsrc_d, resultsrc_d;
wire [2:0] alucontrol_d;
wire [31:0] rd1_d, rd2_d, extend_out_d;

wire regwrite_w;
wire [4:0] rd_w;
wire [31:0] result_w;

control_unit cu_inst(
    .opcode(instr_d[6:0]),
    .funct3(instr_d[14:12]),
    .funct7(instr_d[30]),
    .regwrite_d(regwrite_d),
    .memwrite_d(memwrite_d),
    .jump_d(jump_d),
    .branch_d(branch_d),
    .alusrc_d(alusrc_d),
    .immsrc_d(immsrc_d),
    .resultsrc_d(resultsrc_d),
    .alucontrol_d(alucontrol_d)
);

register_file rf_inst(
    .clk(clk),
    .a1(instr_d[19:15]),
    .a2(instr_d[24:20]),
    .a3(rd_w),
    .we3(regwrite_w),
    .wd3(result_w),
    .rd1_d(rd1_d),
    .rd2_d(rd2_d)
);

extend extend_inst(
    .immsrc_d(immsrc_d),
    .extend_in(instr_d[31:7]),
    .extend_out_d(extend_out_d)
);

//id_ex reg
wire regwrite_e, memwrite_e, jump_e, branch_e, alusrc_e;
wire [1:0] resultsrc_e;
wire [2:0] alucontrol_e;
wire [31:0] rd1_e, rd2_e, pc_e, extend_out_e, pcplus4_e;
wire [4:0] rs1_e, rs2_e, rd_e;

id_ex_reg id_ex_inst(
    .clk(clk),
    .rst(rst),
    .clr(flush_e),
    .regwrite_d(regwrite_d),
    .memwrite_d(memwrite_d),
    .jump_d(jump_d),
    .branch_d(branch_d),
    .alusrc_d(alusrc_d),
    .resultsrc_d(resultsrc_d),
    .alucontrol_d(alucontrol_d),
    .rd1_d(rd1_d),
    .rd2_d(rd2_d),
    .pc_d(pc_d),
    .rs1_d(instr_d[19:15]),
    .rs2_d(instr_d[24:20]),
    .rd_d(instr_d[11:7]),
    .extend_out_d(extend_out_d),
    .pcplus4_d(pcplus4_d),
    .regwrite_e(regwrite_e),
    .memwrite_e(memwrite_e),
    .jump_e(jump_e),
    .branch_e(branch_e),
    .alusrc_e(alusrc_e),
    .resultsrc_e(resultsrc_e),
    .alucontrol_e(alucontrol_e),
    .rd1_e(rd1_e),
    .rd2_e(rd2_e),
    .pc_e(pc_e),
    .rs1_e(rs1_e),
    .rs2_e(rs2_e),
    .rd_e(rd_e),
    .extend_out_e(extend_out_e),
    .pcplus4_e(pcplus4_e)
);

//execute
wire [31:0] alu_result_m, alu_result_e, src_a_e, src_b_e, writedata_e;
wire zero_e;

assign src_a_e = (forwarda_e == 2'b00) ? rd1_e :
                 (forwarda_e == 2'b01) ? result_w :
                 alu_result_m;
assign writedata_e = (forwardb_e == 2'b00) ? rd2_e :
                 (forwardb_e == 2'b01) ? result_w :
                 alu_result_m;
assign src_b_e = alusrc_e ? extend_out_e : writedata_e;

alu alu_inst(
    .alu_control_e(alucontrol_e),
    .src_a_e(src_a_e),
    .src_b_e(src_b_e),
    .zero_e(zero_e),
    .alu_result_e(alu_result_e)
);

assign pctarget_e = pc_e + extend_out_e;
assign pcsrc_e = (branch_e & zero_e) | jump_e;

//ex_mem reg
//ex_mem reg
wire regwrite_m, memwrite_m;
wire [1:0] resultsrc_m;
wire [31:0] writedata_m, pcplus4_m;
wire [4:0] rd_m;

ex_mem_reg ex_mem_inst(
    .clk(clk),
    .rst(rst),
    .regwrite_e(regwrite_e),
    .memwrite_e(memwrite_e),
    .resultsrc_e(resultsrc_e),
    .alu_result_e(alu_result_e),
    .writedata_e(writedata_e),
    .rd_e(rd_e),
    .pcplus4_e(pcplus4_e),
    .regwrite_m(regwrite_m),
    .memwrite_m(memwrite_m),
    .resultsrc_m(resultsrc_m),
    .alu_result_m(alu_result_m),
    .writedata_m(writedata_m),
    .rd_m(rd_m),
    .pcplus4_m(pcplus4_m)
);

//memory
wire [31:0] read_data_m;

data_memory dm_inst(
    .clk(clk),
    .mem_write_m(memwrite_m),
    .alu_result_m(alu_result_m),
    .write_data_m(writedata_m),
    .read_data_m(read_data_m)
);

wire [1:0] resultsrc_w;
wire [31:0] alu_result_w, read_data_w, pcplus4_w;

mem_wb_reg mem_wb_inst(
    .clk(clk),
    .rst(rst),
    .regwrite_m (regwrite_m),
    .resultsrc_m(resultsrc_m),
    .alu_result_m(alu_result_m),
    .read_data_m(read_data_m),
    .rd_m(rd_m),
    .pcplus4_m(pcplus4_m),
    .regwrite_w(regwrite_w),
    .resultsrc_w(resultsrc_w),
    .alu_result_w(alu_result_w),
    .read_data_w(read_data_w),
    .rd_w(rd_w),
    .pcplus4_w(pcplus4_w)
);

assign result_w = (resultsrc_w == 2'b00) ? alu_result_w :
                  (resultsrc_w == 2'b01) ? read_data_w :
                  pcplus4_w;

assign result = result_w;

hazard_unit hazard_inst (
    .rs1_d(instr_d[19:15]),
    .rs2_d(instr_d[24:20]),
    .rs1_e(rs1_e),
    .rs2_e(rs2_e),
    .rd_e(rd_e),
    .rd_m(rd_m),
    .rd_w(rd_w),
    .regwrite_m(regwrite_m),
    .regwrite_w(regwrite_w),
    .resultsrc_e(resultsrc_e[0]),
    .pcsrc_e(pcsrc_e),
    .forwarda_e(forwarda_e),
    .forwardb_e(forwardb_e),
    .stall_d(stall_d),
    .flush_e(flush_e),
    .stall_f(stall_f),
    .flush_d(flush_d)
    );

endmodule






















