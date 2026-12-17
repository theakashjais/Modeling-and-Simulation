function Exp2_import_local(filename)
% Alternative to the official Moodle import script if it is unavailable.
% Example: Exp2_import_local('Exp2_SQ_1.mat')
% Uses the original oscilloscope channels A=input, B=output.
% Note: This imports the full recording, not any trimming performed by Moodle's script.
if nargin < 1
    [file,path] = uigetfile('Exp2_*.mat','Choose an RLC measurement');
    if isequal(file,0); return; end
    filename = fullfile(path,file);
end
raw = load(filename);
assert(isfield(raw,'A') && isfield(raw,'B') && isfield(raw,'Tinterval'), ...
       'Expected an RLC oscilloscope MAT file containing A, B and Tinterval.');
Time = (0:numel(raw.A)-1)' * double(raw.Tinterval);
Input = timeseries(double(raw.A(:)),Time);
Output = timeseries(double(raw.B(:)),Time);
assignin('base','Time',Time);
assignin('base','Input',Input);
assignin('base','Output',Output);
fprintf('Imported %s: %d samples, duration %.5g seconds.\n',filename,numel(Time),Time(end));
end
