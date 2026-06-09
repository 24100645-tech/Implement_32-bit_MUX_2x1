# Verilog-MUX-32bit-2x1
## LAB2: Implement 32-bit MUX 2x1
### Introduction
This repository contains the RTL design and testbench for LAB2. The project was simulated and verified using EDA Playground.
### Tasks
1. Use structural model to write Verilog code for 32-bit MUX 2x1.
2. Use behavior model to write Verilog code for 32-bit MUX 2x1.
3. Use the provided testbench to simulate and check that two designs are equivalent.

### Exit Criteria
The lab is considered done when there is no message "Test Failed" in the simulation log file.

### Files Included
* `MUX32_2x1_ARCH_MODEL.sv`: Contains the Verilog code for the 32-bit MUX 2x1 using structural modeling.
* `MUX32_2x1_BEH_MODEL.sv`: Contains the Verilog code for the 32-bit MUX 2x1 using behavioral modeling.
* `design.sv`: Top-level design file.
* `testbench.sv`: Contains the testbench to simulate and compare the two designs.

### Simulation Waveform
Below is the simulation result from EPWave, verifying that the implementation is correct:
![Waveform](waveform.png)
