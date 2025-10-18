`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/14/2025 01:21:47 AM
// Design Name: 
// Module Name: EX_MEM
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


module EX_MEM(
    input clk, reset,
    input regWrite_in, memToReg_in, memWrite_in,
    input [31:0] ALUresult_in, writeData_in,
    input [4:0] writeReg_in,
    output reg regWrite_out, memToReg_out, memWrite_out,
    output reg [31:0] ALUresult_out, writeData_out, 
    output reg [4:0] writeReg_out
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            regWrite_out <= 0; memToReg_out <= 0; memWrite_out <= 0; 
            ALUresult_out <= 0; writeData_out <= 0;  writeReg_out <= 0;
        end else begin
            regWrite_out <= regWrite_in;
            memToReg_out <= memToReg_in;
            memWrite_out <= memWrite_in;
            ALUresult_out <= ALUresult_in;
            writeData_out <= writeData_in;
            writeReg_out <= writeReg_in;
        end
    end
endmodule

