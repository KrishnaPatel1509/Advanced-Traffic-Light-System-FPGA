
<div align="center">

# 🚦 Advanced Traffic Light System

### FPGA-Based System Design | Verilog HDL | Finite State Machine

<p>
  An FPGA-based traffic signal controller featuring a six-state Finite State Machine, countdown timer, and dual seven-segment display.
</p>

<p>
  <img src="https://img.shields.io/badge/Platform-FPGA-0A7B54?style=for-the-badge" alt="FPGA">
  <img src="https://img.shields.io/badge/HDL-Verilog-2563EB?style=for-the-badge" alt="Verilog">
  <img src="https://img.shields.io/badge/Architecture-6--State%20FSM-7C3AED?style=for-the-badge" alt="FSM">
  <img src="https://img.shields.io/badge/University-Nirma%20University-orange?style=for-the-badge" alt="Nirma University">
</p>

<p>
  <a href="#project-overview">Overview</a> •
  <a href="#key-features">Features</a> •
  <a href="#system-architecture">Architecture</a> •
  <a href="#hardware-implementation">Hardware</a> •
  <a href="#getting-started">Getting Started</a>
</p>

</div>

---

## 📌 Project Overview

The **Advanced Traffic Light System** is an academic FPGA-based digital design developed using **Verilog HDL** as part of the FPGA Based System Design course at Nirma University, Institute of Technology.

The project implements an automated traffic signal controller using a **six-state Finite State Machine (FSM)**. It manages traffic signals for multiple directions through predefined signal phases.

A clock divider generates a slower timing signal from the FPGA's 50 MHz clock. A countdown timer controls the duration of each traffic phase, while two seven-segment displays show the remaining time.

The design demonstrates the practical application of digital logic design, sequential circuits, finite state machines, clock division, and FPGA hardware implementation.

## 📸 Hardware Implementation

The following photograph is taken from the submitted project report and shows the FPGA hardware implementation on the DE2 development board.

<div align="center">
<img width="718" height="1237" alt="fpga-board-implementation (1)" src="https://github.com/user-attachments/assets/4d05dc71-ef72-416a-a472-f4d8719b3d8a" />

  <p><i>Hardware implementation of the Advanced Traffic Light System.</i></p>
</div>

---

## ✨ Key Features

- Six-state Finite State Machine for traffic signal sequencing.
- 50 MHz FPGA input clock.
- Clock divider for generating a slower timing signal.
- Countdown timer for controlling traffic signal duration.
- Four traffic-light output groups.
- Two seven-segment displays for countdown visualization.
- Automatic cyclic switching between traffic states.
- Verilog HDL-based digital design.

## 🧰 Technologies and Tools

| Component | Details |
|---|---|
| Hardware Platform | DE2 FPGA Development Board |
| Hardware Description Language | Verilog HDL |
| Input Clock | 50 MHz |
| Architecture | Six-State FSM |
| Clock Divider | 26-bit counter |
| Countdown Timer | 5-bit counter |
| Traffic Signal Outputs | Four 3-bit output groups |
| Display | Two 7-segment displays |
| Top-Level Module | `tlc` |

## ⚙️ System Architecture

The design consists of four major functional sections.

### 1. Clock Divider

The clock divider uses the FPGA's 50 MHz input clock.

A 26-bit counter increments on every positive edge of `CLOCK_50`. When the counter reaches `49,999,999`, it resets and toggles the `one_sec` signal.

### 2. Finite State Machine

The controller contains six states:

- `S1`
- `S2`
- `S3`
- `S4`
- `S5`
- `S6`

Each state represents a particular traffic signal combination. The FSM advances when the countdown timer reaches zero.

### 3. Countdown Timer

A 5-bit timer controls the duration of each traffic phase.

The timer is decremented until it reaches zero. The controller then changes to the next state and loads the corresponding timer value.

### 4. Seven-Segment Display

The remaining timer value is divided into tens and ones digits.

The two digits are decoded into seven-segment patterns and displayed through:

- `HEX1` – Tens digit
- `HEX0` – Ones digit

---

## 🔄 FSM State Sequence

The traffic controller follows a cyclic six-state sequence.

| Current State | Next State | Timer Loaded on Transition |
|---|---|---:|
| S1 | S2 | 3 |
| S2 | S3 | 10 |
| S3 | S4 | 3 |
| S4 | S5 | 7 |
| S5 | S6 | 3 |
| S6 | S1 | 10 |

### Traffic Signal Configuration

The Verilog source uses four output groups:

- `light_M1`
- `light_MT`
- `light_M2`
- `light_S`

The signal combinations are:

| State | M1 | MT | M2 | S |
|---|---|---|---|---|
| S1 | Green | Red | Green | Red |
| S2 | Green | Red | Yellow | Red |
| S3 | Green | Green | Red | Red |
| S4 | Yellow | Yellow | Red | Red |
| S5 | Red | Red | Red | Green |
| S6 | Red | Red | Red | Yellow |

### FSM Flow Diagram

```mermaid
stateDiagram-v2
    [*] --> S1
    S1 --> S2: Timer reaches zero
    S2 --> S3: Timer reaches zero
    S3 --> S4: Timer reaches zero
    S4 --> S5: Timer reaches zero
    S5 --> S6: Timer reaches zero
    S6 --> S1: Timer reaches zero
```

---

## 🖥️ FPGA Design and Schematic Views

The following design views are taken from the project report.

### RTL Schematic

The RTL schematic represents the logical structure of the Verilog design, including registers, counters, selection logic, and control circuitry.

<div align="center">
 <img width="1362" height="732" alt="rtl-diagram (1)" src="https://github.com/user-attachments/assets/e16d0f4e-4568-48ae-9397-57386af9b843" />

  <p><i>RTL schematic of the traffic light controller.</i></p>
</div>

### Technology-Level Schematic (TTL)

The project report includes three technology-level schematic views showing the mapped FPGA logic and interconnections.

<div align="center">
  <img width="1640" height="572" alt="ttl-schematic-1 (1)" src="https://github.com/user-attachments/assets/db6e8143-5430-4ce1-a889-dc373b9829c0" />

  <p><i>Technology-level schematic – View 1.</i></p>
</div>

<div align="center">
  <img width="1644" height="623" alt="ttl-schematic-2 (1)" src="https://github.com/user-attachments/assets/71ff9712-6ada-4f7e-aec2-deb2ca8d0a0c" />

  <p><i>Technology-level schematic – View 2.</i></p>
</div>

<div align="center">
<img width="787" height="645" alt="ttl-schematic-3 (1)" src="https://github.com/user-attachments/assets/7ac4e1eb-868b-4107-bcff-9b6d07b6f7dd" />

  <p><i>Technology-level schematic – View 3.</i></p>
</div>

---

## 📂 Repository Structure

```text
Advanced-Traffic-Light-System-FPGA/
│
├── README.md
│
├── src/
│   └── tlc.v
│
├── images/
│   ├── fpga-board-implementation.jpeg
│   ├── rtl-diagram.png
│   ├── ttl-schematic-1.png
│   ├── ttl-schematic-2.png
│   └── ttl-schematic-3.png
│
└── docs/
    ├── Project-Report.pdf
    └── implementation-notes.md
```

## 🚀 Getting Started

### Requirements

- FPGA development software supporting Verilog HDL.
- Compatible FPGA development board.
- Correct FPGA device configuration.
- Board-specific pin assignment configuration.

### Step 1: Clone the Repository

```bash
git clone https://github.com/KrishnaPatel1509/Advanced-Traffic-Light-System-FPGA.git
```

### Step 2: Open the Project Source

Navigate to the repository and open:

```text
src/tlc.v
```

### Step 3: Configure the FPGA

Set the top-level module as:

```text
tlc
```

Configure the FPGA device and assign the input/output pins according to the official board pinout.

The design ports include:

- `CLOCK_50`
- `rst`
- `light_M1`
- `light_MT`
- `light_M2`
- `light_S`
- `HEX0`
- `HEX1`

### Step 4: Compile and Test

Run synthesis and compilation using the selected FPGA development software.

Review compilation results and verify the pin assignments before programming the physical FPGA board.

**Note:** A vendor-specific project file, pin-constraint file, and standalone simulation testbench were not included in the supplied project materials.

---

## ⚠️ Implementation Notes

The repository preserves the Verilog implementation documented in the submitted project.

The following technical points should be reviewed before further hardware development:

1. **Clock Divider:** The `one_sec` signal toggles after every 50 million input clock cycles. Since the FSM responds to its positive edge, the FSM receives a positive edge approximately every two seconds, rather than every one second.

2. **Reset:** The FSM uses `if (!rst)`, indicating an active-low reset condition.

3. **FSM Recovery:** The state case statement does not contain a default recovery branch for invalid states.

4. **FPGA Configuration:** The exact FPGA device part number and complete pin assignments should be verified against the target board.

5. **Verification:** The submitted report contains RTL and technology-level schematic screenshots and a hardware photograph. A standalone simulation testbench and timing-closure report were not included.

These observations are provided for technical review. The original Verilog source has not been silently modified.

For additional details, refer to [`docs/implementation-notes.md`](docs/implementation-notes.md).

---

## 📄 Project Report

The complete submitted academic report is available in the repository.

<div align="center">
  <a href="docs/Project-Report.pdf">
    <img src="https://img.shields.io/badge/View-Project%20Report-red?style=for-the-badge&logo=adobeacrobatreader" alt="View Project Report">
  </a>
</div>

The report covers:

- Introduction and project objectives.
- Working principle.
- Verilog HDL source code.
- Code explanation.
- RTL schematic.
- Technology-level schematic views.
- Hardware implementation.
- Conclusion and future scope.

---

## 👥 Project Team

| Name | Student ID |
|---|---|
| **Krishna Patel** | 25BEC519 |
| **Herin Mandora** | 25BEC512 |

### Academic Details

- **Course:** FPGA Based System Design
- **Institute:** Nirma University, Institute of Technology
- **Submitted to:** Prof. Rutul Patel and Prof. Akash Mecwan

---

## 🔭 Future Scope

The project report identifies the following possible extensions:

- Integration of vehicle detection sensors.
- Adaptive traffic signal timing.
- Smart traffic management.
- Improved traffic flow based on vehicle density.

These are proposed future enhancements and are not implemented features of the current design.

---

<div align="center">

### 🚦 Advanced Traffic Light System

**Designed using Verilog HDL and FPGA Technology**

Academic Project | Nirma University, Institute of Technology

</div>
