# Mini SoC – RTL Design and IP Integration using Verilog

## 1. Project Overview

This project implements a basic Mini System on Chip (Mini SoC) using Verilog HDL.

The design integrates three independent IP blocks:
- 4-bit Counter
- Arithmetic Logic Unit (ALU)
- 2:1 Multiplexer (MUX)

These IPs are integrated into a single top-level module called `mini_soc`.

The project demonstrates RTL design, modular coding, IP integration, simulation and functional verification using Verilator.

## 2. Objectives

- Design reusable hardware IP modules using Verilog.
- Understand sequential and combinational logic.
- Integrate multiple IP blocks into one system.
- Verify the complete design using a Verilog testbench.
- Simulate the design using Verilator.
- Observe signal transitions using GTKWave.

## 3. Block Diagram

```text
                 mini_soc
        __________________________
       |                          |
       |       4-bit Counter      |
       |             |            |
       |       count[3:0]         |
       |          /   \           |
       |         /     \          |
       |        v       v         |
       |       ALU    MUX Input 0 |
       |        |                 |
       |     alu_out              |
       |        |                 |
       |        v                 |
       |     MUX Input 1          |
       |        |                 |
       |        v                 |
       |     2:1 MUX              |
       |        |                 |
       |        v                 |
       |    soc_out[1:0]          |
       |__________________________|
```

## 4. IP Blocks Description

### A. Counter IP

- 4-bit binary counter.
- Increments on every positive clock edge.
- Supports asynchronous active-high reset.
- Generates a 4-bit count output.

### B. ALU IP

The ALU performs arithmetic and logical operations.

| ALU Select | Operation |
|---|---|
| 0 | Addition |
| 1 | Bitwise AND |

Inputs:
- `a[1:0]`
- `b[1:0]`
- `sel`

Output:
- `alu_out[1:0]`

### C. 2:1 MUX IP

The multiplexer selects one of two 2-bit inputs.

| MUX Select | Output |
|---|---|
| 0 | Counter output `count[3:2]` |
| 1 | ALU output `alu_out` |

Output: `soc_out[1:0]`

## 5. System Architecture

The counter generates a 4-bit binary value.

The counter output is divided into two 2-bit operands:

- `count[3:2]` → ALU input A
- `count[1:0]` → ALU input B

The ALU performs the selected operation based on `alu_sel`.

The 2:1 MUX selects either:
- Upper two bits of the counter output.
- ALU output.

The selected value is available at `soc_out[1:0]`.

## 6. Project Directory Structure

```text
Mini-SoC/
│
├── counter.v
├── alu.v
├── mux2x1.v
├── mini_soc.v
├── mini_soc_tb.v
│
└── README.md
```

## 7. Design Specifications

| Signal | Width | Description |
|---|---:|---|
| clk | 1 bit | Clock input |
| rst | 1 bit | Active-high reset |
| alu_sel | 1 bit | ALU operation selection |
| mux_sel | 1 bit | MUX input selection |
| count | 4 bits | Counter output |
| alu_out | 2 bits | ALU output |
| soc_out | 2 bits | Final SoC output |

## 8. Simulation and Verification

The complete Mini SoC is verified using a Verilog testbench.

The testbench performs:
1. Clock generation.
2. Reset application.
3. Counter operation verification.
4. ALU addition operation.
5. ALU AND operation.
6. MUX output selection.
7. Final output monitoring.

## 9. Tools Used

- **Verilog HDL** – RTL design.
- **Verilator** – RTL simulation.
- **GTKWave** – Waveform analysis.
- **Linux Ubuntu / WSL** – Development environment.

## 10. How to Run the Project

### Step 1: Clone the Repository

```bash
git clone <your-repository-url>
```

### Step 2: Navigate to the Project Directory

```bash
cd Mini-SoC
```

### Step 3: Compile Using Verilator

```bash
verilator --binary --timing --trace \
--top-module mini_soc_tb \
counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v
```

### Step 4: Run Simulation

```bash
./obj_dir/Vmini_soc_tb
```

### Step 5: View Waveforms

```bash
gtkwave mini_soc.vcd
```

## 11. Expected Results

- Counter increments on every positive clock edge.
- Reset clears the counter to zero.
- ALU performs addition and bitwise AND operations.
- MUX selects the required input based on `mux_sel`.
- Final output is observed at `soc_out[1:0]`.

## 12. Key Learning Outcomes

Through this project, the following concepts are demonstrated:

- RTL coding using Verilog.
- Sequential and combinational circuit design.
- Modular hardware design.
- IP instantiation and integration.
- Testbench development.
- Functional simulation and waveform analysis.
- Basic SoC architecture.

## 13. Project Scope

This project is a basic Mini SoC implementation for learning RTL design and IP integration.

**Note:** This implementation contains a Counter, ALU and 2:1 MUX. It does not contain a complete CPU/Processor, Control Unit, Instruction Memory or Data Memory.

## 14. Conclusion

This project demonstrates how multiple independent RTL IP blocks can be integrated into a single top-level hardware system.

It provides practical experience in Verilog RTL design, IP integration, simulation and verification using open-source EDA tools.

Author 
ILAYABHARATHI K 
VLSI DESIGN AND TECHNOLOGY 
KARPAGAM COLLEGE OF ENGINEERING 
