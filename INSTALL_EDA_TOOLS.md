# EDA Tools Installation Guide for macOS

This guide explains how to install Magic, Xschem, and Netgen on macOS for the VLSI project.

## Prerequisites

### 1. Install XQuartz (X11 for macOS)

XQuartz is required for GUI-based EDA tools.

```bash
# Download from: https://www.xquartz.org/
# Or install manually:
brew install --cask xquartz
```

**Note:** After installation, log out and log back in for XQuartz to work properly.

### 2. Install Dependencies

```bash
brew install tcl-tk cairo python3 gcc make git
brew install libx11 libxpm libxext libxft
```

## Installing Magic VLSI

Magic is the layout editor for IC design.

### Option 1: Install from Source (Recommended)

```bash
# Clone the repository
git clone https://github.com/RTimothyEdwards/magic.git
cd magic

# Configure and build
./configure
make
sudo make install

# Verify installation
magic --version
```

### Option 2: Using MacPorts

```bash
sudo port install magic
```

## Installing Xschem

Xschem is the schematic capture tool.

```bash
# Clone the repository
git clone https://github.com/StefanSchippers/xschem.git
cd xschem

# Configure and build
./configure
make
sudo make install

# Verify installation
xschem --version
```

## Installing Netgen

Netgen is used for LVS (Layout vs Schematic) verification.

```bash
# Clone the repository
git clone https://github.com/RTimothyEdwards/netgen.git
cd netgen

# Configure and build
./configure
make
sudo make install

# Verify installation
netgen --version
```

## Installing SkyWater 130nm PDK

The SkyWater PDK provides the technology files for 130nm design.

```bash
# Set PDK root directory
export PDK_ROOT=$HOME/pdk

# Clone the PDK
git clone https://github.com/google/skywater-pdk.git $PDK_ROOT/skywater-pdk
cd $PDK_ROOT/skywater-pdk

# Download submodules (this takes a while)
git submodule update --init libraries/sky130_fd_pr/latest
git submodule update --init libraries/sky130_fd_sc_hd/latest

# Install open_pdks for tool integration
git clone https://github.com/RTimothyEdwards/open_pdks.git $PDK_ROOT/open_pdks
cd $PDK_ROOT/open_pdks
./configure --enable-sky130-pdk=$PDK_ROOT/skywater-pdk
make
sudo make install
```

## Environment Setup

Add these to your `~/.zshrc` or `~/.bashrc`:

```bash
# PDK Path
export PDK_ROOT=$HOME/pdk
export PDK=sky130A

# Tool Paths (if installed locally)
export PATH=$PATH:/usr/local/bin

# X11 Display (for XQuartz)
export DISPLAY=:0
```

## Verification

After installation, verify all tools work:

```bash
# Check Ngspice (already installed)
ngspice --version

# Check Magic
magic --version

# Check Xschem
xschem --version

# Check Netgen
netgen --version
```

## Running the Project

### 1. Ngspice Simulations (Working Now)

```bash
cd simulation
ngspice -b tb_opamp_level1.spice -o results/output.log
```

### 2. Xschem Schematic (After Installation)

```bash
cd xschem
xschem multistage_opamp.sch
```

### 3. Magic Layout (After Installation)

```bash
cd magic
magic -T sky130A multistage_opamp.mag
```

### 4. DRC Check

```bash
cd magic
./run_drc.sh
```

### 5. LVS Check

```bash
cd netgen
./run_lvs.sh
```

## Alternative: Docker Container

If installation is problematic, use a Docker container with pre-installed tools:

```bash
docker pull efabless/openlane:latest
docker run -it -v $(pwd):/work efabless/openlane:latest bash
```

## Troubleshooting

### XQuartz Issues

- Make sure to log out and log back in after installing XQuartz
- Run `xhost +` to allow X11 connections

### Library Errors

- Ensure Tcl/Tk is properly linked: `brew link tcl-tk --force`
- Check library paths: `echo $DYLD_LIBRARY_PATH`

### PDK Not Found

- Verify PDK_ROOT is set correctly
- Check that sky130A directory exists in the PDK path

## References

- Magic: https://github.com/RTimothyEdwards/magic
- Xschem: https://github.com/StefanSchippers/xschem
- Netgen: https://github.com/RTimothyEdwards/netgen
- SkyWater PDK: https://github.com/google/skywater-pdk
- Open PDKs: https://github.com/RTimothyEdwards/open_pdks
