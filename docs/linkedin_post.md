Task 3 of my VLSI Design Internship at @SWYNEX Technologies: Simulate testbench ✅

I simulated the digital controller from Task 2 (y = (~reset) & enable & input_a & input_b) with a self-checking Verilog testbench:

• Exhaustive check of all 16 input combinations — 16/16 match
• Directed corner cases: reset-dominant, enable-off, each input low
• Registered wrapper: 1-cycle latency and asynchronous reset verified
• VCD waveform captured for inspection

Result: PASS — all 23 checks match, 100% truth-table coverage.

#SWYNEX #Internship #VLSI #DigitalDesign #Verilog #Simulation

Full project: https://github.com/wahid17-tech/SWYNEX-Simulate-testbench
