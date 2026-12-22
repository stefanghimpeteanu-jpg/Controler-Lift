# Digital Elevator Controller (SystemVerilog / FPGA)

Hierarchical sequential digital system designed and verified in SystemVerilog for FPGA platforms, implementing the control logic of an elevator with a finite state machine (FSM), floor counter, timer for opening/closing doors, and one-hot indication of the current floor.

## Module Hierarchy

- top.sv — Main module that interconnects the frequency divider, FSM, counters, and output decoder.
- fsm.sv — Finite state machine (FSM) that manages elevator movement (going up, going down, idle) and door control.
- freq_div.sv — Frequency divider that generates the clock signal for state transitions and timers.
- floor_counter.sv — Bidirectional counter that tracks the current floor of the elevator.
- door_counter.sv — Timing counter that controls how long the doors remain open.
- decodor1hot.sv — One-hot decoder that activates the indicator corresponding to the current floor.
- testbench.sv — Simulation module from Simulation Sources (sim_1) for verifying call commands, movement between floors, and the door cycle.

## Technologies Used

- HDL Language: SystemVerilog (RTL Design and Verification)
- Development and Simulation Environment: Xilinx Vivado (XSim)

