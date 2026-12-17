%% Exp1_parameters_steel_math.m
% steel ball, mathematical pendulum

g   = 9.81;        % gravity

% measured values (Table 1.1)
m_B = 1.396;       % ball mass: 1396 g -> kg
r_B = 0.036;       % ball radius: 3.60 cm -> m
l_R = 0.576;       % rod length: 57.6 cm -> m
s   = 0.011;       % screw-in depth: 1.1 cm -> m

% eq. 1.2: distance pivot A -> ball centre
l_B = l_R - s + r_B;

% mathematical pendulum: only the ball, as a point mass
m = m_B;           % mass
l = l_B;           % pendulum length
J = m * l^2;       % eq. 1.4

% damping: first step without damping
d = 0.0023;