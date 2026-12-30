`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 11:20:39 PM
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory(

input wire [31:0] pc_f,

output wire [31:0] instr_f

);

reg [31:0] instr_mem[1023:0];

initial begin
    $readmemh("program.mem", instr_mem);
end

assign instr_f = instr_mem[pc_f[11:2]];

endmodule