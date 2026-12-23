# Simulation Verification Record — Group 05 (1-Bit Full Adder)

* **Course:** FPGA Programming for IoT (`CSE 2596`)
* **Section & Group:** Section `25E1L1` — Group `05`
* **Project Title:** Digital Binary Addition Unit (1-Bit Full Adder)
* **Top-Level Module:** `full_adder` (`rtl/full_adder.v`)
* **Testbench Module:** `full_adder_tb` (`sim/full_adder_tb.vt`)
* **Simulation Tools:** Icarus Verilog & Renesas ForgeFPGA Workshop v6.56 (GTKWave)

---

## Expected vs. Simulated Output Verification Table

| Test Case (`i`) | Time Window | `a` (F17) | `b` (F18) | `cin` (F0) | Expected `sum` | Simulated `sum` | Expected `cout` | Simulated `cout` | `sum_oe` / `cout_oe` | Verdict |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **TC1** | `0–10 ns` | `0` | `0` | `0` | `0` | `0` | `0` | `0` | `1` / `1` | **PASS** |
| **TC2** | `10–20 ns` | `0` | `0` | `1` | `1` | `1` | `0` | `0` | `1` / `1` | **PASS** |
| **TC3** | `20–30 ns` | `0` | `1` | `0` | `1` | `1` | `0` | `0` | `1` / `1` | **PASS** |
| **TC4** | `30–40 ns` | `0` | `1` | `1` | `0` | `0` | `1` | `1` | `1` / `1` | **PASS** |
| **TC5** | `40–50 ns` | `1` | `0` | `0` | `1` | `1` | `0` | `0` | `1` / `1` | **PASS** |
| **TC6** | `50–60 ns` | `1` | `0` | `1` | `0` | `0` | `1` | `1` | `1` / `1` | **PASS** |
| **TC7** | `60–70 ns` | `1` | `1` | `0` | `0` | `0` | `1` | `1` | `1` / `1` | **PASS** |
| **TC8** | `70–80 ns` | `1` | `1` | `1` | `1` | `1` | `1` | `1` | `1` / `1` | **PASS** |

* **Result:** All 8/8 input combinations (`000`–`111`) match the arithmetic identity $A + B + C_{	ext{in}} = 2 \cdot C_{	ext{out}} + 	ext{Sum}$ with 0 errors and 0 mismatches.
