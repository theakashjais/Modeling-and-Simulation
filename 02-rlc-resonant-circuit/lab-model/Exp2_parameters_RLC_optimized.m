%% Exp2_parameters_RLC_optimized.m
% RLC resonant circuit - measured parameters, R_d optimised (Table 2.9)

R_v = 474.8;      % multimeter, Table 2.3 [Ohm]
R_d = 780.3;      % optimised, mean value Table 2.9 [Ohm]
R_L = 0.805;      % multimeter, Table 2.3 [Ohm]
L   = 2.20e-3;    % from Exp2_L, Table 2.8 [H]
C   = 1.041e-6;   % from Exp2_C, Table 2.7 [F]

num = [L, R_L];
den = [R_v*L*C,  L*(1+R_v/R_d) + R_v*R_L*C,  R_v + R_L*(1+R_v/R_d)];

G = tf(num, den)