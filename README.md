# SystemVerilog ALU

A small, parameterized arithmetic logic unit written as an educational RTL portfolio project. The default datapath width is 8 bits.

## Operations

| Opcode | Operation | Notes |
|---|---|---|
| 000 | ADD | Carry-out is reported |
| 001 | SUB | Carry is 1 when no borrow occurs |
| 010 | AND | Bitwise |
| 011 | OR | Bitwise |
| 100 | XOR | Bitwise |
| 101 | SLT | Unsigned less-than |
| other | NOP | Output is zero |

The zero flag is asserted whenever the result is zero. The implementation is combinational and has no clock or reset.

## Files

- alu.sv: parameterized combinational ALU
- alu_tb.sv: self-checking simulation testbench with arithmetic, logic, flag, and reserved-opcode cases

## Run the testbench

With Icarus Verilog installed:

~~~sh
iverilog -g2012 -s alu_tb alu.sv alu_tb.sv -o alu_sim
vvp alu_sim
~~~

Expected output: PASS: 10 ALU checks.

This is a learning and portfolio project; it has not been synthesized or characterized for a specific FPGA or ASIC process.
