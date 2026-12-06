// ============================================================================
// Module 3: User-Defined Types & Arrays
// Description:
//   Models a bus transaction scoreboard and shadow memory utilizing packed
//   structs/unions, queues with array locator/ordering methods (.find, .max,
//   .sort), sparse associative arrays (.exists), and dynamic arrays packed via
//   big-endian ({>>{}}) and little-endian ({<<8{}}) streaming operators.
// ============================================================================

module tb_mod3;

  
  typedef struct packed {
    logic [3:0]  id;
    logic [11:0] addr;
  } req_s;

  typedef union packed {
    req_s        fields;
    logic [15:0] raw;
  } req_u;

  initial begin
    
    req_u        req;
    int          latencies[$] = '{12, 4, 19, 4, 25, 8};
    int          slow_q[$];
    int          max_q[$];
    int          sorted_q[$];
    logic [31:0] mem [logic [31:0]];
    byte         pkt[] = '{8'hAA, 8'hBB, 8'hCC, 8'hDD};
    logic [31:0] big_endian;
    logic [31:0] little_endian;

    req.fields.id   = 4'hA;
    req.fields.addr = 12'h123;
    $display("--- 1. Packed Union ---");
    $display("ID: 0x%h | Addr: 0x%h | Raw 16-bit: 0x%h",
             req.fields.id, req.fields.addr, req.raw);

    slow_q   = latencies.find(x) with (x > 10);
    max_q    = latencies.max();
    sorted_q = latencies; 
    sorted_q.sort();

    $display("\n--- 2. Scoreboard Queue ---");
    $display("Original Latencies : %p", latencies);
    $display("Slow (>10)         : %p", slow_q);
    $display("Max Latency        : %p", max_q);
    $display("Sorted Latencies   : %p", sorted_q);

    mem[32'h1000_0000] = 32'hCAFE_1234;
    mem[32'hFFFF_0004] = 32'hDEAD_5678;

    $display("\n--- 3. Associative Shadow Memory ---");
    $display("Entries stored: %0d", mem.num());
    if (mem.exists(32'h1000_0000))
      $display("0x1000_0000 -> Initialized (Data: 0x%h)", mem[32'h1000_0000]);
    else
      $display("0x1000_0000 -> Uninitialized");

    if (mem.exists(32'h2000_0000))
      $display("0x2000_0000 -> Initialized (Data: 0x%h)", mem[32'h2000_0000]);
    else
      $display("0x2000_0000 -> Uninitialized");

    big_endian    = {>>{pkt}};
    little_endian = {<<8{pkt}};

    $display("\n--- 4. Streaming Operators ---");
    $display("Big-Endian    ({>>{pkt}})  : 0x%h", big_endian);
    $display("Little-Endian ({<<8{pkt}}) : 0x%h", little_endian);
  end

endmodule