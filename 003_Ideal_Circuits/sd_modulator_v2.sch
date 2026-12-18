v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {
}
F {}
E {}
L 4 -1040 360 -1020 360 {}
B 5 -1022.5 357.5 -1017.5 362.5 {name=vout dir=out}
N -270 250 -150 250 {lab=#net1}
N -150 250 -150 300 {lab=#net1}
N -390 250 -390 300 {lab=#net2}
N -390 250 -330 250 {lab=#net2}
N -150 250 -90 250 {lab=#net1}
N -500 250 -390 250 {lab=#net2}
N -150 360 -150 390 {lab=Vcm}
N -1190 -70 -1180 -70 {lab=Vin}
N -1180 -70 -1180 -60 {lab=Vin}
N -1180 0 -1180 10 {lab=GND}
N -1040 -20 -1040 0 {lab=GND}
N -1040 0 -1000 0 {lab=GND}
N -1000 -10 -1000 0 {lab=GND}
N -1000 0 -1000 10 {lab=GND}
N -900 0 -900 20 {lab=GND}
N -790 0 -790 20 {lab=GND}
N -700 0 -700 20 {lab=GND}
N -710 -70 -700 -70 {lab=Vcm}
N -700 -70 -700 -60 {lab=Vcm}
N -800 -70 -790 -70 {lab=Vdd}
N -790 -70 -790 -60 {lab=Vdd}
N -910 -70 -900 -70 {lab=Vref}
N -900 -70 -900 -60 {lab=Vref}
N -1010 -80 -1000 -80 {lab=trip}
N -1000 -80 -1000 -70 {lab=trip}
N -1060 -60 -1040 -60 {lab=Vdd}
N -1240 360 -1240 380 {lab=#net3}
N -1020 340 -1020 360 {lab=#net4}
N -1020 360 -1020 380 {lab=#net4}
N -860 220 -820 220 {lab=diff}
N -860 140 -720 140 {lab=diff}
N -860 140 -860 220 {lab=diff}
N -1020 220 -860 220 {lab=diff}
N 260 280 340 280 {lab=#net5}
N 200 170 260 170 {lab=#net5}
N 260 170 260 280 {lab=#net5}
N 220 280 260 280 {lab=#net5}
N 620 310 640 310 {lab=Comp}
N 580 310 620 310 {lab=Comp}
N -1240 520 -390 520 {lab=Vfb}
N -1240 440 -1240 520 {lab=Vfb}
N -1270 250 -1240 250 {lab=Vin}
N -1240 250 -1240 280 {lab=Vin}
N -890 280 -820 280 {lab=Vcm}
N 300 340 340 340 {lab=Vcm}
N -1020 440 -1020 470 {lab=Vcm}
N -1300 310 -1280 310 {lab=phi1}
N -1300 330 -1280 330 {lab=trip}
N -1300 410 -1280 410 {lab=phi2}
N -1300 430 -1280 430 {lab=trip}
N -1240 360 -1160 360 {lab=#net3}
N -1240 340 -1240 360 {lab=#net3}
N -1100 360 -1020 360 {lab=#net4}
N -1070 330 -1060 330 {lab=trip}
N -1070 310 -1060 310 {lab=phi2}
N -1070 410 -1060 410 {lab=phi1}
N -1070 430 -1060 430 {lab=trip}
N 428 200 428 230 {lab=Vdd}
N 428 390 428 430 {lab=phi1}
N 420 430 428 430 {lab=phi1}
N 710 310 740 310 {lab=out}
N 670 340 670 350 {lab=GND}
N 660 260 670 260 {lab=Vdd}
N 670 260 670 280 {lab=Vdd}
N -390 520 -270 520 {lab=Vfb}
N 620 280 620 310 {lab=Comp}
N -600 250 -560 250 {lab=Vint}
N -660 140 -600 140 {lab=Vint}
N -600 140 -600 250 {lab=Vint}
N -640 250 -600 250 {lab=Vint}
N -390 360 -390 520 {lab=Vfb}
N -30 250 40 250 {lab=diff2}
N 40 170 40 250 {lab=diff2}
N 40 170 140 170 {lab=diff2}
N 10 310 10 370 {lab=Vcm}
N 10 310 40 310 {lab=Vcm}
N -200 520 580 520 {lab=Comp}
N 580 310 580 520 {lab=Comp}
N 520 310 580 310 {lab=Comp}
N -1020 220 -1020 280 {lab=diff}
N -230 550 -230 580 {lab=Vref}
N -230 460 -230 490 {lab=GND}
N -230 460 -200 460 {lab=GND}
N -280 -170 -230 -170 {lab=phi1}
N -280 -230 -230 -230 {lab=phi2}
N -360 -140 -360 -130 {lab=GND}
C {bindkeys_cheatsheet.sym} -260 -500 0 0 {}
C {title.sym} -1260 740 0 0 {name=Top Level Testbench author="Albinger, Renner"}
C {capa.sym} -300 250 3 0 {name=C3
m=1
value=\{C1\}
footprint=1206
device="ceramic capacitor"}
C {switch_ngspice.sym} -530 250 3 0 {name=S5 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -60 250 3 0 {name=S6 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -390 330 0 0 {name=S7 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -150 330 0 0 {name=S8 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {vsource.sym} -1180 -30 0 0 {name=Vin1 
*value= "PULSE(0 3 0NS 2NS 2NS 5US 10US)"
value="SINE(0.75 0.7 1k)" 
savecurrent=false}
C {vsource.sym} -900 -30 0 0 {name=Vref value=\{Vref\} savecurrent=false}
C {vsource.sym} -790 -30 0 0 {name=Vdd value=\{Vdd\} savecurrent=false}
C {vsource.sym} -700 -30 0 0 {name=Vcm value=\{Vcm\} savecurrent=false}
C {vcvs.sym} -1000 -40 0 0 {name=Etrip value=\{Etrip\}}
C {lab_wire.sym} -1190 -70 0 0 {name=p8 sig_type=std_logic lab=Vin}
C {gnd.sym} -1180 10 0 0 {name=l8 lab=GND}
C {gnd.sym} -1000 10 0 0 {name=l9 lab=GND}
C {gnd.sym} -900 20 0 0 {name=l10 lab=GND}
C {gnd.sym} -790 20 0 0 {name=l11 lab=GND}
C {gnd.sym} -700 20 0 0 {name=l12 lab=GND}
C {lab_wire.sym} -1010 -80 0 0 {name=p19 sig_type=std_logic lab=trip}
C {lab_wire.sym} -910 -70 0 0 {name=p21 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -800 -70 0 0 {name=p22 sig_type=std_logic lab=Vdd}
C {lab_wire.sym} -710 -70 0 0 {name=p23 sig_type=std_logic lab=Vcm}
C {lab_wire.sym} -1060 -60 0 0 {name=p26 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -40 290 3 0 {name=p14 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -510 290 3 0 {name=p15 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -430 350 0 0 {name=p16 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -190 350 0 0 {name=p17 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -190 330 0 0 {name=p18 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} -530 290 3 0 {name=p20 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} -60 290 3 0 {name=p27 sig_type=std_logic lab=phi2
}
C {lab_pin.sym} -430 330 0 0 {name=p28 sig_type=std_logic lab=phi2
}
C {capa.sym} -690 140 3 1 {name=C5
m=1
value=\{C2\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -1270 250 0 0 {name=p40 sig_type=std_logic lab=Vin}
C {lab_wire.sym} -890 220 0 0 {name=p41 sig_type=std_logic lab=diff}
C {lab_wire.sym} -890 280 0 0 {name=p42 sig_type=std_logic lab=Vcm}
C {lab_wire.sym} -600 140 1 0 {name=p43 sig_type=std_logic lab=Vint}
C {lab_wire.sym} 300 340 0 0 {name=p44 sig_type=std_logic lab=Vcm
}
C {capa.sym} -1130 360 3 1 {name=C6
m=1
value=\{C1\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -1300 310 0 0 {name=p46 sig_type=std_logic lab=phi1}
C {lab_wire.sym} -1300 330 0 0 {name=p47 sig_type=std_logic lab=trip}
C {lab_wire.sym} -1300 410 0 0 {name=p48 sig_type=std_logic lab=phi2}
C {lab_wire.sym} -1300 430 0 0 {name=p49 sig_type=std_logic lab=trip}
C {lab_wire.sym} -1070 410 0 0 {name=p50 sig_type=std_logic lab=phi1}
C {lab_wire.sym} -1070 430 0 0 {name=p51 sig_type=std_logic lab=trip}
C {lab_wire.sym} -1070 330 0 0 {name=p52 sig_type=std_logic lab=trip}
C {lab_wire.sym} -1070 310 0 0 {name=p53 sig_type=std_logic lab=phi2}
C {lab_wire.sym} -830 520 0 0 {name=p54 sig_type=std_logic lab=Vfb}
C {lab_wire.sym} 428 200 0 1 {name=p55 sig_type=std_logic lab=Vdd}
C {launcher.sym} -110 620 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"}
C {lab_wire.sym} 420 430 0 0 {name=p56 sig_type=std_logic lab=phi1}
C {lab_wire.sym} 660 260 0 0 {name=p57 sig_type=std_logic lab=Vdd}
C {gnd.sym} 670 350 0 0 {name=l1 lab=GND}
C {opin.sym} 740 310 0 0 {name=p59 lab=out}
C {003_Ideal_Circuits/ideal_opamp.sym} -740 250 0 0 {name=x7}
C {003_Ideal_Circuits/ideal_comparator.sym} 420 310 0 0 {name=x8}
C {003_Ideal_Circuits/ideal_inverter.sym} 670 310 0 0 {name=x9}
C {lab_wire.sym} 620 280 0 0 {name=p60 sig_type=std_logic lab=Comp}
C {003_Ideal_Circuits/ideal_inverter.sym} -230 520 2 0 {name=x10}
C {lab_wire.sym} -230 580 0 0 {name=p58 sig_type=std_logic lab=Vref}
C {gnd.sym} -200 460 0 0 {name=l2 lab=GND}
C {003_Ideal_Circuits/ideal_opamp.sym} 120 280 0 0 {name=x11}
C {capa.sym} 170 170 3 0 {name=C7
m=1
value=\{C2\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 10 370 0 0 {name=p61 sig_type=std_logic lab=Vcm}
C {lab_wire.sym} -150 390 0 0 {name=p1 sig_type=std_logic lab=Vcm}
C {lab_wire.sym} -1020 470 0 0 {name=p2 sig_type=std_logic lab=Vcm}
C {code_shown.sym} -1638 -549 0 0 {name=NGSPICE only_toplevel=true 
value="
.param temp=27 VT=0.25 Etrip=0.25 Vref=1.5 Vdd=1.5 Vcm=Vdd/2 C1=83f C2='12*C1'
.option method=gear reltol=1e-4 sparse 

.control
save V(Vin) V(Vint) V(out) V(Comp) V(phi1) V(phi2) V(diff2) V(trip) V(vfb)
tran 10n 5m
plot vin vint out comp diff2 xlimit 0 1MS
plot vin diff xlimit 0 1MS
plot phi1 phi2 xlimit 0 10US
plot comp vfb xlimit 0 10US
set wr_singlescale
set wr_vecnames
wrdata tb_ideal_dsm1.csv vin out

* FFT Analysis
linearize V(out)
fft V(out)
plot db(mag(V(out))) xlimit 10 100k ylimit -80 10
.endc
" }
C {switch_ngspice.sym} -1240 310 0 0 {name=S4 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -1020 310 0 0 {name=S1 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -1020 410 0 0 {name=S2 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {switch_ngspice.sym} -1240 410 0 0 {name=S3 model=SW1
device_model=".MODEL SW1 SW( VT=\{VT\} VH=0 RON=0.1 ROFF=100G )"}
C {lab_wire.sym} -230 -170 0 0 {name=p24 sig_type=std_logic lab=phi1}
C {lab_wire.sym} -230 -230 0 0 {name=p25 sig_type=std_logic lab=phi2}
C {lab_wire.sym} 10 250 0 0 {name=p3 sig_type=std_logic lab=diff2}
C {003_Ideal_Circuits/clock_tree_v1.sym} -360 -200 0 0 {name=x1}
C {gnd.sym} -360 -130 0 0 {name=l5 lab=GND}
