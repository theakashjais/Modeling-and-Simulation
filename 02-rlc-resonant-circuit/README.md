# Experiment 02 — RLC Resonant Circuit

## Objective
Model a resonant electrical circuit, compare frequency-response predictions and measured amplitude/phase points, and estimate damping from time-domain transients.

## Block diagrams

These schematics show the blocks and connections saved in Simulink. The layout and labels have been redrawn for readability.

### RLC circuit response

[![RLC circuit response](diagrams/Exp2_Model_RLC.png)](diagrams/Exp2_Model_RLC.png)

[Open the Simulink file](lab-model/Exp2_Model_RLC.slx)

## Original group model

The [lab-model](lab-model/) folder contains the original R2024b Simulink model and its nominal, measured and optimized parameter scripts. These are jointly developed lab files, included with permission. The model requires numeric workspace vectors `Time`, `Input` and `Output`. Use the original oscilloscope MAT recording and run its corresponding parameter script; the recorded signals and instructor import tools are not included.

## Preliminary analysis files

The [preliminary-analysis](preliminary-analysis/) folder contains a separate AI-assisted analysis workflow; do not mix it with the original group model because it uses a different workspace signal format.
- `Exp2_parameters_RLC_nominal.m`: nominal component values and transfer function.
- `Exp2_parameters_RLC_measured.m`: parameter estimation from capacitor/inductor measurements, with **four nominal resistance placeholders**.
- `Exp2_parameters_RLC_optimized.m`: estimates damping resistance from successive peaks.
- `Exp2_measured_points.m`: extracted frequency-response points.
- `Exp2_generate_bode_plots.m`: generates Bode comparisons.
- `Exp2_import_local.m`: imports an original oscilloscope MAT recording.
- `Exp2_build_model.m`: constructs the Simulink model; use only in a fresh writable folder because the script rebuilds existing blocks.

## Usage (MATLAB with Control System Toolbox and Simulink)
Run from the preliminary-analysis directory. The nominal transfer function can be inspected without measurement data:
```matlab
run('Exp2_parameters_RLC_nominal.m')
bode(G)
```

For recorded-signal simulation, supply the original `Exp2_SQ_1.mat` recording in the same folder and run:
```matlab
Exp2_import_local('Exp2_SQ_1.mat')
run('Exp2_build_model.m')
```

**Status:** Preliminary AI-assisted analysis scripts. The measured/optimized parameter sets require corrected multimeter values before their results can be interpreted as measured results. The separate original group SLX model is included above; raw recordings are omitted.
