v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 -60 -140 -40 {lab=phi1}
N 140 -60 140 -40 {lab=phi2}
N -140 20 -140 40 {lab=gnd}
N -0 40 140 40 {lab=gnd}
N 140 20 140 40 {lab=gnd}
N -0 40 0 60 {lab=gnd}
N -140 40 -0 40 {lab=gnd}
C {vsource.sym} -140 -10 0 0 {name=Vphi1 value="PULSE(0V \{Vdd\} 0ns 0.1ns 0.1ns 0.4us 1us)" savecurrent=false}
C {vsource.sym} 140 -10 0 0 {name=Vphi2 value="PULSE(0V \{Vdd\} 0.5us 0.1ns 0.1ns 0.4us 1us)" savecurrent=false}
C {iopin.sym} -140 -60 3 0 {name=p1 lab=phi1
}
C {iopin.sym} 140 -60 3 0 {name=p2 lab=phi2}
C {iopin.sym} 0 60 1 0 {name=p3 lab=gnd
}
