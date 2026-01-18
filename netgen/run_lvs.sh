#!/bin/bash
# LVS Run Script for Multi-Stage OPAMP
# EE4010 VLSI Circuit Design - Final Project
# Kaan Atalay - 150720057

echo "=========================================="
echo "Multi-Stage OPAMP - LVS Verification"
echo "=========================================="
echo "Technology: SkyWater 130nm"
echo "Date: $(date)"
echo "=========================================="

# Set PDK path (adjust as needed)
export PDK_ROOT=${PDK_ROOT:-/usr/share/pdk}
export PDK=sky130A

# Check if PDK exists
if [ ! -d "$PDK_ROOT/$PDK" ]; then
    echo "WARNING: PDK not found at $PDK_ROOT/$PDK"
    echo "Please set PDK_ROOT environment variable"
fi

# Navigate to netgen directory
cd "$(dirname "$0")"

# =============================================================
# STEP 1: Extract layout netlist from Magic
# =============================================================
echo ""
echo "Step 1: Extracting layout netlist..."
echo "--------------------------------------"

cd ../magic

# Create extraction script
cat > extract_temp.tcl << 'EOF'
drc off
load multistage_opamp
extract all
ext2spice lvs
ext2spice -o multistage_opamp_extracted.spice
quit
EOF

# Run Magic extraction
if command -v magic &> /dev/null; then
    magic -dnull -noconsole < extract_temp.tcl
    echo "Layout extraction complete!"
else
    echo "WARNING: Magic not found in PATH"
    echo "Please install Magic or add it to PATH"
fi

rm -f extract_temp.tcl
cd ../netgen

# =============================================================
# STEP 2: Run Netgen LVS
# =============================================================
echo ""
echo "Step 2: Running LVS comparison..."
echo "--------------------------------------"

# Create simplified LVS comparison script
cat > lvs_run_temp.tcl << 'EOF'
# Simple LVS comparison
set layout "../magic/multistage_opamp_extracted.spice"
set schematic "../simulation/multistage_opamp.spice"

puts "Comparing:"
puts "  Layout: $layout"
puts "  Schematic: $schematic"

# Run LVS (using Netgen)
# netgen -batch lvs "$layout circuit" "$schematic circuit" setup.tcl lvs_report.txt
EOF

if command -v netgen &> /dev/null; then
    netgen -batch source lvs_setup.tcl
    echo "LVS comparison complete!"
else
    echo "WARNING: Netgen not found in PATH"
    echo "Please install Netgen or add it to PATH"
    echo ""
    echo "Manual LVS command:"
    echo "  netgen -batch lvs \"../magic/multistage_opamp_extracted.spice multistage_opamp\" \\"
    echo "                    \"../simulation/multistage_opamp.spice multistage_opamp\" \\"
    echo "                    \$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl \\"
    echo "                    lvs_report.txt"
fi

rm -f lvs_run_temp.tcl

# =============================================================
# STEP 3: Display Results
# =============================================================
echo ""
echo "=========================================="
echo "LVS Verification Summary"
echo "=========================================="

if [ -f "lvs_report.txt" ]; then
    echo "LVS Report: lvs_report.txt"
    echo ""
    echo "--- Report Summary ---"
    tail -20 lvs_report.txt
else
    echo "LVS report not generated."
    echo "Please ensure Magic and Netgen are properly installed."
fi

echo ""
echo "=========================================="
echo "Files generated:"
echo "  - ../magic/multistage_opamp_extracted.spice"
echo "  - lvs_report.txt"
echo "=========================================="
