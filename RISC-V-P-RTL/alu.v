`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 12:52:37 AM
// Design Name: 
// Module Name: alu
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


module alu(

input wire [2:0] alu_control_e,
input wire [31:0] src_a_e,
input wire [31:0] src_b_e,

output wire zero_e,
output reg [31:0] alu_result_e

);

wire [31:0] src_b_mux;
wire cout;
wire [31:0] sum;
wire overflow = (src_a_e[31] != src_b_e[31]) && (sum[31] != src_a_e[31]);

assign src_b_mux = alu_control_e[0] ? ~src_b_e : src_b_e;
assign {cout, sum} = src_a_e + src_b_mux + {31'b0, alu_control_e[0]};

always @(*) begin
    case(alu_control_e)
        3'b000: alu_result_e = sum;
        3'b001: alu_result_e = sum;
        3'b010: alu_result_e = src_a_e & src_b_e;
        3'b011: alu_result_e = src_a_e | src_b_e;
        3'b101: alu_result_e = {31'b0, sum[31] ^ overflow};
        default: alu_result_e = 32'b0;
     endcase
end

assign zero_e = (alu_result_e == 32'b0);

endmodule