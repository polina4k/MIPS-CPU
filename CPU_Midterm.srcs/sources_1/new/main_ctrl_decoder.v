`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2025 06:53:48 PM
// Design Name: 
// Module Name: main_ctrl_decoder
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


module main_ctrl_decoder(
    input [5:0] op,
    output reg memToReg, memWrite, branch, ALUsrc, regDst, regWrite,
    output reg[1:0] ALUop
    );
    always @(*) begin
    case(op)
        6'b000000: begin //R-type
            regWrite = 1;
            regDst = 1;
            ALUsrc = 0;
            branch = 0;
            memWrite = 0;
            memToReg = 0;
            ALUop = 2'b10;
        end
        6'b100011: begin //lw
            regWrite = 1;
            regDst = 0;
            ALUsrc = 1;
            branch = 0;
            memWrite = 0;
            memToReg = 1;
            ALUop = 2'b00;
        end
        6'b101011: begin //sw
            regWrite = 0;
            regDst = 0; //dont care
            ALUsrc = 1;
            branch = 0;
            memWrite = 1;
            memToReg = 0; //dont care
            ALUop = 2'b00;
       end
       6'b000100: begin //beq
            regWrite = 0;
            regDst = 0; 
            ALUsrc = 0;
            branch = 1;
            memWrite = 0;
            memToReg = 0;
            ALUop = 2'b01;
       end
       6'b001000: begin //addi
            regWrite = 1;
            regDst = 0; 
            ALUsrc = 1;
            branch = 0;
            memWrite = 0;
            memToReg = 0;
            ALUop = 2'b00;
       end

       default: begin
            regWrite = 0;
            regDst = 0;
            ALUsrc = 0;
            branch = 0;
            memWrite = 0;
            memToReg = 0;
            ALUop = 2'b00;
       end
       endcase
    end
    
endmodule
