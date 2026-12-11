%%\ Init
clc; clearvars; close all

%%\ Parameter
mdl = 'second_order_sd_modulator';
fs  = 10e6;  Ts = 1/fs;
OSR = 64;
N   = 51;
fb  = 31;                      % Primzahl-Bin
fin = fb*fs/N;                 % kohärente Frequenz
A   = 0.5;

t = (0:N-1)'*Ts;
u = A*sin(2*pi*fin*t);

a1 = 0.2665; a2 = 0.2385; b1 = 0.2665;
c1 = 0.3418; c2 = 5.18;

%%\ Simulation
load_system(mdl); %[output:8ebe4ef4]
simIn = Simulink.SimulationInput(mdl);
simIn = simIn.setModelParameter( ...
    'StopTime', num2str(t(end)), ...
    'SaveOutput','on','OutputSaveName','yout', ...
    'ReturnWorkspaceOutputs','on');
simIn = simIn.setExternalInput(timeseries(u,t));
for p = {'a1','a2','b1','c1','c2'}
    simIn = simIn.setVariable(p{1}, eval(p{1}));
end
simOut = sim(simIn);

%%\ Signale auslesen
yout   = simOut.yout;
bits   = yout.getElement('bit_stream').Values.Data;
sig_in = yout.getElement('Sig_in').Values.Data;
st1    = yout.getElement('1st_stage').Values.Data;
st2    = yout.getElement('2nd_stage').Values.Data;
bits = bits(1:N); 

%%\ Zeitverlauf
figure
stairs(t(1:N)*1e6, bits(1:N)); hold on
plot(t(1:N)*1e6, sig_in(1:N)); grid on
xlabel('t / \mus'); ylabel('Amplitude'); legend('bit\_stream','Sig\_in')

%%\ Spektrum (Hann)
w  = hann(N);
Y  = fft(bits(:).*w)/(sum(w)/2);
P  = 20*log10(abs(Y(1:N/2))+1e-20);
f  = (0:N/2-1)'*fs/N;
figure; semilogx(f(2:end),P(2:end)); grid on
xlabel('f / Hz'); ylabel('dBFS'); title('Bitstream-Spektrum')

%%\ SNDR
bw   = floor(N/(2*OSR));
sigb = fb+1 + (-2:2);          % Signal-Bins (Index +1)
Pw   = abs(Y(1:bw)).^2;
Ps   = sum(Pw(sigb));
Pn   = sum(Pw(2:end)) - Ps;
SNDR = 10*log10(Ps/Pn);
fprintf('SNDR = %.1f dB, ENOB = %.2f\n', SNDR, (SNDR-1.76)/6.02);

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":21.7}
%---
%[output:8ebe4ef4]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Error using <a href=\"matlab:matlab.lang.internal.introspective.errorDocCallback('load_system', '\/usr\/local\/MATLAB\/R2026b\/toolbox\/simulink\/slx\/m\/load_system.m', 20)\" style=\"font-weight:bold\">load_system<\/a> (<a href=\"matlab: opentoline('\/usr\/local\/MATLAB\/R2026b\/toolbox\/simulink\/slx\/m\/load_system.m',20,0)\">line 20<\/a>)\nUnable to find system or file 'second_order_sd_modulator'."}}
%---
