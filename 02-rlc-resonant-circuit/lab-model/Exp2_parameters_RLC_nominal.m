%% Exp2_parameters_RLC_nominal.m
% RLC resonant circuit - nominal parameters (Table 2.1)

R_v = 470;        % series resistor [Ohm]
R_d = 1000;       % damping resistor [Ohm]
R_L = 0.8;        % winding resistance of the coil [Ohm]
L   = 2e-3;       % inductance [H]
C   = 1e-6;       % capacitance [F]

% transfer function G(s) = num(s) / den(s)
num = [L, R_L];
den = [R_v*L*C,  L*(1+R_v/R_d) + R_v*R_L*C,  R_v + R_L*(1+R_v/R_d)];

G = tf(num, den)