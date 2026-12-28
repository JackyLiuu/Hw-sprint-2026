# M04 — 8-bit ALU

## Opcode table
| opcode | operation | result |
|--------|-----------|--------|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR  | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | SHL | A << 1 |
| 111 | SHR | A >> 1 |

## Flags
- zero: 1 when result == 0
- carry: 9th bit of ADD (unsigned overflow)
- overflow: signed ADD, inputs same sign, result sign different

## Interface
Inputs: a[7:0], b[7:0], opcode[2:0], clk, reset
Outputs: result[7:0], carry, zero, overflow (registered)