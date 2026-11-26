% Experiment 4: Moving Target Indicator (MTI) Delay Line Canceller
clc; clear; close all;
PRF = 1000; N = 200; t = (0:N-1)/PRF;
clutter = 2 * ones(1, N);
target = sin(2*pi*100*t);
rx = clutter + target + 0.05*randn(1, N);
mti_out = rx - [0, rx(1:end-1)];
figure;
subplot(3,1,1); plot(t, rx, 'b'); grid on; title('Received Signal Before MTI');
subplot(3,1,2); plot(t, clutter, 'r', t, target, 'g'); grid on;
legend('Clutter','Target'); title('Individual Components');
subplot(3,1,3); plot(t, mti_out, 'b'); grid on; title('Output After MTI (Delay Line Canceller)');
f = (-N/2:N/2-1)*(PRF/N);
figure;
subplot(2,1,1); plot(f, abs(fftshift(fft(rx))), 'b'); grid on; title('Spectrum Before MTI');
subplot(2,1,2); plot(f, abs(fftshift(fft(mti_out))), 'b'); grid on;
title('Spectrum After MTI (Clutter Suppressed)');
