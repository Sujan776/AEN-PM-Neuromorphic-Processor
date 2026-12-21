# AEN-PM – Adaptive Event-Driven Neuromorphic Processor for Predictive Maintenance

<p align="center">
  <strong>A Neuromorphic ASIC Architecture for Intelligent Industrial Condition Monitoring</strong>
</p>

## 📌 Project Overview

AEN-PM (Adaptive Event-Driven Neuromorphic Processor for Predictive Maintenance) is a hardware-oriented neuromorphic processing architecture designed for intelligent industrial monitoring and anomaly detection.

The system uses **Adaptive Leaky Integrate-and-Fire (LIF) neurons** to process multiple sensor channels and classify abnormal operating conditions through event-driven spike aggregation.

The architecture monitors four input channels:

- Vibration
- Temperature
- Pressure
- Acoustic signals

It classifies system conditions into three levels: **NORMAL, WARNING, and CRITICAL**.

## 🏗️ Architecture

The processor consists of four independent adaptive LIF neuron channels connected to a central spike aggregation and anomaly classification unit.

### Processing Flow

1. Sensor input acquisition
2. Membrane potential integration
3. Leakage and adaptive threshold adjustment
4. Spike generation
5. Multi-neuron event aggregation
6. Anomaly classification

## ⚙️ Key Features

- Four-channel neuromorphic processing architecture.
- Adaptive LIF neuron implementation in Verilog HDL.
- Membrane potential integration and leakage.
- Adaptive threshold increment and recovery.
- Eight-cycle event observation window.
- Three-level anomaly classification.
- RTL simulation and ASIC physical design implementation.

## 🧰 Technology Stack

| Technology | Application |
|---|---|
| Verilog HDL | RTL design |
| Yosys | Logic synthesis |
| OpenROAD | ASIC physical design |
| SKY130HD | Standard-cell platform |
| GDSII | Final layout output |
| RTL Simulation | Functional verification |

## 🧪 Functional Simulation Results

| Test Scenario | Observed Result |
|---|---|
| Normal sensor inputs | NORMAL |
| Vibration input | NORMAL |
| Temperature input | NORMAL |
| Pressure + Acoustic inputs | WARNING |
| All four sensor inputs | CRITICAL |

## 📊 Physical Design Results

| Parameter | Result |
|---|---:|
| Minimum clock period | 5.04 ns |
| Reported maximum frequency | 198.60 MHz |
| Reported worst slack | +3.67 ns |
| Setup violations | 0 |
| Hold violations | 0 |
| Antenna violations reported | 0 |
| Final GDSII size | Approximately 2.7 MB |

*Timing results are from the final OpenROAD implementation report. The reported frequency is an implementation estimate, not a measured silicon operating frequency.*

## 📁 Repository Structure

```text
AEN-PM-Neuromorphic-Processor/
│
├── rtl/
│   ├── design.v
│   └── neuromorphic_core.v
│
├── constraints/
│   ├── config.mk
│   └── constraint.sdc
│
├── reports/
│   ├── synth_stat.txt
│   ├── 6_finish.rpt
│   ├── 5_route_drc.rpt
│   ├── 5_1_grt.log
│   └── 5_2_route.log
│
└── results/
    └── 6_final.gds
```

## 🚀 Implementation Status

The RTL-to-GDSII implementation flow was completed using the OpenROAD flow and SKY130HD platform.

The final GDSII layout was successfully generated.

Independent foundry-qualified DRC/LVS sign-off, fabrication, and silicon-level hardware validation remain future work.

## 🔮 Future Scope

- Real-time industrial sensor interfacing.
- Evaluation using real-world predictive maintenance datasets.
- Power and area optimization.
- Hardware prototyping and validation.
- Scalable neuromorphic processing architectures.

## 👨‍💻 Author

**Sri Sujan VM**

Electronics and Communication Engineering  
Interests: VLSI | Embedded Systems | FPGA | AI & Robotics

---

⭐ If you find this project interesting, feel free to explore the repository and share your feedback.
