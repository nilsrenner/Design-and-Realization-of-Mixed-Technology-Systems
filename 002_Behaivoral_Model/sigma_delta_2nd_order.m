%[text] ## Second Order Sigma-Delta Modulator (Behavioral Model)
%%\ Init
clc
clearvars
clear all
%[text] ### Specifications
N = 2;               %second order modulator
fs = 1*10e6;
Ts = 1/fs;
t = (0:Ts:1e-3);
u = sin(2*pi*1e3*t);
%[text] ### Simulink block
inputSignal = timeseries(u, t);
mdl = 'second_order_sd_modulator';

set_param(mdl, ... %[output:group:64003aba] %[output:93a7b2da]
    "SaveOutput", "on", ... %[output:93a7b2da]
    "OutputSaveName", "yout", ... %[output:93a7b2da]
    "ReturnWorkspaceOutputs", "on"); %[output:group:64003aba] %[output:93a7b2da]

a1 = 0.2665;
a2 = 0.2385;
b1 = 0.2665;
c1 = 0.3418;
c2 = 5.18;
eps = 0;

simIn = Simulink.SimulationInput(mdl);

simIn = simIn.setExternalInput(inputSignal);
simIn = simIn.setVariable("b1", b1);
simIn = simIn.setVariable("a1", a1);
simIn = simIn.setVariable("a2", a2);
simIn = simIn.setVariable("c1", c1);
simIn = simIn.setVariable("c2", c2);
simIn = simIn.setVariable("eps", eps);
simOut = sim(simIn);
%[text] ### Simulation Data Analysis
sig_in = simOut.yout;
bit_stream = simOut.yout;
%plot(sig_in,label="Signal In")
plot(sig_in)
%plot(bitstream, label="Quantizer out")
plot(bitstream)
grid on;
xlabel("Zeit");
ylabel("Quantisatorausgang")

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:93a7b2da]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Invalid Simulink object name: 'second_order_sd_modulator'.\n\nCaused by:\n    Error using <a href=\"matlab:matlab.lang.internal.introspective.errorDocCallback('sigma_delta_2nd_order', '\/home\/daniel\/eda\/designs\/Repo\/002_Behaivoral_Model\/sigma_delta_2nd_order.m', 16)\" style=\"font-weight:bold\">sigma_delta_2nd_order<\/a> (<a href=\"matlab: opentoline('\/home\/daniel\/eda\/designs\/Repo\/002_Behaivoral_Model\/sigma_delta_2nd_order.m',16,0)\">line 16<\/a>)\n    The block diagram 'second_order_sd_modulator' is not loaded."}}
%---
