`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 05:09:26 PM
// Design Name: 
// Module Name: main_decoder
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


module main_decoder(

input wire [6:0] opcode,

output reg regwrite_d,
output reg memwrite_d,
output reg jump_d,
output reg branch_d,
output reg alusrc_d,
output reg [1:0] alu_op,
output reg [1:0] immsrc_d,
output reg [1:0] resultsrc_d

);

always @(*) begin
    case(opcode)
        7'b0000011: begin       //lw
            regwrite_d = 1'b1;
            memwrite_d = 1'b0;
            jump_d = 1'b0;
            branch_d = 1'b0;
            alusrc_d = 1'b1;
            alu_op = 2'b00;
            immsrc_d = 2'b00;
            resultsrc_d = 2'b01;
        end
            // write the control unit
        7'b0100011: begin        //sw
            regwrite_d = 1'b0;
            memwrite_d = 1'b1;
            jump_d = 1'b0;
            branch_d = 1'b0;
            alusrc_d = 1'b1;
            alu_op = 2'b00;
            immsrc_d = 2'b01;
            resultsrc_d = 2'b00;
        end
        
        7'b0110011: begin         //rtype
            regwrite_d = 1'b1;
            memwrite_d = 1'b0;
            jump_d = 1'b0;
            branch_d = 1'b0;
            alusrc_d = 1'b0;
            alu_op = 2'b10;
            immsrc_d = 2'b00;
            resultsrc_d = 2'b00;
        end
        
        7'b1100011: begin          //beq
            regwrite_d = 1'b0;
            memwrite_d = 1'b0;
            jump_d = 1'b0;
            branch_d = 1'b1;
            alusrc_d = 1'b0;
            alu_op = 2'b01;
            immsrc_d = 2'b10;
            resultsrc_d = 2'b00;
        end
        
        7'b1101111: begin           //jal
            regwrite_d = 1'b1;
            memwrite_d = 1'b0;
            jump_d = 1'b1;
            branch_d = 1'b0;
            alusrc_d = 1'b0;
            alu_op = 2'b10;
            immsrc_d = 2'b11;
            resultsrc_d = 2'b10;
        end
        
        7'b0010011: begin         // itype
            regwrite_d = 1'b1;
            memwrite_d = 1'b0;
            jump_d = 1'b0;
            branch_d = 1'b0;
            alusrc_d = 1'b1;
            alu_op = 2'b10;
            immsrc_d = 2'b00;
            resultsrc_d = 2'b00;
        end

        default: begin
            regwrite_d = 1'b0;
            memwrite_d = 1'b0;
            jump_d = 1'b0;
            branch_d = 1'b0;
            alusrc_d = 1'b0;
            alu_op = 2'b00;
            immsrc_d = 2'b00;
            resultsrc_d = 2'b00;
        end
    endcase 
end

endmodule