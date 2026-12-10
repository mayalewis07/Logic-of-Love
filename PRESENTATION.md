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
“The browser handles the interface, consent and pair iteration. Verilog describes the combinational hardware separately. Registers, multiplexers and a clocked FSM are future extensions, not implemented modules. This project demonstrates how Boolean algebra, gate networks and binary arithmetic can solve a real-world-inspired problem.”

## 11 — Revision demonstration
“I can go back and edit answers before submitting. Each person can separately choose whether to share their answers. The preference decoder converts two input bits into four one-hot outputs. The NAND-based winner enable updates the best pair only if it is eligible and either no best exists or its score is greater.”
