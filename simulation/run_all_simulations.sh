#!/bin/bash
#####################################################
# Multi-Stage OPAMP - Complete Simulation Script
# EE4010 VLSI Circuit Design - Final Project
#####################################################

echo "========================================"
echo "Multi-Stage OPAMP Simulation Suite"
echo "SkyWater 130nm CMOS Technology"
echo "========================================"

# Create results directory
mkdir -p results

echo ""
echo "[1/8] Running AC Analysis..."
ngspice -b tb_ac_analysis.spice > results/ac_analysis.log 2>&1
echo "      Done. Check results/ac_analysis.log"

echo ""
echo "[2/8] Running DC Sweep..."
ngspice -b tb_dc_sweep.spice > results/dc_sweep.log 2>&1
echo "      Done. Check results/dc_sweep.log"

echo ""
echo "[3/8] Running Transient Analysis..."
ngspice -b tb_transient.spice > results/transient.log 2>&1
echo "      Done. Check results/transient.log"

echo ""
echo "[4/8] Running Noise Analysis..."
ngspice -b tb_noise.spice > results/noise.log 2>&1
echo "      Done. Check results/noise.log"

echo ""
echo "[5/8] Running PSRR Analysis..."
ngspice -b tb_psrr_cmrr.spice > results/psrr.log 2>&1
echo "      Done. Check results/psrr.log"

echo ""
echo "[6/8] Running CMRR Analysis..."
ngspice -b tb_cmrr.spice > results/cmrr.log 2>&1
echo "      Done. Check results/cmrr.log"

echo ""
echo "[7/8] Running PVT Analysis (VDD)..."
ngspice -b tb_pvt_vdd.spice > results/pvt_vdd.log 2>&1
echo "      Done. Check results/pvt_vdd.log"

echo ""
echo "[8/8] Running Monte Carlo Analysis..."
ngspice -b tb_monte_carlo.spice > results/monte_carlo.log 2>&1
echo "      Done. Check results/monte_carlo.log"

echo ""
echo "[PTAT] Running PTAT Generator Analysis..."
ngspice -b ptat_current_generator.spice > results/ptat.log 2>&1
echo "      Done. Check results/ptat.log"

echo ""
echo "========================================"
echo "All simulations completed!"
echo "Results saved in ./results/ directory"
echo "========================================"

# Summary
echo ""
echo "Simulation Summary:"
echo "-------------------"
grep -h "dc_gain\|ugf\|phase_margin\|sr_rise\|total_noise\|psrr_dc\|cmrr_dc" results/*.log 2>/dev/null
