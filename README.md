# SystemVerilog ALU

I built this parameterized arithmetic logic unit in SystemVerilog. The default datapath width is 8 bits, and the design is combinational.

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

The zero flag is asserted whenever the result is zero. The module has no clock or reset.

## Files

- alu.sv: parameterized combinational ALU
- alu_tb.sv: self-checking testbench for arithmetic, logic, flags, and reserved opcodes

## Run the testbench

With Icarus Verilog installed:

~~~sh
iverilog -g2012 -s alu_tb alu.sv alu_tb.sv -o alu_sim
vvp alu_sim
~~~

Expected output: PASS: 10 ALU checks.
