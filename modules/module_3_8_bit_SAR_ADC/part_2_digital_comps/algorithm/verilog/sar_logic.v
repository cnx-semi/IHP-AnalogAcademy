module sar_logic (
    input wire clk,
    input wire Op,
    input wire En,
    input wire Om,
    input wire rst,
    output wire [6:0] B,  // 7-bit: the C-DAC has 7 switched bits
    output wire [6:0] BN, // 7-bit
    output reg [7:0] D    // 8-bit
);

  reg [3:0] counter; // 3-bit counter
  reg [7:0] BN_full;
  // The ports must match sar_logic.sym: ngspice d_cosim connects pins by position.
  assign B  = D[6:0];
  assign BN = BN_full[6:0];

  always @(posedge clk) begin
    if (rst) begin
      BN_full <= 8'b00000000;
      D <= 8'b00000000;
      counter <= 4'b0000;
    end else if (En && (Op ^ Om) && ~(counter==8)) begin
      D[counter[2:0]] <= Op;
      BN_full[counter[2:0]] <= Om;
      counter <= counter + 1'b1;
    end
  end
endmodule
