// ============================================================================
// Module 2: Compilation & Declaration Spaces (Scope & Lifetime)
// Description:
//   Demonstrates reusable package encapsulation (pkt_pkg) with shared enums,
//   packed structs, parameters, and automatic functions, alongside a testbench
//   comparing static vs. automatic variable lifetimes across function calls.
// ============================================================================

module tb_mod2;
import pkt_pkg::*;

function int track_static(int step);
   static int total = 0;
    total = total + step;
    return total;
endfunction

function automatic int track_auto(int step);
    int total = 0;
    total = total + step;
    return total;
endfunction

initial begin
    pkt_header_s hdr;
    logic parity;

    hdr.ptype = PKT_DATA;
    hdr.length = 6'd12;
    parity = calc_parity(8'hA5);

    $display("Header -> Type: %s | Length: %0d | Parity(0xA5): %b",
           hdr.ptype.name(), hdr.length, parity);

  
  for (int i = 1; i <= 3; i++) begin
    $display("Call %0d -> static: %0d | auto: %0d",
             i, track_static(5), track_auto(5));
  end
end 

endmodule



