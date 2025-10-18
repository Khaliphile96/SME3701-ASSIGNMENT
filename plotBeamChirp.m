% Extract time and displacement
t = out.chirp_disp.time;
x = out.chirp_disp.signals.values;

% Generate frequency vector (chirp sweeps from 0.1 Hz to 20 Hz over 10 seconds)
f = linspace(0.1, 20, length(t));

% Plot amplitude vs frequency
figure;
plot(f, abs(x), 'LineWidth', 1.5)
xlabel('Frequency (Hz)')
ylabel('Displacement Amplitude (m)')
title('BeamChirpModel - Frequency Response to Chirp Excitation')
grid on
