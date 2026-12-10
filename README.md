# 💘 Logic of Love — Version 5.0

### Sequential Matchmaking Processor | EE 2320.002 Digital Logic
**A’Maya Lewis | Texas State University**

Can digital logic find your match? Logic of Love combines combinational and sequential circuits to evaluate compatibility between 2–8 players using 8–16 yes/no questions.

[Play Logic of Love](https://mayalewis07.github.io/Logic-of-Love/) | [Automated verification](https://github.com/mayalewis07/Logic-of-Love/actions)

## Project documentation

| Document | Description |
|---|---|
| [README_V5.md](README_V5.md) | Detailed project overview and architecture |
| [KMAPS_V5.md](KMAPS_V5.md) | Karnaugh maps, Boolean equations and FSM design |
| [CIRCUITS_V5.md](CIRCUITS_V5.md) | Combinational and sequential circuit diagrams |
| [TESTING_V5.md](TESTING_V5.md) | Simulation procedures, results and limitations |
| [PRESENTATION_V5.md](PRESENTATION_V5.md) | Presentation and demonstration guide |

## Digital logic implementation

- Preference decoding, XNOR agreement, Boolean gates and deal-breaker vetoes.
- Weighted scoring, six-bit ripple-carry adders and magnitude comparison.
- Clocked response storage with capacity for 640 bits.
- Indexed player selection, pair counters and best-match registers.
- Four-state finite state machine: IDLE (00), INPUT (01), SCAN (10), DONE (11).
- One unique pair evaluated per rising clock edge during SCAN; up to 28 pairs.

```mermaid
flowchart LR
 A[Response banks] --> B[Player selection]
 C[Clocked FSM and counters] --> B
 B --> D[Combinational scoring]
 D --> E[Comparator and winner enable]
 E --> F[Best-match registers]
 F --> E
 C --> F
```

## Source files

| File | Purpose |
|---|---|
| [advanced.v](advanced.v) | Combinational scoring circuits |
| [sequential.v](sequential.v) | Clocked matchmaking controller |
| [testbench.v](testbench.v) | Combinational verification |
| [sequential_testbench.v](sequential_testbench.v) | Sequential verification |
| [index.html](index.html) | Interactive browser game and simulated clock dashboard |
| [test-browser.cjs](test-browser.cjs) | Browser logic unit tests |
| [.github/workflows/test.yml](.github/workflows/test.yml) | Automated verification workflow |

## Run and verify locally

Open `index.html` in a browser. The game supports manual and automatic simulated clock pulses, weighted preferences, deal-breakers and optional sharing of individual answers.

With Icarus Verilog, Node.js and GTKWave installed, run the following from the project directory:

```bash
iverilog -g2012 -s testbench -o sim advanced.v testbench.v
vvp sim
iverilog -g2012 -s sequential_testbench -o seq_sim advanced.v sequential.v sequential_testbench.v
vvp seq_sim
node test-browser.cjs
```

View the recorded waveforms:

```bash
gtkwave logic.vcd
gtkwave sequential.vcd
```

Saved GTKWave configurations: [combinational](Logic_of_Love_Waveforms.gtkw) and [sequential](Logic_of_Love_Sequential_Waveforms.gtkw).

## Verification results

The local combinational and sequential simulations passed. The Version 5 GitHub Actions verification run succeeded and generated a waveform artifact. Manual and automatic browser tests with three players produced the expected winners, scores, counter transitions and DONE state. The automatic test also confirmed a deal-breaker veto and optional answer disclosure. These tests do not establish exhaustive correctness for every possible session.

## Design scope and privacy

The browser independently models the scan phase in JavaScript; it does not execute Verilog. The HDL is a separate simulated hardware design, not a deployed FPGA or physical circuit. The winner is the eligible pair with the highest raw weighted score; percentages are normalized separately, and ties retain the first eligible pair in scan order. Responses are held in temporary browser memory. Results are intended for entertainment, not scientific relationship prediction.

AI assisted project development with instructor permission.

## Version 4 reference materials

[Original K-maps](KMAPS.md) | [Original circuits](CIRCUITS.md) | [Original testing](TESTING.md) | [Original presentation](PRESENTATION.md)
