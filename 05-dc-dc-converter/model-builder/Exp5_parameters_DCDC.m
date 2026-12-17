% Experiment 5 - measured parameters (Tables 5.7 and 5.8)
% Change B to match the selected measurement file.
B = 1;
L = 10e-3;
C = 100e-9;
U_D = 0.6;
R_lo_C = 0.2;
R_lo_nC = 0; % Initial value; tune separately for Tables 5.9/5.10
LT1D_R_load_1B = [0.621 1.431 2.228 3.071 4.777 7.406 10.042 12.744;
                  32.6 49.1 58.7 67.3 79.8 94.5 106.6 118.0];
LT1D_R_load_2B = [0.360 1.002 1.686 2.363 3.820 6.074 8.279 10.480;
                  11.3 20.2 25.9 29.7 36.6 44.1 50.2 55.6];
R_L_1B = mean([20.9 19.2 20.4 20.5 21.2 21.2 21.5 21.6]);
R_L_2B = mean([20.8 20.0 20.1 20.5 21.3 22.0 23.0 24.4]);
if B == 1
    R_L = R_L_1B;
elseif B == 2
    R_L = R_L_2B;
else
    error('B must be 1 or 2.');
end
