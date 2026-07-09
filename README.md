# 🚀 Parameterized Synchronous FIFO in Verilog

![Language](https://img.shields.io/badge/Language-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-AMD%20Vivado-green)
![Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-MIT-yellow)

A fully parameterized **Synchronous First-In-First-Out (FIFO)** memory implemented in **Verilog HDL** with a comprehensive verification testbench developed and simulated using **AMD Vivado XSim**.

The project demonstrates RTL design, parameterization, circular buffer implementation, occupancy tracking, pointer management, and functional verification of a synchronous FIFO.

---

# 📸 Complete Simulation Waveform

![Complete Simulation Waveform](simulation/complete_waveform.png)

The waveform demonstrates the complete verification sequence, including reset, basic FIFO operations, boundary conditions, overflow, underflow, simultaneous read/write operations, and stress testing.

---

# ⭐ Repository Highlights

- ✅ Fully Parameterized FIFO Design
- ✅ Synchronous Read & Write Operations
- ✅ Circular Buffer Architecture
- ✅ Automatic Pointer Wrap-around
- ✅ Occupancy Counter Based Status Flags
- ✅ Overflow & Underflow Protection
- ✅ Simultaneous Read & Write Support
- ✅ Comprehensive Verification Testbench
- ✅ Clean Repository Structure

---

# 📂 Project Structure

```text
fifo-verilog/
│
├── rtl/
│   └── fifo.v
│
├── tb/
│   └── fifo_tb.v
│
├── simulation/
│   ├── complete_waveform.png
│   ├── simulation_results.txt
│   └── fifo_waveform.wcfg
│
├── README.md
├── LICENSE
└── .gitignore
```

---

# ⚙️ FIFO Specifications

| Parameter | Description | Default Value |
|-----------|-------------|---------------|
| WIDTH | Width of each FIFO memory location | 8 Bits |
| DEPTH | Number of FIFO memory locations | 16 |

---

# 🔌 FIFO Interface

| Port | Direction | Description |
|------|-----------|-------------|
| clk | Input | System Clock |
| rst_n | Input | Active-Low Reset |
| write_en | Input | Write Enable |
| read_en | Input | Read Enable |
| data_in | Input | Data Input |
| data_out | Output | Data Output |
| full | Output | FIFO Full Flag |
| empty | Output | FIFO Empty Flag |

---

# 🏛 RTL Architecture

The FIFO consists of the following hardware blocks:

- Memory Array
- Write Pointer
- Read Pointer
- Occupancy Counter
- Full Flag Logic
- Empty Flag Logic

The design implements a **Circular Buffer Architecture**, where both pointers automatically wrap around after reaching the final memory location.

The **Occupancy Counter** is responsible for generating the `full` and `empty` status flags.

---

# ✔ Verification Results

The FIFO has been verified using the following functional test cases.

| Test Case | Description | Result |
|------------|-------------|--------|
| Reset Verification | Active-Low Reset Functionality | ✅ PASS |
| Single Write | Verify Single Data Write | ✅ PASS |
| Single Read | Verify Single Data Read | ✅ PASS |
| Fill FIFO | Fill Entire FIFO | ✅ PASS |
| Overflow Protection | Ignore Write When FIFO is Full | ✅ PASS |
| Empty FIFO | Read All FIFO Contents | ✅ PASS |
| Underflow Protection | Ignore Read When FIFO is Empty | ✅ PASS |
| Simultaneous Read & Write | Read and Write in Same Clock Cycle | ✅ PASS |
| Mixed Read/Write Stress Test | Continuous FIFO Transactions | ✅ PASS |

---

# 📈 Simulation Summary

The simulation successfully verifies:

- FIFO Reset
- Write Operation
- Read Operation
- Write Pointer Increment
- Read Pointer Increment
- Pointer Wrap-around
- Occupancy Counter Updates
- Full Flag Assertion
- Empty Flag Assertion
- Overflow Handling
- Underflow Handling
- Simultaneous Read & Write
- Continuous Read/Write Stress Testing

Simulation logs can be found inside:

```text
simulation/simulation_results.txt
```

---

# 🛠 Tools Used

- Verilog HDL
- AMD Vivado Design Suite (XSim)
- Git
- GitHub

---

# 📊 Project Summary

| Item | Value |
|------|-------|
| Language | Verilog HDL |
| Simulator | AMD Vivado XSim |
| FIFO Type | Synchronous FIFO |
| Data Width | Parameterized |
| FIFO Depth | Parameterized |
| Verification | Functional Testbench |

---

# 🎯 Learning Outcomes

This project helped reinforce the following RTL design and verification concepts:

- Parameterized Verilog Design
- Register Transfer Level (RTL) Design
- Circular Buffer Architecture
- Pointer Management
- Occupancy Counter Design
- Synchronous Digital Design
- Functional Verification
- Testbench Development
- Simulation Debugging
- Corner Case Verification

---

# 🚀 Future Improvements

Planned enhancements for future versions include:

- Refactor the testbench using reusable Verilog tasks
- Develop a self-checking testbench
- Add randomized verification
- Add SystemVerilog Assertions (SVA)
- Extend the design to an Asynchronous FIFO

---

# 👨‍💻 Author

**Piyush Priyaranjan**

Electronics & Telecommunication Engineering

GitHub: *Add your GitHub profile link here.*

---

# 📄 License

This project is licensed under the **MIT License**.

Feel free to use, modify, and distribute this project with proper attribution.