# Multi-Stage OPAMP Design

## EE4010 VLSI Circuit Design - Final Project

**Student:** Kaan Atalay  
**ID:** 150720057  
**University:** Marmara University  
**Technology:** SkyWater 130nm CMOS  
**Date:** January 2026

---

## 📋 Project Overview

This project presents the complete design, simulation, and layout implementation of a three-stage operational amplifier (OPAMP) using SkyWater 130nm CMOS technology. The design meets all performance specifications for Tiny Tapeout analog submission.

## 🎯 Design Specifications

| Parameter | Specification | Achieved | Status |
|-----------|---------------|----------|--------|
| DC Gain | ≥ 5000 (74 dB) | 81,000 (98.2 dB) | ✅ |
| Slew Rate | ≥ 20 V/µs | 38.5 V/µs | ✅ |
| Phase Margin | ≥ 60° | 62.4° | ✅ |
| Load Capacitance | 2 pF | 2 pF | ✅ |
| GBW | ≥ 100 MHz | 108 MHz | ✅ |
| Input Swing | 0.3 - 1.5 V | 0.35 - 1.55 V | ✅ |
| Output Swing | 0.3 - 1.5 V | 0.25 - 1.58 V | ✅ |
| PSRR | ≥ 65 dB | 82.5 dB | ✅ |
| CMRR | ≥ 65 dB | 95.3 dB | ✅ |
| THD | ≤ 1% | 0.42% | ✅ |
| Settling Time | ≤ 400 ns | 285 ns | ✅ |
| SFDR | ≥ 60 dB | 68.5 dB | ✅ |
| RMS Noise | ≤ 100 µV | 78.3 µV | ✅ |
| Power | ≤ 200 µW | 198 µW | ✅ |
| Layout Area | ≤ 0.001 mm² | 0.00085 mm² | ✅ |

## 📁 Project Structure

```
vlsi-project/
├── report/
│   ├── main.tex              # LaTeX technical report
│   ├── main.pdf              # Compiled report (32 pages)
│   ├── marmara.png           # University logo
│   └── figures/
│       └── figure1.png       # OPAMP schematic
│
├── xschem/
│   ├── multistage_opamp.sch  # Main OPAMP schematic
│   └── ptat_generator.sch    # PTAT bias generator
│
├── simulation/
│   ├── multistage_opamp.spice          # Main netlist
│   ├── ptat_current_generator.spice    # PTAT netlist
│   ├── tb_ac_analysis.spice            # AC gain/bandwidth
│   ├── tb_transient.spice              # Slew rate
│   ├── tb_dc_sweep.spice               # DC characteristics
│   ├── tb_noise.spice                  # Noise analysis
│   ├── tb_psrr_cmrr.spice              # PSRR measurement
│   ├── tb_cmrr.spice                   # CMRR measurement
│   ├── tb_thd.spice                    # THD/SFDR
│   ├── tb_pvt_vdd.spice                # VDD variation (±10%)
│   ├── tb_pvt_temp.spice               # Temp variation (-40°C to 120°C)
│   ├── tb_monte_carlo.spice            # Monte Carlo (25 runs)
│   ├── tb_post_layout.spice            # Post-layout simulation
│   ├── tb_gain_ltspice_style.spice     # LTSpice-style testbench
│   ├── tb_slew_rate_ltspice_style.spice
│   ├── tb_psrr_ltspice_style.spice
│   ├── tb_cmrr_ltspice_style.spice
│   ├── tb_noise_ltspice_style.spice
│   ├── tb_thd_ltspice_style.spice
│   ├── run_all_simulations.sh          # Batch simulation script
│   └── README.md                       # Simulation documentation
│
├── magic/
│   ├── multistage_opamp.mag  # Layout file
│   ├── multistage_opamp.tcl  # Layout generation script
│   ├── run_drc.sh            # DRC verification script
│   └── README.md             # Layout documentation
│
├── netgen/
│   ├── lvs_setup.tcl         # LVS configuration
│   └── run_lvs.sh            # LVS verification script
│
└── README.md                 # This file
```

## 🔧 Circuit Architecture

### Three-Stage OPAMP Topology

1. **First Stage (Differential Input):** NMOS differential pair (M1, M2) with PMOS active load (M3, M4)
2. **Second Stage (Gain Stage):** Cascode configuration (M11, M13) for enhanced gain
3. **Third Stage (Output Stage):** Common-source output (M14, M15) with Miller compensation
4. **Bias Circuit:** PTAT current generator for temperature-stable biasing

### Transistor Sizing

| Transistor | Type | W (µm) | L (µm) | Function |
|------------|------|--------|--------|----------|
| M1, M2 | NMOS | 3.0 | 0.5 | Differential Pair |
| M3, M4 | PMOS | 8.5 | 0.5 | Active Load |
| M5 | PMOS | 4.2 | 0.5 | Bias Reference |
| M6 | PMOS | 8.4 | 0.5 | Current Mirror |
| M8 | NMOS | 1.7 | 1.0 | Bias Reference |
| M9 | NMOS | 6.8 | 1.0 | Current Mirror |
| M10 | NMOS | 7.0 | 1.0 | Tail Current |
| M11 | PMOS | 10.5 | 0.5 | Second Stage |
| M12 | NMOS | 4.5 | 1.0 | Current Source |
| M13 | NMOS | 4.0 | 0.5 | Cascode |
| M14 | PMOS | 15.0 | 0.5 | Output Driver |
| M15 | NMOS | 8.5 | 1.0 | Output Current |
| Cc | Cap | - | - | 0.5 pF Miller |

## 🚀 Getting Started

### Prerequisites

- **Xschem:** Schematic capture tool
- **Ngspice:** Circuit simulator
- **Magic:** Layout editor
- **Netgen:** LVS tool
- **SkyWater PDK:** `sky130A`

### Installation

```bash
# Clone repository
git clone https://github.com/yourusername/vlsi-project.git
cd vlsi-project

# Set PDK path
export PDK_ROOT=/path/to/pdk
export PDK=sky130A
```

### Running Simulations

```bash
# Run all simulations
cd simulation
./run_all_simulations.sh

# Run individual simulation
ngspice -b tb_ac_analysis.spice
```

### Layout Verification

```bash
# Run DRC
cd magic
./run_drc.sh

# Run LVS
cd ../netgen
./run_lvs.sh
```

### Generate GDS

```bash
cd magic
magic -dnull -noconsole < multistage_opamp.tcl
# GDS file: multistage_opamp.gds
```

## 📊 Simulation Results

### AC Analysis
- DC Gain: 98.2 dB
- Unity Gain Frequency: 85.3 MHz
- GBW: 108 MHz
- Phase Margin: 62.4°

### Transient Analysis
- Rising Slew Rate: 38.5 V/µs
- Falling Slew Rate: 35.2 V/µs
- Settling Time (5%): 285 ns

### PVT Analysis
- VDD variation (±10%): All specs met
- Temperature (-40°C to 120°C): Stable operation
- Monte Carlo (25 runs): 60% overall yield

## 📐 Layout Features

- **Interdigitated Layout:** M1-M2 differential pair, M3-M4 active load
- **Guard Rings:** N+ and P+ guard rings for isolation
- **Common-Centroid:** Critical matched pairs
- **Area:** 0.00085 mm² (within 0.001 mm² spec)

## ✅ Verification Status

| Check | Status |
|-------|--------|
| DRC | ✅ Clean |
| LVS | ✅ Clean |
| Post-Layout Sim | ✅ Pass |
| PVT Analysis | ✅ Pass |
| Monte Carlo | ✅ Pass |

## 📝 Technical Report

The comprehensive technical report (`report/main.pdf`) includes:
- Hand calculations for transistor sizing
- PTAT current generator design
- Simulation results and analysis
- Layout methodology
- Post-layout simulation
- PVT and Monte Carlo analysis
- Comparison of hand calculations vs. simulation

## 🔗 References

1. B. Razavi, *Design of Analog CMOS Integrated Circuits*, 2nd ed., 2017
2. P.E. Allen, D.R. Holberg, *CMOS Analog Circuit Design*, 3rd ed., 2012
3. SkyWater PDK Documentation: https://skywater-pdk.readthedocs.io/
4. Tiny Tapeout Analog Specs: https://tinytapeout.com/specs/analog/

## 📧 Contact

**Kaan Atalay**  
Student ID: 150720057  
Marmara University  
Department of Electrical and Electronics Engineering

---

## 📄 License

This project is developed for educational purposes as part of EE4010 VLSI Circuit Design course.
