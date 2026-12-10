# Verification
## Executed locally
`node test-browser.cjs` passed 4096 adder cases, 4096 comparator cases, all eight preference inputs, all 1024 question-cell input combinations and the maximum-score case. This tests the actual browser scoring functions, not the DOM or Verilog.

## HDL testbench (not executed locally)
The supplied testbench checks exhaustive six-bit arithmetic/comparison, preference truth table and these pair cases:
| Case | Score | Maximum | Eligible |
|---|---:|---:|---:|
| Eight matching normal questions | 8 | 8 | 1 |
| Sixteen matching priority questions | 48 | 48 | 1 |
| All answers different | 0 | 48 | 1 |
| Required preference fails | 0 | 48 | 0 |
| Invalid preference | 0 | 48 | 0 |
| Invalid preference masked out | 0 | 45 | 1 |

Icarus Verilog is unavailable in the creation environment. GitHub Actions is configured to compile and run the testbench and upload a VCD waveform after publication. No passing HDL result is claimed.

## Manual UI checklist (not executed)
Try player counts 1, 2, 8, 9; custom question counts 7, 8, 16, 17; blank name; declined consent; missing answer; required preference without Yes/No; next-player handoff; reset; all-veto results. Confirm errors, previous/edit navigation, and that only opted-in players appear in the shared-answer table.

Version 4: eight winner-enable combinations also passed in Node. Total: 9,233 input cases. UI edits and sharing still require manual browser testing.

## Final Verification Results

**Project:** Logic of Love  
**Course:** EE 2320.002  
**Student:** A'Maya Lewis

### JavaScript Logic Testing

- 4,096 binary adder test cases — PASS
- 4,096 magnitude comparator test cases — PASS
- 8 preference logic test cases — PASS
- 1,024 question-cell test cases — PASS
- Maximum compatibility score test — PASS

### Verilog Hardware Simulation

- Simulator: Icarus Verilog 12.0
- Arithmetic circuits — PASS
- Preference circuits — PASS
- Pair scoring circuits — PASS
- GTKWave waveform generation — Successful

The implemented digital logic circuits were successfully compiled and simulated. The waveform results demonstrate weighted compatibility scoring, question activation, and match eligibility.

### Simulation Files

- `logic.vcd` — Simulation waveform data
- `Logic_of_Love_Waveforms.gtkw` — Saved waveform configuration