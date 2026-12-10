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

## Proposed sequential extension (not implemented in HDL)
A 3-bit player selector addresses eight banks; a 4-bit question selector addresses sixteen responses. An 8-to-1 multiplexer selects a player and a 3-to-8 decoder enables the selected bank. D flip-flops store responses. Counters advance after valid input. The proposed FSM uses two state bits:

| State | Code | Transition |
|---|---|---|
| Idle | 00 | Valid setup → Input |
| Input | 01 | All consented responses stored → Scan |
| Scan | 10 | All unique pairs evaluated → Done |
| Done | 11 | Reset → Idle |

```mermaid
stateDiagram-v2
 [*] --> Idle
 Idle --> Input: valid setup
 Input --> Scan: responses complete
 Scan --> Done: pairs complete
 Done --> Idle: reset
```
Browser control flow currently performs these functions; it is not a clocked hardware FSM.

## Implemented preference decoder and winner enable
The 2-to-4 decoder outputs D0=P1'P0', D1=P1'P0, D2=P1P0', D3=P1P0. Exactly one output is high. F=D0+D1B'+D2B. The winner update circuit uses U=E(H'+G), where E is eligibility, H indicates a stored best pair and G is the greater-than output. A NAND implements H'+G. The browser uses this signal to update its best-pair variable; no clocked register is claimed.
