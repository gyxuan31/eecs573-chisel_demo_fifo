## EECS573 Cameo - Chisel Demo: FIFO Design
This is a FIFO demo demonstrates a parameterized FIFO (First-In, First-Out) hardware module implemented in Chisel.

### FIFO Functionality
The FIFO buffer:
- Stores data in first-in, first-out order
- Supports concurrent enqueue and dequeue
- Handles flow control using ready/valid signals

### Interface (Decoupled IO)
The module uses the standard ready-valid handshake protocol:

| Signal        | Description |
|--------------|------------|
| `enq.valid`  | Producer has valid data |
| `enq.ready`  | FIFO can accept data |
| `deq.valid`  | FIFO has valid output |
| `deq.ready`  | Consumer is ready |

This protocol enables backpressure-aware communication between hardware modules.

## Directory Structure

```text
.
├── build.sbt
├── src/
│   ├── main/scala/   # FIFO implementation
│   └── test/scala/   # Testbench
├── target/
└── test_run_dir/

```

## Implementation Details

- Language: Scala (Chisel)
- Core components:
  - Registers for enqueue/dequeue pointers
  - Memory array for storage
  - Control logic for:
    - Full / Empty detection
    - Pointer updates
- Parameterizable:
  - Data width
  - Queue depth

---

## Testing & Simulation

The project includes a testbench (using `chiseltest`) to verify:
- Correct enqueue/dequeue ordering
- Full/empty behavior
- Ready/valid handshake correctness

### Run simulation:
```bash
# Run Test
sbt test

# Generate Verilog:
sbt run

# Clean build files:
sbt clean
