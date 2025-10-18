`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/11/2025 06:49:28 PM
// Design Name: 
// Module Name: data_memory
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


module data_memory(
    input clk,we,
    input [31:0]A,wd,
    output reg [31:0] RD
    );
    reg [31:0] mem [255:0]; //1KB of data memory
    
    //write:synchronous
    always @(posedge clk) begin
    if(we)
        mem[A[9:2]] <= wd;
     end
     
    //read: asynch
    always@(*)begin
    if(!we)
        RD = mem[A[9:2]];
    end
    
endmodule
