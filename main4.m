% simula_motor.m
clear; clc; close all;


Ra = 2;          % Ohm
La = 0.023;      % H
Ke = 0.01;       % V·s/rad
Kt = 0.01;       % N·m/A
Jm = 0.001;      % kg*m^2
b  = 0.0012;     % N*m*s/rad


Va = 12;          % Voltaje DC
va = Va;          % Se pasa como escalar


x0 = [0; 0; 0];      % [i_a, omega, theta]
tspan = [0 10];       % Tiempo de simulación

[t,x] = ode45(@(t,x) motorDC(t,x,va,Ra,La,Ke,Kt,Jm,b), tspan, x0);



% Voltaje aplicado
figure;
plot(t, Va*ones(size(t)), 'k', 'LineWidth', 1.5);
grid on;
title('Voltaje de alimentación V_a(t)');
xlabel('Tiempo [s]');
ylabel('V_a [V]');

% Corriente de armadura
figure;
plot(t, x(:,1), 'b', 'LineWidth', 1.5);
grid on;
title('Corriente de armadura i_a(t)');
xlabel('Tiempo [s]');
ylabel('i_a [A]');

% Velocidad angular
figure;
plot(t, x(:,2), 'r', 'LineWidth', 1.5);
grid on;
title('Velocidad angular \omega_m(t)');
xlabel('Tiempo [s]');
ylabel('\omega_m [rad/s]');

% Posición angular
figure;
plot(t, x(:,3), 'g', 'LineWidth', 1.5);
grid on;
title('Posición angular \theta_m(t)');
xlabel('Tiempo [s]');
ylabel('\theta_m [rad]');
