# Traffic-Light-Controller-FSM
A Verilog-based traffic light controller using a Moore FSM, K-map-derived Boolean equations, D flip-flops, and a self-checking testbench.
# 🚦 Traffic Light Controller using FSM in Verilog

## 📌 Project Overview

This project implements a Traffic Light Controller using a Moore Finite State Machine (FSM) in Verilog HDL as part of the Digital Logic and Computer Design (DLCD) course.

The controller operates through three states — RED, GREEN, and YELLOW — in a continuous sequence. The design uses K-map-derived Boolean equations and D flip-flops instead of conventional case-based FSM implementation.

## ✨ Key Features

- Moore Finite State Machine architecture.
- K-map-based Boolean logic simplification.
- Two-bit state register using D flip-flops.
- Active-high synchronous reset.
- Automatic state transitions on rising clock edges.
- Implementation without case statements.
- Self-checking Verilog testbench.
- One-hot output verification.
- Waveform visualization using GTKWave.

## 🔄 State Transition Table

| Current State | Encoding | Next State | Red | Green | Yellow |
|---|---|---|---|---|---|
| RED | 00 | GREEN | 1 | 0 | 0 |
| GREEN | 01 | YELLOW | 0 | 1 | 0 |
| YELLOW | 10 | RED | 0 | 0 | 1 |

State 11 is unused and considered a don't-care condition during K-map simplification.

## 🧮 Boolean Equations

**Next-State Logic:**

- D1 = S0
- D0 = ~S1 & ~S0

**Output Logic:**

- Red = ~S1 & ~S0
- Green = ~S1 & S0
- Yellow = S1 & ~S0

## ⚙️ Working Principle

1. When reset is asserted, the FSM enters the RED state on the next rising clock edge.
2. When reset is deasserted, the controller transitions from RED to GREEN.
3. On the next rising clock edge, it transitions from GREEN to YELLOW.
4. The controller returns to RED and repeats the sequence.
5. Only one traffic light is active at a time during normal operation.

## 📂 Project Files

| File | Description |
|---|---|
| traffic_light_fsm.v | Main Verilog module implementing the FSM |
| traffic_light_fsm_tb.v | Self-checking testbench for functional verification |
| README.md | Project documentation |

## 🛠️ Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Digital Logic Design
- Finite State Machines
- Karnaugh Maps

## ▶️ How to Run

**Compile the Verilog files:**

    iverilog -o traffic_sim traffic_light_fsm.v traffic_light_fsm_tb.v

**Run the simulation:**

    vvp traffic_sim

**Visualize the waveforms:**

    gtkwave traffic_light.vcd

## 🧪 Testbench and Verification

The testbench is designed to verify:

- Three complete RED–GREEN–YELLOW cycles.
- Correct state transitions.
- One-hot output behavior.
- Synchronous reset functionality.
- Output sequence validation.

The testbench uses a clock period of 10 ns and automatically reports PASS or FAIL based on the observed outputs.

## 📚 Learning Outcomes

- Designing sequential digital circuits.
- Understanding Moore FSM architecture.
- Deriving next-state equations using Karnaugh Maps.
- Implementing state registers using D flip-flops.
- Writing self-checking Verilog testbenches.
- Analyzing digital waveforms using GTKWave.

## 🎓 Academic Project

Developed as part of the Digital Logic and Computer Design (DLCD) coursework.

This project demonstrates the practical application of digital logic, Boolean algebra, sequential circuits, and hardware description languages.
