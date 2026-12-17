%% Experiment 3 - System Parameters
%% Electrical parameters
R_A = mean([2.561 2.537 2.557 ...
    2.667 2.672 2.676 ...
    2.691 2.701 2.711]);

L_A = 4.873e-3;

%% Mechanical parameters
i_G = 62;
r_P = 0.1;
J_P = 0.003;
J_M = 5.5e-5;
m_G = 2;
g = 9.81;

%% Derived parameters
J = J_M*i_G^2 + J_P + m_G*r_P^2;
M_L = m_G*g*r_P;

%% Experimental measurements
n_P = [2.448 -4.849 ...
    7.891 -10.220 ...
    13.369 -15.779 ...
    18.934 -21.114];

i_A_meas = [0.800 -0.186 ...
    0.826 -0.220 ...
    0.865 -0.231 ...
    0.883 -0.285];

U_S_meas = [3.915 -3.989 ...
    7.908 -7.967 ...
    11.932 -11.981 ...
    15.993 -15.990];

%% Machine constant
omega_P = 2*pi*n_P/60;

k_M_values = (U_S_meas-R_A*i_A_meas) ...
    ./(omega_P*i_G);

k_M = mean(k_M_values);

%% Frictional torque
M_F = k_M*i_A_meas*i_G - M_L;

%% Friction lookup table
LT1D_FRICTION = [
    omega_P(8), omega_P(6), omega_P(4), omega_P(2), ...
    -0.001, 0, 0.001, ...
    omega_P(1), omega_P(3), omega_P(5), omega_P(7);

    M_F(8), M_F(6), M_F(4), M_F(2), ...
    M_F(2), 0, M_F(1), ...
    M_F(1), M_F(3), M_F(5), M_F(7)
    ];

%% PT1 parameters
K_P = 1/R_A;
T = L_A/R_A;
