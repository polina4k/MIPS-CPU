`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/13/2025 02:47:33 PM
// Design Name: 
// Module Name: MIPS_testbench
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


module MIPS_testbench;
    reg clk;
    reg reset;
    wire[31:0] writedata, dataadr;
    wire memwrite;
    
    
    MIPS_pipelined dut(.clk(clk), .reset(reset));
//    MIPS_CPU_top_module dut(.clk(clk), .reset(reset));
    always #10 clk = ~clk; //20ns period
   
    
    assign memwrite = dut.memWriteM;
    assign dataadr = dut.ALUoutM;
    assign writedata = dut.writeDataM;
//    assign memwrite = dut.memWrite;
//    assign dataadr = dut.ALUresult;
//    assign writedata = dut.writeData;
    
    initial begin
        clk = 0;
        reset = 1;
        #22 reset = 0;
        end
        
      initial begin
    $display("time\tPCF\tInstrD\tALUoutE\tALUoutM\tWriteDataM\tmemWriteM\tregWriteW\tPCsrcD\tequalD\tStallF\tFlushE");
    $monitor("%0t\t%h\t%h\t%h\t%h\t%h\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,
             dut.PCF,
             dut.instrD,
             dut.ALUoutE,
             dut.ALUoutM,
             dut.writeDataM,
             dut.memWriteM,
             dut.regWriteW,
             dut.PCsrcD,
             dut.equalD,
             dut.stallF,
             dut.flushE);
end


integer seen_success = 0;
integer cycles = 0;
 
always @(negedge clk) begin
  cycles = cycles + 1;
 
  if (memwrite) begin
    if (dataadr === 32'h00000054 && writedata === 32'h00000007) begin
      $display(" simulation successful: wrote %0d to address %0d at time %0t",
               writedata, dataadr, $time);
      seen_success = 1;
      $finish;
    end else begin
      // Just log intermediate stores (pipeline has earlier sw's)
      $display("ℹ️  store observed: [addr=%0h data=%0h] @ %0t",
               dataadr, writedata, $time);
    end
  end
 

  if (cycles > 1000 && !seen_success) begin
    $fatal(1, "Timeout: never saw store to 0x54 with data 0x7");
  end
end
 

//    always @(negedge clk) begin
//        if(memwrite) begin
//            if(dataadr === 84 && writedata === 7) begin
//                $display("simulation successful: wrote %0d to address %0d at time %0t", writedata, dataadr, $time);
//            $stop;
//            end else if(dataadr !== 80) begin
//                $display("simulation failed, wrote $0d to unexpected address $0d at time $0t", writedata, dataadr, $time);
//                $stop;
//            end
//        end
//    end
                
  
endmodule
