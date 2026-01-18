#!/bin/bash
# Run All Simulations with Level-1 Models
# EE4010 VLSI Circuit Design - Final Project
# Kaan Atalay - 150720057

echo "=========================================="
echo "Running All OPAMP Simulations"
echo "=========================================="
echo "Date: $(date)"
echo ""

cd "$(dirname "$0")"

# Results directory
mkdir -p results

echo "1. DC Operating Point & AC Analysis..."
ngspice -b tb_opamp_level1.spice > results/ac_analysis.log 2>&1
echo "   Done! (results/ac_analysis.log)"

echo "2. Full Characterization..."
ngspice -b tb_full_characterization.spice > results/full_char.log 2>&1
echo "   Done! (results/full_char.log)"

echo "3. Simple OPAMP Test..."
ngspice -b tb_opamp_simple.spice > results/simple_test.log 2>&1
echo "   Done! (results/simple_test.log)"

echo ""
echo "=========================================="
echo "Simulation Summary"
echo "=========================================="

# Extract key results
echo ""
echo "--- AC Analysis Results ---"
grep -i "dc_gain\|av_db\|f_3db\|gbw" results/ac_analysis.log 2>/dev/null | head -10

echo ""
echo "--- DC Operating Point ---"
grep -i "v(out)\|v(d1)\|v(d2)\|i(vdd)" results/full_char.log 2>/dev/null | head -10

echo ""
echo "=========================================="
echo "All simulations complete!"
echo "Results saved in: results/"
echo "=========================================="
