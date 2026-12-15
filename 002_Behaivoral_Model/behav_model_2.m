%% Init
clc
clearvars
clear global

%% Specifications
N = 64;             %Simulation length
fs = 1*10e6;        %Nyquist Sampling rate
Ts = 1/fs;           %time step
ov_samp = 512;       %oversampling rate
bw = 1*10e3;        %targeted bandwidth of the sigma-delta-modulator

%% Simulation

t = 0:Ts:(N-1)/fs;   %timeline start;step;end




