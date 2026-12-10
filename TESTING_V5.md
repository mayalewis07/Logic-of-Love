# Verification
## Executed locally
`node test-browser.cjs` passed 4096 adder cases, 4096 comparator cases, all eight preference inputs, all 1024 question-cell input combinations and the maximum-score case. This tests the actual browser scoring functions, not the DOM or Verilog.

## HDL testbench (executed locally)
The supplied testbench checks exhaustive six-bit arithmetic/comparison, preference truth table and these pair cases:
| Case | Score | Maximum | Eligible |
|---|---:|---:|---:|
| Eight matching normal questions | 8 | 8 | 1 |
| Sixteen matching priority questions | 48 | 48 | 1 |
| All answers different | 0 | 48 | 1 |
| Required preference fails | 0 | 48 | 0 |
| Invalid preference | 0 | 48 | 0 |
| Invalid preference masked out | 0 | 45 | 1 |

Local Ubuntu Icarus Verilog simulation passed; logic.vcd was generated and inspected in GTKWave. GitHub Actions also passed.

## Additional manual UI checklist (not exhaustively verified)
Try player counts 1, 2, 8, 9; custom question counts 7, 8, 16, 17; blank name; declined consent; missing answer; required preference without Yes/No; next-player handoff; reset; all-veto results. Confirm errors, previous/edit navigation, and that only opted-in players appear in the shared-answer table.

Version 4: eight winner-enable combinations also passed in Node. Total: 9,233 input cases. The V5 browser tests below verify selected flows, including sharing; the full checklist is not exhaustively verified.

## V5 sequential HDL verification — observed PASS
```sh
iverilog -g2012 -s sequential_testbench -o seq_sim advanced.v sequential.v sequential_testbench.v
vvp seq_sim
```
Observed terminal output: `PASS: sequential states, response storage, pair scan, winner, ties, retention, reset`. Simulation finished at 166000 ps (166 ns). `sequential.vcd` generated. The testbench uses four players, one active question, and response words 00000, 00001, 01001, 01001. Expected final winner indices 1,2; score/max 3/3; six pairs; DONE. The equal later score does not replace the first winner. Three extra clock edges check retention, then reset checks state, valid flag and pair count. This is a directed test, not exhaustive sequential verification.

GTKWave showed state 00→01→10→11→00, six evaluated pairs, stored best score 3, winner indices 1 and 2, and reset. Saved display: `Logic_of_Love_Sequential_Waveforms.gtkw`.

## V5 manual browser test — observed PASS
Three fictional players, eight defaults; Alex and Jordan Yes throughout, Taylor No throughout; all preferences Either, no priority or deal-breakers.
| Edge | Pair | Score/max | Eligible | Update | Best |
|---:|---|---|---:|---:|---:|
| 1 | Alex/Jordan | 8/8 | 1 | 1 | 8 |
| 2 | Alex/Taylor | 0/8 | 1 | 0 | 8 |
| 3 | Jordan/Taylor | 0/8 | 1 | 0 | 8 |
DONE (11), three pairs, Alex/Jordan 100%. Screenshots confirm manual pulse and retention.

## V5 automatic browser test — observed PASS
Same answers, Alex requires Yes and marks all questions important. Jordan and Taylor use Either with no priority or requirement. Only Jordan opts into individual sharing.
| Edge | Pair | Score/max | Eligible | Update | Best |
|---:|---|---|---:|---:|---:|
| 1 | Alex/Jordan | 24/24 | 1 | 1 | 24 |
| 2 | Alex/Taylor | 0/24 | 0 | 0 | 24 |
| 3 | Jordan/Taylor | 0/8 | 1 | 0 | 24 |
Automatic scan stopped at DONE after three edges. Only Jordan appeared in shared answers. These tests verify browser simulation, not direct execution of HDL.

## GitHub Actions
Version-5 workflow run #6, commit 834ca41, displayed Success in 16 seconds, verify job 12 seconds, waveform artifact 86 KB. Updated workflow runs combinational HDL, sequential HDL and existing Node browser arithmetic tests, then uploads both VCDs. Node.js 20 action deprecation warning was nonfatal. The existing Node script is not a complete DOM or sequential browser test suite. Public V5 deployment remains pending merge. Further tests: eight-player HDL scan, all-veto HDL scan, invalid start, partial writes, reset during SCAN and full browser validation boundaries.
