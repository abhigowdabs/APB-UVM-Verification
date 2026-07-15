//DUT CODE BY DESIGNERS
module apb_slave #(
  parameter int addr_width = 32, //
  parameter int data_width = 32  //
)(
  input  logic pclk,
  input  logic presetn,      // ACTIVE LOW reset
  input  logic [addr_width-1:0]  paddr,
  input  logic [data_width-1:0]  pwdata,
  output logic [data_width-1:0]  prdata,
  input  logic  pwrite,
  input  logic  psel,
  input  logic  penable,
  output logic  pready,
  output logic  pslave_error
);

// no wait states
assign pready       = 1'b1;
assign pslave_error = 1'b0;

// transfer completion condition (ACCESS phase)
wire xfer = psel && penable && pready;

integer i;
  // ONE SLAVE
  logic [data_width-1:0] mem [0:255];

  always_ff @(posedge pclk or negedge presetn) begin
    if (!presetn) begin
      prdata <= '0;
      for (i = 0; i < 256 ; i++) begin
        mem[i] <= '0;
end
    end
    else begin
      if (xfer) begin
        if (pwrite) begin
          mem[paddr[7:0]] <= pwdata;
        end else begin
          prdata <= mem[paddr[7:0]];
        end
      end
    end
  end
endmodule

