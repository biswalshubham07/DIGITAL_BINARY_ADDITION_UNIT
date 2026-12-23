# Digital Binary Addition Unit (1-Bit Full Adder) on Vicharak Shrike-Lite FPGA

![Platform](https://img.shields.io/badge/FPGA-Vicharak%20Shrike--Lite%20(SLG47910V)-1D4ED8?style=flat-square)
![HDL](https://img.shields.io/badge/HDL-Verilog-0F766E?style=flat-square)
![Course](https://img.shields.io/badge/Course-CSE%202596%20FPGA%20for%20IoT-0F172A?style=flat-square)
![Status](https://img.shields.io/badge/Hardware%20Verification-8%2F8%20States%20PASS-16A34A?style=flat-square)

A combinational **1-Bit Digital Binary Addition Unit (Full Adder)** designed in Verilog HDL, verified exhaustively in Icarus Verilog / GTKWave, synthesized in **Renesas ForgeFPGA Workshop v6.56**, and physically deployed on the **Vicharak Shrike-Lite FPGA** (`Raspberry Pi RP2040` + `Renesas SLG47910V ForgeFPGA`).

---

## Video Demonstration

> **YouTube Demo Link:** `[INSERT YOUR UNLISTED YOUTUBE VIDEO LINK HERE]` *(Replace this placeholder with your 3–5 minute YouTube hardware demonstration URL before final submission.)*

---

## Team Information — Group 05 (Section 25E1L1)

| Sl. No. | Student Name | Registration No. | Assigned Role & Contributions |
| :---: | :--- | :---: | :--- |
| **1** | **Ipsita Mohapatra** | `25E113C94` | Logic Design, Truth Table, Boolean Derivation & Report Documentation |
| **2** | **Shubham Biswal** | `25E102B98` | Verilog HDL Implementation (`full_adder.v`),GPIO Pin Mapping, Output-Enable Integration & Code Review,Breadboard Testing.|
| **3** | **Dibyaranjan Moharana** | `25E113D39` | Exhaustive 8-State Testbench Simulation, Waveform Capture & Verification Records |
| **4** | **Aryaman Dash** | `25E104B12` | ForgeFPGA Integration, Breadboard Testing & Report Coordination & Documentation. |

* **Course:** FPGA Programming for IoT (`CSE 2596`) — Academic Session `2026–27`
* **Faculty Mentors:** Dr. Biswaranjan Swain & Dr. Anindita Chakraborty
* **Institution:** Department of CSE (Internet of Things), ITER, Siksha ‘O’ Anusandhan (Deemed to be University)

---

## 1. Project Overview

A **1-Bit Full Adder** is a fundamental combinational arithmetic circuit that adds three single-bit binary inputs — two operands (`A`, `B`) and an incoming carry (`Cin`) — to generate a **Sum** bit and a **Carry-out (`Cout`)** bit without requiring a clock signal.

* **Inputs:** Three tactile push buttons (`a`, `b`, `cin`) representing `A`, `B`, and `Cin`.
* **Outputs:** Two LED indicators — **Green LED** for `Sum` (`F1`) and **Red LED** for `Cout` (`F7`). *(No buzzer is used in this design.)*
* **Verification:** All $2^3 = 8$ input combinations (`000` through `111`) pass identically in pre-synthesis simulation and on physical hardware.

---

## 2. Digital Logic Design & Truth Table

* **Sum Output (Odd Parity):**
  $$	ext{Sum} = A \oplus B \oplus C_{	ext{in}}$$
* **Carry-Out Output (Majority Function):**
  $$C_{	ext{out}} = (A \cdot B) + (B \cdot C_{	ext{in}}) + (A \cdot C_{	ext{in}})$$
* **Arithmetic Identity:**
  $$A + B + C_{	ext{in}} = 2 \cdot C_{	ext{out}} + 	ext{Sum}$$

![Boolean Logic and Truth Table](diagrams/boolean_logic_and_truth_table.png)

### Full Adder Gate-Level Logic Circuit
![Full Adder Logic Circuit](diagrams/full_adder_logic_circuit.jpg)

---

## 3. System Architecture & Hardware Interfacing

### Overall System Block Diagram
![System Block Diagram](diagrams/system_block_diagram.jpg)

### Hardware Connection Diagram (Vicharak Shrike-Lite)
![Hardware Connection Diagram](diagrams/hardware_connection_diagram.jpg)

### Verified 7-Port GPIO Pin Assignment Record
> *Note on Constraints:* Renesas ForgeFPGA (`SLG47910V`) stores pin constraints inside the `<io-spec-tool>` XML block of `fpga_project/fulladder.ffpga` (instead of Xilinx `.xdc`). Extracted constraint records are provided in [`constraints/`](constraints/).

| Verilog Port | Direction | Shrike-Lite Pin | ForgeFPGA Pad | Package Pin | Connected Hardware Component |
| :--- | :---: | :---: | :---: | :---: | :--- |
| `a` | Input | `F17` | `GPIO17_IN` | PIN 8 | Push Button 1 (Addend `A`) |
| `b` | Input | `F18` | `GPIO18_IN` | PIN 9 | Push Button 2 (Addend `B`) |
| `cin` | Input | `F0` | `GPIO0_IN` | PIN 13 | Push Button 3 (Carry-In `Cin`) |
| `sum` | Output | `F1` | `GPIO1_OUT` | PIN 14 | 330 Ω Resistor → Green LED (`Sum`) |
| `sum_oe` | Output OE | `F1` | `GPIO1_OE` | PIN 14 | Internal Tie-High (`1'b1`) Buffer Enable |
| `cout` | Output | `F7` | `GPIO7_OUT` | PIN 20 | 330 Ω Resistor → Red LED (`Cout`) |
| `cout_oe` | Output OE | `F7` | `GPIO7_OE` | PIN 20 | Internal Tie-High (`1'b1`) Buffer Enable |

### Bill of Materials (BOM)
* **1×** Vicharak Shrike-Lite FPGA Board (`RP2040` + `Renesas SLG47910V`)
* **3×** Tactile Push Buttons (`A`, `B`, `Cin`) + Pull-down Resistors
* **2×** Indicator LEDs — **Green** (`Sum`) & **Red** (`Cout`) + **2×** `330 Ω` current-limiting resistors
* **1×** Solderless Breadboard & Jumper Wires *(Buzzer: Not implemented)*

---

## 4. Repository Structure

```text
CSE2596-Group5-Digital-Binary-Addition-Unit/
├── README.md                                        # Project overview, equations, pinout & setup guide
├── .gitignore                                       # Simulation / OS temp ignore rules
├── rtl/
│   └── full_adder.v                                 # Synthesizable 7-port Full Adder RTL with OE enables
├── sim/
│   ├── full_adder_tb.vt                             # Exhaustive 8-state self-checking testbench (0–80 ns)
│   ├── Simulation_Verification_Table.md             # Complete 8-state expected vs. simulated table
│   ├── simulation_waveform_gtkwave.png              # Actual GTKWave simulation screenshot (0–80 ns)
│   └── simulation_waveform_annotated.png            # Annotated 6-signal timing waveform
├── constraints/
│   ├── README.md                                    # ForgeFPGA I/O Planner pin constraint documentation
│   ├── forgefpga_io_constraints.csv                 # Machine-readable 7-port GPIO & IOB mapping table
│   └── forgefpga_io_spec.xml                        # Exact <io-spec-tool> XML from fulladder.ffpga
├── fpga_project/
│   ├── fulladder.ffpga                              # Renesas ForgeFPGA Workshop v6.56 project file
│   └── FullAdder.bin                                # Compiled MCU bitstream for Shrike-Lite flashing
├── firmware/
│   └── main.py                                      # RP2040 MicroPython loader (shrike.flash)
├── diagrams/
│   ├── system_block_diagram.jpg                     # System-level functional block diagram
│   ├── hardware_connection_diagram.jpg              # Breadboard & GPIO connection diagram
│   ├── full_adder_logic_circuit.jpg                 # Gate-level XOR/AND/OR logic diagram
│   └── boolean_logic_and_truth_table.png            # Equations & 8-state truth table summary card
├── hardware_evidence/
│   ├── forgefpga_rtl_ide.jpg                        # ForgeFPGA Workshop IDE screenshot (full_adder.v)
│   ├── hardware_setup_overview.jpg                  # Assembled Vicharak Shrike-Lite prototype
│   ├── hardware_io_closeup.jpg                      # Close-up of push buttons, resistors & LEDs
│   ├── breadboard_labeled_setup.jpg                 # Labeled breadboard setup (a, b, Cin, Sum, Cout)
│   ├── all_8_test_cases_grid.png                    # 4×2 collage of all 8 verified hardware states
│   └── test_cases/                                  # Individual high-res photos for TC1 (000) – TC8 (111)
└── docs/
    └── CSE2596_Group5_Final_Project_Report.pdf      # Complete Final Project Report (43 pages, optimized)
```

---

## 5. Implementation & Deployment Procedure

### A. Simulate Locally (Icarus Verilog + GTKWave)
```bash
iverilog -o full_adder_sim.vvp rtl/full_adder.v sim/full_adder_tb.vt
vvp full_adder_sim.vvp
gtkwave full_adder_tb.vcd
```

### B. Synthesize & Build Bitstream (Renesas ForgeFPGA Workshop v6.56)
1. Open `fpga_project/fulladder.ffpga` in **Renesas ForgeFPGA Workshop v6.56**.
2. Confirm `rtl/full_adder.v` (`(* top *)`) passes **Linter (0 errors, 0 warnings)** and **Synthesis (0 errors, 0 warnings)**.
3. Verify all 7 GPIO pad mappings in **I/O Planner** (`F17`, `F18`, `F0`, `F1` + `sum_oe`, `F7` + `cout_oe`) and run **Place & Route + Generate Bitstream**.
4. Export the MCU bitstream as `FullAdder.bin`.

### C. Flash to Vicharak Shrike-Lite (Thonny IDE)
1. Connect the Vicharak Shrike-Lite over USB Type-C and select **MicroPython (RP2040)** in Thonny IDE.
2. Upload `fpga_project/FullAdder.bin` and `firmware/main.py` to the RP2040 root filesystem.
3. Run `main.py` (`shrike.flash("FullAdder.bin")`) and test all 8 push-button combinations (`000`–`111`).

---

## 6. Simulation & Hardware Verification Evidence

### Pre-Synthesis Simulation Waveform (`0 ns – 80 ns`, 8/8 PASS)
![GTKWave Simulation Waveform](sim/simulation_waveform_gtkwave.png)

*Full verification table:* [`sim/Simulation_Verification_Table.md`](sim/Simulation_Verification_Table.md)

### Exhaustive 8-State Physical Hardware Verification (`TC1` – `TC8`: 100% Match)
![All 8 Hardware Test Cases](hardware_evidence/all_8_test_cases_grid.png)

Individual full-resolution photos for every state (`TC1_000` through `TC8_111`) are stored in [`hardware_evidence/test_cases/`](hardware_evidence/test_cases/).

---

## 7. Future Enhancements
* **Multi-Bit Ripple-Carry Adder:** Cascade multiple 1-bit Full Adder instances into a 4-bit or 8-bit binary adder.
* **Parameterized Verilog Width:** Use Verilog `parameter N` for scalable operand widths.
* **Adder/Subtractor & 7-Segment Display:** Add a mode select bit for 2's complement subtraction and drive a 7-segment display for direct numeric readout.

---

*Submitted for CSE 2596: FPGA Programming for IoT — ITER, Siksha ‘O’ Anusandhan (Deemed to be University), 2026–27.*
