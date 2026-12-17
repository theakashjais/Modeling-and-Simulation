% RLC experiment 2 - measured component values.
% IMPORTANT: the four resistance readings in Table 2.3 were not uploaded.
% Replace the FOUR NOMINAL PLACEHOLDERS below with your actual multimeter values.
R_47_measured   = 47;      % <-- REPLACE WITH TABLE 2.3, ohm
R_470_measured  = 470;     % <-- REPLACE WITH TABLE 2.3, ohm
R_1000_measured = 1000;    % <-- REPLACE WITH TABLE 2.3, ohm
R_coil_measured = 0.8;     % <-- REPLACE WITH TABLE 2.3 INCLUDING WIRES, ohm

Rv = R_470_measured;
Rd = R_1000_measured;
RL = R_coil_measured;

% From Exp2_C.mat: time constants of the first three rising edges (seconds).
cap_time_constants = [0.00108124229028, 0.00108313620402, 0.00108097537811];
C = mean(cap_time_constants) / (50 + R_1000_measured);

% From Exp2_L.mat (2500 Hz): output/input sinusoidal amplitude ratio.
L_gain_ratio = 0.586515622288;
omega_L = 2*pi*2500;
L = sqrt((L_gain_ratio^2 * (R_47_measured + RL)^2 - RL^2) / ...
         (omega_L^2 * (1 - L_gain_ratio^2)));

% Transfer function for the circuit in Praktikum_engl.pdf, Figure 2.3.
% Input: oscilloscope channel A (voltage before Rv).
% Output: oscilloscope channel B (voltage across the parallel branches).
num = [L, RL];
den = [Rv*C*L, L*(1 + Rv/Rd) + Rv*C*RL, RL*(1 + Rv/Rd) + Rv];
G = tf(num, den);  % Requires Control System Toolbox.
