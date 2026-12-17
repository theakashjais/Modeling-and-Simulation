%% Exp1_estimation_d.m
% Estimation of the damping coefficient d (eq. 1.18)
% BEFORE running: run the matching parameter script (provides m, l, g)

% load measurement (long measurement) 
load('exp1_steel_long.mat');        % -> Zeit, Amplitude [deg]
%load('exp1_styrofoam_long.mat');

% a) max. deflection at start and end (read with Data Tips)
phi1 = 43.60;                       % first maximum [deg]
phi2 = 18.4;                       % last maximum [deg]

% b) angular velocity (difference quotient, eq. 1.20)
Amplitude_rad = deg2rad(Amplitude);
omega = diff(Amplitude_rad) ./ diff(Zeit);

% c) integral of omega^2 as a sum (eq. 1.21)
Integral = sum(omega.^2 .* diff(Zeit));

% d) damping coefficient (eq. 1.18)
d_est = m*g*l * (cos(deg2rad(phi2)) - cos(deg2rad(phi1))) / Integral