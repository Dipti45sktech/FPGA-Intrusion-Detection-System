# 🔐 FPGA-Based Intrusion Detection System using XOR and XNOR Logic

> **Can two of the simplest logic gates protect a house?**
> We built a small alarm on an FPGA to find out.

## 🔗 Quick Links

🎥 **Project Video** - [Watch on YouTube](https://youtu.be/IhCi6EKxVpk?si=D7oNNBbAWEsRud0a) 
📄 **Project Report** - [Open on Google Drive](https://drive.google.com/drive/folders/1GNpRf66WJ_etKDlnk8RSMKnQzYcsTuFi) 

## 🌙 The Story

Imagine a house at night. Everyone is asleep. The house has two weak points: **a door and a window**.
An intruder doesn't force both together. He **tests them one by one**. A normal lock only knows "locked" or "unlocked". It cannot tell when one entry point behaves differently from the other.

That difference is exactly what an **XOR gate** detects. So we built a system around it.

## 💡 What It Does

Two switches represent the **door** and the **window**.

- 🔴 If the two switches **differ**, the **red LED** turns on (and the buzzer, see the note below). This is the intruder pattern.
- 🟢 If the two switches **match**, the **green LED** turns on.

The logic runs as real hardware inside the FPGA, with no program running line by line, so the response is instant.

## ⚙️ How It Works

Switches (0 or 1)  →  FPGA  →  XOR / XNOR logic  →  LEDs and buzzer

1. **Input:** two switches send 0 or 1 to the board.
2. **Processing:** the FPGA routes the signals through the Verilog design.
3. **Logic:** XOR asks "are they different?" and XNOR asks "are they the same?"
4. **Output:** the LEDs react. XOR and XNOR are always opposites, so exactly one LED is on.

### Truth Table

| Switch A (Door) | Switch B (Window) | XOR → Red LED | XNOR → Green LED |

|       0         |         0         |      OFF      |        ON        |
|       0         |         1         |     **ON**    |        OFF       |
|       1         |         0         |     **ON**    |        OFF       |
|       1         |         1         |      OFF      |        ON        |

**Boolean expressions:** `Red LED = A ⊕ B` and `Green LED = ¬(A ⊕ B)`.

> ℹ️ This is a two-condition mismatch detector. When both inputs are 1, they match, so the green LED lights.

## 🧰 Hardware Used

- Vicharak Shrike Lite FPGA board
- 2 × push buttons (door and window switches)
- 1 × red LED and 1 × green LED
- 1 × buzzer
- Current-limiting resistors, [ADD YOUR VALUES]
- Pull-down resistors for the switches, [ADD YOUR VALUES]
- Breadboard and jumper wires

## 🚀 How to Run This Project

1. Clone this repository:
   git clone https://github.com/Dipti45sktech/FPGA-Intrusion-Detection-System.git
   
2. Open `src/main.v` in the Vicharak design tool.
3. Assign the pins in the **I/O**.
4. Run **Synthesis** and **Implementation** (place and route).
5. Generate the **bitstream**.
6. Connect the Shrike Lite board by USB and **program** it.
7. Wire the switches, LEDs, resistors and buzzer as in the circuit diagram.
8. Press the switches and watch the LEDs.

## 📁 Repository Structure

├── README.md
├── src/             Verilog source code
├── constraints/     Pin mapping from the I/O Planner
├── sim/             Simulation waveform and circuit diagram
└── docs/            Hardware photos, report and presentation

## 🔮 Future Scope

- **Multi-input expansion:** more doors and windows.
- **Sequential logic:** remember an intrusion until it is reset.
- **IoT integration:** phone alerts through MQTT or HTTP.
- **ML on FPGA:** smarter detection.

## 👥 Team (Group [06])

- Kumari Dipti Singh | [@Dipti45sktech](https://github.com/Dipti45sktech) |
- Kumar Aditya (Team Leader) | [@KumarAditya05](https://github.com/KumarAditya05) |
- Shidh Gupta | [@shidhgupta](https://github.com/shidhgupta) |
- Ankit Kumar Sahu | [@Ankitsahu12-debug](https://github.com/Ankitsahu12-debug) |

**Faculty Mentors:** Dr. Biswaranjan Swain and Dr. Anindita Chakraborty
**Course:** CSE2596, FPGA Programming for IoT
**Institution:** ITER, Siksha 'O' Anusandhan (Deemed to be University)
