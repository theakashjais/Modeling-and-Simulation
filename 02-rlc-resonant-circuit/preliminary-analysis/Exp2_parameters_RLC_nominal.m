% RLC experiment 2 - nominal component values, Table 2.1.
Rv = 470;      % ohm
Rd = 1000;     % ohm
RL = 0.8;      % ohm
L = 2e-3;      % henry
C = 1e-6;      % farad
% Transfer function for the circuit in Praktikum_engl.pdf, Figure 2.3.
% Input: oscilloscope channel A (voltage before Rv).
% Output: oscilloscope channel B (voltage across the parallel branches).
num = [L, RL];
den = [Rv*C*L, L*(1 + Rv/Rd) + Rv*C*RL, RL*(1 + Rv/Rd) + Rv];
G = tf(num, den);  % Requires Control System Toolbox.
