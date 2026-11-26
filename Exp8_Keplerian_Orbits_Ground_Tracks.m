% Experiment 8: Keplerian Orbits & Ground Tracks (LEO, MEO, GEO)
% Note: local functions must be at the end of a script file (MATLAB R2016b+)
clc; clear; close all;
aE = 6378.137; bE = aE*(1 - 1/298.257223563); mu = 398600.4418; wE = 7.292115e-5;
names = {'LEO','MEO','GEO'}; colors = [0.1 0.75 0.42; 0.78 0.25 0.8; 0.96 0.35 0.2];
alt = [500, 20200, 35786]; a = aE + alt; ecc = [0.001, 0.010, 0.0001];
inc = [51.6, 55.0, 0]*pi/180; M0 = [0, 45, 0]*pi/180; n = sqrt(mu./a.^3);
disp(table(names', alt', a', (2*pi./n)'/3600, ecc', 'VariableNames', {'Orbit','Alt_km','Semimajor_km','Period_hr','e'}));
figure; hold on; axis equal; grid on; view(35,24);
[xs,ys,zs] = sphere(40); surf(aE*xs, aE*ys, bE*zs, 'FaceColor',[0.1 0.32 0.55], 'EdgeColor','none');
Mp = linspace(0, 2*pi, 300); sat = gobjects(1,3);
for k = 1:3
    rP = getECI(a(k), ecc(k), inc(k), Mp);
    plot3(rP(1,:), rP(2,:), rP(3,:), '--', 'Color',colors(k,:), 'LineWidth',1.5);
    r0 = getECI(a(k), ecc(k), inc(k), M0(k));
    sat(k) = plot3(r0(1), r0(2), r0(3), 'o', 'MarkerFaceColor',colors(k,:));
end
title('Keplerian Orbits around Earth'); xlabel('X (km)'); ylabel('Y (km)'); zlabel('Z (km)');
legend(['Earth', names]);
for t = linspace(0, 24*3600, 100)
    for k = 1:3, r = getECI(a(k), ecc(k), inc(k), M0(k)+n(k)*t);
        set(sat(k),'XData',r(1),'YData',r(2),'ZData',r(3)); end
    drawnow limitrate;
end
tG = linspace(0, 24*3600, 2000); figure;
e2 = 1 - (bE/aE)^2; ep2 = (aE/bE)^2 - 1;
for k = 1:3
    r = getECI(a(k), ecc(k), inc(k), M0(k)+n(k)*tG); thG = wE*tG;
    xE = cos(thG).*r(1,:) + sin(thG).*r(2,:); yE = -sin(thG).*r(1,:) + cos(thG).*r(2,:);
    p = hypot(xE, yE); th = atan2(r(3,:)*aE, p*bE);
    lat = atan2d(r(3,:) + ep2*bE*sin(th).^3, p - e2*aE*cos(th).^3); lon = atan2d(yE, xE);
    idx = find(abs(diff(lon)) > 180) + 1; lon(idx) = NaN; lat(idx) = NaN;
    subplot(3,1,k); plot(lon, lat, 'Color',colors(k,:), 'LineWidth',1.4); grid on;
    xlim([-180 180]); ylim([-90 90]); ylabel('Lat (deg)'); title([names{k} ' Ground Track']);
end
xlabel('Longitude (deg)');

function rECI = getECI(a, e, inc, M)
    E = M; for i = 1:5, E = E - (E - e*sin(E) - M)./(1 - e*cos(E)); end
    nu = 2*atan2(sqrt(1+e)*sin(E/2), sqrt(1-e)*cos(E/2)); r = a*(1 - e*cos(E));
    rECI = [r.*cos(nu); r.*sin(nu)*cos(inc); r.*sin(nu)*sin(inc)];
end
