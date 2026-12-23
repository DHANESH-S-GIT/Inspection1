`timescale 1ns/1ns

module tb;
  reg         clk = 0, rst_n = 0, we = 0, re = 0;
  reg  [31:0] wdata = 0;
  wire [31:0] rdata;

  simple_reg dut (clk, rst_n, we, re, wdata, rdata);
  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb.clk, tb.rst_n, tb.we, tb.re, tb.wdata, tb.rdata);

    #12 rst_n = 1;
    @(posedge clk) begin we = 1; wdata = 32'h1234_5678; end
    @(posedge clk) begin we = 0; re = 1; end
    @(posedge clk) begin re = 0; end

    $display("rdata = %h", rdata);
    #10 $finish;
  end
endmodule