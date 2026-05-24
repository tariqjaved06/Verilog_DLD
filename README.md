# Verilog DLD 🔌

A collection of Verilog HDL modules written and simulated during my Digital Logic Design (EEE241) course at COMSATS University Islamabad. Covers combinational circuits, sequential circuits, finite state machines, and a complete Tally Counter project — all simulated in ModelSim 10.6d.

---

## 📂 Repository Structure

```
Verilog_DLD/
│
├── Combinational Circuits/
│   ├── 4x2_priorityencoder.v
│   ├── tb_4x2_priority_encoder.v
│   ├── bcd7seg_bitwise.v
│   ├── tb_bcd7seg_bitwise.v
│   ├── bcd7seg_conditional.v
│   ├── tb_bcd7seg_Conditional.v
│   ├── full_Adder.v
│   ├── tb_full_Adder.v
│   ├── HA.v
│   └── tb_ha.v
│
├── Sequential Circuits/
│   ├── counter_2bit.v
│   ├── tb_counter_2bit.v
│   ├── pulse_counter.v
│   ├── tb_pulse_counter.v
│   ├── Mod_999_Counter.v
│   ├── tb_Mod_999_Counter.v
│   ├── mod_m_counter.v
│   ├── tb_mod_counter.v
│   ├── cntrl_buffer.v
│   ├── tb_cntrl_buffer.v
│   ├── level_pulse_conv.v
│   ├── sw_debounce.v
│   ├── synchronizer.v
│   ├── Start_FSM.v
│   ├── tb_Start_FSM.v
│   └── bin2bcd_10bits.v
│
└── Tally Counter Project/
    ├── top_disp_sel.v
    ├── Push_counter.v
    ├── Circuit flow.png
    ├── FSM.png
    ├── 2bit counter.png
    ├── pulse counter.drawio.png
    ├── mod999.drawio.png
    ├── level_pulse.png
    ├── debouncer.png
    ├── Control_buffer.png
    ├── top_button.png
    ├── top_disp.png
    └── Tally_Counter_Report.docx
```

---

## 🔧 Combinational Circuits

| Module | Description |
|--------|-------------|
| 4x2 Priority Encoder | Encodes 4 inputs to 2-bit priority output |
| BCD to 7-Segment (Bitwise) | Drives 7-seg display using bitwise logic |
| BCD to 7-Segment (Conditional) | Drives 7-seg display using conditional assign |
| Full Adder | 1-bit full adder with carry in/out |
| Half Adder | 1-bit half adder |

---

## ⏱️ Sequential Circuits

| Module | Description |
|--------|-------------|
| 2-bit Counter | Synchronous 2-bit up counter |
| Pulse Counter | Counts incoming pulses |
| MOD-999 Counter | Counts from 0 to 999 and resets |
| MOD-M Counter | Parameterized modulo counter |
| Control Buffer | Buffered control signal handler |
| Level Pulse Converter | Converts level signal to pulse |
| Switch Debouncer | Removes switch bounce noise |
| Synchronizer | Synchronizes async input to clock domain |
| Start FSM | Finite State Machine for start sequence |
| BIN to BCD (10-bit) | Binary to BCD conversion for display |

---

## 🏆 Tally Counter Project

A complete digital tally counter system built using modular Verilog design and simulated end-to-end in ModelSim.

**Features:**
- Push button input with debouncing
- MOD-999 counting logic
- BCD conversion for 7-segment display
- FSM-based control flow
- Full SMD framework documentation

**Includes:**
- All Verilog source modules
- State machine & circuit flow diagrams
- DrawIO schematics
- Full lab report (`Tally_Counter_Report.docx`)

---

## 🛠️ Tools Used

![Verilog](https://img.shields.io/badge/Verilog-HDL-blue?style=for-the-badge)
![ModelSim](https://img.shields.io/badge/ModelSim-10.6d-orange?style=for-the-badge)
![Xilinx](https://img.shields.io/badge/Xilinx-ISE-red?style=for-the-badge)

---

## ⚙️ How to Simulate in ModelSim

```tcl
# Compile the module and testbench
vlog module_name.v tb_module_name.v

# Start simulation (always use -novopt)
vsim -novopt tb_module_name

# Add all signals to wave window
add wave -r /*

# Run simulation
run -all
```

> **Note:** Always use `vsim -novopt` to avoid optimization warnings in ModelSim 10.6d.

---

## 🙋‍♂️ About Me

- 🎓 BS Electronics & Computing — COMSATS University Islamabad
- 💻 Learning: JavaScript → React → Full Stack
- 🔌 Hardware: Verilog, FPGA, BJT/JFET, MATLAB Signal Processing
- 📷 Night & Aesthetic Photographer [@saimx06](https://instagram.com/saimx06)
- 🔗 GitHub: [tariqjaved06](https://github.com/tariqjaved06)

---

> *"Hardware is what makes a software developer dangerous."*# Verilog DLD 🔌

A collection of Verilog HDL modules written and simulated during my Digital Logic Design (EEE241) course at COMSATS University Islamabad. Covers combinational circuits, sequential circuits, finite state machines, and a complete Tally Counter project — all simulated in ModelSim 10.6d.

---

## 📂 Repository Structure

```
Verilog_DLD/
│
├── Combinational Circuits/
│   ├── 4x2_priorityencoder.v
│   ├── tb_4x2_priority_encoder.v
│   ├── bcd7seg_bitwise.v
│   ├── tb_bcd7seg_bitwise.v
│   ├── bcd7seg_conditional.v
│   ├── tb_bcd7seg_Conditional.v
│   ├── full_Adder.v
│   ├── tb_full_Adder.v
│   ├── HA.v
│   └── tb_ha.v
│
├── Sequential Circuits/
│   ├── counter_2bit.v
│   ├── tb_counter_2bit.v
│   ├── pulse_counter.v
│   ├── tb_pulse_counter.v
│   ├── Mod_999_Counter.v
│   ├── tb_Mod_999_Counter.v
│   ├── mod_m_counter.v
│   ├── tb_mod_counter.v
│   ├── cntrl_buffer.v
│   ├── tb_cntrl_buffer.v
│   ├── level_pulse_conv.v
│   ├── sw_debounce.v
│   ├── synchronizer.v
│   ├── Start_FSM.v
│   ├── tb_Start_FSM.v
│   └── bin2bcd_10bits.v
│
└── Tally Counter Project/
    ├── top_disp_sel.v
    ├── Push_counter.v
    ├── Circuit flow.png
    ├── FSM.png
    ├── 2bit counter.png
    ├── pulse counter.drawio.png
    ├── mod999.drawio.png
    ├── level_pulse.png
    ├── debouncer.png
    ├── Control_buffer.png
    ├── top_button.png
    ├── top_disp.png
    └── Tally_Counter_Report.docx
```

---

## 🔧 Combinational Circuits

| Module | Description |
|--------|-------------|
| 4x2 Priority Encoder | Encodes 4 inputs to 2-bit priority output |
| BCD to 7-Segment (Bitwise) | Drives 7-seg display using bitwise logic |
| BCD to 7-Segment (Conditional) | Drives 7-seg display using conditional assign |
| Full Adder | 1-bit full adder with carry in/out |
| Half Adder | 1-bit half adder |

---

## ⏱️ Sequential Circuits

| Module | Description |
|--------|-------------|
| 2-bit Counter | Synchronous 2-bit up counter |
| Pulse Counter | Counts incoming pulses |
| MOD-999 Counter | Counts from 0 to 999 and resets |
| MOD-M Counter | Parameterized modulo counter |
| Control Buffer | Buffered control signal handler |
| Level Pulse Converter | Converts level signal to pulse |
| Switch Debouncer | Removes switch bounce noise |
| Synchronizer | Synchronizes async input to clock domain |
| Start FSM | Finite State Machine for start sequence |
| BIN to BCD (10-bit) | Binary to BCD conversion for display |

---

## 🏆 Tally Counter Project

A complete digital tally counter system built using modular Verilog design and simulated end-to-end in ModelSim.

**Features:**
- Push button input with debouncing
- MOD-999 counting logic
- BCD conversion for 7-segment display
- FSM-based control flow
- Full SMD framework documentation

**Includes:**
- All Verilog source modules
- State machine & circuit flow diagrams
- DrawIO schematics
- Full lab report (`Tally_Counter_Report.docx`)

---

## 🛠️ Tools Used

![Verilog](https://img.shields.io/badge/Verilog-HDL-blue?style=for-the-badge)
![ModelSim](https://img.shields.io/badge/ModelSim-10.6d-orange?style=for-the-badge)
![Xilinx](https://img.shields.io/badge/Xilinx-ISE-red?style=for-the-badge)

---

## ⚙️ How to Simulate in ModelSim

```tcl
# Compile the module and testbench
vlog module_name.v tb_module_name.v

# Start simulation (always use -novopt)
vsim -novopt tb_module_name

# Add all signals to wave window
add wave -r /*

# Run simulation
run -all
```

> **Note:** Always use `vsim -novopt` to avoid optimization warnings in ModelSim 10.6d.

---

## 🙋‍♂️ About Me

- 🎓 BS Electronics & Computing — COMSATS University Islamabad
- 💻 Learning: JavaScript → React → Full Stack
- 🔌 Hardware: Verilog, FPGA, BJT/JFET, MATLAB Signal Processing
- 📷 Night & Aesthetic Photographer [@saimx06](https://instagram.com/saimx06)
- 🔗 GitHub: [tariqjaved06](https://github.com/tariqjaved06)

---

> *"Hardware is what makes a software developer dangerous."*
