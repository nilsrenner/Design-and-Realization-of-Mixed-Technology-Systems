%[text] ## Second Order Sigma-Delta Modulator (Behavioral Model)
%%\ Init
clc
clearvars
clear all
%[text] ### Specifications
N = 2               %second order modulator
fs = 1*10e6
Ts = 1/fs
%[text] ### Simulink block
mdl = 'second_order_sd_modulator'

a1 = 0.2665
a2 = 0.2385
b1 = 0.2665
c1 = 0.3418
c2 = 5.18

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
