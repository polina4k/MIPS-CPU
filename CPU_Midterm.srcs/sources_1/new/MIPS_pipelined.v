`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/13/2025 05:36:46 PM
// Design Name: 
// Module Name: MIPS_pipelined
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


module MIPS_pipelined(
    input clk,
    input reset,
    output reg [31:0]out
    );
    wire [31:0] PC_in, PCF, PC_plus4F, PCbranchD, PC_plus4D, PC_plus4E;
    wire [31:0] instrF, instrD;
    wire [31:0] resultW;
    wire stallF, stallD, branchD, forwardAD, forwardBD, flushE, equalD ;
    wire[1:0]forwardAE, forwardBE;
    wire regWriteD,regDstD,ALUsrcD, memWriteD, memToRegD;
    wire regWriteE,regDstE,ALUsrcE, memWriteE, memToRegE;
    wire regWriteM,memWriteM, memToRegM;
    wire regWriteW, memToRegW;
    wire[2:0] ALUcontrolD, ALUcontrolE;
    wire PCsrcD;
    wire [4:0] writeRegE, writeRegM, writeRegW;
    wire[31:0] RD1, RD2, signImm,signImmE, RD1D, RD2D, RD1E, RD2E;
    wire[31:0] ALUoutE, ALUoutM,ALUoutW,srcAE,srcBE;
    wire [4:0] RsD, RtD, RsE, RtE,RdE;
    wire[31:0] writeDataE, writeDataM;
    wire[31:0] readDataM, readDataW;
    wire [31:0] RD1_for_cmp, RD2_for_cmp;
    
    program_counter program_ctr(.clk(clk), .reset(reset), .PC_in(PC_in), .PC_out(PCF), .stall(stallF));
    assign PC_in = (PCsrcD)? PCbranchD : PC_plus4F;
    assign PC_plus4F = PCF + 4;

    instruction_mem instr_mem(.addr(PCF), .instr(instrF));
    IF_DF IF_DF(.clk(clk), .reset(reset), .stall(stallD), .flush(PCsrcD), 
                .PC_plus4_in(PC_plus4F), .instr_in(instrF), .PC_plus4_out(PC_plus4D),
                .instr_out(instrD));
   
    register_file reg_file(.clk(clk), .A1(instrD[25:21]), .A2(instrD[20:16]), .A3(writeRegW),
                            .wd3(resultW), .we(regWriteW), .RD1(RD1), .RD2(RD2));
                            
    sign_extend sign_ext(.imm(instrD[15:0]), .immext(signImm));
    assign PCbranchD = (signImm << 2) + (PC_plus4D);
    
    assign RD1_for_cmp =
    (regWriteM && (writeRegM != 0) && (writeRegM == RsD)) ? ALUoutM :
    (regWriteW && (writeRegW != 0) && (writeRegW == RsD)) ? resultW :
    RD1;
 
    assign RD2_for_cmp =
    (regWriteM && (writeRegM != 0) && (writeRegM == RtD)) ? ALUoutM :
    (regWriteW && (writeRegW != 0) && (writeRegW == RtD)) ? resultW :
    RD2;
 
assign equalD = (RD1_for_cmp == RD2_for_cmp);
assign PCsrcD = branchD & equalD;
    
    assign RsD = instrD[25:21];
    assign RtD = instrD[20:16];
    
    control_unit ctrl_unit(.funct(instrD[5:0]),.op(instrD[31:26]), .memToReg(memToRegD), .memWrite(memWriteD),
     .branch(branchD),.ALUsrc(ALUsrcD), .regDst(regDstD), .regWrite(regWriteD), .ALUcontrol(ALUcontrolD));
    
    ID_EX ID_EX_stage(
    .clk(clk),
    .reset(reset),
    .flush(flushE),

    // control signals
    .regWrite_in(regWriteD),
    .memToReg_in(memToRegD),
    .memWrite_in(memWriteD),
    .ALUsrc_in(ALUsrcD),
    .regDst_in(regDstD),
    .ALUcontrol_in(ALUcontrolD),

    // data signals
    .RD1_in(RD1),
    .RD2_in(RD2),
    .signImm_in(signImm),
    .PC_plus4_in(PC_plus4D),
    .rs_in(RsD),
    .rt_in(RtD),
    .rd_in(instrD[15:11]),

    // outputs
    .regWrite_out(regWriteE),
    .memToReg_out(memToRegE),
    .memWrite_out(memWriteE),
    .ALUsrc_out(ALUsrcE),
    .regDst_out(regDstE),
    .ALUcontrol_out(ALUcontrolE),
    .RD1_out(RD1E),
    .RD2_out(RD2E),
    .signImm_out(signImmE),
    .PC_plus4_out(PC_plus4E),
    .rs_out(RsE),
    .rt_out(RtE),
    .rd_out(RdE)
);

forwarding_mux mux1(.srcE(RD1E), .ALUoutM(ALUoutM), .resultW(resultW), .forwardSel(forwardAE),
                    .muxOut(srcAE));
                    
forwarding_mux mux2(.srcE(RD2E), .ALUoutM(ALUoutM), .resultW(resultW), .forwardSel(forwardBE),
                    .muxOut(writeDataE));    
            
assign srcBE = (ALUsrcE)? signImmE : writeDataE;
assign writeRegE = (regDstE)? RdE : RtE;

ALU alu_unit( //zero flag ignored
    .src1(srcAE),
    .src2(srcBE),
    .ALUcontrol(ALUcontrolE),
    .ALUresult(ALUoutE)
);

EX_MEM EX_MEM_stage(
    .clk(clk),
    .reset(reset),

    // control signals
    .regWrite_in(regWriteE),
    .memToReg_in(memToRegE),
    .memWrite_in(memWriteE),


    // data signals
    .ALUresult_in(ALUoutE),
    .writeData_in(writeDataE),
    .writeReg_in(writeRegE),

    // outputs to MEM stage
    .regWrite_out(regWriteM),
    .memToReg_out(memToRegM),
    .memWrite_out(memWriteM),
    .ALUresult_out(ALUoutM),
    .writeData_out(writeDataM),
    .writeReg_out(writeRegM)
);

data_memory data_mem(
    .clk(clk),
    .we(memWriteM),          
    .A(ALUoutM),      
    .wd(writeDataM),         
    .RD(readDataM)          
);

MEM_WB MEM_WB_stage(
    .clk(clk),
    .reset(reset),

    // inputs from MEM stage
    .regWrite_in(regWriteM),
    .memToReg_in(memToRegM),
    .readData_in(readDataM),
    .ALUresult_in(ALUoutM),
    .writeReg_in(writeRegM),

    // outputs to WB stage
    .regWrite_out(regWriteW),
    .memToReg_out(memToRegW),
    .readData_out(readDataW),
    .ALUresult_out(ALUoutW),
    .writeReg_out(writeRegW)
);

assign resultW = (memToRegW)? readDataW : ALUoutW;

hazard_unit hazard_unit_stage(
    // inputs
    .RsD(RsD),
    .RtD(RtD),
    .RsE(RsE),
    .RtE(RtE),
    .WriteRegE(writeRegE),
    .WriteRegM(writeRegM),
    .WriteRegW(writeRegW),
    .RegWriteE(regWriteE),
    .RegWriteM(regWriteM),
    .RegWriteW(regWriteW),
    .MemtoRegE(memToRegE),
    .MemtoRegM(memToRegM),
    .BranchD(branchD),

    // outputs
    .ForwardAE(forwardAE),
    .ForwardBE(forwardBE),
    .StallF(stallF),
    .StallD(stallD),
    .FlushE(flushE),
    .forwardAD(forwardAD),
    .forwardBD(forwardBD)
);

always @(posedge clk or posedge reset) begin
        if(reset)
            out <= 32'b0;
        else 
            out<= resultW;
    end

    
    
endmodule
