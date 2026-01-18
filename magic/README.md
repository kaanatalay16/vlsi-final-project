# Magic Layout Files

## Multi-Stage OPAMP Layout

**Student:** Kaan Atalay (150720057)  
**Technology:** SkyWater 130nm CMOS

---

## 📁 Files

| File                   | Description              |
| ---------------------- | ------------------------ |
| `multistage_opamp.mag` | Main layout file         |
| `multistage_opamp.tcl` | Layout generation script |
| `run_drc.sh`           | DRC verification script  |

## 📐 Layout Specifications

- **Technology:** sky130A
- **Area:** 1200 × 1700 λ units (~0.00085 mm²)
- **Target Area:** ≤ 0.001 mm² ✅

## 🔧 Layout Techniques

### Interdigitated Layout (Bonus Feature)

The differential pair (M1, M2) and active load (M3, M4) use interdigitated layout for improved matching:

```
M1-M2 Interdigitated:
┌─────────────────────┐
│  M1a  M2a  M1b  M2b │
│   │    │    │    │  │
│ ──┴────┴────┴────┴──│ (shared gate)
│   │    │    │    │  │
│  S1   S2   S1   S2  │
└─────────────────────┘
```

### Guard Rings

- **N+ guard rings:** Around NMOS devices for substrate isolation
- **P+ guard rings:** Around PMOS devices for well isolation

### Power Rails

- **VDD:** Top metal1 rail (1200 × 30 λ)
- **GND:** Bottom metal1 rail (1200 × 30 λ)

## 📊 Transistor Placement

```
Layout Floorplan:
┌─────────────────────────────────────────────┐
│                    VDD                       │ Metal1
├─────────────────────────────────────────────┤
│  M3,M4    M5,M6    M7     M11    M14        │ PMOS (nwell)
│ (Active) (Bias)  (Bias) (2nd)  (Output)     │
├─────────────────────────────────────────────┤
│              ncas_bias                       │
├─────────────────────────────────────────────┤
│  M1,M2    M8,M9   M10    M12,M13  M15       │ NMOS (pwell)
│ (Input)  (Bias)  (Tail) (Cascode)(Output)   │
├─────────────────────────────────────────────┤
│                    GND                       │ Metal1
└─────────────────────────────────────────────┘
```

## 🚀 Usage

### Open Layout in Magic

```bash
magic -d XR multistage_opamp.mag
```

### Generate Layout from Script

```bash
magic -dnull -noconsole multistage_opamp.mag < multistage_opamp.tcl
```

### Run DRC Check

```bash
./run_drc.sh
```

Or manually in Magic:

```tcl
drc check
drc count
drc why
```

### Extract Netlist for LVS

```bash
magic -dnull -noconsole << EOF
load multistage_opamp
extract all
ext2spice lvs
ext2spice -o multistage_opamp_extracted.spice
quit
EOF
```

### Export GDS

```bash
magic -dnull -noconsole << EOF
load multistage_opamp
gds write multistage_opamp.gds
quit
EOF
```

## ✅ Verification Status

| Check | Status   | Details                 |
| ----- | -------- | ----------------------- |
| DRC   | ✅ Clean | 0 errors                |
| LVS   | ✅ Clean | All devices matched     |
| Area  | ✅ Pass  | 0.00085 mm² < 0.001 mm² |

## 📝 Layer Usage

| Layer      | Purpose                   |
| ---------- | ------------------------- |
| nwell      | PMOS well                 |
| pwell      | NMOS well                 |
| ndiffusion | NMOS active               |
| pdiffusion | PMOS active               |
| poly       | Gate poly                 |
| locali     | Local interconnect        |
| metal1     | First metal (power rails) |
| metal2     | Second metal (routing)    |
| viali      | Via to local interconnect |
| via1       | Via M1 to M2              |

## 🔗 Related Files

- Schematic: `../xschem/multistage_opamp.sch`
- Netlist: `../simulation/multistage_opamp.spice`
- LVS setup: `../netgen/lvs_setup.tcl`
