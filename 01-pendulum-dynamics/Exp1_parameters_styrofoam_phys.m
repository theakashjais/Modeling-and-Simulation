%% Exp1_parameters_styrofoam_phys.m
% styrofoam ball, physical pendulum

g   = 9.81;        % gravity

% measured values (Table 1.1)
m_B = 0.0047;      % ball mass: 4.7 g -> kg
r_B = 0.0341;      % ball radius: 3.41 cm -> m
l_R = 0.576;       % rod length: 57.6 cm -> m
s   = 0.011;       % screw-in depth: 1.1 cm -> m

% eq. 1.2: distance pivot A -> ball centre
l_B = l_R - s + r_B;

% additional parameters for the physical pendulum
m_R = 0.0777;      % rod mass: 77.7 g -> kg
m_M = 0.4;         % mounting mass (CAD) [kg]
J_M = 3.4602e-5;   % mounting inertia (CAD) [kg m^2]

% physical pendulum: ball + rod + mounting
m     = m_M + m_R + m_B;                  % eq. 1.6
J_B_A = 2/5*m_B*r_B^2 + m_B*l_B^2;        % eq. 1.8  ball (+ Steiner)
J_R_A = 1/3*m_R*l_R^2;                    % eq. 1.10 rod  (+ Steiner)
J     = J_M + J_R_A + J_B_A;              % eq. 1.11 total
l     = (m_R*l_R/2 + m_B*l_B) / m;        % eq. 1.12 centre of gravity

% damping: first step without damping
d = 0.0018;