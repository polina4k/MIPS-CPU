`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/14/2025 01:04:37 AM
// Design Name: 
// Module Name: ID_EX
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

module ID_EX(
    input clk, reset,
    input flush,
    input regWrite_in, memToReg_in, memWrite_in,
    input ALUsrc_in, regDst_in,
    input [2:0] ALUcontrol_in,
    input [31:0] RD1_in, RD2_in, signImm_in, PC_plus4_in,
    input [4:0] rs_in, rt_in, rd_in,

    output reg regWrite_out, memToReg_out, memWrite_out, 
    output reg ALUsrc_out, regDst_out,
    output reg [2:0] ALUcontrol_out,
    output reg [31:0] RD1_out, RD2_out, signImm_out, PC_plus4_out,
    output reg [4:0] rs_out, rt_out, rd_out
);
    always @(posedge clk or posedge reset) begin
        if (reset||flush) begin
            regWrite_out <= 0; memToReg_out <= 0; memWrite_out <= 0;
            ALUsrc_out <= 0; regDst_out <= 0; ALUcontrol_out <= 0;
            RD1_out <= 0; RD2_out <= 0; signImm_out <= 0; PC_plus4_out <= 0;
            rs_out <= 0; rt_out <= 0; rd_out <= 0;
        end else begin
            regWrite_out <= regWrite_in;
            memToReg_out <= memToReg_in;
            memWrite_out <= memWrite_in;
            ALUsrc_out <= ALUsrc_in;
            regDst_out <= regDst_in;
            ALUcontrol_out <= ALUcontrol_in;
            RD1_out <= RD1_in;
            RD2_out <= RD2_in;
            signImm_out <= signImm_in;
            PC_plus4_out <= PC_plus4_in;
            rs_out <= rs_in;
            rt_out <= rt_in;
            rd_out <= rd_in;
        end
    end
endmodule

