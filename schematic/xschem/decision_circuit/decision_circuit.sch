v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 -370 -510 -370 -420 {}
L 4 -370 -420 -340 -420 {}
L 4 -340 -420 -330 -430 {}
L 4 -330 -500 -330 -430 {}
L 4 -340 -510 -330 -500 {}
L 4 -370 -510 -340 -510 {}
L 4 -290 -510 -290 -430 {}
L 4 -290 -430 -280 -420 {}
L 4 -280 -420 -250 -420 {}
L 4 -250 -420 -240 -430 {}
L 4 -240 -510 -240 -430 {}
L 4 -210 -510 -210 -420 {}
L 4 -210 -510 -180 -480 {}
L 4 -180 -480 -160 -510 {}
L 4 -160 -510 -160 -420 {}
L 4 -140 -510 -140 -420 {}
L 4 -140 -510 -110 -480 {}
L 4 -110 -480 -90 -510 {}
L 4 -90 -510 -90 -420 {}
L 4 -60 -510 -40 -510 {}
L 4 -60 -420 -40 -420 {}
L 4 -50 -510 -50 -420 {}
L 4 -20 -510 30 -510 {}
L 4 -20 -510 -20 -420 {}
L 4 -20 -420 30 -420 {}
L 4 -20 -460 10 -460 {}
L 4 50 -500 60 -510 {}
L 4 50 -500 50 -480 {}
L 4 50 -480 60 -470 {}
L 4 60 -470 90 -470 {}
L 4 90 -470 100 -460 {}
L 4 100 -460 100 -440 {}
L 4 100 -440 100 -430 {}
L 4 90 -420 100 -430 {}
L 4 60 -420 90 -420 {}
L 4 50 -430 60 -420 {}
L 4 50 -440 50 -430 {}
L 4 60 -510 90 -510 {}
L 4 90 -510 100 -500 {}
L 4 100 -500 100 -490 {}
L 4 -410 -380 -410 -190 {}
L 4 -410 -190 170 -190 {}
L 4 170 -380 170 -190 {}
L 4 -410 -380 170 -380 {}
L 4 -110 -380 -110 -190 {}
N -160 140 -70 140 {lab=shift}
N -280 80 -280 110 {lab=vout}
N -30 110 50 110 {lab=vota_n}
N -240 110 -70 110 {lab=vss}
N -240 140 -160 140 {lab=shift}
N -160 140 -160 180 {lab=shift}
N -160 180 50 180 {lab=shift}
N -140 80 -70 80 {lab=vout}
N -140 30 -140 80 {lab=vout}
N -280 80 -140 80 {lab=vout}
N -140 -130 -140 -40 {lab=vdd}
N -310 -40 -180 -40 {lab=vota}
N -140 30 -70 30 {lab=vout}
N -140 -10 -140 30 {lab=vout}
N -20 -300 20 -330 {lab=vss}
N 20 -330 20 -300 {lab=vss}
N 20 -300 90 -300 {lab=vss}
N 20 -270 20 -240 {lab=vout}
N -230 -330 -190 -300 {lab=vdd}
N -230 -330 -230 -300 {lab=vdd}
N -340 -300 -230 -300 {lab=vdd}
N -230 -270 -230 -240 {lab=vout}
C {sg13cmos5l_pr/sg13_lv_pmos.sym} -160 -40 0 0 {name=M1
l=1u
w=0.7u
ng=1
m=1
mm_ok=1
annot_side=2
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13cmos5l_pr/sg13_lv_nmos.sym} -260 110 0 0 {name=M2
l=10u
w=0.26u
ng=1
m=2
mm_ok=1
model=sg13_lv_nmos
annot_side=1
spiceprefix=X
}
C {sg13cmos5l_pr/sg13_lv_nmos.sym} -50 110 0 1 {name=M3
l=10u
w=0.26u
ng=1
m=2
mm_ok=1
model=sg13_lv_nmos
annot_side=1
spiceprefix=X
}
C {iopin.sym} -310 -40 0 1 {name=p1 sig_type=std_logic lab=vota}
C {iopin.sym} 50 180 0 0 {name=p2 sig_type=std_logic lab=shift}
C {iopin.sym} 50 110 0 0 {name=p3 sig_type=std_logic lab=vota_n}
C {iopin.sym} -140 -130 0 1 {name=p4 sig_type=std_logic lab=vdd}
C {iopin.sym} -140 110 0 1 {name=p5 sig_type=std_logic lab=vss}
C {iopin.sym} -70 30 0 0 {name=p6 sig_type=std_logic lab=vout}
C {sg13cmos5l_pr/sg13_lv_nmos.sym} 0 -300 0 0 {name=M4
l=0.5u
w=0.26u
ng=1
m=4
mm_ok=1
model=sg13_lv_nmos
annot_side=1
spiceprefix=X
}
C {lab_pin.sym} 20 -240 0 0 {name=p7 sig_type=std_logic lab=vout}
C {lab_pin.sym} 90 -300 0 1 {name=p8 sig_type=std_logic lab=vss}
C {sg13g2_pr/sg13_lv_pmos.sym} -210 -300 2 0 {name=M5
l=0.5u
w=0.35u
ng=1
m=2
model=sg13_lv_pmos
spiceprefix=X
annot_side=1}
C {lab_pin.sym} -230 -240 0 0 {name=p9 sig_type=std_logic lab=vout}
C {lab_pin.sym} -340 -300 0 0 {name=p10 sig_type=std_logic lab=vdd}
