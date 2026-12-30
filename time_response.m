clear; clc; close all;

% System parameters
m = 5;
k = 20000;
F = 10;
zeta = 0.30;
c = 2*zeta*sqrt(k*m);
f = 9.12;
w = 2*pi*f;

% Mass-spring-damper differential equation
ode = @(t,y) [y(2); ...
    (F*sin(w*t)-c*y(2)-k*y(1))/m];

% Solve displacement and velocity
[t,y] = ode45(ode, 0:0.001:10, [0;0]);
x = y(:,1)*1000;

% Measure steady-state amplitude
peak = max(abs(x(t >= 8)));
fprintf('Steady-state amplitude: %.3f mm\n', peak);

% Plot response
plot(t,x,'LineWidth',1.3);
hold on;
yline(1,'r--');
yline(-1,'r--');
xlabel('Time (s)');
ylabel('Displacement (mm)');
title('Motor Vibration: Time Response');
grid on;
xlim([8 10]);