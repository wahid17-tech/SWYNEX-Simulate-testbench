# SWYNEX-Simulate-testbench

**VLSI Design Internship — Task 3: Simulate testbench**
Simulated Digital controller, building on Task 1 (Specify logic) and Task 2 (Write Verilog).
All inputs are synthetic practice data; no real client data is used.

## Objective
Simulate the Verilog design from Task 2 with a self-checking testbench and
document the waveform, results, and coverage.

## Design under test
`y = (~reset) & enable & input_a & input_b` — reset active-high and dominant,
enable active-high gate; only 1 of 16 combinations asserts `y`.
An optional registered wrapper adds async reset and 1-cycle latency.

## Testbench (`src/digital_controller_tb.v`)
1. **Exhaustive** — all 16 input combinations checked against the golden equation.
2. **Directed** — normal assert, reset-dominant, enable-off, input_a low, input_b low.
3. **Registered** — output after a clock edge, and immediate clear on async reset.
4. **Waveform** — VCD dump (`outputs/digital_controller.vcd`) for GTKWave.

## Results
- **PASS: all 23 checks match** (16 exhaustive + 5 directed + 2 registered).
- Log: `outputs/simulation_log.txt` · Table: `outputs/simulation_results.csv`
- Validation summary: `validation/validation.csv`
- Coverage: 100% of the 16-row truth table; every directed corner case exercised.

## How to reproduce
```bash
iverilog -o sim src/digital_controller.v src/digital_controller_tb.v
vvp sim
gtkwave outputs/digital_controller.vcd   # optional waveform view
```

## Assumptions and limitations
- Synthetic inputs only; clean binary signals assumed.
- Combinational core has no timing delays modelled; registered wrapper is
  verified functionally, not for setup/hold or metastability.
- No synthesis, timing closure, power analysis, or hardware testing.
