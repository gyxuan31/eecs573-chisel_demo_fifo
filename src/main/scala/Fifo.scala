import chisel3._
import chisel3.util._

class Fifo(dataWidth: Int = 8, depth: Int = 4) extends Module {
  val io = IO(new Bundle {
    val enq_valid = Input(Bool())
    val enq_data  = Input(UInt(dataWidth.W))
    val enq_ready = Output(Bool())

    val deq_ready = Input(Bool())
    val deq_data  = Output(UInt(dataWidth.W))
    val deq_valid = Output(Bool())

    val count = Output(UInt(log2Ceil(depth + 1).W))
  })

  val mem    = Mem(depth, UInt(dataWidth.W))
  val enqPtr = RegInit(0.U(log2Ceil(depth).W))
  val deqPtr = RegInit(0.U(log2Ceil(depth).W))
  val count  = RegInit(0.U(log2Ceil(depth + 1).W))

  val full  = count === depth.U
  val empty = count === 0.U

  io.enq_ready := !full
  io.deq_valid := !empty
  io.deq_data  := mem(deqPtr)
  io.count     := count

  val do_enq = io.enq_valid && io.enq_ready
  val do_deq = io.deq_ready && io.deq_valid

  when(do_enq) {
    mem(enqPtr) := io.enq_data
    enqPtr := Mux(enqPtr === (depth - 1).U, 0.U, enqPtr + 1.U)
  }
  when(do_deq) {
    deqPtr := Mux(deqPtr === (depth - 1).U, 0.U, deqPtr + 1.U)
  }

  when(do_enq && !do_deq) {
    count := count + 1.U
  }.elsewhen(!do_enq && do_deq) {
    count := count - 1.U
  }
}
