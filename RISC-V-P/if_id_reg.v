`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 11:08:49 PM
// Design Name: 
// Module Name: if_id_reg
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


module if_id_reg(

input clk,
input rst,
input en,
input clr,

input wire [31:0] instr_f,
input wire [31:0] pc_f,
input wire [31:0] pcplus4_f,

output reg [31:0] instr_d,
output reg [31:0] pc_d,
output reg [31:0] pcplus4_d

);

always @(posedge clk or posedge rst) begin
    if(rst) begin
        instr_d <= 32'b0;
        pc_d <= 32'b0;
        pcplus4_d <= 32'b0;
    end
    
    else if(clr) begin
        instr_d <= 32'b0;
        pc_d <= 32'b0;
        pcplus4_d <= 32'b0;
    end
    
    else if(en) begin
        instr_d <= instr_f;
        pc_d <= pc_f;
        pcplus4_d <= pcplus4_f;
    end
end

endmodule