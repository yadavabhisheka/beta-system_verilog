
package pkt_pkg;
parameter int DATA_W = 8;
typedef enum logic[1:0]{PKT_IDLE = 2'd0, PKT_DATA = 2'd1, PKT_CRC = 2'd2} pkt_type_e;
typedef struct packed {
    pkt_type_e ptype;
    logic [5:0] length;
} pkt_header_s;
function automatic logic calc_parity(logic [DATA_W-1:0] data);
    return ^data;
endfunction

endpackage