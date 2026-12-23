# Pin Constraints — Renesas ForgeFPGA SLG47910V (Vicharak Shrike-Lite)

> **Toolchain Note (ForgeFPGA vs. Xilinx XDC):**  
> `.xdc` constraint files are specific to Xilinx/AMD Vivado. Because the **Vicharak Shrike-Lite** uses a **Renesas SLG47910V ForgeFPGA** developed in **Renesas ForgeFPGA Workshop v6.56**, physical GPIO pin constraints are stored natively inside the `<io-spec-tool>` XML section of `fpga_project/fulladder.ffpga`. For convenient evaluation, the exact XML block is extracted in `forgefpga_io_spec.xml` and tabulated in `forgefpga_io_constraints.csv` and below.

## Verified 7-Port GPIO Pin Assignment Record

| Verilog Port | Direction | Shrike-Lite Pin | ForgeFPGA Pad | Package Pin | ForgeFPGA IOB Record ID | Connected Component |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| `a` | Input | **F17** | `GPIO17_IN` | PIN 8 | `IOB_t[0:0]_xy[31:5]_in0` | Push Button 1 (Addend `A`) |
| `b` | Input | **F18** | `GPIO18_IN` | PIN 9 | `IOB_t[0:0]_xy[31:4]_in0` | Push Button 2 (Addend `B`) |
| `cin` | Input | **F0** | `GPIO0_IN` | PIN 13 | `IOB_t[0:0]_xy[0:6]_in0` | Push Button 3 (Carry-In `Cin`) |
| `sum` | Output | **F1** | `GPIO1_OUT` | PIN 14 | `IOB_t[0:0]_xy[0:7]_out0` | 330 Ω Resistor → Green LED (`Sum`) |
| `sum_oe` | Output OE | **F1** | `GPIO1_OE` | PIN 14 | `IOB_t[0:0]_xy[0:7]_out1` | Constant `1'b1` (Output Buffer Enable) |
| `cout` | Output | **F7** | `GPIO7_OUT` | PIN 20 | `IOB_t[0:0]_xy[0:24]_out0` | 330 Ω Resistor → Red LED (`Cout`) |
| `cout_oe` | Output OE | **F7** | `GPIO7_OE` | PIN 20 | `IOB_t[0:0]_xy[0:24]_out1` | Constant `1'b1` (Output Buffer Enable) |
