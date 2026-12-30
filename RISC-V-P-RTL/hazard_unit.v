`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 11:41:12 PM
// Design Name: 
// Module Name: hazard_unit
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


module hazard_unit(

input wire [4:0] rs1_d,
input wire [4:0] rs2_d,
input wire [4:0] rs1_e,
input wire [4:0] rs2_e,
input wire [4:0] rd_e,
input wire [4:0] rd_m,
input wire [4:0] rd_w,
input wire regwrite_m,
input wire regwrite_w,
input wire resultsrc_e,
input wire pcsrc_e,

output reg [1:0] forwarda_e,
output reg [1:0] forwardb_e,
output reg stall_d,
output reg flush_e,
output reg stall_f,
output reg flush_d
);

always@(*) begin
    if((rs1_e == rd_m) && regwrite_m && (rs1_e !=0))
        forwarda_e = 2'b10;
    else if((rs1_e == rd_w) && regwrite_w && (rs1_e !=0))
        forwarda_e = 2'b01;
    else
        forwarda_e = 2'b00;
    
    if((rs2_e == rd_m) && regwrite_m && (rs2_e !=0))
        forwardb_e = 2'b10;
    else if((rs2_e == rd_w) && regwrite_w && (rs2_e !=0))
        forwardb_e = 2'b01;
    else
        forwardb_e = 2'b00;
        
    stall_f = 1'b0;
    stall_d = 1'b0;
    flush_e = 1'b0;
    flush_d = 1'b0;


    if ((resultsrc_e == 1'b1) && ((rd_e == rs1_d) || (rd_e == rs2_d)) && (rd_e != 5'b0)) begin
        stall_f = 1'b1;
        stall_d = 1'b1;
        flush_e = 1'b1;
    end

    if (pcsrc_e) begin
        flush_d = 1'b1;
        flush_e = 1'b1;
    end
end



endmodule
















