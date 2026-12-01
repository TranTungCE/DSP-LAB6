clear; clc; clf;
w = linspace(-%pi, %pi, 1000);

// --- Tin hieu 1: x1(n) = (0.1)^n * u(n) ---
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1)); // Don vi: rad

scf(1); clf;
subplot(2, 1, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
title("Exercise 3.1: Amplitude Spectrum |X1(w)|");
xlabel("Frequency w (rad/sample)"); ylabel("|X1(w)|"); xgrid();

subplot(2, 1, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
title("Exercise 3.1: Phase Spectrum angle(X1(w))");
xlabel("Frequency w (rad/sample)"); ylabel("Phase (rad)"); xgrid();

// --- Tin hieu 2: x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3) ---
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

scf(2); clf;
subplot(2, 1, 1);
plot(w, mag_X2, 'b', 'LineWidth', 2);
title("Exercise 3.2: Amplitude Spectrum |X2(w)|");
xlabel("Frequency w (rad/sample)"); ylabel("|X2(w)|"); xgrid();

subplot(2, 1, 2);
plot(w, phase_X2, 'r', 'LineWidth', 2);
title("Exercise 3.2: Phase Spectrum angle(X2(w))");
xlabel("Frequency w (rad/sample)"); ylabel("Phase (rad)"); xgrid();
