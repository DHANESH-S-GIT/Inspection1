module simple_reg (
  input  wire        clk,
  input  wire        rst_n,
  input  wire        we,      // write enable
  input  wire        re,      // read enable
  input  wire [31:0] wdata,
  output reg  [31:0] rdata
);
  reg [31:0] data_reg;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      data_reg <= 32'h0;
      rdata    <= 32'h0;
    end else begin
      if (we)      data_reg <= wdata;
      if (re)      rdata    <= data_reg;
    end
  end
endmodule