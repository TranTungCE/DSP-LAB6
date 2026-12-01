w = linspace(-%pi, %pi, 1000);
Y = (1 + exp(-%i * w)) ./ (1 - 0.5 * exp(-%i * w));

scf(4); clf;
subplot(2, 1, 1);
plot(w, abs(Y), 'b', 'LineWidth', 2);
title("Exercise 5: Amplitude Spectrum |Y(w)|");
xlabel("Frequency w (rad/sample)"); ylabel("|Y(w)|"); xgrid();

subplot(2, 1, 2);
plot(w, atan(imag(Y), real(Y)), 'r', 'LineWidth', 2);
title("Exercise 5: Phase Spectrum angle(Y(w))");
xlabel("Frequency w (rad/sample)"); ylabel("Phase (rad)"); xgrid();
