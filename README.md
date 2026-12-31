# RISC-V-Pipelined-CPU

## Overview

This project implements a **32-bit Pipelined RISC-V Processor** using Verilog HDL.

The processor uses a five-stage pipeline architecture in which instruction execution is divided into separate stages: Instruction Fetch (IF), Instruction Decode (ID), Execute (EX), Memory Access (MEM), and Write Back (WB).

The implementation includes pipeline registers, hazard detection, data forwarding, and branch handling to support instruction execution across multiple pipeline stages.

The project focuses on understanding pipelined processor architecture, pipeline control, hazard management, and hardware description using Verilog.

## Architecture

- **Instruction Fetch (IF):** Fetches instructions from instruction memory using the Program Counter (PC).
- **Instruction Decode (ID):** Decodes instructions and reads operands from the register file.
- **Execute (EX):** Performs arithmetic, logical, and address calculation operations using the ALU.
- **Memory Access (MEM):** Handles load and store operations.
- **Write Back (WB):** Writes the final result back into the register file.
- **Pipeline Registers:** Transfer data and control signals between pipeline stages.
- **Hazard Unit:** Handles data and control hazards using forwarding, stalls, and flushes.

## Tools

- Verilog HDL
- Xilinx Vivado

## Future Improvements

- Explore FPGA implementation.
- Extend support for additional RISC-V instructions.

## Learning Outcomes

- Understanding five-stage pipelined processor architecture.
- Implementing pipeline registers and control logic.
- Understanding data and control hazards.
- Developing forwarding, stalling, and flushing mechanisms.
- Developing and simulating digital systems using Verilog HDL.

---

**Language:** Verilog HDL  
**Architecture:** RISC-V  
**Implementation:** Five-Stage Pipelined Processor
