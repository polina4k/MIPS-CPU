`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2025 06:53:59 PM
// Design Name: 
// Module Name: ALU_decoder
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

//for R type instructions
module ALU_decoder(
    input[1:0] ALUop,
    input [5:0] funct,
    output reg [2:0] ALUcontrol
    );
    
    always @(*) begin
    case (ALUop)
        2'b00: ALUcontrol = 3'b010;
        2'b01: ALUcontrol = 3'b110;
        2'b1?: begin
            case(funct)
                6'b100000: ALUcontrol = 3'b010; //add
                6'b100010: ALUcontrol = 3'b110; //sub
                6'b100100: ALUcontrol = 3'b000; //and
                6'b100101: ALUcontrol = 3'b001; //or
                6'b101010: ALUcontrol = 3'b111; //slt
                default: ALUcontrol = 3'b000;
             endcase
      end
    endcase
   end
endmodule
