// comment
// <- comment

/* block ** comment */
// <- comment

`timescale 1ns/1ps
// <- string.special

module adder #(parameter W = 4) (input logic [W-1:0] a, output logic [W-1:0] y);
// <- keyword
//     ^ function
//             ^ keyword
//                               ^ keyword
//                                     ^ type
//                                                      ^ keyword
  wire [3:0] t;
  // <- type

  always_comb begin
  // <- keyword
  //          ^ keyword
    y = a + 1;
    //^ punctuation.delimiter
    //    ^ operator
    $display("sum %0d", y);
    // <- function.builtin
    //       ^ string
  end

  helper u_helper (.in(a));
  // <- module
  //     ^ constant
  //                ^ constant
endmodule
// <- keyword
