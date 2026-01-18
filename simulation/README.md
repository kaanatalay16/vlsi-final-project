# Simulation Test Benches

## Overview

This directory contains Ngspice simulation test benches for the Multi-Stage OPAMP design. The test benches are adapted from the LTSpice examples provided by the instructor.

## Test Bench Files

### Original Test Benches (Standard Format)

| File                   | Description                 | Key Analysis                |
| ---------------------- | --------------------------- | --------------------------- |
| `tb_ac_analysis.spice` | AC frequency response       | Gain, GBW, Phase Margin     |
| `tb_dc_sweep.spice`    | DC transfer characteristics | ICMR, Output Swing          |
| `tb_transient.spice`   | Transient response          | Slew Rate, Settling Time    |
| `tb_noise.spice`       | Noise analysis              | Input-referred noise        |
| `tb_psrr_cmrr.spice`   | Power supply rejection      | PSRR                        |
| `tb_cmrr.spice`        | Common-mode rejection       | CMRR                        |
| `tb_thd.spice`         | Harmonic distortion         | THD, SFDR                   |
| `tb_pvt_vdd.spice`     | Voltage variation           | ±10% VDD                    |
| `tb_pvt_temp.spice`    | Temperature variation       | -40°C to 120°C              |
| `tb_monte_carlo.spice` | Statistical analysis        | Process/mismatch variations |
| `tb_post_layout.spice` | Post-layout simulation      | Parasitic extraction        |

### LTSpice-Style Test Benches (Based on Instructor Examples)

These test benches are directly adapted from the LTSpice examples provided in `Opamp_test_benches_examples/`:

| File                               | Based On                        | Description           |
| ---------------------------------- | ------------------------------- | --------------------- |
| `tb_gain_ltspice_style.spice`      | `two_stage_opamp_gain.asc`      | AC gain analysis      |
| `tb_slew_rate_ltspice_style.spice` | `two_stage_opamp_slew_rate.asc` | Slew rate measurement |
| `tb_psrr_ltspice_style.spice`      | `two_stage_opamp_psrr.asc`      | PSRR analysis         |
| `tb_cmrr_ltspice_style.spice`      | `two_stage_opamp_cmrr.asc`      | CMRR analysis         |
| `tb_noise_ltspice_style.spice`     | `two_stage_opamp_noise.asc`     | Noise analysis        |
| `tb_thd_ltspice_style.spice`       | `two_stage_opamp_THD.asc`       | THD analysis          |

## LTSpice to Ngspice Adaptation

### Supply Voltage Conversion

| LTSpice             | Ngspice (SkyWater 130nm)  |
| ------------------- | ------------------------- |
| VDD = +0.9V         | VDD = 1.8V                |
| VSS = -0.9V         | VSS = 0V                  |
| Signal swing: ±0.6V | Signal swing: 0.3V - 1.5V |

### Technology Library

- **LTSpice:** `classprocess.lib` (generic 0.18µm process)
- **Ngspice:** `sky130.lib.spice` (SkyWater 130nm PDK)

### Transistor Models

| LTSpice  | Ngspice                   |
| -------- | ------------------------- |
| `NMOS.4` | `sky130_fd_pr__nfet_01v8` |
| `PMOS.4` | `sky130_fd_pr__pfet_01v8` |

### Key Simulation Commands

#### AC Analysis (Gain, GBW, Phase Margin)

```spice
.ac dec 1000 1 1G
```

#### Slew Rate (Pulse Response)

```spice
* LTSpice: PULSE(-0.6 0.6 100n 1p 1p 5u 10u)
* Ngspice: PULSE(0.3 1.5 100n 1n 1n 5u 10u)
.tran 10n 20u
```

#### Noise Analysis

```spice
* LTSpice: .noise V(out) V4 dec 1000 1 100k
* Ngspice:
.noise v(out) Vin dec 1000 1 100Meg
```

#### THD Analysis

```spice
* LTSpice: SINE(0 0.6 1k), .four 1k V(out)
* Ngspice: SINE(0.9 0.3 1k)
.tran 1u 5m
fourier 1k v(out)
```

#### PSRR Analysis

```spice
V3 vdd 0 dc 1.8 ac 0.5
V2 vss 0 dc 0 ac -0.5
.ac dec 1000 1 1G
```

#### CMRR Analysis

```spice
V4 vcm 0 dc 0.9 ac 1
* Both inputs tied together
.ac dec 1000 1 1G
```

## Running Simulations

### Run All Simulations

```bash
./run_all_simulations.sh
```

### Run Individual Test Bench

```bash
ngspice -b tb_gain_ltspice_style.spice
```

### Interactive Mode

```bash
ngspice
source tb_gain_ltspice_style.spice
```

## Reference: LTSpice Example Files

The following LTSpice files were provided by the instructor in `Opamp_test_benches_examples/`:

| File                              | Purpose                 |
| --------------------------------- | ----------------------- |
| `two_stage_opamp.asc`             | Main OPAMP schematic    |
| `two_stage_opamp_gain.asc`        | AC gain/bandwidth test  |
| `two_stage_opamp_slew_rate.asc`   | Slew rate test          |
| `two_stage_opamp_psrr.asc`        | PSRR test               |
| `two_stage_opamp_cmrr.asc`        | CMRR test               |
| `two_stage_opamp_noise.asc`       | Noise test              |
| `two_stage_opamp_THD.asc`         | THD/harmonic test       |
| `two_stage_opamp_dc_analysis.asc` | DC sweep                |
| `two_stage_opamp_dc_offset.asc`   | Offset measurement      |
| `classprocess.lib`                | Generic process library |
| `CMOSN3_K.asc/.asy`               | NMOS symbol             |
| `CMOSP3_K.asc/.asy`               | PMOS symbol             |

## Expected Results

### Target Specifications

| Parameter    | Specification  |
| ------------ | -------------- |
| DC Gain      | ≥ 5000 (74 dB) |
| Slew Rate    | ≥ 20 V/µs      |
| Phase Margin | ≥ 60°          |
| GBW          | ≥ 100 MHz      |
| PSRR         | ≥ 65 dB        |
| CMRR         | ≥ 65 dB        |
| THD          | ≤ 1%           |
| RMS Noise    | ≤ 100 µV       |
| Power        | ≤ 200 µW       |
