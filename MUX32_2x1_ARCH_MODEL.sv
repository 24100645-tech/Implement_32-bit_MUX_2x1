//32bit-mux
module MUX32_2x1_ARCH_MODEL(
  //input list
  input [31:0] I0,
  input [31:0] I1,
  input S,
  //output list
  output[31:0] Y
);
  genvar i;
  
  generate
    for (i=0; i<32; i+=1) begin
       MUX1_2x1_ARCH_MODEL m0 (.Y(Y[i]), .I0(I0[i]), .I1(I1[i]), .S(S));
    end
  endgenerate
endmodule

//1bit-mux
module MUX1_2x1_ARCH_MODEL(
   //input list
  input I0, I1, S,
  //output list
  output Y
);
  wire y1;
  wire y2;
  wire S_not;
  
  not not_1 (S_not, S);
  and and_gate_0 (y1, I0, S_not);
  and and_gate_1 (y2, I1, S);
  or or_gate (Y, y1,y2);

endmodule