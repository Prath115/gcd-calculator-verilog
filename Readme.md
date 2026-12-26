# 16-bit GCD Calculator (Datapath & Controller Architecture)

A synthesizable Verilog RTL implementation of a 16-bit Greatest Common Divisor (GCD) calculator using the **repeated subtraction (Euclidean) algorithm**, partitioned into a modular **Datapath** and **Finite State Machine (FSM) Controller**.

## Architecture
The design separates control logic from data manipulation:
* **Datapath (`rtl/GCD_Datapath.v`)**
  * Two 16-bit PIPO registers (`A`, `B`) with synchronous load/clear
  * 16-bit combinational comparator (`lt`, `eq`, `gt` flags)
  * 16-bit subtractor ALU (`Z = X - Y`)
  * 2:1 multiplexers for operand routing
* **Controller (`rtl/CONTROL_UNIT.v`)**
  * Synchronous FSM (`S0`–`S5` + `S_CMP`) with synchronous reset
  * Latch-free combinational output logic (`always @(*)`)

## Simulation Results
Verified in **AMD Vivado XSim** using a self-checking Verilog testbench (`tb/GCD_testbench.v`) covering general, divisible, co-prime, and equal input pairs:

[PASS] GCD(143, 78) = 13 (Expected: 13) at T=96000
[PASS] GCD(48, 18) = 6 (Expected: 6) at T=176000
[PASS] GCD(100, 25) = 25 (Expected: 25) at T=246000
[PASS] GCD(17, 13) = 1 (Expected: 1) at T=356000
[PASS] GCD(55, 55) = 55 (Expected: 55) at T=396000
All tests completed.

## Directory Structure
```text
├── rtl/
│   ├── ALU.v
│   ├── COMPR.v
│   ├── CONTROL_UNIT.v
│   ├── GCD_Datapath.v
│   ├── MUX2X1.v
│   └── PIPO.v
├── tb/
│   └── GCD_testbench.v
└── docs/
    └── waveform.png
    └── CONTROL_UNIT.png 
    └── GCD_Schematic.png
    └── GCD_Datapath.png
