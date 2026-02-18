
clc;
clear;
close all;

%% Circuit Parameters
R = 50;          % Resistance (Ohm)
L = 0.1;         % Inductance (Henry)
C = 100e-6;      % Capacitance (Farad)

fprintf("RLC Circuit Parameters:\n");
fprintf("R = %.2f Ohm\n", R);
fprintf("L = %.3f H\n", L);
fprintf("C = %.6f F\n\n", C);

%% Time Domain Simulation (Step Response)

t = 0:0.0001:0.1;   % Time vector
Vin = 1;            % Step input voltage (1V)

% Transfer Function: Vout/Vin = 1 / (L*C*s^2 + R*C*s + 1)
num = [1];
den = [L*C R*C 1];

sys = tf(num, den);

% Step Response
figure;
step(Vin*sys, t);
title("Step Response of Series RLC Circuit");
xlabel("Time (seconds)");
ylabel("Output Voltage (V)");
grid on;

%% Frequency Response (Bode Plot)

figure;
bode(sys);
title("Frequency Response (Bode Plot) of RLC Circuit");
grid on;

%% Resonant Frequency Calculation

w0 = 1 / sqrt(L*C);       % Resonant angular frequency
f0 = w0 / (2*pi);         % Resonant frequency in Hz

fprintf("Resonant Frequency:\n");
fprintf("w0 = %.2f rad/s\n", w0);
fprintf("f0 = %.2f Hz\n", f0);

%% End
disp("Simulation Completed Successfully!");
