`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/11/2025 04:52:46 PM
// Design Name: 
// Module Name: MIPS_CPU_top_module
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


module MIPS_CPU_top_module(
    input clk, reset,
    output reg [31:0] out //for timing report
    );
    
    wire [31:0]PC_plus4, PC_in,PC;
    wire [31:0]instr,signImm,ALUresult;
    wire[31:0]writeData,srcA,srcB,result, readData;
    wire [4:0]writeReg;
    wire regWrite,regDst,ALUsrc, zero, memWrite, memToReg, branch, PCsrc, PCbranch;
    wire[2:0] ALUcontrol;
    
    
    program_counter prog_ctr(.clk(clk),.reset(reset), .PC_in(PC_in), .PC_out(PC), .stall(1'b0));
    assign PC_plus4 = PC + 4;
    
    instruction_mem instr_mem(.addr(PC), .instr(instr));
    
    sign_extend sign_extend(.imm(instr[15:0]), .immext(signImm));
    
    assign writeReg = (regDst)? instr[15:11] : instr[20:16];
    
    register_file reg_file(.clk(clk), .we(regWrite), .A1(instr[25:21]), .A2(instr[20:16]), .A3(writeReg), .wd3(result), .RD1(srcA), .RD2(writeData));
    assign srcB = (ALUsrc)? signImm : writeData;
    
    
    ALU ALU(.src1(srcA), .src2(srcB), .ALUcontrol(ALUcontrol), .zero(zero), .ALUresult(ALUresult));
    
    data_memory data_mem(.clk(clk), .A(ALUresult), .wd(writeData), .we(memWrite), .RD(readData));
    assign result = (memToReg)? readData : ALUresult;
    
    always @(posedge clk)
        $display("PC=%h instr=%h A1=%0d A2=%0d A3=%0d we=%b wd3=%h srcA=%h srcB=%h", PC, instr, instr[25:21], instr[20:16], writeReg, regWrite, result, srcA, srcB);
    
    
    assign PCbranch = (signImm << 2) + (PC_plus4);
    assign PCsrc = zero & branch;
    assign PC_in = (PCsrc)?PCbranch : PC_plus4;
    
    control_unit ctrl_unit(.funct(instr[5:0]),.op(instr[31:26]), .memToReg(memToReg), .memWrite(memWrite), .branch(branch),.ALUsrc(ALUsrc), .regDst(regDst), .regWrite(regWrite), .ALUcontrol(ALUcontrol));
    
    always @(posedge clk or posedge reset) begin
        if(reset)
            out <= 32'b0;
        else 
            out<= result;
    end
    
    
endmodule
