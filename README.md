# Parameterized ALU in Verilog

## Overview

This project implements a parameterized Arithmetic Logic Unit (ALU) in Verilog HDL. The ALU supports arithmetic, logical, and shift operations with configurable data width.

---

## Features

- Parameterized bit width
- Arithmetic operations
- Logical operations
- Shift operations
- Carry Flag
- Zero Flag
- Overflow Flag
- Negative Flag
- Self-checking Testbench
- GTKWave Verification

---

## Operations

| Opcode | Operation |
|--------|-----------|
|000|ADD|
|001|SUB|
|010|AND|
|011|OR|
|100|XOR|
|101|NOT|
|110|Shift Left|
|111|Shift Right|

---

## Project Structure

```text
rtl/
tb/
sim/
docs/
images/
README.md
```

---

## Architecture

![Architecture](docs/architecture.png)

---

## Waveform

![Waveform](images/waveform.png)

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code
- Git

---

## Future Improvements

- Rotate Operations
- Compare Operation
- Saturation Arithmetic
- Configurable Shift Amount
- Randomized Testbench

---

## Author

Yeshwant Chintakindi