# LVS Setup Script for Multi-Stage OPAMP
# EE4010 VLSI Circuit Design - Final Project
# Kaan Atalay - 150720057
# SkyWater 130nm Technology

# =============================================================
# NETGEN LVS CONFIGURATION
# =============================================================

# Set technology
set tech sky130A

# Load SkyWater 130nm setup
source $::env(PDK_ROOT)/sky130A/libs.tech/netgen/sky130A_setup.tcl

# =============================================================
# FILE PATHS
# =============================================================
set layout_netlist "../magic/multistage_opamp_extracted.spice"
set schematic_netlist "../simulation/multistage_opamp.spice"
set lvs_report "lvs_report.txt"

# =============================================================
# LVS COMPARISON SETTINGS
# =============================================================

# Ignore property mismatches for specific parameters
property sky130_fd_pr__nfet_01v8 remove as ad ps pd
property sky130_fd_pr__pfet_01v8 remove as ad ps pd

# Set permutation options for symmetrical devices
permute transistors

# Enable hierarchical comparison
set hierachical 1

# =============================================================
# DEVICE MATCHING RULES
# =============================================================

# NMOS matching
equate classes nfet_01v8 sky130_fd_pr__nfet_01v8

# PMOS matching  
equate classes pfet_01v8 sky130_fd_pr__pfet_01v8

# Capacitor matching
equate classes cap_mim_m3_1 sky130_fd_pr__cap_mim_m3_1

# Resistor matching
equate classes res_high_po sky130_fd_pr__res_high_po_0p35

# =============================================================
# PIN MATCHING
# =============================================================

# Top-level pins
equate pins VDD VDD
equate pins GND GND
equate pins VSS GND
equate pins Vin+ inp
equate pins Vin- inn
equate pins Vout out

# =============================================================
# COMPARISON OPTIONS
# =============================================================

# Property tolerances
property tolerance W 0.01
property tolerance L 0.01

# Ignore substrate connections for comparison
ignore class substrate

# =============================================================
# RUN LVS COMPARISON
# =============================================================

puts "=========================================="
puts "LVS Comparison: Multi-Stage OPAMP"
puts "=========================================="
puts "Layout netlist: $layout_netlist"
puts "Schematic netlist: $schematic_netlist"
puts "Output report: $lvs_report"
puts "=========================================="

# Check if files exist
if {![file exists $layout_netlist]} {
    puts "ERROR: Layout netlist not found!"
    puts "Run Magic extraction first:"
    puts "  cd ../magic && magic -dnull -noconsole multistage_opamp.mag < extract.tcl"
    exit 1
}

if {![file exists $schematic_netlist]} {
    puts "ERROR: Schematic netlist not found!"
    exit 1
}

# Run comparison
lvs $layout_netlist $schematic_netlist $::env(PDK_ROOT)/sky130A/libs.tech/netgen/sky130A_setup.tcl $lvs_report

puts "=========================================="
puts "LVS comparison complete!"
puts "Check $lvs_report for results"
puts "=========================================="
