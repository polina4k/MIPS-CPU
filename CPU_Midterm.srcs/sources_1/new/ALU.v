`timescale 1ns/1ps

module ALU (
    input[31:0] src1, src2,
    input[2:0]ALUcontrol,
    output zero,
    output reg [31:0] ALUresult
);
    always@(*) begin
    case (ALUcontrol)
        3'b000 : ALUresult = src1 & src2; //bitwise and
        3'b001 : ALUresult = src1 | src2; //bitwise or 
        3'b010 : ALUresult = src1 + src2; //add
        3'b110 : ALUresult = src1 - src2; //sub
        3'b111 : ALUresult = (src1 < src2)? 32'b1 : 32'b0; //slt (compare)
        default: ALUresult = 32'bx;
        endcase
        
    end
 assign zero = (ALUresult == 0);

endmodule