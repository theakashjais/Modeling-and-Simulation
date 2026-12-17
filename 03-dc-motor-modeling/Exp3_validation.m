%% Experiment 3 - Validation

% Load measurement data
data = load('Exp3_Validation_2Kg.mat');

% Extract measured signals
time = data.Zeit;
U_S = data.U_B;
i_A = data.i_A;
n_P = data.n_S;

% Create time-series signals
U_input = timeseries(U_S,time);
I_reference = timeseries(i_A,time);
n_reference = timeseries(n_P,time);

% Simulation duration
t_end = floor(time(end)/0.001)*0.001;