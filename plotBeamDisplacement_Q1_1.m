t = out.beam_disp.time;
x = out.beam_disp.signals.values;

figure;
plot(t, x, 'LineWidth', 1.5)
xlabel('Time (s)')
ylabel('Displacement (m)')
title('Q1.1 - Beam Displacement Response')
grid on