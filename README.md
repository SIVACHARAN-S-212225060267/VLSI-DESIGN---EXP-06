# VLSI-DESIGN-EXP-06

# Ex No: 06 - Design and Implementation of a 1-Bit Full Adder using Synopsys EDA Tools

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and implement a 1-bit CMOS full adder (mirror adder) using Synopsys EDA tools and verify its functionality through transient analysis.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – CMOS schematic design.
- Synopsys PrimeWave Design Environment – simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – circuit simulation.

### Process Design Kit (PDK)
- CMOS technology library (e.g. 180 nm / 45 nm node).

### Computer System
- Minimum **4 GB RAM**, multi-core processor, Linux OS compatible with the Synopsys tools.

### Cross-check used for the results in this repository
- `ngspice-42` with the generic 180 nm Level-1 models in `models.inc` (VDD = 1.8 V). The netlist is plain SPICE, so it can be run unchanged in PrimeSim HSPICE after pointing `.include` to the PDK models.

## Circuit description
Mirror adder: CoB = ((A·B) + Cin·(A+B))', SB = (A·B·Cin + CoB·(A+B+Cin))', then COUT = CoB' and SUM = SB' (two output inverters). 28 transistors in total; the pull-up network has the same topology as the pull-down network (mirror).

## Truth table
| A | B | Cin | SUM | COUT |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Procedure

### 1. Launch Synopsys Custom Compiler
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and attach the CMOS technology PDK.
3. Create a new schematic cell view for the design.

### 2. Schematic design
1. Build the carry stage: NMOS (A series B) ∥ (Cin series (A ∥ B)) with an identical PMOS network to VDD; output node `CoB`.
2. Build the sum stage: NMOS (A–B–Cin series) ∥ (CoB series (A ∥ B ∥ Cin)) with an identical PMOS network; output node `SB`.
3. Add an inverter on `CoB` (→ COUT) and on `SB` (→ SUM).
4. Bulk of PMOS to VDD, bulk of NMOS to GND; add VDC and three VPULSE sources (A, B, Cin) and load capacitors.

### 3. Simulation
1. Check and save the schematic; verify the electrical connections.
2. Create a testbench (VDC supply + VPULSE sources, load capacitor on the output).
3. Launch PrimeWave Design Environment and select PrimeSim HSPICE.
4. Configure **transient analysis** (stop time, rise/fall time, pulse width and period as in the netlist).
5. Run the simulation and view the waveforms.

### 4. Command used for the cross-check
```
ngspice -b -o sim.log adder1bit.sp
```

## Files
| File | Description |
|---|---|
| `adder1bit.sp` | SPICE netlist / testbench of the circuit |
| `models.inc` | generic 180 nm MOS models |
| `simulation_output.txt` | simulation report (same as below) |

## Circuit Diagram and Synopsys Custom Compiler Screenshots

### Circuit Diagram
<img width="712" height="433" alt="Circuit Diagram" src="https://github.com/user-attachments/assets/ac1969f6-b2b5-4394-9dba-d457dfa5ebe9" />

### Truth Table
![Truth Table](https://github.com/user-attachments/assets/328fae3c-b83a-4cd6-b394-54323dc59673)

### Schematic of 1-Bit Full Adder
<img width="712" height="337" alt="Schematic" src="https://github.com/user-attachments/assets/3e905133-3777-445a-9e2c-e1cb69b58c72" />

### Transient Analysis Output (Synopsys)
<img width="931" height="467" alt="Transient Output 1" src="https://github.com/user-attachments/assets/e2d05621-8d77-4425-9354-bac9075b2d43" />

<img width="959" height="452" alt="Transient Output 2" src="https://github.com/user-attachments/assets/d8535c76-6abc-496f-88bb-cc7f1c9fce7b" />

## Output (transient analysis)
```
Ex 06 - 1-bit CMOS mirror Full Adder
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V)

    A |     B |   Cin | SUM(V) | COUT(V) | SUM(exp) | COUT(exp) | result
------------------------------------------------------------------------
    0 |     0 |     0 |    0.000 |    0.000 |        0 |        0 | PASS
    0 |     0 |     1 |    1.800 |    0.000 |        1 |        0 | PASS
    0 |     1 |     0 |    1.800 |    0.000 |        1 |        0 | PASS
    0 |     1 |     1 |    0.000 |    1.800 |        0 |        1 | PASS
    1 |     0 |     0 |    1.800 |    0.000 |        1 |        0 | PASS
    1 |     0 |     1 |    0.000 |    1.800 |        0 |        1 | PASS
    1 |     1 |     0 |    0.000 |    1.800 |        0 |        1 | PASS
    1 |     1 |     1 |    1.800 |    1.800 |        1 |        1 | PASS

Functional check: 8/8 input combinations PASS

Digital waveform (1 ns per character, ▔ = logic 1, ▁ = logic 0)
    A ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
    B ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
  Cin ▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔
  SUM ▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔
 COUT ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
```

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`simulation_output.txt`, ngspice).*

## Results
1. The 1-bit full adder was designed using Synopsys EDA tools.
2. SUM = A ⊕ B ⊕ Cin and COUT = AB + Cin(A+B) were verified for all 8 input combinations (8/8 PASS).
