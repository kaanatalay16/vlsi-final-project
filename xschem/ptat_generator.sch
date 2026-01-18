v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

N 400 -500 400 -470 {lab=VDD}
N 600 -500 600 -470 {lab=VDD}
N 800 -500 800 -470 {lab=VDD}

N 400 -410 400 -350 {lab=net1}
N 600 -410 600 -350 {lab=net2}
N 800 -410 800 -350 {lab=Iptat}

N 400 -350 400 -320 {lab=net1}
N 600 -350 600 -320 {lab=net2}

N 400 -260 400 -200 {lab=net3}
N 600 -260 600 -200 {lab=net4}

N 400 -200 400 -160 {lab=net3}
N 600 -200 600 -160 {lab=net4}

N 400 -100 400 -50 {lab=GND}
N 600 -100 600 -50 {lab=GND}

N 360 -440 400 -440 {lab=net1}
N 360 -440 360 -350 {lab=net1}
N 360 -350 400 -350 {lab=net1}

N 560 -440 600 -440 {lab=net1}
N 440 -440 560 -440 {lab=net1}
N 440 -440 440 -350 {lab=net1}
N 400 -350 440 -350 {lab=net1}

N 760 -440 800 -440 {lab=net1}
N 560 -440 760 -440 {lab=net1}

N 360 -290 400 -290 {lab=net3}
N 360 -290 360 -200 {lab=net3}
N 360 -200 400 -200 {lab=net3}

N 560 -290 600 -290 {lab=net3}
N 440 -290 560 -290 {lab=net3}
N 440 -290 440 -200 {lab=net3}
N 400 -200 440 -200 {lab=net3}

N 360 -130 400 -130 {lab=GND}
N 560 -130 600 -130 {lab=GND}

N 600 -160 600 -100 {lab=net4}
N 600 -160 700 -160 {lab=net4}
N 700 -160 700 -100 {lab=net4}
N 700 -100 700 -50 {lab=GND}

N 800 -350 800 -300 {lab=Iptat}
N 800 -300 900 -300 {lab=Iptat}

N 500 -500 500 -470 {lab=VDD}
N 400 -500 500 -500 {lab=VDD}
N 500 -500 600 -500 {lab=VDD}
N 600 -500 800 -500 {lab=VDD}

N 400 -50 600 -50 {lab=GND}
N 600 -50 700 -50 {lab=GND}

C {sky130_fd_pr/pfet_01v8.sym} 380 -440 0 0 {name=MP1
W=7.5u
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

C {sky130_fd_pr/pfet_01v8.sym} 580 -440 0 0 {name=MP2
W=7.5u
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

C {sky130_fd_pr/pfet_01v8.sym} 780 -440 0 0 {name=MP3
W=7.5u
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

C {sky130_fd_pr/nfet_01v8.sym} 380 -290 0 0 {name=MN1
W=0.5u
L=2u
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

C {sky130_fd_pr/nfet_01v8.sym} 580 -290 0 0 {name=MN2
W=4u
L=2u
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

C {sky130_fd_pr/nfet_01v8.sym} 380 -130 0 0 {name=MN3
W=0.5u
L=2u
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

C {sky130_fd_pr/nfet_01v8.sym} 580 -130 0 0 {name=MN4
W=4u
L=2u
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

C {sky130_fd_pr/res_high_po_0p35.sym} 700 -130 0 0 {name=R1
L=20
model=res_high_po_0p35
spiceprefix=X
mult=1}

C {devices/iopin.sym} 500 -500 3 0 {name=p1 lab=VDD}
C {devices/iopin.sym} 500 -50 1 0 {name=p2 lab=GND}
C {devices/opin.sym} 900 -300 0 0 {name=p3 lab=Iptat}

C {devices/lab_pin.sym} 400 -380 0 0 {name=l1 sig_type=std_logic lab=net1}
C {devices/lab_pin.sym} 600 -380 0 0 {name=l2 sig_type=std_logic lab=net2}
C {devices/lab_pin.sym} 400 -230 0 0 {name=l3 sig_type=std_logic lab=net3}
C {devices/lab_pin.sym} 600 -230 0 0 {name=l4 sig_type=std_logic lab=net4}

C {devices/title.sym} 160 30 0 0 {name=l5 author="Kaan Atalay - 150720057"}

T {PTAT Current Generator} 450 -580 0 0 0.4 0.4 {}
T {EE4010 Final Project - SkyWater 130nm} 420 -550 0 0 0.3 0.3 {}
T {MP1, MP2, MP3 - PMOS Current Mirror} 500 -520 0 0 0.2 0.2 {}
T {MN1 (1x) - Reference} 300 -320 0 0 0.2 0.2 {}
T {MN2 (8x) - Scaled} 620 -320 0 0 0.2 0.2 {}
T {R = 7k Ohm} 720 -180 0 0 0.2 0.2 {}
T {Iptat = nVT*ln(K)/R} 800 -350 0 0 0.2 0.2 {}
T {K = 8 (MN2/MN1)} 500 -250 0 0 0.2 0.2 {}
