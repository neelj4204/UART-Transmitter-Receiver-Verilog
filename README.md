# UART Transmitter and Receiver using Verilog HDL

## Project Overview

This project implements a UART (Universal Asynchronous Receiver-Transmitter) communication system using Verilog HDL. It consists of a UART transmitter and receiver connected in a loopback configuration.

The transmitter converts 8-bit parallel data into serial data, while the receiver converts the serial data back into parallel form.

The project was developed and simulated using **Xilinx Vivado 2023.1**.

## Project Specifications

| Parameter | Value |
|---|---|
| HDL | Verilog |
| Design Tool | Xilinx Vivado 2023.1 |
| Simulation Tool | XSim |
| Clock Frequency | 50 MHz |
| Baud Rate | 9600 |
| CLKS_PER_BIT | 5208 |
| Data Width | 8 bits |
| Frame Format | 8N1 |
| Communication | UART Loopback |

## System Architecture

The project contains two main modules:

- **UART Transmitter:** Converts parallel input data into serial data.
- **UART Receiver:** Receives serial data and converts it into parallel data.

The transmitter output is connected directly to the receiver input
for loopback verification.

![UART Block Diagram](Documentation/UART_Block_Diagram.png)

## Features

- UART transmission using Verilog HDL.
- UART reception using a finite state machine.
- 8-bit data transmission.
- 9600 baud-rate configuration.
- Two-flip-flop receiver input synchronizer.
- Separate transmitter and receiver status signals.
- Loopback communication testing.
- Multiple test patterns for functional verification.

## Finite State Machines

### Transmitter FSM

The transmitter uses four states:

1. IDLE
2. START
3. DATA
4. STOP

### Receiver FSM

The receiver uses four states:

1. IDLE
2. START
3. DATA
4. STOP

## Simulation and Verification

The UART loopback system was tested with seven different data patterns.

| Test | Transmitted Data | Received Data | Result |
|---|---|---|---|
| 1 | 53 | 53 | PASS |
| 2 | A5 | A5 | PASS |
| 3 | 3C | 3C | PASS |
| 4 | 00 | 00 | PASS |
| 5 | FF | FF | PASS |
| 6 | 55 | 55 | PASS |
| 7 | AA | AA | PASS |

**Simulation Result: 7/7 test patterns passed.**

![UART Loopback Waveform](Documentation/Simulation_Results/uart_loopback_waveform.png)

## Synthesis and Implementation Results

The following results were obtained from Vivado implementation reports.

| Resource | Utilization |
|---|---:|
| Slice LUTs | 62 |
| Slice Registers | 67 |
| Slices | 29 |
| Bonded IOB | 24 |
| BUFGCTRL | 1 |

### Timing Summary

| Parameter | Result |
|---|---:|
| WNS | +15.269 ns |
| WHS | +0.150 ns |
| WPWS | +9.500 ns |
| Failing Setup Endpoints | 0 |
| Failing Hold Endpoints | 0 |

These timing results apply to the paths covered by the constraints currently specified in the project.

## Project Structure

```text
UART-Transmitter-Receiver-Verilog/
│
├── RTL/
│   ├── uart_tx.v
│   ├── uart_rx.v
│   └── uart_top.v
│
├── Testbench/
│   ├── uart_tb.v
│   ├── uart_rx_tb.v
│   └── uart_top_tb.v
│
├── Constraints/
│   └── uart_constraints.xdc
│
├── Documentation/
│   ├── Simulation_Results/
│   ├── Synthesis_Reports/
│   ├── Timing_Reports/
│   ├── UART_Block_Diagram.png
│   ├── UART_FSM_Diagrams.png
│   
└── README.md
```

## Tools Used

- Verilog HDL
- Xilinx Vivado 2023.1
- XSim Simulator

## Hardware Validation

This project was verified through RTL simulation, synthesis, timing analysis and implementation in Vivado.

No physical FPGA board testing or bitstream generation was performed. Board-specific I/O pin assignments and electrical standards were therefore not configured.

## Future Improvements

- Hardware testing on an FPGA development board.
- Physical UART communication between two devices.
- Configurable baud-rate support.
- Additional UART error detection and handling.

## Author

Developed as a digital design project using Verilog HDL.
