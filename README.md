# 🚨 Theft Detection System using Verilog (FPGA)

## 📌 Overview  
This project implements a Theft Detection System using Verilog HDL on FPGA.  
The system monitors line current and load current, detects abnormal differences, and raises a theft flag when suspicious activity is identified.

---

## 🎯 Objective  
- Detect unauthorized power usage (electricity theft)  
- Compare real-time line current vs load current  
- Trigger an alert signal when mismatch exceeds threshold  

---

## ⚙️ Technology Stack  
- Hardware Description Language: Verilog  
- Design Tool: Xilinx Vivado 2020.1  
- Target Device: FPGA (Artix-7 / xc7a35tcpg236-1)  
- Simulation: Behavioral Simulation  

---

## 🧩 System Architecture  

### Inputs
- clk → Clock signal  
- rst → Reset signal  
- line_current[7:0] → Current from supply line  
- load_current[7:0] → Current consumed by load  

### Outputs
- theft_flag → Indicates theft detection (1 = Theft)  
- state[1:0] → FSM state  

---

## 🧠 Working Principle  

1. The system calculates:
   diff = line_current - load_current

2. If the difference exceeds a threshold → Theft detected  

3. FSM controls system states:
   - Idle  
   - Monitoring  
   - Normal  
   - Theft  

4. Output:
   theft_flag = 1 when abnormal condition detected  

---

## 🔁 FSM Design  

| State | Description |
|------|------------|
| 00 | Idle / Reset |
| 01 | Monitoring |
| 10 | Normal Operation |
| 11 | Theft Detected |

---

## 🖼️ Design Snapshots  

### RTL Schematic  
![RTL Schematic](rtl schematic.png)

### Implemented Design (Chip View)  
![Chip View](chip view.png)

### Simulation Waveforms  

#### Case 1: Normal Condition  
![Waveform 1](waveform1.png)

#### Case 2: State Transitions  
![Waveform 2](waveform2.png)

#### Case 3: Theft Detection  
![Waveform 3](waveform3.png)

---

## 📊 Simulation Analysis  

- When line_current ≈ load_current  
  → Normal State  
  → theft_flag = 0  

- When line_current >> load_current  
  → Theft State  
  → theft_flag = 1  

- FSM transitions verified in waveform  

---

## 📁 Project Structure  

theft_detection_project/  
│── theft_detection.v  
│── tb_theft_detection.v  
│── constraints.xdc  
│── rtl schematic.png  
│── chip view.png  
│── waveform1.png  
│── waveform2.png  
│── waveform3.png  

---

## ▶️ How to Run  

1. Open Vivado 2020.1  
2. Create new project  
3. Add source files  
4. Run Synthesis  
5. Run Implementation  
6. Run Simulation  
7. Observe outputs  

---

## 🚀 Key Features  

- Real-time current comparison  
- FSM-based design  
- Low hardware complexity  
- Easy to extend  

---

## 📌 Future Enhancements  

- IoT-based alert system  
- Auto threshold detection  
- Power optimization  
- Data logging  

---

## 👨‍💻 Author  

Narasimha Lakkimsetty
B.Tech ECE  

---

## ⭐ Support  

If you like this project, give it a star ⭐ on GitHub!
