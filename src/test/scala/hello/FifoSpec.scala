import chisel3.iotesters.{PeekPokeTester, Driver, ChiselFlatSpec}

class FifoTests(c: Fifo) extends PeekPokeTester(c) {
  def enq(data: Int): Unit = {
    poke(c.io.enq_valid, 1)
    poke(c.io.enq_data, data)
    step(1)
    poke(c.io.enq_valid, 0)
  }

  def deq(): BigInt = {
    poke(c.io.deq_ready, 1)
    val v = peek(c.io.deq_data)
    step(1)
    poke(c.io.deq_ready, 0)
    v
  }

  // enqueue 1,2,3,4 and verify full
  Seq(1, 2, 3, 4).foreach(enq)
  expect(c.io.count, 4)
  expect(c.io.enq_ready, 0)

  // dequeue and verify FIFO order
  Seq(1, 2, 3, 4).foreach { expected =>
    val got = deq()
    require(got == expected, s"FIFO order mismatch: expected $expected, got $got")
  }
  expect(c.io.count, 0)
  expect(c.io.deq_valid, 0)
}

class FifoSpec extends ChiselFlatSpec {
  behavior of "Fifo"
  backends foreach { backend =>
    it should s"correctly implement FIFO ordering [$backend]" in {
      Driver(() => new Fifo, backend)(c => new FifoTests(c)) should be (true)
    }
  }
}
