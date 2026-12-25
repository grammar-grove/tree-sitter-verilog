module coverage(input logic clk);
  covergroup cg_clk @(posedge clk);
  //         ^ definition.class
    coverpoint clk;
  endgroup : cg_clk
endmodule
