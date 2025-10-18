`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/11/2025 04:32:09 PM
// Design Name: 
// Module Name: program_counter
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


module program_counter(
    input clk,reset,
    input stall, //only for pipelined processor
    input [31:0]PC_in,
    output reg [31:0]PC_out
    );
    always @(posedge clk or posedge reset) begin
        if (reset == 1)
            PC_out <= 32'b0;
        else if (!stall)
            PC_out <= PC_in; //PC_in is incremented by 4 in top module
   end
    
endmodule
