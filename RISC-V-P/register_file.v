`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 11:28:34 PM
// Design Name: 
// Module Name: register_file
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


module register_file(

input wire clk,
input wire [4:0] a1,
input wire [4:0] a2,
input wire [4:0] a3,
input wire we3,
input wire [31:0] wd3,

output wire [31:0] rd1_d,
output wire [31:0] rd2_d

);

reg [31:0] rf_memory[31:0];

integer i;
initial begin
    for (i = 0; i < 32 ; i = i + 1)
        rf_memory[i] = 32'b0;
end

assign rd1_d = ( a1 == 5'b0 ) ? 32'b0 : ((a3 == a1) && we3) ? wd3 : rf_memory[a1];
assign rd2_d = ( a2 == 5'b0 ) ? 32'b0 : ((a3 == a2) && we3) ? wd3 : rf_memory[a2];

always @(posedge clk) begin
    if ( we3 == 1'b1 && a3 != 5'b0) begin
        rf_memory[a3] <= wd3;
    end
end

endmodule