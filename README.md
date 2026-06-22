# 🚦 FPGA-Based Traffic Light Controller

## 📖 Overview

This project implements a **Traffic Light Controller** using **Verilog HDL** and a **Moore Finite State Machine (FSM)**. The controller manages traffic signals at a two-road intersection by automatically switching between Red, Yellow, and Green lights according to predefined timing rules.

The design is verified through **simulation using Icarus Verilog and GTKWave**, making it suitable for students who want to learn FPGA/VLSI design concepts without requiring actual FPGA hardware.

---

## 🎯 Problem Statement

Traffic intersections require reliable and deterministic control systems to ensure smooth traffic flow and road safety.

This project demonstrates how digital hardware can be used to automate traffic signal sequencing through a Finite State Machine (FSM), a fundamental concept used in:

* 🚦 Traffic Control Systems
* 🏭 Industrial Automation
* 🤖 Embedded Controllers
* 🚗 Automotive Electronics
* 🌆 Smart City Infrastructure

---

## ✨ Features

✅ Moore FSM-Based Traffic Signal Control

✅ Timer-Based State Transitions

✅ Clock Divider Implementation

✅ Verilog RTL Design

✅ Functional Verification using Testbench

✅ GTKWave Waveform Analysis

✅ Icarus Verilog Compatible

✅ Synthesizable FPGA-Oriented Design

✅ Beginner-Friendly and Industry-Relevant

---

## 🧠 VLSI Concepts Used

### 🔹 Verilog HDL

Hardware Description Language used to model digital circuits.

### 🔹 Finite State Machine (FSM)

Controls traffic signal sequencing.

### 🔹 Sequential Logic

Stores FSM states and timer values.

### 🔹 Combinational Logic

Calculates next-state transitions and outputs.

### 🔹 Clock Divider

Generates slower timing events from the system clock.

### 🔹 Testbench Verification

Validates functionality before hardware deployment.

### 🔹 Waveform Analysis

Verifies signal behavior using GTKWave.

---

## 🏗️ System Architecture

```text
                  +------------------+
                  |      CLOCK       |
                  +---------+--------+
                            |
                            v
                  +------------------+
                  |  CLOCK DIVIDER   |
                  +---------+--------+
                            |
                            v
                  +------------------+
                  |   TIMER COUNTER  |
                  +---------+--------+
                            |
                            v
                  +------------------+
                  |  FSM CONTROLLER  |
                  +---------+--------+
                            |
                            v
                  +------------------+
                  |   OUTPUT LOGIC   |
                  +---------+--------+
                            |
         ----------------------------------------
         |                                      |
         v                                      v

 +-------------------+               +-------------------+
 | North-South Road  |               | East-West Road    |
 +-------------------+               +-------------------+
```

---

## 🔄 FSM Design

### State S0

🟢 North-South Green

🔴 East-West Red

Duration: 5 Seconds

---

### State S1

🟡 North-South Yellow

🔴 East-West Red

Duration: 2 Seconds

---

### State S2

🔴 North-South Red

🟢 East-West Green

Duration: 5 Seconds

---

### State S3

🔴 North-South Red

🟡 East-West Yellow

Duration: 2 Seconds

---

## 🔁 FSM State Diagram

```text
            +----------------+
            | S0 : NS Green  |
            | EW Red         |
            +-------+--------+
                    |
                    v

            +----------------+
            | S1 : NS Yellow |
            | EW Red         |
            +-------+--------+
                    |
                    v

            +----------------+
            | S2 : EW Green  |
            | NS Red         |
            +-------+--------+
                    |
                    v

            +----------------+
            | S3 : EW Yellow |
            | NS Red         |
            +-------+--------+
                    |
                    +-------> S0
```

---

## 📊 State Transition Table

| Current State | Duration | Next State |
| ------------- | -------- | ---------- |
| S0            | 5 sec    | S1         |
| S1            | 2 sec    | S2         |
| S2            | 5 sec    | S3         |
| S3            | 2 sec    | S0         |

---

## 🚥 Output Encoding

| Signal    | Encoding |
| --------- | -------- |
| 🔴 Red    | 100      |
| 🟡 Yellow | 010      |
| 🟢 Green  | 001      |

---

## 🛠️ Tools Used

| Tool           | Purpose                  |
| -------------- | ------------------------ |
| Verilog HDL    | RTL Design               |
| Icarus Verilog | Compilation & Simulation |
| GTKWave        | Waveform Analysis        |
| Git            | Version Control          |
| GitHub         | Project Hosting          |

---

## 📁 Project Structure

```text
FPGA-Traffic-Light-Controller/
│
├── rtl/
│   ├── clock_divider.v
│   └── traffic_light_controller.v
│
├── tb/
│   └── traffic_light_tb.v
│
├── simulation/
│   ├── waveform.vcd
│   └── simulation_log.txt
│
├── waveforms/
│   ├── full_waveform.png
│   ├── state_transition_waveform.png
│   └── output_waveform.png
│
├── images/
│   ├── architecture_diagram.png
│   ├── fsm_state_diagram.png
│   └── github_repo_preview.png
│
├── docs/
│
├── README.md
│
└── .gitignore
```

---

## ▶️ How to Run Simulation

### Step 1: Clone Repository

```bash
git clone https://github.com/ShrutiBachal/FPGA-Traffic-Light-Controller.git

cd Traffic-Light-Controller
```

---

### Step 2: Compile Design

```bash
iverilog -o traffic_sim.vvp rtl/*.v tb/*.v
```

---

### Step 3: Run Simulation

```bash
vvp traffic_sim.vvp
```

This generates:

```text
simulation/waveform.vcd
```

---

### Step 4: Open GTKWave

```bash
gtkwave simulation/waveform.vcd
```

---

### Step 5: Add Signals

```text
clk
reset

dut.current_state
dut.next_state

dut.timer

ns_red
ns_yellow
ns_green

ew_red
ew_yellow
ew_green
```

---

## 📈 Expected Waveform

The waveform should show the following sequence:

```text
S0 → S1 → S2 → S3 → S0
```

Traffic signal behavior:

```text
North-South

Green
 ↓
Yellow
 ↓
Red
 ↓
Red

---------------------

East-West

Red
 ↓
Red
 ↓
Green
 ↓
Yellow
```

---

## 📸 Screenshots

### 📈 Simulation

![Full Waveform Screenshot](waveforms/full_waveform.png)
![Clock Waveform Screenshot](waveforms/clock_waveform.png)

---

## 📂 Simulation Evidence

### Example Files

```text
waveforms/
│
├── full_waveform.png
├── clock_waveform.png
└── waveform.vcd
```

---

## 🧪 Verification Checklist

| Verification Item     | Status |
| --------------------- | ------ |
| Reset Functionality   | ✅      |
| S0 → S1 Transition    | ✅      |
| S1 → S2 Transition    | ✅      |
| S2 → S3 Transition    | ✅      |
| S3 → S0 Transition    | ✅      |
| Timer Operation       | ✅      |
| Output Verification   | ✅      |
| Waveform Verification | ✅      |

---

## 🚀 Future Improvements

### 🚶 Pedestrian Crossing Signal

Add dedicated pedestrian crossing support.

### 🚑 Emergency Vehicle Priority

Provide signal override for ambulances and emergency vehicles.

### 🚗 Adaptive Traffic Timing

Adjust signal duration based on traffic density.

### 📡 IoT Monitoring

Remote traffic signal monitoring through cloud dashboards.

### 🤖 AI-Based Traffic Optimization

Dynamic signal timing based on traffic prediction.

---

## 🎓 Learning Outcomes

After completing this project, you will understand:

✅ Verilog HDL Programming

✅ Finite State Machine Design

✅ Sequential & Combinational Logic

✅ Clock Divider Design

✅ RTL Development

✅ Functional Verification

✅ GTKWave Debugging

✅ Icarus Verilog Simulation Flow

✅ FPGA Design Methodology

✅ GitHub Project Documentation

---

## ⚠️ Hardware Status

This project was verified through **simulation using Icarus Verilog and GTKWave**.

No FPGA hardware was required.

The RTL design is synthesizable and can be deployed on FPGA boards such as:

* Basys 3
* Nexys A7
* Arty A7

with appropriate constraint files and FPGA implementation steps.

---

## 💼 Industry Applications

🚦 Traffic Control Systems

🏭 Industrial Automation

🤖 Embedded Controllers

🚗 Automotive Electronics

🌆 Smart City Infrastructure

⚙️ FPGA-Based Control Systems

---

## 👩‍💻 Author

**Shruti Bachal**

---
⭐ If you found this project useful, consider giving the repository a star!
