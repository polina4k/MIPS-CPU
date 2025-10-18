`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/14/2025 01:24:02 AM
// Design Name: 
// Module Name: hazard_unit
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

module hazard_unit(
    input  [4:0] RsD, RtD, RsE, RtE, WriteRegE, WriteRegM, WriteRegW,
    input        RegWriteE, RegWriteM, RegWriteW,
    input        MemtoRegE, MemtoRegM, BranchD,
    output reg [1:0] ForwardAE, ForwardBE,
    output       StallF, StallD, FlushE,
    output reg forwardAD, forwardBD
);
    wire lwStall, branchStall;

    // forwarding hazard
    always @(*) begin
        ForwardAE = 2'b00;
        ForwardBE = 2'b00;

        if (RegWriteM && (WriteRegM != 0) && (WriteRegM == RsE))
            ForwardAE = 2'b10;
        if (RegWriteM && (WriteRegM != 0) && (WriteRegM == RtE))
            ForwardBE = 2'b10;

        if (RegWriteW && (WriteRegW != 0) &&
           !(RegWriteM && (WriteRegM != 0) && (WriteRegM == RsE)) &&
            (WriteRegW == RsE))
            ForwardAE = 2'b01;
        if (RegWriteW && (WriteRegW != 0) &&
           !(RegWriteM && (WriteRegM != 0) && (WriteRegM == RtE)) &&
            (WriteRegW == RtE))
            ForwardBE = 2'b01;
    end

    // load-use
   assign lwStall = MemtoRegE &&
                 ((RtE == RsD) ||      // normal ALU/branch use
                  (RtE == RtD));       // also for store source
                  
    always @(*) begin
        forwardAD = 0;
        forwardBD = 0;
    
        if (RegWriteM && (WriteRegM != 0) && (WriteRegM == RsD))
            forwardAD = 1;
        if (RegWriteM && (WriteRegM != 0) && (WriteRegM == RtD))
            forwardBD = 1;
    end

    // branch
    assign branchStall = BranchD &&
        ((RegWriteE && ((WriteRegE == RsD) || (WriteRegE == RtD))) ||
         (MemtoRegM && ((WriteRegM == RsD) || (WriteRegM == RtD))));

    assign StallF = lwStall || branchStall;
    assign StallD = lwStall || branchStall;
    assign FlushE = lwStall || branchStall;

endmodule
