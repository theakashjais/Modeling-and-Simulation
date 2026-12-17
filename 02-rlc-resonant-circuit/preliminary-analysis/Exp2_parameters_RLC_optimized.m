% RLC experiment 2 - calculated optimized damping resistance Rd.
% Automatically recalculates after Table 2.3 resistor placeholders are corrected.
run('Exp2_parameters_RLC_measured.m');

% The positive peaks M1 and M2, and peak-to-peak periods from Table 2.9:
M1 = [0.51636582613 0.608209311962 0.517655014992];
M2 = [0.300937652588 0.352703005075 0.298471778631];
tau_peaks = [0.000299376007888 0.00029948799153 0.000299880007901]; % seconds

Lambda = log(M1 ./ M2);
D = Lambda ./ sqrt(4*pi^2 + Lambda.^2);
omega0 = 2*pi ./ (tau_peaks .* sqrt(1-D.^2));
b = 2*D ./ omega0;
% b = [L*(1+Rv/Rd)+Rv*C*RL] / [RL*(1+Rv/Rd)+Rv]
k = (b*Rv - Rv*C*RL) ./ (L - b*RL);
Rd_individual = Rv ./ (k - 1);
Rd = mean(Rd_individual);
if any(~isfinite(Rd_individual)) || any(Rd_individual <= 0)
    error('Rd identification failed. Check peak measurements and resistor readings.');
end
fprintf('Optimized Rd = %.3f ohm; individual estimates: ', Rd);
fprintf('%.3f  ', Rd_individual); fprintf('\n');
% Transfer function for the circuit in Praktikum_engl.pdf, Figure 2.3.
% Input: oscilloscope channel A (voltage before Rv).
% Output: oscilloscope channel B (voltage across the parallel branches).
num = [L, RL];
den = [Rv*C*L, L*(1 + Rv/Rd) + Rv*C*RL, RL*(1 + Rv/Rd) + Rv];
G = tf(num, den);  % Requires Control System Toolbox.
