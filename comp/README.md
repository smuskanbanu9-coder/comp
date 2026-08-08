# 4-bit Comparator using Verilog

## Overview

This project implements a **4-bit digital comparator** in Verilog HDL.

The comparator compares two 4-bit inputs (A and B) and generates three outputs:

- A_greater = 1 when A > B
- A_equal = 1 when A == B
- A_less = 1 when A < B

---

## Truth Table

| Condition | A_greater | A_equal | A_less |
|-----------|-----------|----------|---------|
| A > B | 1 | 0 | 0 |
| A = B | 0 | 1 | 0 |
| A < B | 0 | 0 | 1 |

---

## Files

- comparator.v
- comparator_tb.v
- waveform.png
- comparator.vcd

---

## Simulation

Compile

```bash
iverilog comparator.v comparator_tb.v -o comparator
```

Run

```bash
vvp comparator
```

Generate waveform

```bash
gtkwave comparator.vcd
```

---

## Sample Output

```
Time    A   B   >   =   <
0       3   2   1   0   0
10      5   5   0   1   0
20      1   8   0   0   1
30      15 10   1   0   0
40      0   0   0   1   0
```

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave

---

## Author

Your Name
