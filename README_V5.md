# 💘 Logic of Love — Version 5
### Can a circuit find your match? | EE 2320.002 Digital Logic

[Play the game](index.html) · [Karnaugh maps](KMAPS_V5.md) · [Circuit design](CIRCUITS_V5.md) · [Speaker script](PRESENTATION_V5.md) · [Testing](TESTING_V5.md)

## 🎤 The challenge
Build a matchmaking processor using Boolean logic instead of a conventional scoring algorithm. The browser accepts 2–8 players and 8–16 yes/no questions, including eight defaults. Each player consents individually, answers privately and chooses preferences, priorities and deal-breakers. Animated handoffs announce the next player. Invalid counts produce errors. No physical components are required.

## 🧬 Dating DNA
Each response uses five bits: answer (1), preference (2), priority (1), required (1). Preference 00 = either, 01 = no, 10 = yes, 11 = invalid. At maximum capacity, the implemented hardware response bank stores 8 × 16 × 5 = 640 bits.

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
Names and responses stay in temporary browser memory; declining or resetting clears the session. Results are entertainment only. Version 5 implements clocked response storage, indexed player selection, pair counters, winner registers and an FSM in sequential.v. Local HDL tests and GitHub Actions passed. The browser independently simulates the scan phase in JavaScript; no FPGA or physical circuit has been built. AI assisted development with instructor permission.

## Version 4 — Final revision
Players can edit earlier responses, review before submission, and separately opt in to revealing their Yes/No answers. Priority and deal-breaker prompts are explicit Yes/No choices. The implemented 2-to-4 preference decoder and NAND-based winner enable are shared design concepts in the browser and HDL. The browser retains the best-pair register in software. The HDL remains a separate circuit model.

## Version 5 — Sequential matchmaking processor

The original combinational core is unchanged. `sequential_match` adds a synchronous controller with four states: IDLE (00), INPUT (01), SCAN (10), DONE (11). It captures player count and active mask on valid start, accepts five-bit responses on rising edges, and evaluates one unique pair per SCAN edge. Two three-bit selectors address the response banks; the six-bit pair counter counts up to 28. A six-bit best-score register, six-bit best-maximum register, two three-bit winner indices and a valid flag retain the best eligible result. Reset clears the controller and banks.

```mermaid
flowchart TD
 CLK[Clock and reset] --> FSM[Two-bit state register and control]
 FSM --> BANK[8 x 80-bit response banks]
 FSM --> CNT[Pair counters i and j]
 BANK --> MUX[Two indexed 8-to-1 player selections]
 CNT --> MUX
 MUX --> CORE[pair_score16 combinational core]
 CORE --> CMP[greater6 and winner_enable]
 CMP --> BEST[Clocked winner registers]
 BEST --> CMP
 FSM --> BEST
```

The browser adds manual and automatic simulated clock pulses, progress, a scan trace and a final DONE display. The hardware accepts prevalidated responses; consent, complete-response checks and custom question text are browser responsibilities. The hardware does not autonomously count input questions: external write addresses select each response. Winner ranking is by raw weighted score, not normalized percentage. Ties retain the first eligible pair. See [verification](TESTING_V5.md) for tested cases and remaining limits.

### Run the sequential test
```sh
iverilog -g2012 -s sequential_testbench -o seq_sim advanced.v sequential.v sequential_testbench.v
vvp seq_sim
gtkwave sequential.vcd
```
Open `Logic_of_Love_Sequential_Waveforms.gtkw` to restore the saved display. Do not commit compiled `sim` or `seq_sim`. The original Version 4 documentation is retained separately. Public deployment of V5 is pending merge into main.
