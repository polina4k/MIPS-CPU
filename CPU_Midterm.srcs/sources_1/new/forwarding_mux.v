`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/14/2025 12:36:08 PM
// Design Name: 
// Module Name: forwarding_mux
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


module forwarding_mux(
    input [31:0] srcE,     // Original value from ID/EX register
    input [31:0] ALUoutM,  // Forwarded value from EX/MEM stage
    input [31:0] resultW,  // Forwarded value from MEM/WB stage
    input [1:0] forwardSel, // Forward select signal (2 bits)
    output reg [31:0] muxOut
);

    always @(*) begin
        case (forwardSel)
            2'b00: muxOut = srcE;     
            2'b10: muxOut = ALUoutM;  
            2'b01: muxOut = resultW; 
            default: muxOut = srcE;  
        endcase
    end
endmodule

