`timescale 1ns / 1ps

// Self-contained smoke test for MIPS_CPU_top_module.
// It deliberately uses only instructions implemented by this CPU:
//   addi $2, $0, 7
//   sw   $2, 0x54($0)
module MIPS_single_cycle_testbench;
    reg clk;
    reg reset;
    wire [31:0] writedata;
    wire [31:0] dataadr;
    wire memwrite;
    integer i;
    integer cycles;

    MIPS_CPU_top_module dut(.clk(clk), .reset(reset));

    always #10 clk = ~clk;

    assign memwrite = dut.memWrite;
    assign dataadr = dut.ALUresult;
    assign writedata = dut.writeData;

    initial begin
        clk = 0;
        reset = 1;
        cycles = 0;

        // instruction_mem first loads program.mem at time zero.  Override it
        // while reset is asserted so this test has no external dependencies.
        #1;
        dut.instr_mem.rom[0] = 32'h20020007; // addi $2, $0, 7
        dut.instr_mem.rom[1] = 32'hAC020054; // sw $2, 84($0)
        for (i = 2; i < 256; i = i + 1)
            dut.instr_mem.rom[i] = 32'h00000000;

        #21 reset = 0;
    end

    always @(negedge clk) begin
        cycles = cycles + 1;

        if (memwrite) begin
            if ((dataadr === 32'h00000054) &&
                (writedata === 32'h00000007)) begin
                $display("Single-cycle simulation successful: wrote 7 to address 0x54 at time %0t", $time);
                $finish;
            end else begin
                $fatal(1, "Unexpected single-cycle store: addr=%h data=%h at time %0t",
                       dataadr, writedata, $time);
            end
        end

        if (cycles > 20)
            $fatal(1, "Timeout: single-cycle CPU never wrote 7 to address 0x54");
    end
endmodule
