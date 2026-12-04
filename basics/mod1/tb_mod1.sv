// ============================================================================
// Module 1: Lexical Rules, Data Types & Casting
// Description:
//   Implements a 16-bit packet header decoder demonstrating 4-state (logic) vs.
//   2-state (bit/byte/int) types, X/Z detection before 2-state conversion,
//   dynamic enum casting ($cast), signed/unsigned width-cast arithmetic, and
//   built-in string manipulation (.toupper(), .substr()).
// ============================================================================

module tb_mod1;

  typedef enum bit [2:0] {NOP=3'd0, READ=3'd1, WRITE=3'd2, BURST=3'd4} opcode_e;

  function void decode_header(logic [15:0] raw_hdr, string tag);
    opcode_e  op;
    byte      signed_offset;
    bit [4:0] unsigned_length;
    int       compute;
    string    upper, prefix;

    if (^raw_hdr === 1'bx) begin
      $display("[WARN] %s: Header contains X/Z (%b) — skipping 2-state cast", tag, raw_hdr);
      return;
    end

    if (!$cast(op, raw_hdr[15:13])) begin
      $display("[ERR]  %s: Illegal opcode %0d", tag, raw_hdr[15:13]);
      return;
    end

    signed_offset   = signed'(raw_hdr[12:5]);
    unsigned_length = raw_hdr[4:0];
    compute         = int'(signed_offset) + int'(unsigned_length);

    upper  = tag.toupper();
    prefix = upper.substr(0, 2);

    $display("[%s] OP=%s | OFFSET = %0d | FINAL_ADDR= %0d",prefix,op.name(),signed_offset,compute);
  endfunction

  initial begin
    decode_header(16'h4004, "pkt_write");
    decode_header(16'h8E02, "pkt_burst");
    decode_header(16'h6001, "pkt_bad_op");
    decode_header(16'h20x4, "pkt_x_err");

  end

endmodule