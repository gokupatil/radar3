% Experiment 6: Radar Display Simulation (A-Scan, B-Scan & PPI)
clc; clear; close all;
N = 6; R = [2000 4000 6000 8000 10000 12000]; A = [30 70 120 160 220 300];
Amp = [1 .8 1.2 .7 1 .9]; vx = [100 -80 60 -50 70 -90]; vy = [60 100 -80 70 -50 -40];
x = R.*cosd(A); y = R.*sind(A); maxR = 15000; dt = 0.1; rAxis = 0:100:maxR;
figure;
subplot(2,2,1); hA = stem(rAxis, zeros(size(rAxis)), 'b', 'filled'); xlim([0 maxR]); ylim([0 1.5]); grid on; title('A-Scan'); xlabel('Range (m)'); ylabel('Amplitude');
subplot(2,2,2); hB = scatter([],[],50,[],'filled'); xlim([0 maxR]); ylim([0 360]); grid on; colormap turbo; colorbar; xlabel('Range (m)'); ylabel('Azimuth (deg)');
subplot(2,2,[3 4]); hold on; axis equal; grid on; xlim([-maxR maxR]); ylim([-maxR maxR]);
plot(maxR*cosd(0:360), maxR*sind(0:360), 'k:');
plot(0,0,'ko','MarkerFaceColor','k');
hP = scatter(x, y, 80, 'r', 'filled'); hR = plot([0 maxR], [0 0], 'g', 'LineWidth', 2); xlabel('X (m)'); ylabel('Y (m)');
for t = 1:1000
    x = x + vx*dt; y = y + vy*dt;
    out = hypot(x,y) > maxR; x(out) = -0.8*x(out); y(out) = -0.8*y(out);
    R = hypot(x,y); A = mod(atan2d(y,x), 360);
    echo = zeros(size(rAxis)); idx = round(R/100)+1;
    for k = 1:N, if idx(k)<=length(echo), echo(idx(k)) = max(echo(idx(k)), Amp(k)); end, end
    set(hA, 'YData', echo); set(hB, 'XData', R, 'YData', A, 'CData', Amp);
    set(hP, 'XData', x, 'YData', y);
    ang = mod(2*t, 360); set(hR, 'XData', [0 maxR*cosd(ang)], 'YData', [0 maxR*sind(ang)]);
    subplot(2,2,2); title(['B-Scan | Antenna: ' num2str(ang) '°']);
    subplot(2,2,[3 4]); title(['PPI | Antenna: ' num2str(ang) '°']);
    drawnow limitrate;
end
