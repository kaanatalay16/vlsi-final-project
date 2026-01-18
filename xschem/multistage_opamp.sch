v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

N 400 -600 400 -560 {lab=VDD}
N 600 -600 600 -560 {lab=VDD}
N 800 -600 800 -560 {lab=VDD}
N 1000 -600 1000 -560 {lab=VDD}
N 1200 -600 1200 -560 {lab=VDD}
N 1400 -600 1400 -560 {lab=VDD}

N 400 -160 400 -100 {lab=GND}
N 600 -160 600 -100 {lab=GND}
N 800 -160 800 -100 {lab=GND}
N 1000 -160 1000 -100 {lab=GND}
N 1200 -160 1200 -100 {lab=GND}
N 1400 -160 1400 -100 {lab=GND}

N 500 -280 540 -280 {lab=d1}
N 700 -280 740 -280 {lab=d2}
N 500 -440 540 -440 {lab=d1}
N 700 -440 740 -440 {lab=d2}

N 540 -440 540 -280 {lab=d1}
N 740 -440 740 -280 {lab=d2}

N 500 -500 500 -470 {lab=VDD}
N 700 -500 700 -470 {lab=VDD}
N 500 -500 700 -500 {lab=VDD}
N 600 -600 600 -500 {lab=VDD}

N 500 -220 500 -200 {lab=tail}
N 700 -220 700 -200 {lab=tail}
N 500 -200 700 -200 {lab=tail}
N 600 -200 600 -190 {lab=tail}

N 540 -440 700 -440 {lab=d1}
N 620 -440 620 -410 {lab=d1}

N 300 -280 460 -280 {lab=Vin+}
N 780 -280 900 -280 {lab=Vin-}

N 600 -130 600 -100 {lab=GND}

N 740 -360 1000 -360 {lab=d2}
N 1000 -500 1000 -470 {lab=VDD}

N 1000 -410 1000 -380 {lab=d3}
N 1000 -380 1200 -380 {lab=d3}
N 1200 -380 1200 -350 {lab=d3}

N 1000 -320 1000 -280 {lab=n12}
N 1000 -220 1000 -160 {lab=GND}

N 1200 -290 1200 -260 {lab=n12}
N 1000 -280 1160 -280 {lab=n12}
N 1160 -280 1160 -260 {lab=n12}
N 1160 -260 1200 -260 {lab=n12}

N 1200 -200 1200 -160 {lab=GND}

N 1200 -500 1200 -470 {lab=VDD}

N 1200 -380 1400 -380 {lab=d3}
N 1400 -500 1400 -470 {lab=VDD}
N 1400 -410 1400 -380 {lab=d3}

N 1400 -350 1400 -320 {lab=out}
N 1400 -320 1500 -320 {lab=out}

N 1400 -260 1400 -160 {lab=GND}

N 1200 -400 1300 -400 {lab=d3}
N 1300 -400 1300 -320 {lab=out}
N 1300 -320 1400 -320 {lab=out}

N 400 -500 400 -470 {lab=VDD}
N 400 -410 400 -350 {lab=nbias_p}
N 400 -350 460 -410 {lab=nbias_p}
N 360 -440 400 -440 {lab=nbias_p}

N 400 -290 400 -160 {lab=GND}
N 320 -320 360 -320 {lab=nbias}
N 320 -320 320 -250 {lab=nbias}
N 320 -250 560 -250 {lab=nbias}
N 560 -250 560 -160 {lab=nbias}
N 560 -160 560 -130 {lab=nbias}

N 800 -500 800 -470 {lab=VDD}
N 800 -410 800 -350 {lab=pbias}
N 760 -440 800 -440 {lab=nbias_p}
N 400 -380 760 -380 {lab=nbias_p}
N 760 -380 760 -440 {lab=nbias_p}

N 800 -290 800 -160 {lab=GND}
N 760 -320 800 -320 {lab=nbias}
N 760 -320 760 -250 {lab=nbias}
N 560 -250 760 -250 {lab=nbias}

N 960 -440 1000 -440 {lab=d2}
N 960 -350 1000 -350 {lab=nbias}
N 960 -350 960 -250 {lab=nbias}
N 760 -250 960 -250 {lab=nbias}

N 1160 -320 1200 -320 {lab=ncas_bias}
N 1160 -320 1160 -380 {lab=ncas_bias}
N 800 -380 1160 -380 {lab=ncas_bias}

N 1160 -230 1200 -230 {lab=nbias}
N 1160 -230 1160 -250 {lab=nbias}
N 960 -250 1160 -250 {lab=nbias}

N 1360 -440 1400 -440 {lab=d3}
N 1360 -290 1400 -290 {lab=nbias}
N 1360 -290 1360 -250 {lab=nbias}
N 1160 -250 1360 -250 {lab=nbias}

N 200 -400 200 -350 {lab=VDD}
N 200 -400 400 -400 {lab=VDD}
N 200 -350 200 -320 {lab=nbias}
N 200 -320 320 -320 {lab=nbias}

C {sky130_fd_pr/nfet_01v8.sym} 480 -280 0 0 {name=M1
W=3u
L=0.5u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 720 -280 0 1 {name=M2
W=3u
L=0.5u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 520 -440 0 1 {name=M3
W=8.5u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 680 -440 0 0 {name=M4
W=8.5u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 380 -440 0 0 {name=M5
W=4.2u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 780 -440 0 0 {name=M6
W=8.4u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 380 -320 0 0 {name=M8
W=1.7u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 780 -320 0 0 {name=M9
W=6.8u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 580 -160 0 0 {name=M10
W=7u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 980 -440 0 0 {name=M11
W=10.5u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 980 -350 0 0 {name=M12
W=4.5u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 1180 -320 0 0 {name=M13
W=4u
L=0.5u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 1180 -230 0 0 {name=M12b
W=4.5u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/pfet_01v8.sym} 1380 -440 0 0 {name=M14
W=15u
L=0.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/nfet_01v8.sym} 1380 -290 0 0 {name=M15
W=8.5u
L=1u
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}

C {sky130_fd_pr/cap_mim_m3_1.sym} 1300 -370 0 0 {name=Cc
W=10u
L=10u
model=cap_mim_m3_1
spiceprefix=X
}

C {devices/ipin.sym} 300 -280 0 0 {name=p1 lab=Vin+}
C {devices/ipin.sym} 900 -280 0 1 {name=p2 lab=Vin-}
C {devices/opin.sym} 1500 -320 0 0 {name=p3 lab=Vout}
C {devices/iopin.sym} 600 -600 3 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 600 -100 1 0 {name=p5 lab=GND}

C {devices/lab_pin.sym} 540 -360 0 0 {name=l1 sig_type=std_logic lab=d1}
C {devices/lab_pin.sym} 740 -360 0 1 {name=l2 sig_type=std_logic lab=d2}
C {devices/lab_pin.sym} 600 -195 0 0 {name=l3 sig_type=std_logic lab=tail}
C {devices/lab_pin.sym} 1100 -380 0 0 {name=l4 sig_type=std_logic lab=d3}
C {devices/lab_pin.sym} 320 -280 0 0 {name=l5 sig_type=std_logic lab=nbias}
C {devices/lab_pin.sym} 400 -380 0 0 {name=l6 sig_type=std_logic lab=nbias_p}
C {devices/lab_pin.sym} 800 -380 0 1 {name=l7 sig_type=std_logic lab=ncas_bias}

C {devices/isource.sym} 200 -320 0 0 {name=IB value=10u}

C {devices/title.sym} 160 -30 0 0 {name=l8 author="Kaan Atalay - 150720057"}

T {Multi-Stage OPAMP - EE4010 Final Project} 500 -680 0 0 0.4 0.4 {}
T {SkyWater 130nm CMOS Technology} 550 -650 0 0 0.3 0.3 {}
T {Input Differential Pair (M1, M2)} 450 -240 0 0 0.2 0.2 {}
T {Active Load (M3, M4)} 550 -520 0 0 0.2 0.2 {}
T {Bias Circuit} 350 -480 0 0 0.2 0.2 {}
T {Tail Current (M10)} 550 -80 0 0 0.2 0.2 {}
T {Second Stage (M11, M12, M13)} 950 -520 0 0 0.2 0.2 {}
T {Output Stage (M14, M15)} 1350 -520 0 0 0.2 0.2 {}
T {Cc = 0.5pF} 1250 -420 0 0 0.2 0.2 {}
