`define CLAMP(v) ((v) > 9 ? 9 : (v))
//      ^ definition.macro

package util_pkg;
//      ^ definition.module
  typedef logic [7:0] byte_t;
  //                  ^ definition.type

  function int twice(int v);
  //           ^ definition.function
    return v * 2;
  endfunction

  task settle();
  //   ^ definition.function
  endtask
endpackage

interface bus_if;
//        ^ definition.interface
endinterface

class driver;
//    ^ definition.class
  extern function void go();
  //                   ^ definition.method

  function void run();
  //            ^ definition.function
    this.go();
    //   ^ reference.call
  endfunction
endclass

program smoke;
//      ^ definition.module
endprogram

module leaf(input a);
//     ^ definition.module
endmodule

module top;
//     ^ definition.module
  wire w;
  leaf u_leaf(w);
  // <- reference.module
  initial begin
    settle();
    // <- reference.call
    drv.env.reset();
    //      ^ reference.call
    w = `CLAMP(3);
    //   ^ reference.call
  end
endmodule
