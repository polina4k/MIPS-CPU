`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/11/2025 04:40:13 PM
// Design Name: 
// Module Name: register_file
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


module register_file(
    input clk,
    input we,
    input [4:0]A1,A2,A3,
    input [31:0] wd3,
    output [31:0] RD1, RD2
    );
     
    reg [31:0] regs [31:0]; //32 registers
    integer i;
    
    initial begin
        for(i = 0; i < 32; i = i+1)
            regs[i] = 32'b0;
    end
    
    assign RD1 =  regs[A1];
    assign RD2 =  regs[A2];
    
    always @(posedge clk)begin
        if(we && (A3 != 0))
            regs[A3] <= wd3;
    end
   
    
   
    
endmodule
