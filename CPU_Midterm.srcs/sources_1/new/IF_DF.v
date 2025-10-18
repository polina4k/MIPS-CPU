`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/13/2025 08:59:38 PM
// Design Name: 
// Module Name: IF_DF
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


module IF_DF(
    input clk,
    input stall,
    input flush,
    input reset,
    input [31:0] PC_plus4_in,instr_in,
    output reg [31:0] PC_plus4_out, instr_out
    );
    
    always @(posedge clk or posedge reset) begin
        if (reset || flush) begin
            PC_plus4_out <= 0;
            instr_out <= 0;
        end else if(!stall) begin
            PC_plus4_out <= PC_plus4_in;
            instr_out <= instr_in;
        end //otherwise values just hold from prev state
    end
    
endmodule

