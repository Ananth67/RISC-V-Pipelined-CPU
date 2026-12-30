`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 10:53:40 PM
// Design Name: 
// Module Name: program_counter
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


module program_counter(

input wire clk,
input wire rst,
input wire clk_en,
input wire [31:0] pc_next,

output reg [31:0] pc_f

);

always @(posedge clk or posedge rst) begin
    if(rst)
        pc_f <= 32'd0;
    else if(clk_en)
        pc_f <= pc_next;
end
 
endmodule