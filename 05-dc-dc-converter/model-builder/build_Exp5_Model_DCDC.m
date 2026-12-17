% Run in MATLAB with Simulink, alongside Exp5_parameters_DCDC.m.
% Select one of the exported PicoScope MAT files (Freq... rather than Rload...).
run('Exp5_parameters_DCDC.m');
[f,p] = uigetfile('*.mat','Select Experiment 5 converter measurement');
if isequal(f,0), return; end
raw = load(fullfile(p,f));
if endsWith(f,'_2B.mat'), B=2; R_L=R_L_2B; else, B=1; R_L=R_L_1B; end
n = min([double(raw.Length),numel(raw.A),numel(raw.B),numel(raw.C),numel(raw.D)]);
Time = (0:n-1)'*double(raw.Tinterval);
U_in = double(raw.A(1:n)); U_in=U_in(:);
U_out = double(raw.B(1:n)); U_out=U_out(:);
D = double(raw.C(1:n)); D=D(:);
i_out = double(raw.D(1:n)); i_out=i_out(:);
% For recordings starting in steady-state, estimate starting coil current
% from measured load current. Refine if needed; not directly measured.
i_L_0 = i_out(1); U_out_0 = U_out(1);
mdl = 'Exp5_Model_DCDC';
if bdIsLoaded(mdl), error('Close the existing model before rebuilding.'); end
if exist([mdl '.slx'],'file'), error('Rename the existing SLX before rebuilding to avoid overwriting.'); end
load_system('simulink'); new_system(mdl); open_system(mdl);
set_param(mdl,'SolverType','Fixed-step','Solver','ode3','FixedStep','1e-6','StopTime','Time(end)');
blk(mdl,'Sources/From Workspace','Measured_D',[30 55 145 85],'VariableName','[Time D]','Interpolate','off');
blk(mdl,'Sources/From Workspace','Measured_Uin',[30 130 145 160],'VariableName','[Time U_in]');
sub(mdl,'Switching Signal',[205 40 355 175]);
sub(mdl,'DC-DC Converter',[425 40 605 175]);
blk(mdl,'Sources/From Workspace','Measured_Uout',[420 225 555 255],'VariableName','[Time U_out]');
blk(mdl,'Sources/From Workspace','Measured_iout',[420 310 555 340],'VariableName','[Time i_out]');
blk(mdl,'Sinks/Scope','Voltage comparison',[710 55 755 100],'NumInputPorts','2');
blk(mdl,'Sinks/Scope','Current comparison',[710 210 755 255],'NumInputPorts','2');
s=[mdl '/Switching Signal'];
blk(s,'Ports & Subsystems/In1','D',[25 35 55 55],'Port','1');
blk(s,'Ports & Subsystems/In1','U_in',[25 100 55 120],'Port','2');
blk(s,'Logic and Bit Operations/Compare To Constant','D greater than 1_5',[100 25 210 65],'const','1.5','relop','>');
blk(s,'Sources/Constant','Negative diode voltage',[135 165 205 195],'Value','-U_D');
blk(s,'Signal Routing/Switch','Select voltage',[275 95 330 155],'Criteria','u2 ~= 0');
blk(s,'Ports & Subsystems/Out1','U',[405 115 435 135],'Port','1');
blk(s,'Ports & Subsystems/Out1','d',[405 35 435 55],'Port','2');
ln(s,'D/1','D greater than 1_5/1'); ln(s,'D greater than 1_5/1','Select voltage/2'); ln(s,'D greater than 1_5/1','d/1');
ln(s,'U_in/1','Select voltage/1'); ln(s,'Negative diode voltage/1','Select voltage/3'); ln(s,'Select voltage/1','U/1');
s=[mdl '/DC-DC Converter'];
blk(s,'Ports & Subsystems/In1','U',[25 70 55 90],'Port','1');
blk(s,'Ports & Subsystems/In1','d',[25 205 55 225],'Port','2');
blk(s,'Sources/Constant','R_lo_C',[85 165 150 190],'Value','R_lo_C');
blk(s,'Sources/Constant','R_lo_nC',[85 245 150 270],'Value','R_lo_nC');
blk(s,'Signal Routing/Switch','R_lo',[190 180 235 240],'Criteria','u2 ~= 0');
blk(s,'Sources/Constant','R_L',[195 295 235 325],'Value','R_L');
blk(s,'Math Operations/Sum','R_total',[280 210 310 260],'Inputs','++');
blk(s,'Math Operations/Product','Series voltage drop',[355 205 390 260]);
blk(s,'Math Operations/Sum','Inductor voltage',[150 60 180 115],'Inputs','+--');
blk(s,'Math Operations/Gain','Inverse L',[220 65 280 105],'Gain','1/L');
blk(s,'Continuous/Integrator','i_L',[325 65 365 105],'InitialCondition','i_L_0');
blk(s,'Math Operations/Sum','Capacitor current',[450 65 480 105],'Inputs','+-');
blk(s,'Math Operations/Gain','Inverse C',[515 65 575 105],'Gain','1/C');
blk(s,'Continuous/Integrator','U_out state',[610 65 650 105],'InitialCondition','U_out_0');
sub(s,'Load Resistance',[550 325 695 395]);
blk(s,'Math Operations/Divide','i_out calc',[745 205 790 250]);
blk(s,'Ports & Subsystems/Out1','U_out',[865 75 895 95],'Port','1');
blk(s,'Ports & Subsystems/Out1','i_out',[865 215 895 235],'Port','2');
s=[s '/Load Resistance'];
blk(s,'Ports & Subsystems/In1','U_out',[25 90 55 110]);
blk(s,'Lookup Tables/1-D Lookup Table','LT1D_R_load_2B',[110 25 240 75],'BreakpointsForDimension1','LT1D_R_load_2B(1,:)','Table','LT1D_R_load_2B(2,:)','ExtrapMethod','Clip');
blk(s,'Lookup Tables/1-D Lookup Table','LT1D_R_load_1B',[110 145 240 195],'BreakpointsForDimension1','LT1D_R_load_1B(1,:)','Table','LT1D_R_load_1B(2,:)','ExtrapMethod','Clip');
blk(s,'Sources/Constant','B',[150 90 200 120],'Value','B');
blk(s,'Signal Routing/Switch','Select bulb load',[300 70 350 140],'Criteria','u2 > Threshold','Threshold','1.5');
blk(s,'Ports & Subsystems/Out1','R_load',[410 95 440 115]);
ln(s,'U_out/1','LT1D_R_load_2B/1'); ln(s,'U_out/1','LT1D_R_load_1B/1'); ln(s,'LT1D_R_load_2B/1','Select bulb load/1'); ln(s,'B/1','Select bulb load/2'); ln(s,'LT1D_R_load_1B/1','Select bulb load/3'); ln(s,'Select bulb load/1','R_load/1');
s=[mdl '/DC-DC Converter'];
ln(s,'U/1','Inductor voltage/1'); ln(s,'R_lo_C/1','R_lo/1'); ln(s,'d/1','R_lo/2'); ln(s,'R_lo_nC/1','R_lo/3');
ln(s,'R_lo/1','R_total/1'); ln(s,'R_L/1','R_total/2'); ln(s,'R_total/1','Series voltage drop/1'); ln(s,'i_L/1','Series voltage drop/2');
ln(s,'Series voltage drop/1','Inductor voltage/2'); ln(s,'U_out state/1','Inductor voltage/3'); ln(s,'Inductor voltage/1','Inverse L/1'); ln(s,'Inverse L/1','i_L/1');
ln(s,'i_L/1','Capacitor current/1'); ln(s,'i_out calc/1','Capacitor current/2'); ln(s,'Capacitor current/1','Inverse C/1'); ln(s,'Inverse C/1','U_out state/1');
ln(s,'U_out state/1','U_out/1'); ln(s,'U_out state/1','Load Resistance/1'); ln(s,'U_out state/1','i_out calc/1'); ln(s,'Load Resistance/1','i_out calc/2'); ln(s,'i_out calc/1','i_out/1');
ln(mdl,'Measured_D/1','Switching Signal/1'); ln(mdl,'Measured_Uin/1','Switching Signal/2');
ln(mdl,'Switching Signal/1','DC-DC Converter/1'); ln(mdl,'Switching Signal/2','DC-DC Converter/2');
ln(mdl,'DC-DC Converter/1','Voltage comparison/1'); ln(mdl,'Measured_Uout/1','Voltage comparison/2');
ln(mdl,'DC-DC Converter/2','Current comparison/1'); ln(mdl,'Measured_iout/1','Current comparison/2');
save_system(mdl); open_system(mdl);
% Local helpers
function blk(sys,lib,name,pos,varargin)
add_block(['simulink/' lib],[sys '/' name],'Position',pos,varargin{:});
end
function sub(sys,name,pos)
add_block('built-in/Subsystem',[sys '/' name],'Position',pos);
end
function ln(sys,src,dst)
add_line(sys,src,dst,'autorouting','on');
end
