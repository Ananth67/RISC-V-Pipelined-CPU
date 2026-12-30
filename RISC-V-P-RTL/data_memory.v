`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 01:30:23 AM
// Design Name: 
// Module Name: data_memory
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


module data_memory(

input wire clk,
input wire mem_write_m,
input wire [31:0] alu_result_m,
input wire [31:0] write_data_m,

output wire [31:0] read_data_m

);

reg [31:0] dm_mem[1023:0];

integer i;
initial begin
for( i = 0; i < 1024; i = i + 1)
    dm_mem[i] = 0;
end

assign read_data_m = dm_mem[alu_result_m[11:2]];

always @(posedge clk) begin
    if(mem_write_m)
        dm_mem[alu_result_m[11:2]] <= write_data_m;
end

endmodule