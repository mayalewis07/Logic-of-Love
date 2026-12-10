# 🧩 Karnaugh maps and Boolean derivations
Notation: apostrophe = NOT, juxtaposition = AND, + = OR. Gray-code order is essential.

## Preference satisfaction F
| P1 P0 | B=0 | B=1 |
|---|---:|---:|
| 00 | 1 | 1 |
| 01 | 1 | 0 |
| 11 | 0 | 0 |
| 10 | 0 | 1 |

Canonical SOP: P1'P0'B' + P1'P0'B + P1'P0B' + P1P0'B.
Groups: top-left with next-left → P1'B'; top-right with bottom-right (wraparound) → P0'B. These two groups cover all four ones. The top row also forms a redundant group P1'P0'.

**Minimal F = P1'B' + P0'B.** The HDL uses an equivalent three-term SOP with explicit preference decoding. Invalid 11 is zero, not a don't-care.

## Agreement XNOR
| A \\ B | 0 | 1 |
|---|---:|---:|
| 0 | 1 | 0 |
| 1 | 0 | 1 |

Diagonal ones cannot group: X = A'B' + AB. Mutual match M = X Fa Fb.

## Weighted score
| M \\ P | 0 | 1 |
|---|---|---|
| 0 | 00 | 00 |
| 1 | 01 | 11 |

Low bit groups both bottom cells: S0=M. High bit is the bottom-right singleton: S1=MP. P=Wa+Wb.

## Full adder
| AB \\ Cin | 0 | 1 |
|---|---|---|
| 00 | 00 | 10 |
| 01 | 10 | 01 |
| 11 | 01 | 11 |
| 10 | 10 | 01 |

Cells show Sum, Carry. Sum ones are isolated: S=A XOR B XOR Cin. Carry groups: row 11 → AB; right column rows 01/11 → BCin; right column rows 11/10 → ACin. Carry = AB+ACin+BCin = AB+Cin(A XOR B).

## Veto and eligibility
For each required preference R and satisfaction F, veto is RF'. Its 2-variable K-map has one 1 at R=1,F=0. Combine both directions and invalid preference flags: V=RaFa'+RbFb'+Pa1Pa0+Pb1Pb0. Active mask gates V. Eligibility = NOT(OR of all active veto bits).

## Winner update enable
E = eligible, H = existing best, G = greater score.

| EH \\ G | 0 | 1 |
|---|---:|---:|
| 00 | 0 | 0 |
| 01 | 0 | 0 |
| 11 | 0 | 1 |
| 10 | 1 | 1 |

Group bottom row: EH'. Group right column bottom two rows: EG. Therefore U = EH' + EG = E(H' + G) = E NAND(H,G'). This is implemented with NOT, NAND and AND gates.

## Version 5: FSM next-state derivation
Let Q1,Q0 be current state bits and D1,D0 be their next values. Define T as a valid start (`start` AND 2 <= player_count <= 8), B as begin_scan, and L as the last pair (`j=n-1` AND `i=n-2`). Define R as synchronous reset. First derive the non-reset equations; multiply both by R' to force IDLE on reset.

| Q1 Q0 | Condition | D1 D0 |
|---|---|---|
| 00 | T=0 / T=1 | 00 / 01 |
| 01 | B=0 / B=1 | 01 / 10 |
| 10 | L=0 / L=1 | 10 / 11 |
| 11 | any | 11 |

### D1 K-map (non-reset)
Only B affects D1; T and L are irrelevant to this output.

| Q1 Q0 / B | 0 | 1 |
|---|---:|---:|
| 00 | 0 | 0 |
| 01 | 0 | 1 |
| 11 | 1 | 1 |
| 10 | 1 | 1 |

Group both bottom rows (Q1), and rows 01/11 in column B=1 (Q0B).
**D1 = R'(Q1 + Q0B).**

### D0 K-map (non-reset)
Five-variable map represented by two four-variable slices for L=0 and L=1. Rows and columns use Gray code. Columns are TB.

| Q1 Q0 / TB, L=0 | 00 | 01 | 11 | 10 |
|---|---:|---:|---:|---:|
| 00 | 0 | 0 | 1 | 1 |
| 01 | 1 | 0 | 0 | 1 |
| 11 | 1 | 1 | 1 | 1 |
| 10 | 0 | 0 | 0 | 0 |

| Q1 Q0 / TB, L=1 | 00 | 01 | 11 | 10 |
|---|---:|---:|---:|---:|
| 00 | 0 | 0 | 1 | 1 |
| 01 | 1 | 0 | 0 | 1 |
| 11 | 1 | 1 | 1 | 1 |
| 10 | 1 | 1 | 1 | 1 |

Groups: row 00, T=1 across both slices (Q1'Q0'T); rows 01/11, wraparound B=0 columns across slices (Q0B'); row 11 across both slices (Q1Q0); rows 11/10 in L=1 slice (Q1L).
**D0 = R'(Q1'Q0'T + Q0B' + Q1Q0 + Q1L).**

These are derived equivalent equations for the behavioral case statement in `sequential.v`, not separately instantiated gate-level FSM logic.

### Register enable K-map
For one stored bit Q, incoming bit X and enable U, the next bit is Q+ (next value, not OR).

| U Q / X | 0 | 1 |
|---|---:|---:|
| 00 | 0 | 0 |
| 01 | 1 | 1 |
| 11 | 0 | 1 |
| 10 | 0 | 1 |

Groups: row 01 gives U'Q; rows 11/10 at X=1 give UX. With synchronous reset, D=R'(U'Q+UX). For winner storage the effective enable is SCAN AND winner_enable. This is a feedback multiplexer feeding a D flip-flop.
