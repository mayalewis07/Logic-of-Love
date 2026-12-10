# 🎙️ Speaker script
## 1 — Opening
“Could a circuit find your perfect match? My project is Logic of Love, a dating game that uses digital logic to calculate compatibility. I wanted to combine the concepts from class into something interactive.”
## 2 — Demo setup
“I can choose two to eight players and eight to sixteen questions. Each person gives permission before answering. The game uses temporary memory and shows aggregate results and optional shared answers.”
## 3 — Binary inputs
“Each answer is one bit, but each response actually contains five bits because we also encode preferences, priority and deal-breakers. The preference has four possible codes, with 11 treated as invalid.”
## 4 — K-maps
“Here is the preference truth table. I grouped adjacent ones, including the wraparound cells. The minimal expression has two terms. The implemented expression is equivalent but explicitly decodes the three valid preference cases.”
## 5 — Gate network
“XNOR alone is not enough. Both players must satisfy each other's preferences, and their answers must agree to earn points. AND gates combine those conditions, an OR gate combines priorities, and the weighted output is two bits.”
## 6 — Red flags
“A required preference that fails creates a veto. We OR the veto signals and invert the result to determine eligibility. A high score cannot override a veto.”
## 7 — Arithmetic
“The full adder uses two XOR gates, two AND gates and an OR gate. Six full adders form one ripple-carry adder. We need six bits because sixteen questions can earn up to forty-eight points. The HDL contains separate accumulation chains for score and maximum.”
## 8 — Winner
“The comparator checks from the most significant bit downward. We compare eligible pairs by raw weighted points. Percentages are shown separately. With eight players there are twenty-eight unique pairs.”
## 9 — Live example
“Let's use two volunteers or fictional names. With eight questions and two high-priority questions, six normal matches plus one high-priority match give nine out of twelve, or seventy-five percent. If a required preference fails, the pair is excluded.”
## 10 — Implementation and conclusion
“The browser handles the interface and consent, and independently simulates the scan. Verilog now describes both combinational and sequential hardware. The new controller stores responses, selects pairs, evaluates them on rising clock edges and retains the winning result. This project demonstrates how Boolean algebra, gate networks and binary arithmetic can solve a real-world-inspired problem.”

## 11 — Revision demonstration
“I can go back and edit answers before submitting. Each person can separately choose whether to share their answers. The preference decoder converts two input bits into four one-hot outputs. The NAND-based winner enable updates the best pair only if it is eligible and either no best exists or its score is greater.”

## 12 — Sequential logic
“Combinational logic depends on present inputs. Sequential logic also depends on stored information. My two-bit FSM uses IDLE, INPUT, SCAN and DONE. A synchronous reset returns it to IDLE. In INPUT, an external write address selects a five-bit response. In SCAN, the counters select a pair and the existing scoring core evaluates it.”

## 13 — Registers and multiplexers
“Eight banks each hold sixteen five-bit responses, so the maximum response storage is 640 bits. Two indexed reads act as multiplexers. The best-score register remembers the largest eligible raw score. The comparator and NAND-based enable decide whether the next clock edge should replace it. Equal scores retain the first winner.”

## 14 — State table and K-maps
“State bits are stored in flip-flops. The next-state equations are derived from the state transition table and Gray-code K-maps. The HDL uses a behavioral case statement; the equations describe its equivalent logic. The reset overrides all transitions.” Show KMAPS_V5.md.

## 15 — GTKWave evidence
“Here is the 166 ns sequential simulation. Four players produce six unique pairs. The state moves from 00 to 01 to 10 to 11, and reset returns it to 00. The winner indices are 1 and 2 with a stored score of three. The testbench checks ties and retention. GitHub Actions also passed.”

## 16 — Live demo
Use Alex, Jordan, Taylor and eight defaults. Alex and Jordan answer Yes, Taylor No. Either preference, no priority or required flags. Pulse manually: 8, 0, 0; stored best stays 8; DONE after three pulses. For automatic mode, Alex requires Yes and marks every question important; only Jordan shares answers. Expect 24/24, veto 0/24, eligible 0/8. Explain the browser simulates clock edges in JavaScript and does not execute HDL.

## 17 — Conclusion and limitations
“I combined Boolean simplification, gates, decoders, adders, comparators, memory, counters and state machines. I learned how an enable signal lets a register retain its previous value. If I continued the project, I would add stronger sequential coverage, input completeness checks in hardware and an FPGA implementation. The winner uses raw weighted points, which can differ from the highest normalized percentage. This is an entertainment demonstration, not a scientific relationship predictor.”
