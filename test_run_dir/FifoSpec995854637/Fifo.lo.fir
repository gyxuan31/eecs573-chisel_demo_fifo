circuit Fifo :
  module Fifo :
    input clock : Clock
    input reset : UInt<1>
    input io_enq_valid : UInt<1>
    input io_enq_data : UInt<8>
    output io_enq_ready : UInt<1>
    input io_deq_ready : UInt<1>
    output io_deq_data : UInt<8>
    output io_deq_valid : UInt<1>
    output io_count : UInt<3>
  
    mem mem : @[Fifo.scala 17:19]
      data-type => UInt<8>
      depth => 4
      read-latency => 0
      write-latency => 1
      reader => _T_2
      writer => _T_3
      read-under-write => undefined
    reg enqPtr : UInt<2>, clock with :
      reset => (UInt<1>("h0"), enqPtr) @[Fifo.scala 18:23]
    reg deqPtr : UInt<2>, clock with :
      reset => (UInt<1>("h0"), deqPtr) @[Fifo.scala 19:23]
    reg count : UInt<3>, clock with :
      reset => (UInt<1>("h0"), count) @[Fifo.scala 20:23]
    node full = eq(count, UInt<3>("h4")) @[Fifo.scala 22:21]
    node empty = eq(count, UInt<1>("h0")) @[Fifo.scala 23:21]
    node _T = eq(full, UInt<1>("h0")) @[Fifo.scala 25:19]
    node _T_1 = eq(empty, UInt<1>("h0")) @[Fifo.scala 26:19]
    node do_enq = and(io_enq_valid, io_enq_ready) @[Fifo.scala 30:29]
    node do_deq = and(io_deq_ready, io_deq_valid) @[Fifo.scala 31:29]
    node _T_4 = eq(enqPtr, UInt<2>("h3")) @[Fifo.scala 35:26]
    node _T_5 = add(enqPtr, UInt<1>("h1")) @[Fifo.scala 35:57]
    node _T_6 = tail(_T_5, 1) @[Fifo.scala 35:57]
    node _T_7 = mux(_T_4, UInt<1>("h0"), _T_6) @[Fifo.scala 35:18]
    node _GEN_0 = validif(do_enq, enqPtr) @[Fifo.scala 33:16]
    node _GEN_1 = validif(do_enq, clock) @[Fifo.scala 33:16]
    node _GEN_2 = mux(do_enq, UInt<1>("h1"), UInt<1>("h0")) @[Fifo.scala 33:16]
    node _GEN_3 = validif(do_enq, UInt<1>("h1")) @[Fifo.scala 33:16]
    node _GEN_4 = validif(do_enq, io_enq_data) @[Fifo.scala 33:16]
    node _GEN_5 = mux(do_enq, _T_7, enqPtr) @[Fifo.scala 33:16]
    node _T_8 = eq(deqPtr, UInt<2>("h3")) @[Fifo.scala 38:26]
    node _T_9 = add(deqPtr, UInt<1>("h1")) @[Fifo.scala 38:57]
    node _T_10 = tail(_T_9, 1) @[Fifo.scala 38:57]
    node _T_11 = mux(_T_8, UInt<1>("h0"), _T_10) @[Fifo.scala 38:18]
    node _GEN_6 = mux(do_deq, _T_11, deqPtr) @[Fifo.scala 37:16]
    node _T_12 = eq(do_deq, UInt<1>("h0")) @[Fifo.scala 41:18]
    node _T_13 = and(do_enq, _T_12) @[Fifo.scala 41:15]
    node _T_14 = add(count, UInt<1>("h1")) @[Fifo.scala 42:20]
    node _T_15 = tail(_T_14, 1) @[Fifo.scala 42:20]
    node _T_16 = eq(do_enq, UInt<1>("h0")) @[Fifo.scala 43:14]
    node _T_17 = and(_T_16, do_deq) @[Fifo.scala 43:22]
    node _T_18 = sub(count, UInt<1>("h1")) @[Fifo.scala 44:20]
    node _T_19 = tail(_T_18, 1) @[Fifo.scala 44:20]
    node _GEN_7 = mux(_T_17, _T_19, count) @[Fifo.scala 43:33]
    node _GEN_8 = mux(_T_13, _T_15, _GEN_7) @[Fifo.scala 41:27]
    io_enq_ready <= _T @[Fifo.scala 25:16]
    io_deq_data <= mem._T_2.data @[Fifo.scala 27:16]
    io_deq_valid <= _T_1 @[Fifo.scala 26:16]
    io_count <= count @[Fifo.scala 28:16]
    mem._T_2.addr <= deqPtr @[Fifo.scala 27:22]
    mem._T_2.en <= UInt<1>("h1") @[Fifo.scala 17:19 Fifo.scala 27:22]
    mem._T_2.clk <= clock @[Fifo.scala 27:22]
    mem._T_3.addr <= _GEN_0 @[Fifo.scala 34:8]
    mem._T_3.en <= _GEN_2 @[Fifo.scala 17:19 Fifo.scala 34:8]
    mem._T_3.clk <= _GEN_1 @[Fifo.scala 34:8]
    mem._T_3.data <= _GEN_4 @[Fifo.scala 34:17]
    mem._T_3.mask <= _GEN_3 @[Fifo.scala 34:8 Fifo.scala 34:17]
    enqPtr <= mux(reset, UInt<2>("h0"), _GEN_5) @[Fifo.scala 35:12]
    deqPtr <= mux(reset, UInt<2>("h0"), _GEN_6) @[Fifo.scala 38:12]
    count <= mux(reset, UInt<3>("h0"), _GEN_8) @[Fifo.scala 42:11 Fifo.scala 44:11]
