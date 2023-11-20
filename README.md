# ALU — 4-bit Arithmetic Logic Unit

Verilog & SystemVerilog implementation of a 4-bit ALU with full testbench verification.

## Operations
| Opcode | Op | Description |
|--------|----|-------------|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR  | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | SLL | A << 1 |
| 111 | SRL | A >> 1 |

## Simulation
```bash
vlog rtl/alu.v tb/alu_tb.v
vsim -c alu_tb -do "run -all; quit"
```
