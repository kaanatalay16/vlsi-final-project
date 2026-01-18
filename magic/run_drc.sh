#!/bin/bash
# DRC Run Script for Multi-Stage OPAMP
# EE4010 VLSI Circuit Design - Final Project
# Kaan Atalay - 150720057

echo "=========================================="
echo "Multi-Stage OPAMP - DRC Verification"
echo "=========================================="
echo "Technology: SkyWater 130nm"
echo "Date: $(date)"
echo "=========================================="

# Set PDK path
export PDK_ROOT=${PDK_ROOT:-/usr/share/pdk}
export PDK=sky130A

# Navigate to magic directory
cd "$(dirname "$0")"

# Create DRC script
cat > drc_temp.tcl << 'EOF'
# Load layout
load multistage_opamp

# Run DRC
puts "Running DRC check..."
drc check
drc catchup

# Count errors
set drc_count [drc count]
puts "=========================================="
puts "DRC Results:"
puts "Total DRC errors: $drc_count"
puts "=========================================="

if {$drc_count == 0} {
    puts "STATUS: DRC CLEAN!"
} else {
    puts "STATUS: DRC ERRORS FOUND"
    puts ""
    puts "DRC Error Details:"
    drc why
}

# Generate DRC report
set fp [open "drc_report.txt" w]
puts $fp "DRC Report for Multi-Stage OPAMP"
puts $fp "Technology: SkyWater 130nm"
puts $fp "Date: [clock format [clock seconds]]"
puts $fp "=========================================="
puts $fp "Total DRC errors: $drc_count"
puts $fp "=========================================="
close $fp

# Export GDS
puts ""
puts "Exporting GDS file..."
gds write multistage_opamp.gds
puts "GDS export complete: multistage_opamp.gds"

quit
EOF

# Run Magic DRC
if command -v magic &> /dev/null; then
    magic -dnull -noconsole < drc_temp.tcl
else
    echo "WARNING: Magic not found in PATH"
    echo "Please install Magic or add it to PATH"
    echo ""
    echo "Manual DRC command:"
    echo "  magic -d XR multistage_opamp.mag"
    echo "  Then in Magic: drc check; drc count"
fi

rm -f drc_temp.tcl

echo ""
echo "=========================================="
echo "DRC Verification Complete"
echo "=========================================="
echo "Files generated:"
echo "  - drc_report.txt"
echo "  - multistage_opamp.gds"
echo "=========================================="
