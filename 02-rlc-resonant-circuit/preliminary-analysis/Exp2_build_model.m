% Run this script in MATLAB WITH SIMULINK to create Exp2_Model_RLC.slx.
% Recommended first: run('Exp2_parameters_RLC_nominal.m');
%                    Exp2_import_local('Exp2_SQ_1.mat')
% Then:               run('Exp2_build_model.m')
model = 'Exp2_Model_RLC';
if ~exist('num','var') || ~exist('den','var')
    run('Exp2_parameters_RLC_nominal.m');
end
if ~bdIsLoaded(model)
    if exist([model '.slx'],'file')
        load_system(model);
    else
        new_system(model);
    end
end
% Rebuild from scratch if it contains blocks from a prior run.
blocks = find_system(model,'SearchDepth',1,'Type','Block');
for ii = 1:numel(blocks)
    if ~strcmp(blocks{ii}, model)
        delete_block(blocks{ii});
    end
end
add_block('simulink/Sources/From Workspace',[model '/InputRecorded'], ...
          'VariableName','Input','Position',[45 85 170 125]);
add_block('simulink/Sources/From Workspace',[model '/OutputRecorded'], ...
          'VariableName','Output','Position',[45 230 170 270]);
add_block('simulink/Continuous/Transfer Fcn',[model '/RLC_TransferFcn'], ...
          'Numerator','num','Denominator','den','Position',[230 83 400 128]);
add_block('simulink/Signal Routing/Mux',[model '/Mux'], ...
          'Inputs','2','Position',[470 115 475 255]);
add_block('simulink/Sinks/Scope',[model '/Scope'], ...
          'Position',[560 166 605 204]);
add_block('simulink/Sinks/To Workspace',[model '/SimulatedOutput'], ...
          'VariableName','SimulatedOutput','SaveFormat','Timeseries', ...
          'Position',[445 50 565 80]);
add_line(model,'InputRecorded/1','RLC_TransferFcn/1','autorouting','on');
add_line(model,'RLC_TransferFcn/1','Mux/1','autorouting','on');
add_line(model,'RLC_TransferFcn/1','SimulatedOutput/1','autorouting','on');
add_line(model,'OutputRecorded/1','Mux/2','autorouting','on');
add_line(model,'Mux/1','Scope/1','autorouting','on');
set_param(model,'SolverType','Fixed-step','Solver','ode3', ...
         'FixedStep','1e-6','StopTime','Time(end)');
save_system(model,[model '.slx']);
open_system(model);
disp('Model saved: Exp2_Model_RLC.slx');
