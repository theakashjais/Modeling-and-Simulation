% Produces the three Bode PDFs with your measured Table 2.6 points.
% Requires Control System Toolbox and the parameter scripts from this kit.
run('Exp2_measured_points.m');
files = {'Exp2_parameters_RLC_nominal.m', ...
         'Exp2_parameters_RLC_measured.m', ...
         'Exp2_parameters_RLC_optimized.m'};
variants = {'nominal', 'measured', 'optimized'};
frequency = logspace(log10(100),log10(30000),1300);
for k = 1:3
    run(files{k});
    H = squeeze(freqresp(G,2*pi*frequency));
    fig = figure('Color','w','Position',[100 100 950 740]);
    subplot(2,1,1);
    semilogx(frequency,20*log10(abs(H)),'LineWidth',1.7); hold on;
    semilogx(meas_f_Hz,20*log10(meas_amplitude_ratio),'o','MarkerSize',8,'LineWidth',1.3);
    grid on; ylabel('Magnitude (dB)');
    title(['Experiment 2 RLC Bode - ' variants{k}]);
    legend('Model','Measured points (Table 2.6)','Location','best');
    subplot(2,1,2);
    semilogx(frequency,unwrap(angle(H))*180/pi,'LineWidth',1.7); hold on;
    semilogx(meas_f_Hz,meas_phase_deg,'o','MarkerSize',8,'LineWidth',1.3);
    grid on; xlabel('Frequency (Hz)'); ylabel('Phase (deg)');
    legend('Model','Measured points (Table 2.6)','Location','best');
    sgtitle(sprintf('Rv=%.4g, Rd=%.4g, RL=%.4g ohm; L=%.6g H, C=%.6g F', ...
            Rv,Rd,RL,L,C));
    exportgraphics(fig,['Exp2_BodeDiagram_' variants{k} '.pdf'],'ContentType','vector');
    close(fig);
end
disp('Exported 3 Bode PDFs. IMPORTANT: replace nominal resistor placeholders first.');
