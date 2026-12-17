# Modeling & Simulation — Engineering Lab Portfolio

Selected coursework from the Modeling & Simulation practical in the Autonomous Vehicle Engineering program at Technische Hochschule Ingolstadt.

The portfolio focuses on translating physical equations into MATLAB/Simulink models, identifying parameters from measurements, and preparing simulation-to-measurement comparisons. It is an educational collection, not a production-ready automotive system.

## DC motor validation

The model uses recorded supply voltage to drive a geared DC motor. Two scopes compare the simulated current and shaft speed with measurements.

[![Signal flow in the DC motor validation model](03-dc-motor-modeling/diagrams/Exp3_Validation.png)](03-dc-motor-modeling/)

Each experiment below includes a schematic redrawn from its saved Simulink blocks and connections. Click a diagram in the experiment README for the full-size PNG.

## Experiments included

| Experiment | System | Methods | Status |
| --- | --- | --- | --- |
| [01 — Pendulum](01-pendulum-dynamics/) | Rotational mechanical system | Point-mass vs physical models, inertia and damping | Joint lab models and parameter scripts available |
| [02 — RLC resonant circuit](02-rlc-resonant-circuit/) | Second-order electrical system | Transfer functions, parameter identification, Bode analysis | Joint lab model and separate preliminary analysis |
| [03 — DC motor](03-dc-motor-modeling/) | Electromechanical drive with geared pulley and load | Armature dynamics, back EMF, torque, inertia, friction lookup table | Model and validation workflow available |
| [05 — DC-DC converter](05-dc-dc-converter/) | PWM-switched power converter with nonlinear lamp load | Switching logic, state equations, parameter lookup tables | Draft model and separate model-building script |

Experiment 04 (H-bridge-driven trolley) is not included in this selection because its complete model package is not currently available in the local folder.

## Tools

- MATLAB and Simulink (the included SLX models were saved with R2024b and R2026b)
- Control System Toolbox for the RLC transfer-function and Bode analysis

## Automotive relevance

The same modeling techniques are applied to electric drives, actuator control, electrical and power conversion systems, and simulation-based validation in vehicle engineering.

## Repository notes

- The original experiment numbers and internal MATLAB/Simulink filenames are preserved to avoid breaking script references.
- Original lab manuals, instructor/third-party utility files, raw recordings and generated simulation caches are intentionally omitted.
- Experiments 01 and 02 include joint lab work, shared with permission; original authorship metadata is preserved.
- Some MATLAB scripts include AI-assisted preparation from the coursework; these are labeled as preliminary or draft where applicable.
- The model files were inspected for archive integrity and structure, but have not been independently executed or validated for this portfolio.
- Several validation workflows require the original experiment measurement files. The individual experiment READMEs describe these dependencies.
