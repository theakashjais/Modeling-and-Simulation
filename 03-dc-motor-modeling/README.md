# Experiment 03 — DC Motor Modeling and Validation

## Objective
Model the electrical armature and mechanical drivetrain dynamics of a geared DC motor lifting a load. Use identified electrical parameters, machine constant, equivalent inertia and a friction-torque lookup table.

## Block diagrams

These schematics show the blocks and connections saved in Simulink. The layout and labels have been redrawn for readability.

### DC motor step response

[![DC motor step response](diagrams/Exp3_DC_Motor.png)](diagrams/Exp3_DC_Motor.png)

[Open the Simulink file](Exp3_DC_Motor.slx)

### Current and speed validation

[![Current and speed validation](diagrams/Exp3_Validation.png)](diagrams/Exp3_Validation.png)

[Open the Simulink file](Exp3_Validation.slx)

## Model structure
The motor equations couple armature current, back EMF, torque and angular velocity. The mechanical part includes the equivalent inertia, load torque and experimentally estimated friction.

## Files
- `Exp3_parameters.m`: parameter estimation and friction-table construction.
- `Exp3_DC_Motor.slx`: step-input simulation model.
- `Exp3_validation.m`: imports measured voltage, current and speed.
- `Exp3_Validation.slx`: compares simulated and recorded signals.

## Run simulation
Open MATLAB R2026b with Simulink, change to this directory and run:
```matlab
run('Exp3_parameters.m')
open_system('Exp3_DC_Motor')
```

For validation, supply your original `Exp3_Validation_2Kg.mat` file (variables `Zeit`, `U_B`, `i_A`, `n_S`), then run:
```matlab
run('Exp3_parameters.m')
run('Exp3_validation.m')
open_system('Exp3_Validation')
```

Inspect solver settings and scopes before running. The original measurements are not part of this public-ready collection.

**Status:** Existing models and parameter/validation scripts. Archive integrity and block structure checked; numerical execution and measurement agreement have not been independently verified.
