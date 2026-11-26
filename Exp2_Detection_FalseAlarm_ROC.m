% Experiment 2: Probability of Detection, False Alarm & ROC Curves
% Note: awgn() requires the Communications Toolbox
clc; clear; close all;
N_trials = 10000; threshold = 0.5;
SNR_dB = [-15, -10, -5, 0, 5, 10, 15];
Pd_arr = zeros(size(SNR_dB)); Pfa_arr = zeros(size(SNR_dB));
for i = 1:length(SNR_dB)
    Pd_arr(i) = mean(awgn(ones(1, N_trials), SNR_dB(i), 'measured') > threshold);
    Pfa_arr(i) = mean(awgn(0.1*ones(1, N_trials), SNR_dB(i), 'measured') > threshold);
end
disp(table(SNR_dB', Pd_arr', Pfa_arr', 'VariableNames', {'SNR_dB','Pd','Pfa'}));
figure;
subplot(2,1,1); plot(SNR_dB, Pd_arr, '-o', 'LineWidth', 2); grid on;
title('Probability of Detection vs SNR'); xlabel('SNR (dB)'); ylabel('Pd');
subplot(2,1,2); plot(SNR_dB, Pfa_arr, '-s', 'LineWidth', 2); grid on;
title('Probability of False Alarm vs SNR'); xlabel('SNR (dB)'); ylabel('Pfa');
tx = [zeros(1,20), ones(1,20), zeros(1,20)];
figure;
subplot(3,1,1); plot(tx, 'LineWidth', 2); ylim([-0.5 1.5]); grid on;
title('Original Transmitted Radar Pulse');
subplot(3,1,2); plot(awgn(tx, -5, 'measured'), 'r'); yline(threshold, '--k'); grid on; title('Received Signal at Low SNR (-5 dB)');
subplot(3,1,3); plot(awgn(tx, 10, 'measured'), 'g'); yline(threshold, '--k'); grid on; title('Received Signal at High SNR (10 dB)');
th = 0:0.01:2; figure; hold on; grid on;
for snr = SNR_dB
    std_n = sqrt(1 / 10^(snr/10));
    plot(0.5*erfc(th/(std_n*sqrt(2))), 0.5*erfc((th-1)/(std_n*sqrt(2))), ...
        'LineWidth', 2, 'DisplayName', [num2str(snr) ' dB']);
end
xlabel('P_{fa}'); ylabel('P_d'); title('ROC Curves'); legend('Location', 'southeast');
