// Code your testbench here
// or browse Examples
`timescale 1ns/1ps
module MUX32_2x1_TB;
  //Inputs
  reg [31:0] I0, I1;
  reg S;
  
  //Output of design described in architecture model
  wire [31:0] Y_ARCH;
  
  //Output of design described in behaviour model
  wire [31:0] Y_BEH;
   
  wire two_model_out_equal;
  
  assign two_model_out_equal = (Y_ARCH == Y_BEH);

  MUX32_2x1_ARCH_MODEL mux32_2x1_arch_inst (.Y(Y_ARCH), .I0(I0), .I1(I1), .S(S));
  MUX32_2x1_BEH_MODEL  mux32_2x1_beh_inst  (.Y(Y_BEH), .I0(I0), .I1(I1), .S(S));

  initial begin
    I0 = 32'hA5A5A5A5; I1 = 32'h5A5A5A5A; S=1'b0;
    #10 S=1'b1;
    #10;
    $stop;
  end
  
  //Whenever A or B or CI change, test will fail if corresponding outputs of designs in both models are not identical
  always @(I0 or I1 or S) begin
    #0.01; assert (two_model_out_equal) else $display ("Test Failed");
  end
  
  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
  end

endmodule