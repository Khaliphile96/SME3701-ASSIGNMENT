% BeamChirp_Q1_2.m
% SME3701 Q1.2 - Beam response to chirp excitation

% Beam parameters
L = 1.5;             % Length (m)
EI = 80;             % Flexural rigidity (Nm^2)
m = 0.4;             % Mass per unit length (kg/m)
m_star = 0.5 * m * L; % Effective modal mass
k = (9.87^2 * EI) / L^3; % Stiffness
c = 0.1;             % Damping coefficient

% Model name
modelName = 'BeamChirpModel_Q1_2';
if bdIsLoaded(modelName)
    bdclose(modelName);
end
new_system(modelName);
open_system(modelName);

% Add Chirp Signal block (manual config required)
add_block('simulink/Sources/Chirp Signal', [modelName '/Chirp Force'], ...
    'Position', [50 50 150 100]);

% Add Gain blocks
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/-c'], ...
    'Gain', num2str(-c), 'Position', [200 50 250 100]);
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/-k'], ...
    'Gain', num2str(-k), 'Position', [200 150 250 200]);
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/Gain_InvMass'], ...
    'Gain', num2str(1/m_star), 'Position', [370 100 420 140]);

% Add Integrators
add_block('simulink/Commonly Used Blocks/Integrator', [modelName '/Integrator1'], ...
    'Position', [470 100 500 130]);
add_block('simulink/Commonly Used Blocks/Integrator', [modelName '/Integrator2'], ...
    'Position', [530 100 560 130]);

% Add Sum block
add_block('simulink/Commonly Used Blocks/Sum', [modelName '/Sum'], ...
    'Inputs', '+++', 'Position', [300 100 330 140]);

% Add To Workspace block
add_block('simulink/Sinks/To Workspace', [modelName '/To Workspace'], ...
    'VariableName', 'chirp_disp', ...
    'SaveFormat', 'StructureWithTime', ...
    'Position', [600 150 650 180]);

% Connect blocks
add_line(modelName, 'Chirp Force/1', 'Sum/1');
add_line(modelName, 'Integrator1/1', '-c/1');
add_line(modelName, '-c/1', 'Sum/2');
add_line(modelName, 'Integrator2/1', '-k/1');
add_line(modelName, '-k/1', 'Sum/3');
add_line(modelName, 'Sum/1', 'Gain_InvMass/1');
add_line(modelName, 'Gain_InvMass/1', 'Integrator1/1');
add_line(modelName, 'Integrator1/1', 'Integrator2/1');
add_line(modelName, 'Integrator2/1', 'To Workspace/1');

% Save and simulate
save_system(modelName);
set_param(modelName, 'StopTime', '10');
sim(modelName);

% Extract and plot amplitude vs frequency
t = out.chirp_disp.time;
x = out.chirp_disp.signals.values;
f = linspace(0.1, 20, length(t));  % Frequency sweep

figure;
plot(f, abs(x), 'LineWidth', 1.5)
xlabel('Frequency (Hz)')
ylabel('Displacement Amplitude (m)')
title('Q1.2 - Beam Frequency Response to Chirp Excitation')
grid on
