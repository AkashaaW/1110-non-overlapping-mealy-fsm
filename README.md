

\# 1110 Non-Overlapping Mealy FSM Sequence Detector



A Verilog implementation of a \*\*non-overlapping Mealy Finite State Machine (FSM)\*\* that detects the binary sequence `1110`.



\## 1. Project Overview



This project implements a serial sequence detector using a Mealy FSM. The circuit monitors a serial input bit stream and produces an output of `1` whenever the sequence `1110` is detected.



\- \*\*Sequence:\*\* `1110`

\- \*\*FSM Type:\*\* Mealy Machine

\- \*\*Detection:\*\* Non-overlapping

\- \*\*Number of States:\*\* 4

\- \*\*State Encoding:\*\* 2-bit binary encoding

\- \*\*Implementation Language:\*\* Verilog HDL



\## 2. State Definitions



| State | Encoding | Description |

|-------|----------|-------------|

| S0 | 00 | Initial state; no matching bits |

| S1 | 01 | Received `1` |

| S2 | 10 | Received `11` |

| S3 | 11 | Received `111` |



\## 3. State Diagram



The following diagram illustrates the state transitions of the Mealy FSM.



```mermaid

flowchart LR

&#x20;   S0(("S0<br/>00")) -->|1 / 0| S1(("S1<br/>01"))

&#x20;   S1 -->|1 / 0| S2(("S2<br/>10"))

&#x20;   S2 -->|1 / 0| S3(("S3<br/>11"))



&#x20;   S0 -->|0 / 0| S0

&#x20;   S1 -->|0 / 0| S0

&#x20;   S2 -->|0 / 0| S0

&#x20;   S3 -->|0 / 1| S0

&#x20;   S3 -->|1 / 0| S3



&#x20;   classDef state fill:#dbeafe,stroke:#2563eb,stroke-width:2px,color:#1e3a8a

&#x20;   class S0,S1,S2,S3 state

```



\*\*Transition notation:\*\* `Input / Output`



The output becomes `1` when the FSM is in state S3 and receives input `0`, completing the sequence `1110`.



\## 4. State Transition Table



| Present State | Q1 | Q0 | Input (X) | Next State | D1 | D0 | Output (Y) |

|---------------|----|----|-----------|------------|----|----|------------|

| S0 | 0 | 0 | 0 | S0 | 0 | 0 | 0 |

| S0 | 0 | 0 | 1 | S1 | 0 | 1 | 0 |

| S1 | 0 | 1 | 0 | S0 | 0 | 0 | 0 |

| S1 | 0 | 1 | 1 | S2 | 1 | 0 | 0 |

| S2 | 1 | 0 | 0 | S0 | 0 | 0 | 0 |

| S2 | 1 | 0 | 1 | S3 | 1 | 1 | 0 |

| S3 | 1 | 1 | 0 | S0 | 0 | 0 | 1 |

| S3 | 1 | 1 | 1 | S3 | 1 | 1 | 0 |



\## 5. Boolean Expressions



Based on the state transition table, the next-state and output equations are:



\*\*Next-state equations:\*\*



```text

D1 = X(Q1 + Q0)



D0 = X(Q1 + Q0')

```



\*\*Output equation:\*\*



```text

Y = Q1 Q0 X'

```



Where:



\- `Q1`, `Q0` are the present-state bits.

\- `D1`, `D0` are the next-state bits.

\- `X` is the serial input.

\- `Y` is the output.

\- `'` represents NOT.

\- `+` represents OR.

\- Adjacent variables represent AND.



\## 6. Sequence Detection Example



Consider the following input sequence:



```text

Input (X):  1 1 1 0 1 1 1 0

Output (Y): 0 0 0 1 0 0 0 1

```



The FSM detects `1110` twice and generates an output pulse for each detection.



\## 7. Verilog Implementation



The design uses:



\- A sequential block to update the present state on the rising edge of the clock.

\- An asynchronous reset to initialise the FSM to S0.

\- A combinational block to determine the next state.

\- A combinational output block to generate the detection signal.



\## 8. Simulation and Verification



The following input sequences can be used to verify the FSM:



| Input Sequence | Expected Detection Count |

|----------------|--------------------------|

| `1110` | 1 |

| `11101110` | 2 |

| `1111` | 0 |

| `1101110` | 1 |



\## 9. Tools and Technologies



\- Verilog HDL

\- Icarus Verilog

\- GTKWave (for waveform analysis)



\## 10. Repository Structure



```text

1110-non-overlapping-mealy-fsm/

│

├── sequence\_detector.v

├── testbench.v

├── README.md

└── simulation/

```



\---



\*\*Author:\*\* Akasha Withanage



\*\*Project:\*\* Digital Design – Mealy FSM Sequence Detector



