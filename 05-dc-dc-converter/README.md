# Experiment 05 — PWM DC-DC Converter

## Objective
Model a switched DC-DC converter using inductor current and output voltage as states. Represent a nonlinear lamp load with resistance lookup tables for one- and two-bulb configurations.

## Block diagrams

These schematics show the blocks and connections saved in Simulink. The layout and labels have been redrawn for readability.

### DC–DC converter draft

[![DC–DC converter draft](diagrams/Exp5_Model_DCDC.png)](diagrams/Exp5_Model_DCDC.png)

[Open the Simulink file](draft-model/Exp5_Model_DCDC.slx)

## Files
- [draft-model](draft-model/): original SLX and parameter script. The SLX is an intermediate model and still contains placeholder lookup tables.
- [model-builder](model-builder/): separate AI-assisted MATLAB script for constructing a more detailed converter model, including PWM switching, diode voltage, series resistance, state integration, and voltage/current comparison scopes.

## Usage
Run the builder in its own directory with MATLAB and Simulink:
```matlab
run('build_Exp5_Model_DCDC.m')
```
Select an original frequency/PWM PicoScope MAT recording with channels A–D and recording metadata. The script creates an SLX file and refuses to overwrite an existing one.

**Status:** Work in progress. The two versions are intentionally kept separate. The off-state resistance starts at zero as a tuning placeholder, and the draft model has unfilled lookup tables. Neither included implementation has been independently simulated or validated for this portfolio. Raw measurements are not included.
