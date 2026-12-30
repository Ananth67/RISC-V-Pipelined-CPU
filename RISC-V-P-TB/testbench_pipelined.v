`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 03:12:33 AM
// Design Name: 
// Module Name: testbench_pipelined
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


module testbench_pipelined;
reg clk;
reg rst;
wire [31:0] result;

pipelined dut (
    .clk(clk),
    .rst(rst),
    .result(result)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    rst = 1'b1;
    #20;
    rst = 1'b0;
    #200;
    $display("=== Simulation Done ===");
    $display("x2 (expect 5)  = %0d", dut.rf_inst.rf_memory[2]);
    $display("x3 (expect 12) = %0d", dut.rf_inst.rf_memory[3]);
    $display("x4 (expect 0)  = %0d", dut.rf_inst.rf_memory[4]);
    $display("x5 (expect 22) = %0d", dut.rf_inst.rf_memory[5]);
    $display("x6 (expect 12) = %0d", dut.rf_inst.rf_memory[6]);
    $display("x7 (expect 0)  = %0d (flushed)", dut.rf_inst.rf_memory[7]);
    $display("x8 (expect 1)  = %0d", dut.rf_inst.rf_memory[8]);
    $stop;
end

endmodule
