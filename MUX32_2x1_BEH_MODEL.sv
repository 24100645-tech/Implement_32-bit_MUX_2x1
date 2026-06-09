// 32-bit mux
module MUX32_2x1_BEH_MODEL (
   // output list
  input[31:0] I0, I1, 
  input S,
   // output list
  output reg [31:0] Y
);
  
  always @(I0 or I1 or S) begin
    Y = S ? I1:I0;
  end
endmodule
  