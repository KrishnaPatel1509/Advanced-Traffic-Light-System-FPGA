# Advanced Traffic Light System (FPGA)

An FPGA-based traffic light controller developed using **Verilog HDL**. The design uses a six-state finite state machine (FSM), a clock divider, a countdown timer, and two 7-segment displays to control and indicate traffic-signal phases.

## Project overview

The controller cycles through six traffic states. A 50 MHz input clock is divided to generate a slower timing signal, and a countdown timer determines when the FSM advances to the next phase. Four traffic-light output groups are provided, along with two 7-segment outputs for the timer.

## Features

- Six-state FSM-based traffic sequencing (S1–S6)
- Clock divider based on a 50 MHz clock input
- Per-state countdown durations of 10, 3, 10, 3, 7, and 3 seconds as assigned in the source
- Four traffic-light output groups: `light_M1`, `light_MT`, `light_M2`, and `light_S`
- Two 7-segment outputs (`HEX0` and `HEX1`) for displaying the countdown
- RTL and technology-level schematic illustrations included in the project report

## Repository structure

```text
Advanced-Traffic-Light-System-FPGA/
├── src/
│   └── tlc.v
├── docs/
│   └── Project-Report.pdf
└── README.md
```

## Source file

- `src/tlc.v` — top-level Verilog module `tlc`.

## Design interface

| Signal | Direction | Description |
|---|---|---|
| `CLOCK_50` | Input | 50 MHz FPGA clock |
| `rst` | Input | Active-low reset condition in the FSM (`!rst`) |
| `light_M1` | Output | 3-bit traffic-light control output |
| `light_MT` | Output | 3-bit traffic-light control output |
| `light_M2` | Output | 3-bit traffic-light control output |
| `light_S` | Output | 3-bit traffic-light control output |
| `HEX0` | Output | 7-segment ones digit |
| `HEX1` | Output | 7-segment tens digit |

## Implementation notes

The supplied Verilog has been transcribed from the submitted project report. The report identifies a DE2 FPGA board in the implementation photograph and describes a 50 MHz clock. It does not specify the exact FPGA device, pin assignments, Quartus project settings, or a standalone testbench; these are therefore not assumed here.

The original RTL toggles `one_sec` each time the divider reaches 49,999,999, and the FSM runs on the rising edge of `one_sec`. Consequently, the FSM's positive-edge interval is approximately two seconds with the given divider threshold, rather than one second. Review the clocking and timing if adapting the design for a new board or timing requirement.

The original combinational traffic-light `case` statement has no `default` branch. This transcription preserves the reported logic rather than silently changing its behavior.

## How to use

1. Open or create a Quartus project for the target FPGA board.
2. Add `src/tlc.v` to the project.
3. Select `tlc` as the top-level entity.
4. Set the target device and assign FPGA pins according to the board and your hardware wiring.
5. Compile, then program the FPGA using the appropriate programming hardware.

Pin assignments and exact device configuration must be taken from your own board setup; they are not included in the supplied report.

## Project documentation

See [`docs/Project-Report.pdf`](docs/Project-Report.pdf) for the submitted report, including the working principle, Verilog listing, RTL view, technology-level schematic, and hardware result photograph.

## Contributors

- Krishna Patel (25BEC519)
- Herin Mandora (25BEC512)

**Institute:** Nirma University, Institute of Technology  
**Course:** FPGA Based System Design

**Submitted to:** Prof. Rutul Patel and Prof. Akash Mecwan
