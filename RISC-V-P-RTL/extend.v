`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 11:44:57 PM
// Design Name: 
// Module Name: extend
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


module extend(

input wire [1:0] immsrc_d,
input wire [31:7] extend_in,

output reg [31:0] extend_out_d

);

always @(*) begin
    case(immsrc_d)
        2'b00: extend_out_d = {{20{extend_in[31]}}, extend_in[31:20]};
        2'b01: extend_out_d = {{20{extend_in[31]}}, extend_in[31:25], extend_in[11:7]};
        2'b10: extend_out_d = {{20{extend_in[31]}}, extend_in[7], extend_in[30:25], extend_in[11:8], 1'b0};
        2'b11: extend_out_d = {{12{extend_in[31]}}, extend_in[19:12], extend_in[20], extend_in[30:21], 1'b0};
    endcase
end

endmodule