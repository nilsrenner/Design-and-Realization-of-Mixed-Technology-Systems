v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -1050 -200 -1050 -170 {lab=0}
N -1050 -290 -1050 -260 {lab=v_in}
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
N -1030 260 -920 260 {lab=v_in}
N -750 260 -690 260 {lab=#net4}
N -390 260 -240 260 {lab=#net1}
N -510 260 -450 260 {lab=#net3}
N -860 260 -750 260 {lab=#net4}
N -510 370 -510 380 {lab=0}
N 760 210 770 210 {lab=#net5}
N 870 160 970 160 {lab=v_out}
N 810 160 870 160 {lab=v_out}
N 810 220 810 330 {lab=0}
N 760 110 780 110 {lab=#net5}
N 840 110 870 110 {lab=v_out}
N 730 170 770 170 {lab=0}
N 730 170 730 330 {lab=0}
N 370 210 490 210 {lab=#net6}
N 490 210 490 260 {lab=#net6}
N 250 210 250 260 {lab=#net7}
N 760 110 760 210 {lab=#net5}
N 870 110 870 160 {lab=v_out}
N 250 210 310 210 {lab=#net7}
N 610 210 760 210 {lab=#net5}
N 490 210 550 210 {lab=#net6}
N 140 210 250 210 {lab=#net7}
N 490 320 490 330 {lab=0}
N -750 370 -750 600 {lab=#net8}
N 250 600 970 600 {lab=#net8}
N 250 320 250 600 {lab=#net8}
N -750 600 250 600 {lab=#net8}
C {bindkeys_cheatsheet.sym} -260 -500 0 0 {}
C {simulator_commands_shown.sym} -1020 -650 0 0 {
name=Libs_Ngspice1
simulator=ngspice
only_toplevel=false
value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
"
      }
C {simulator_commands_shown.sym} -1025 -880 0 0 {name=spice
only_toplevel=false 
value="
.ac dec 100 1 3k
*.tran
.save all
.control
run 
*plot v_out
plot db(v_out_lp/v_in) db(v_out_hp/v_in) db(v_out_cross/v_in) 

.endc
"
      }
C {gnd.sym} -1050 -170 0 0 {name=l3 lab=0}
C {vsource.sym} -1050 -230 0 0 {name=vin value=AC 1 savecurrent=false ac=1}
C {lab_pin.sym} -1050 -290 1 0 {name=p2 sig_type=std_logic lab=v_in}
C {title.sym} -1010 1090 0 0 {name=Top Level Testbench author="Albinger, Renner"}
C {lab_pin.sym} -1030 260 0 0 {name=p1 sig_type=std_logic lab=v_in}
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
C {lab_pin.sym} 970 160 0 1 {name=p5 sig_type=std_logic lab=v_out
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
