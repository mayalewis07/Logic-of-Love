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
