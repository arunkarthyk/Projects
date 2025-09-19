# VHDL Projects

This repository contains a collection of VHDL programs I have written for practice and learning.  
Each project includes the main design and a testbench for simulation.

---

## 📂 Projects

- ✅ **Decoder**  
  A simple binary-to-N decoder implementation. Includes a testbench for validation.

- ✅ **Down Counter**  
  A synchronous down counter with reset functionality. Verified using simulation testbench.

- ✅ **Moving Light**  
  LED moving light pattern generator, often used as a basic FPGA demo project.

- ✅ **Palindrome Detection**  
  Checks if a given binary sequence is a palindrome. Includes a testbench with example sequences.

---

## ⚙️ Tools Used
- **GHDL** - Open-source VHDL simulator  
- **GTKWave** - Waveform viewer  

---

## 🚀 How to Run (with GHDL + GTKWave)
1. Compile the design and testbench:
   ```bash
   ghdl -a design.vhd
   ghdl -a tb_design.vhd
