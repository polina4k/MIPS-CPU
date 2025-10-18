`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2025 06:46:42 PM
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input[5:0] op, funct,
    output memToReg, memWrite, branch, ALUsrc, regDst, regWrite,
    output [2:0] ALUcontrol
    );
    wire [1:0] ALUop;
    
    main_ctrl_decoder decoder(.op(op),.memToReg(memToReg), .memWrite(memWrite),.branch(branch),.ALUsrc(ALUsrc),.regDst(regDst), .regWrite(regWrite),.ALUop(ALUop));
    ALU_decoder ALU_decoder(.funct(funct), .ALUop(ALUop), .ALUcontrol(ALUcontrol));
    
    
endmodule
