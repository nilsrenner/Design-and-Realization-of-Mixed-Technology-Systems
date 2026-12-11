v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 260 -230 260 {lab=#net1}
N -130 210 80 210 {lab=#net2}
N -190 210 -130 210 {lab=#net2}
N -190 270 -190 380 {lab=0}
N -240 160 -220 160 {lab=#net1}
N -160 160 -130 160 {lab=#net2}
N -270 220 -230 220 {lab=0}
N -270 220 -270 380 {lab=0}
N -630 260 -510 260 {lab=#net3}
N -510 260 -510 310 {lab=#net3}
N -750 260 -750 310 {lab=#net4}
N -240 160 -240 260 {lab=#net1}
N -130 160 -130 210 {lab=#net2}
N -1030 260 -920 260 {lab=vin}
N -750 260 -690 260 {lab=#net4}
N -390 260 -240 260 {lab=#net1}
N -510 260 -450 260 {lab=#net3}
N -860 260 -750 260 {lab=#net4}
N -510 370 -510 380 {lab=0}
N 760 210 770 210 {lab=#net5}
N 870 160 970 160 {lab=out}
N 810 160 870 160 {lab=out}
N 810 220 810 330 {lab=0}
N 760 110 780 110 {lab=#net5}
N 840 110 870 110 {lab=out}
N 730 170 770 170 {lab=0}
N 730 170 730 330 {lab=0}
N 370 210 490 210 {lab=#net6}
N 490 210 490 260 {lab=#net6}
N 250 210 250 260 {lab=#net7}
N 760 110 760 210 {lab=#net5}
N 870 110 870 160 {lab=out}
N 250 210 310 210 {lab=#net7}
N 610 210 760 210 {lab=#net5}
N 490 210 550 210 {lab=#net6}
N 140 210 250 210 {lab=#net7}
N 490 320 490 330 {lab=0}
N -750 370 -750 600 {lab=v_back}
N 250 600 970 600 {lab=v_back}
N 250 320 250 600 {lab=v_back}
N -750 600 250 600 {lab=v_back}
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
N -570 -170 -570 -150 {lab=GND}
N -200 -180 -200 -160 {lab=GND}
N -210 -250 -200 -250 {lab=phi2}
N -200 -250 -200 -240 {lab=phi2}
N -580 -240 -570 -240 {lab=phi1}
N -570 -240 -570 -230 {lab=phi1}
N -710 -70 -700 -70 {lab=Vcm}
N -700 -70 -700 -60 {lab=Vcm}
N -800 -70 -790 -70 {lab=Vdd}
N -790 -70 -790 -60 {lab=Vdd}
N -910 -70 -900 -70 {lab=Vref}
N -900 -70 -900 -60 {lab=Vref}
N -1010 -80 -1000 -80 {lab=trip}
N -1000 -80 -1000 -70 {lab=trip}
N -1060 -60 -1040 -60 {lab=Vdd}
C {bindkeys_cheatsheet.sym} -260 -500 0 0 {}
C {title.sym} -1010 1090 0 0 {name=Top Level Testbench author="Albinger, Renner"}
C {lab_pin.sym} -1030 260 0 0 {name=p1 sig_type=std_logic lab=vin}
C {capa.sym} -190 160 3 0 {name=C1
m=1
value=C
footprint=1206
device="ceramic capacitor"}
C {vcvs.sym} -190 240 0 0 {name=E2 value=1e6}
C {gnd.sym} -190 380 0 0 {name=l2 lab=0}
C {gnd.sym} -270 380 0 0 {name=l1 lab=0}
C {capa.sym} -660 260 3 0 {name=C2
m=1
value=C
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -510 380 0 0 {name=l4 lab=0}
C {capa.sym} 810 110 3 0 {name=C3
m=1
value=C
footprint=1206
device="ceramic capacitor"}
C {vcvs.sym} 810 190 0 0 {name=E1 value=1e6}
C {lab_pin.sym} 970 160 0 1 {name=p5 sig_type=std_logic lab=out
}
C {gnd.sym} 810 330 0 0 {name=l5 lab=0}
C {gnd.sym} 730 330 0 0 {name=l6 lab=0}
C {capa.sym} 340 210 3 0 {name=C4
m=1
value=C
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 490 330 0 0 {name=l7 lab=0}
C {switch_ngspice.sym} -890 260 3 0 {name=S1 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -750 340 0 0 {name=S3 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 110 210 3 0 {name=S5 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 580 210 3 0 {name=S6 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -420 260 3 0 {name=S2 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} -510 340 0 0 {name=S4 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 250 290 0 0 {name=S7 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 490 290 0 0 {name=S8 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {lab_pin.sym} 970 600 0 1 {name=p3 sig_type=std_logic lab=v_back

}
C {lab_pin.sym} -790 340 0 0 {name=p4 sig_type=std_logic lab=phi2
}
C {lab_pin.sym} -550 340 0 0 {name=p6 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} -420 300 3 0 {name=p7 sig_type=std_logic lab=phi2
}
C {vsource.sym} -1180 -30 0 0 {name=Vin1 
value="SINE(1.5 1.4 1k)" 
savecurrent=false}
C {vsource.sym} -900 -30 0 0 {name=Vref value=\{Vref\} savecurrent=false}
C {vsource.sym} -790 -30 0 0 {name=Vdd value=\{Vdd\} savecurrent=false}
C {vsource.sym} -700 -30 0 0 {name=Vcm value=\{Vcm\} savecurrent=false}
C {vsource.sym} -570 -200 0 0 {name=Vphi1 value="PULSE(0V 3V 0ns 0.1ns 0.1ns 0.4us 1us)" savecurrent=false}
C {vsource.sym} -200 -210 0 0 {name=Vphi2 value="PULSE(0V 3V 0.5us 0.1ns 0.1ns 0.4us 1us)" savecurrent=false}
C {vcvs.sym} -1000 -40 0 0 {name=Etrip value=\{Etrip\}}
C {lab_wire.sym} -1190 -70 0 0 {name=p8 sig_type=std_logic lab=Vin}
C {gnd.sym} -1180 10 0 0 {name=l8 lab=GND}
C {gnd.sym} -1000 10 0 0 {name=l9 lab=GND}
C {gnd.sym} -900 20 0 0 {name=l10 lab=GND}
C {gnd.sym} -790 20 0 0 {name=l11 lab=GND}
C {gnd.sym} -700 20 0 0 {name=l12 lab=GND}
C {gnd.sym} -570 -150 0 0 {name=l13 lab=GND}
C {gnd.sym} -200 -160 0 0 {name=l14 lab=GND}
C {lab_wire.sym} -1010 -80 0 0 {name=p19 sig_type=std_logic lab=trip}
C {lab_wire.sym} -910 -70 0 0 {name=p21 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -800 -70 0 0 {name=p22 sig_type=std_logic lab=Vdd}
C {lab_wire.sym} -710 -70 0 0 {name=p23 sig_type=std_logic lab=Vcm}
C {lab_wire.sym} -580 -240 0 0 {name=p24 sig_type=std_logic lab=phi1}
C {lab_wire.sym} -210 -250 0 0 {name=p25 sig_type=std_logic lab=phi2}
C {lab_wire.sym} -1060 -60 0 0 {name=p26 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -890 300 3 0 {name=p9 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} -790 360 0 0 {name=p11 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -550 360 0 0 {name=p10 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -870 300 3 0 {name=p12 sig_type=std_logic lab=trip

}
C {lab_pin.sym} -400 300 3 0 {name=p13 sig_type=std_logic lab=trip

}
C {lab_pin.sym} 600 250 3 0 {name=p14 sig_type=std_logic lab=trip

}
C {lab_pin.sym} 130 250 3 0 {name=p15 sig_type=std_logic lab=trip

}
C {lab_pin.sym} 210 310 0 0 {name=p16 sig_type=std_logic lab=trip

}
C {lab_pin.sym} 450 310 0 0 {name=p17 sig_type=std_logic lab=trip

}
C {lab_pin.sym} 450 290 0 0 {name=p18 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} 110 250 3 0 {name=p20 sig_type=std_logic lab=phi1
}
C {lab_pin.sym} 580 250 3 0 {name=p27 sig_type=std_logic lab=phi2
}
C {lab_pin.sym} 210 290 0 0 {name=p28 sig_type=std_logic lab=phi2
}
C {code_shown.sym} -1648 -529 0 0 {name=NGSPICE only_toplevel=true 
value="
.param temp=27 Etrip=0.5 Vref=3 Vdd=3 Vcm=Vdd/2 C1=0.25p C2=1p
.option method=gear reltol=1e-4 sparse 

.control
save V(Vin) V(Vint) V(out)
tran 10n 5m
plot vin out
set wr_singlescale
set wr_vecnames
wrdata tb_ideal_dsm1.csv vin out

* FFT Analysis
linearize V(out)
fft V(out)
plot db(mag(V(out))) xlimit 10 100k ylimit -80 10
.endc
" }
