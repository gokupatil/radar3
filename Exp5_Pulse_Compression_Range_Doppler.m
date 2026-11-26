% Experiment 5: Chirp Pulse Compression & Range-Doppler Map
clc; clear; close all;
c = 3e8; fc = 10e9; lambda = c/fc; PRF = 2000; PRI = 1/PRF;
Fs = 20e6; Ts = 1/Fs; PW = 1e-6; BW = 5e6; numP = 128;
numS = floor(PRI/Ts); t = (0:numS-1)' * Ts;
chirpIdx = t <= PW;
txPulse = zeros(numS, 1);
txPulse(chirpIdx) = exp(1i * pi * (BW/PW) * t(chirpIdx).^2);
tgtR = [3000, 6000]; tgtV = [12, -8];
rxSig = zeros(numS, numP);
for p = 1:numP
    for k = 1:length(tgtR)
        dIdx = round((2*tgtR(k)/c)/Ts); fd = 2*tgtV(k)/lambda;
        if dIdx + sum(chirpIdx) <= numS
            ta = t(1:sum(chirpIdx));
            rxSig(dIdx+1:dIdx+sum(chirpIdx), p) = rxSig(dIdx+1:dIdx+sum(chirpIdx), p) + ...
                exp(1i*pi*(BW/PW)*ta.^2) .* exp(1i*2*pi*fd*(p-1)*PRI);
        end
    end
end
rxSig = rxSig + 0.1*(randn(size(rxSig)) + 1i*randn(size(rxSig)));
rxMatched = ifft(fft(rxSig,[],1) .* conj(fft(txPulse,numS)), [], 1);
dopplerFFT = fftshift(fft(rxMatched,[],2), 2);
figure; imagesc(linspace(-PRF/2,PRF/2,numP)*lambda/2, t*c/2, 10*log10(abs(dopplerFFT)));
colormap('jet'); colorbar; ylim([0 8000]);
xlabel('Velocity (m/s)'); ylabel('Range (m)'); title('Range-Doppler Map');
