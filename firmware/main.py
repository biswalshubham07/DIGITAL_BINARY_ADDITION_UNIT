# Vicharak Shrike-Lite RP2040 MicroPython Bitstream Loader (main.py)
# Upload alongside fpga_project/FullAdder.bin to the RP2040 root flash via Thonny IDE

import shrike
import time

shrike.reset()
shrike.flash("FullAdder.bin")
print("[SYSTEM] Group 05 1-Bit Full Adder loaded! Inputs: F17(a), F18(b), F0(cin) -> Outputs: F1(sum), F7(cout).")

while True:
    time.sleep(1)
