B = 1;                 % Set to 2 for the two-bulb recordings
L = 10e-3;             % H
C_filter = 100e-9;     % F
U_D = 0.6;             % V
R_lo_C = 0.2;          % Ohm, switch on
R_lo_nC = 0;           % Ohm, starting value before tuning

R_L_by_bulb = [20.8125, 21.5125];
R_L = R_L_by_bulb(B);

LT1D_R_load_1B = [
    0.621  1.431  2.228  3.071  4.777  7.406  10.042  12.744
    32.6   49.1   58.7   67.3   79.8   94.5   106.6   118.0
    ];

LT1D_R_load_2B = [
    0.360  1.002  1.686  2.363  3.820  6.074  8.279  10.480
    11.3   20.2   25.9   29.7   36.6   44.1   50.2   55.6
    ];