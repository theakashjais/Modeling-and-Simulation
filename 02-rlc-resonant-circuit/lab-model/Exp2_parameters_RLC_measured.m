%% Exp2_parameters_RLC_measured.m
% RLC resonant circuit - measured parameters (Tables 2.3, 2.7, 2.8)

R_v = 474.8;      % multimeter, Table 2.3 [Ohm]
R_d = 997.6;      % multimeter, Table 2.3 [Ohm]
R_L = 0.805;      % multimeter, Table 2.3 [Ohm]
L   = 2.20e-3;    % from Exp2_L, Table 2.8 [H]
C   = 1.041e-6;   % from Exp2_C, Table 2.7 [F]

% transfer function G(s) = num(s) / den(s)
num = [L, R_L];
den = [R_v*L*C,  L*(1+R_v/R_d) + R_v*R_L*C,  R_v + R_L*(1+R_v/R_d)];

G = tf(num, den)