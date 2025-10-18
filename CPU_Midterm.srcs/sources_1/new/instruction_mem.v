`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/11/2025 05:00:14 PM
// Design Name: 
// Module Name: instruction_mem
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


module instruction_mem(
    input[31:0]addr,
    output[31:0]instr
    );
    
    reg [31:0] rom [255:0]; //read-only instruction memory, can store up to 64 instructions 
    
    
    initial begin
        $readmemh("program.mem", rom); //prewritten set of instructions
        //$display("ROM[0] = %h, ROM[1] = %h", rom[0], rom[1]);//debug
    end
    assign instr = rom[addr[9:2]]; 
endmodule
