# 💘 Logic of Love
### Can a circuit find your match? | EE 2320.002 Digital Logic

[Play the game](index.html) · [Karnaugh maps](KMAPS.md) · [Circuit design](CIRCUITS.md) · [Speaker script](PRESENTATION.md) · [Testing](TESTING.md)

## 🎤 The challenge
Build a matchmaking processor using Boolean logic instead of a conventional scoring algorithm. The browser accepts 2–8 players and 8–16 yes/no questions, including eight defaults. Each player consents individually, answers privately and chooses preferences, priorities and deal-breakers. Animated handoffs announce the next player. Invalid counts produce errors. No physical components are required.

## 🧬 Dating DNA
Each response uses five bits: answer (1), preference (2), priority (1), required (1). Preference 00 = either, 01 = no, 10 = yes, 11 = invalid. At maximum capacity, a hypothetical hardware register bank would store 8 × 16 × 5 = 640 bits.

```mermaid
flowchart TD
 A[Browser inputs and consent] --> B[Pair selection in browser]
 B --> C[16 question cells]
 C --> D[Six-bit score and maximum adders]
 C --> E[Veto reduction NOR]
 D --> F[Six-bit magnitude comparator]
 E --> G[Eligible winner selection in browser]
 F --> G
 G --> H[Results]
```

## ⚡ Engineering highlights
The Verilog implements preference SOP gates, XNOR agreement, mutual satisfaction AND gates, priority OR gates, weighted scoring, veto logic, active masking, ripple-carry adders and a magnitude comparator. There are 32 six-bit adders (192 full-adder instances before synthesis) in the pair circuit. The browser models these operations independently; it does not execute Verilog.

## 🌹 The reveal
Example: eight active questions, two high priority. Six ordinary questions match and one high-priority question matches; the other high-priority question fails without a veto. Score = 6 + 3 = 9 (001001); maximum = 12 (001100); compatibility = 75%. A required preference failure excludes the pair regardless of score. Winner uses raw points, not percentage; ties go to first pair in scan order. Eight players produce 28 unique pairs.

## Run locally
Open `index.html` in a browser or VS Code Live Server. To test hardware with Icarus Verilog:

```sh
iverilog -g2012 -s testbench -o sim advanced.v testbench.v
vvp sim
```

Open `logic.vcd` in GTKWave. For browser arithmetic tests run `node test-browser.cjs`.

## Scope and privacy
Names and responses stay in temporary browser memory; declining or resetting clears the session. Results are entertainment only. Hardware registers, multiplexers and FSM are proposed extensions, not implemented HDL modules. GitHub Actions is configured to run tests after upload; local HDL simulation is not yet verified. AI assisted development with instructor permission.

## Version 4 — Final revision
Players can edit earlier responses, review before submission, and separately opt in to revealing their Yes/No answers. Priority and deal-breaker prompts are explicit Yes/No choices. The implemented 2-to-4 preference decoder and NAND-based winner enable are shared design concepts in the browser and HDL. The browser retains the best-pair register in software. The HDL remains a separate circuit model.
