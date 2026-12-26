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