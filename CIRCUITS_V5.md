# 🔌 Circuit design
## One question cell
```mermaid
flowchart LR
 A[A answer] --> X[XNOR]
 B[B answer] --> X
 PA[A preference] --> FA[Preference SOP A]
 B --> FA
 PB[B preference] --> FB[Preference SOP B]
 A --> FB
 X --> M[AND]
 FA --> M
 FB --> M
 WA[Priority A] --> P[OR]
 WB[Priority B] --> P
 M --> S0[Low score bit]
 M --> H[AND]
 P --> H
 H --> S1[High score bit]
 FA --> V[Veto network]
 FB --> V
 RA[Required and invalid flags] --> V
```
## Full adder
```mermaid
flowchart LR
 A --> X[XOR]
 B --> X
 X --> Y[XOR]
 Cin --> Y
 Y --> S[Sum]
 A --> G[AND]
 B --> G
 X --> H[AND]
 Cin --> H
 G --> O[OR]
 H --> O
 O --> C[Carry]
```
Six cells form a ripple-carry adder, with C0=0 and each carry feeding the next bit. Six bits represent 0–63, sufficient for maximum 48. Each question contributes to both score and maximum using separate chains.

## Comparator
Start E6=1, G6=0. For i from 5 down to 0: Ei=E(i+1) AND XNOR(Ai,Bi); Gi=G(i+1) OR (E(i+1) AND Ai AND NOT Bi). Output G0. Higher bits dominate. Example 001001 > 000111 because bit 3 is 1 versus 0 and higher bits agree.

## Implemented preference decoder and winner enable
The 2-to-4 decoder outputs D0=P1'P0', D1=P1'P0, D2=P1P0', D3=P1P0. Exactly one output is high. F=D0+D1B'+D2B. The winner update circuit uses U=E(H'+G), where E is eligibility, H indicates a stored best pair and G is the greater-than output. A NAND implements H'+G. Version 5 connects this enable to clocked winner registers in sequential_match; the browser independently models the same update.

## Version 5 sequential architecture
```mermaid
flowchart LR
 CLK[Clock] --> FSM[State register and control]
 RESET[Reset] --> FSM
 FSM --> C[Pair counters]
 W[Write player/question and response] --> BANK[640-bit response storage]
 FSM --> BANK
 BANK --> M[Two player selection muxes]
 C --> M
 M --> CORE[pair_score16]
 CORE --> G[greater6]
 CORE --> U[winner_enable]
 G --> U
 U --> REG[Best score/max/indices/valid registers]
 CLK --> REG
 REG --> G
 REG --> U
```
### Storage and selection
Each bank stores 16 five-bit responses, ordered `{required, priority, preference[1:0], answer}`. The indexed write `bank[write_player][5*write_question+:5]` updates one response in INPUT on a rising edge when write_en and write_player<n. Two indexed reads `bank[i]` and `bank[j]` behave as two 80-bit-wide 8-to-1 multiplexers. These are behavioral HDL constructs, not explicitly instantiated gate-level muxes or DFF cells. Synthesis may choose different physical structures. The bank has 640 logical bits; controller registers add 53 bits (state 2, n 4, active 16, i/j 6, best indices 6, best score/max 12, pairs 6, has_best 1 = 53 bits). Thus the controller has 53 bits outside the bank, 693 logical storage bits total before optimization.

### Enabled D flip-flop / register
```mermaid
flowchart LR
 X[Incoming bit] --> M[2-to-1 mux]
 Q[Stored Q] --> M
 U[Enable] --> M
 M --> D[D flip-flop]
 CLK[Clock] --> D
 D --> Q
```
When enabled, the next rising edge captures X; otherwise Q feeds back. Synchronous reset overrides both paths. Six copies model a six-bit register. Winner enable is evaluated only during SCAN; winner score, maximum, indices and valid flag update together.

### Pair counter circuit
Start i=0,j=1. At each SCAN edge increment pairs. If j<n-1, increment j; otherwise if i<n-2, increment i and set j to old i+2. If both terminal conditions hold, enter DONE. Nonblocking assignments use old values. For four players the sequence is (0,1),(0,2),(0,3),(1,2),(1,3),(2,3). Three-bit indices cover 0–7; six-bit count covers 0–63. No question counter is implemented: the external write_question input addresses memory.

### State diagram
```mermaid
stateDiagram-v2
 [*] --> IDLE
 IDLE --> IDLE: no valid start
 IDLE --> INPUT: valid start
 INPUT --> INPUT: no begin_scan
 INPUT --> SCAN: begin_scan
 SCAN --> SCAN: not last pair
 SCAN --> DONE: last pair
 DONE --> DONE: no reset
 INPUT --> IDLE: reset
 SCAN --> IDLE: reset
 DONE --> IDLE: reset
```
Reset is synchronous and overrides every state. The state transition table and K-maps are in [KMAPS_V5.md](KMAPS_V5.md). Hardware accepts an externally asserted begin_scan; it does not itself verify consent or completeness. Browser UI manages those checks. No physical FPGA implementation or timing closure is claimed.
