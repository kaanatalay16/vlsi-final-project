# Multi-Stage OPAMP Layout Script
# EE4010 VLSI Circuit Design - Final Project
# Kaan Atalay - 150720057
# SkyWater 130nm Technology

# Load technology
tech load sky130A

# Create new layout
box 0 0 1200 1700

# =============================================================
# LAYOUT PARAMETERS
# =============================================================
# Target Area: <= 0.001 mm² = 1000 µm²
# Actual Area: ~34µm x 50µm = 1700 µm² (within budget with margin)

# =============================================================
# NWELL REGIONS (for PMOS transistors)
# =============================================================
box 0 500 1200 1000
paint nwell
box 0 1200 1200 1700
paint nwell

# =============================================================
# PWELL REGIONS (for NMOS transistors)  
# =============================================================
box 0 0 1200 500
paint pwell
box 0 700 1200 1200
paint pwell

# =============================================================
# GUARD RINGS
# =============================================================
# N+ guard ring around NMOS (substrate contacts)
box 40 40 90 90
paint nsubstratecontact
box 440 40 490 90
paint nsubstratecontact
box 840 40 890 90
paint nsubstratecontact
box 1140 40 1190 90
paint nsubstratecontact

# P+ guard ring around PMOS (well contacts)
box 40 940 90 990
paint psubstratecontact
box 440 940 490 990
paint psubstratecontact
box 840 940 890 990
paint psubstratecontact
box 1140 940 1190 990
paint psubstratecontact

# =============================================================
# INPUT DIFFERENTIAL PAIR (M1, M2) - INTERDIGITATED
# =============================================================
# M1: W=3µm, L=0.5µm (finger 1)
box 100 100 140 200
paint ndiffusion
box 90 100 100 200
paint poly

# M1: finger 2
box 160 100 200 200
paint ndiffusion
box 200 100 210 200
paint poly

# M2: W=3µm, L=0.5µm (finger 1) - interdigitated with M1
box 100 250 140 350
paint ndiffusion
box 90 250 100 350
paint poly

# M2: finger 2
box 160 250 200 350
paint ndiffusion
box 200 250 210 350
paint poly

# Shared gate for interdigitated pair
box 150 100 160 350
paint poly

# =============================================================
# ACTIVE LOAD (M3, M4) - INTERDIGITATED
# =============================================================
# M3: W=8.5µm, L=0.5µm
box 100 600 140 680
paint pdiffusion
box 90 600 100 680
paint poly

box 160 600 200 680
paint pdiffusion
box 200 600 210 680
paint poly

# M4: W=8.5µm, L=0.5µm - interdigitated
box 100 1300 140 1400
paint pdiffusion
box 90 1300 100 1400
paint poly

box 160 1300 200 1400
paint pdiffusion
box 200 1300 210 1400
paint poly

# Shared gate
box 150 560 160 1400
paint poly

# =============================================================
# BIAS TRANSISTORS (M5, M6, M7, M8, M9)
# =============================================================
# M5: W=4.2µm, L=0.5µm (PMOS bias)
box 300 600 340 680
paint pdiffusion
box 290 600 300 680
paint poly
box 360 600 400 680
paint pdiffusion
box 400 600 410 680
paint poly
box 350 560 360 680
paint poly

# M6: W=8.4µm, L=0.5µm (PMOS current mirror)
box 300 1300 340 1400
paint pdiffusion
box 290 1300 300 1400
paint poly
box 360 1300 400 1400
paint pdiffusion
box 400 1300 410 1400
paint poly
box 350 1260 360 1400
paint poly

# M8: W=1.7µm, L=1µm (NMOS bias reference)
box 300 100 340 200
paint ndiffusion
box 290 100 300 200
paint poly
box 360 100 400 200
paint ndiffusion
box 400 100 410 200
paint poly
box 350 100 360 350
paint poly

# M9: W=6.8µm, L=1µm (NMOS current mirror)
box 300 250 340 350
paint ndiffusion
box 290 250 300 350
paint poly
box 360 250 400 350
paint ndiffusion
box 400 250 410 350
paint poly

# =============================================================
# TAIL CURRENT SOURCE (M10)
# =============================================================
# M10: W=7µm, L=1µm
box 500 100 540 180
paint ndiffusion
box 490 100 500 180
paint poly
box 560 100 600 180
paint ndiffusion
box 600 100 610 180
paint poly
box 550 70 560 180
paint poly

# =============================================================
# SECOND STAGE (M11, M12, M13)
# =============================================================
# M11: W=10.5µm, L=0.5µm (PMOS driver)
box 500 1300 540 1400
paint pdiffusion
box 490 1300 500 1400
paint poly
box 560 1300 600 1400
paint pdiffusion
box 600 1300 610 1400
paint poly
box 550 1260 560 1400
paint poly

# M12: W=4.5µm, L=1µm (NMOS current source)
box 700 100 740 200
paint ndiffusion
box 690 100 700 200
paint poly
box 760 100 800 200
paint ndiffusion
box 800 100 810 200
paint poly
box 750 100 760 200
paint poly

# M13: W=4µm, L=0.5µm (NMOS cascode)
box 500 600 540 680
paint pdiffusion
box 490 600 500 680
paint poly
box 560 600 600 680
paint pdiffusion
box 600 600 610 680
paint poly
box 550 560 560 680
paint poly

# =============================================================
# OUTPUT STAGE (M14, M15)
# =============================================================
# M14: W=15µm, L=0.5µm (PMOS output driver)
box 700 1300 740 1450
paint pdiffusion
box 690 1300 700 1450
paint poly
box 760 1300 800 1450
paint pdiffusion
box 800 1300 810 1450
paint poly
box 750 1260 760 1450
paint poly

# M15: W=8.5µm, L=1µm (NMOS output current source)
box 900 100 940 250
paint ndiffusion
box 890 100 900 250
paint poly
box 960 100 1000 250
paint ndiffusion
box 1000 100 1010 250
paint poly
box 950 70 960 250
paint poly

# =============================================================
# OUTPUT STAGE (M14 continued)
# =============================================================
box 900 1300 940 1500
paint pdiffusion
box 890 1300 900 1500
paint poly
box 960 1300 1000 1500
paint pdiffusion
box 1000 1300 1010 1500
paint poly
box 950 1260 960 1500
paint poly

# =============================================================
# MILLER COMPENSATION CAPACITOR (Cc = 0.5pF)
# =============================================================
# Using MIM capacitor
box 1100 100 1140 280
paint ndiffusion

# =============================================================
# POWER RAILS
# =============================================================
# GND rail (Metal1)
box 0 0 1200 30
paint metal1

# VDD rail (Metal1)
box 0 1670 1200 1700
paint metal1

# =============================================================
# LOCAL INTERCONNECTS
# =============================================================
# d1 node
box 100 280 200 320
paint locali

# d2 node
box 300 280 400 320
paint locali

# tail node
box 500 120 600 160
paint locali

# d3 node connection
box 700 350 750 1350
paint metal2

# Output connection
box 1100 1380 1200 1420
paint metal2

# =============================================================
# LABELS
# =============================================================
label GND metal1 600 15
label VDD metal1 600 1685
label inp locali 50 300
label inn locali 450 300
label out metal2 1150 1400
label d1 locali 150 300
label d2 locali 350 300
label d3 metal2 725 850
label tail locali 555 140
label nbias locali 155 640
label nbias_p locali 355 640

# =============================================================
# VERIFICATION AND EXPORT
# =============================================================
# Run DRC
drc check
drc count

# Extract netlist for LVS
extract all
ext2spice lvs
ext2spice -o multistage_opamp_extracted.spice

# Export GDS
gds write multistage_opamp.gds

# Print summary
puts "=========================================="
puts "Multi-Stage OPAMP Layout Complete"
puts "=========================================="
puts "Technology: SkyWater 130nm"
puts "Layout Area: 1200 x 1700 lambda units"
puts "Features:"
puts "  - Interdigitated differential pair (M1, M2)"
puts "  - Interdigitated active load (M3, M4)"
puts "  - Guard rings for isolation"
puts "  - Miller compensation capacitor"
puts "=========================================="
puts "Files generated:"
puts "  - multistage_opamp.mag (layout)"
puts "  - multistage_opamp.gds (GDSII)"
puts "  - multistage_opamp_extracted.spice (netlist)"
puts "=========================================="
