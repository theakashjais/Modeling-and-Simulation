# Experiment 01 — Pendulum Dynamics

## Objective
Compare a mathematical point-mass pendulum with a physical pendulum, accounting for inertia, centre of gravity and damping. Investigate steel and styrofoam test masses and prepare simulation-to-measurement comparison.

## Block diagrams

These schematics show the blocks and connections saved in Simulink. The layout and labels have been redrawn for readability.

### Pendulum dynamics

[![Pendulum dynamics](diagrams/Exp1_pendulum.png)](diagrams/Exp1_pendulum.png)

[Open the Simulink file](Exp1_pendulum.slx)

### Measured and simulated pendulum angle

[![Measured and simulated pendulum angle](diagrams/Exp1_pendulum_validation.png)](diagrams/Exp1_pendulum_validation.png)

[Open the Simulink file](Exp1_pendulum_validation.slx)

## Files
- `Exp1_pendulum.slx`: nonlinear rotational dynamics model.
- `Exp1_pendulum_validation.slx`: recorded angle comparison.
- `Exp1_parameters_*.m`: four parameter sets, one per ball/material and modeling assumption.
- `Exp1_estimation_d.m`: energy-based damping estimate from the long measurement.

## Run simulation
Open the model directory in MATLAB with Simulink (original models saved in R2024b).
```matlab
run('Exp1_parameters_steel_phys.m')
phi0 = deg2rad(10); % Example initial angle, not a measured value
Tstop = 10;          % Example duration in seconds
open_system('Exp1_pendulum')
```

For validation, load your original pendulum measurement MAT file with `Zeit` and `Amplitude`, set `phi0 = deg2rad(Amplitude(1))` and `Tstop = Zeit(end)`, then open `Exp1_pendulum_validation`. The damping-estimation script uses `exp1_steel_long.mat` and matching parameters.

**Attribution and status:** Joint lab work, included with the contributor's confirmation of permission. Original model metadata and files are preserved. Raw measurement data omitted; model execution has not been independently verified.
