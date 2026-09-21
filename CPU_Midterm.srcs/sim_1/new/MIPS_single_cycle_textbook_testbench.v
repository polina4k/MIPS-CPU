`timescale 1ns / 1ps

// Runs the textbook mipstest program from program.mem against the
// single-cycle CPU.  It checks both stores made by that program:
// memory[80] = 7, followed by memory[84] = 7 after `j end` skips addi $2, $0, 1.
module MIPS_single_cycle_textbook_testbench;
    reg clk;
    reg reset;
    wire [31:0] writedata;
    wire [31:0] dataadr;
    wire memwrite;
    integer cycles;
    integer saw_intermediate_store;

    MIPS_CPU_top_module dut(.clk(clk), .reset(reset));

    always #10 clk = ~clk;

    assign memwrite = dut.memWrite;
    assign dataadr = dut.ALUresult;
    assign writedata = dut.writeData;

    initial begin
        clk = 0;
        reset = 1;
        cycles = 0;
        saw_intermediate_store = 0;
        #22 reset = 0;
    end

    always @(negedge clk) begin
        cycles = cycles + 1;

        if (memwrite) begin
            if ((dataadr === 32'h00000050) && (writedata === 32'h00000007)) begin
                saw_intermediate_store = 1;
                $display("Textbook intermediate store passed: wrote 7 to address 0x50 at time %0t", $time);
            end else if (saw_intermediate_store &&
                         (dataadr === 32'h00000054) &&
                         (writedata === 32'h00000007)) begin
                $display("Textbook single-cycle simulation successful: wrote 7 to address 0x54 at time %0t", $time);
                $finish;
            end else begin
                $fatal(1, "Unexpected textbook-program store: addr=%h data=%h at time %0t",
                       dataadr, writedata, $time);
            end
        end

        if (cycles > 50)
            $fatal(1, "Timeout: textbook single-cycle program did not complete");
    end
endmodule
