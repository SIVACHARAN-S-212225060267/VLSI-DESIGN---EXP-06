# Ex No: 06 - Design & Implementation of 1-Bit Full Adder Using Synopsys EDA Tools

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and implement a 1-bit Full Adder using Synopsys EDA tools and verify its functionality through transient analysis simulation.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – For CMOS schematic design.
- Synopsys PrimeWave Design Environment – For simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – For circuit simulation and analysis.

### Process Design Kit (PDK)
- CMOS technology library (e.g., 180nm, 45nm node)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**
- Linux-based operating system compatible with the installed Synopsys tools.

## Procedure
### 1. Launch Synopsys Custom Compiler Environment
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and associate it with the appropriate CMOS technology PDK.
3. Create a new schematic cell view for the CMOS circuit design.

### 2. Schematic Design
1. Select the required NMOS and PMOS transistors from the technology library based on the given Boolean expression.
2. Connect the NMOS and PMOS transistors appropriately to implement the required pull-down and pull-up networks.
3. Connect the transistor gate terminals to the corresponding input signals.
4. Connect the supply terminals to VDD and GND, ensuring that the bulk terminals are connected to the appropriate supply potentials.
5. Connect DC voltage sources (VDC) to provide the required supply voltage and pulse voltage sources (VPULSE) to apply the input signals.
6. Connect the output terminal to the common node of the pull-up and pull-down networks.
7. Save the schematic and perform Check and Save to verify the circuit connectivity.

### 3. Simulation
1. Check the schematic for errors and verify the electrical connections.
2. Create a testbench for the CMOS design.
3. Launch Synopsys PrimeWave Design Environment.
4. Select the appropriate simulator, such as PrimeSim HSPICE.
5. Configure transient analysis to study the time-domain response.
6. Set the simulation parameters, including supply voltage, input pulse period, rise time, fall time, and simulation stop time.
7. Run the simulation and verify the simulation results.

### 4. Waveform Analysis
1. Observe the input and output voltage waveforms using the PrimeWave waveform viewer.
2. Verify the circuit operation by comparing the output with the expected truth table.

## Circuit Diagram
<img width="712" height="433" alt="Full adder circuit" src="https://github.com/user-attachments/assets/ac1969f6-b2b5-4394-9dba-d457dfa5ebe9" />

## Truth Table for 1-Bit Full Adder
<img alt="Full adder truth table" src="https://github.com/user-attachments/assets/328fae3c-b83a-4cd6-b394-54323dc59673" />

| A | B | Cin | Sum | Cout |
|:---:|:---:|:---:|:---:|:---:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

Sum = A ⊕ B ⊕ Cin, Cout = AB + BCin + ACin

## Schematic Diagram
### 1. Schematic of 1-Bit Full Adder
<img width="712" height="337" alt="Schematic of full adder" src="https://github.com/user-attachments/assets/3e905133-3777-445a-9e2c-e1cb69b58c72" />

## HSPICE Netlist (equivalent of the schematic)
Also available as [`netlist/full_adder_28t.sp`](netlist/full_adder_28t.sp). The generic level-1 models let it run standalone; in the lab, replace them with the PDK `.lib` include.

```spice
* Ex 06 - 1-bit Full Adder, 28-transistor mirror adder
*   COUT = AB + Cin(A+B)      SUM = ABC + COUT'(A+B+C)
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
va a 0 pulse(0 'supply' 40n 100p 100p 40n 80n)
vb b 0 pulse(0 'supply' 20n 100p 100p 20n 40n)
vc c 0 pulse(0 'supply' 10n 100p 100p 10n 20n)

* ---- carry stage : cb = COUT' ----
mn1 cb a n1 0 nmos1 w=2u l=0.18u
mn2 n1 b 0  0 nmos1 w=2u l=0.18u
mn3 cb c n2 0 nmos1 w=2u l=0.18u
mn4 n2 a 0  0 nmos1 w=2u l=0.18u
mn5 n2 b 0  0 nmos1 w=2u l=0.18u
mp1 cb a p1  vdd pmos1 w=4u l=0.18u
mp2 p1 b vdd vdd pmos1 w=4u l=0.18u
mp3 cb c p2  vdd pmos1 w=4u l=0.18u
mp4 p2 a vdd vdd pmos1 w=4u l=0.18u
mp5 p2 b vdd vdd pmos1 w=4u l=0.18u

* ---- sum stage : sb = SUM' ----
mn6  sb a  n3 0 nmos1 w=3u l=0.18u
mn7  n3 b  n4 0 nmos1 w=3u l=0.18u
mn8  n4 c  0  0 nmos1 w=3u l=0.18u
mn9  sb cb n5 0 nmos1 w=2u l=0.18u
mn10 n5 a  0  0 nmos1 w=2u l=0.18u
mn11 n5 b  0  0 nmos1 w=2u l=0.18u
mn12 n5 c  0  0 nmos1 w=2u l=0.18u
mp6  sb a  p3  vdd pmos1 w=6u l=0.18u
mp7  p3 b  p4  vdd pmos1 w=6u l=0.18u
mp8  p4 c  vdd vdd pmos1 w=6u l=0.18u
mp9  sb cb p5  vdd pmos1 w=4u l=0.18u
mp10 p5 a  vdd vdd pmos1 w=4u l=0.18u
mp11 p5 b  vdd vdd pmos1 w=4u l=0.18u
mp12 p5 c  vdd vdd pmos1 w=4u l=0.18u

* ---- output inverters ----
mps sum  sb vdd vdd pmos1 w=2u l=0.18u
mns sum  sb 0   0   nmos1 w=1u l=0.18u
mpc cout cb vdd vdd pmos1 w=2u l=0.18u
mnc cout cb 0   0   nmos1 w=1u l=0.18u
cls sum  0 10f
clc cout 0 10f

.tran 10p 80n
.probe v(a) v(b) v(c) v(sum) v(cout)
.end
```

## Output
### Transient Analysis Output
<img width="931" height="467" alt="Transient analysis output 1" src="https://github.com/user-attachments/assets/e2d05621-8d77-4425-9354-bac9075b2d43" />

<img width="959" height="452" alt="Transient analysis output 2" src="https://github.com/user-attachments/assets/d8535c76-6abc-496f-88bb-cc7f1c9fce7b" />

### Simulated waveform (cross-check)
![Simulated waveform](images/waveform.png)

*Simulated waveform of this circuit. It was produced by an ngspice cross-check run (netlist, models and full log in [`crosscheck/`](crosscheck/)); the cross-check uses its own device sizes, so absolute delays differ slightly from the HSPICE netlist above, while the logic behaviour is identical.*

<details><summary>Simulation log (functional check)</summary>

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
```
</details>

## Repository Structure
```
.
├── README.md
├── netlist/        HSPICE netlist for the Synopsys flow (full_adder_28t.sp)
├── images/         schematic and waveform images
└── crosscheck/     ngspice cross-check: netlist, models and simulation log
```

## Results
1. Successfully designed the **1-bit Full Adder** schematic using **Synopsys EDA tools**.
2. Performed **transient analysis**, verifying the Sum and Carry outputs against the truth table for all eight input combinations.
3. Observed **correct logic switching behaviour** in response to the input signals.
