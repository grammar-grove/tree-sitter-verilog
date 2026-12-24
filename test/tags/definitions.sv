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
  //            ^ definition.method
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
    //   ^ reference.macro
  end
endmodule

module sized #(
  parameter int WIDTH = 8,
  //            ^ definition.constant
  int DEPTH = 4
  //  ^ definition.constant
) ();
  localparam TOTAL = WIDTH * DEPTH;
  //         ^ definition.constant
  parameter logic [1:0] MODE = 0, KIND = 1;
  //                    ^ definition.constant
  //                              ^ definition.constant
  import "DPI-C" function int c_time();
  //                          ^ definition.function
endmodule

class worker;
  localparam int LIMIT = 2;
  //             ^ definition.constant
  virtual task poll();
  //           ^ definition.method
  endtask

  static function int count();
  //                  ^ definition.method
    return LIMIT;
  endfunction

  pure virtual function void stop();
  //                         ^ definition.method
  extern task drain();
  //          ^ definition.method
endclass

task worker::drain();
//           ^ definition.method
endtask
