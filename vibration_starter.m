%% Mechanical Mount Vibration Analysis - starter project
% Analyze a hypothetical motor/equipment mount as a single-degree-of-freedom
% mass-spring-damper system. Inputs are illustrative, not measured hardware.
% Governing equation: m*x'' + c*x' + k*x = F0*sin(2*pi*f*t)
% No additional MATLAB toolboxes required.

clear; clc; close all;

%% 1. Define model parameters in SI units
m = 5;                    % mass [kg]
k = 20000;                % stiffness [N/m]
F0 = 10;                  % harmonic force amplitude [N]
zeta = [0.05, 0.10, 0.20, 0.25, 0.30];% damping ratios (dimensionless)

f = linspace(0, 25, 5001); % excitation frequency [Hz]
w = 2*pi*f;               % angular frequency [rad/s]
wn = sqrt(k/m);           % undamped natural frequency [rad/s]
fn = wn/(2*pi);           % undamped natural frequency [Hz]

% Hypothetical operating band and design requirement
operatingBand = [8, 12];   % Hz
limit_mm = 1.0;           % maximum acceptable displacement amplitude [mm]
inBand = f >= operatingBand(1) & f <= operatingBand(2);
fBand = f(inBand);

fprintf('Undamped natural frequency: %.2f Hz\n', fn);
fprintf('Operating band: %.1f to %.1f Hz\n\n', operatingBand);

%% 2. Calculate and plot steady-state displacement amplitude
% X = F0 / sqrt((k-m*w^2)^2+(c*w)^2), where c = 2*zeta*sqrt(k*m)

fig = figure('Color','w','Name','Mechanical Mount Frequency Response');
hold on;
grid on;
peak_mm = zeros(size(zeta));
peak_f = zeros(size(zeta));
pass = false(size(zeta));
labels = cell(1,numel(zeta)+1);

fprintf('Damping ratio   Peak in band [mm]   Frequency [Hz]   Status\n');

for i = 1:numel(zeta)
    c = 2*zeta(i)*sqrt(k*m);
    X = F0 ./ sqrt((k-m*w.^2).^2 + (c*w).^2);
    X_mm = 1000*X;  % convert from meters to millimeters

    % Find the worst-case amplitude in the stated operating band.
    [peak_mm(i), idx] = max(X_mm(inBand));
    peak_f(i) = fBand(idx);
    pass(i) = peak_mm(i) <= limit_mm;

    if pass(i)
        status = 'PASS';
    else
        status = 'FAIL';
    end

    fprintf('    %5.2f            %8.3f           %6.2f       %s\n', ...
        zeta(i), peak_mm(i), peak_f(i), status);
    plot(f, X_mm, 'LineWidth', 1.7);
    labels{i} = sprintf('Damping ratio = %.2f', zeta(i));
end

plot(operatingBand, [limit_mm, limit_mm], 'k--', 'LineWidth', 1.5);
labels{end} = '1 mm operating-band limit';
xlabel('Excitation frequency [Hz]');
ylabel('Displacement amplitude [mm]');
title('Forced vibration: frequency response for different damping ratios');
legend(labels, 'Location', 'northeast');
xlim([0 25]);
hold off;
