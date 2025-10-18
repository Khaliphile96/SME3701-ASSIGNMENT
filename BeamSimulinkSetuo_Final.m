% BeamSimulinkSetup_Final.m
% Builds and simulates the beam vibration model for SME3701 Q1.1

% Parameters
L = 1.5;
EI = 80;
m = 0.4;
m_star = 0.5 * m * L;
k = (9.87^2 * EI) / L^3;
c = 0.1;

modelName = 'BeamVibrationModel_Final';
if bdIsLoaded(modelName)
    bdclose(modelName);
end
new_system(modelName);
open_system(modelName);

% Blocks
add_block('simulink/Sources/Sine Wave', [modelName '/Sine Force'], 'Position', [50 50 150 100]);
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/-c'], 'Gain', num2str(-c), 'Position', [200 50 250 100]);
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/-k'], 'Gain', num2str(-k), 'Position', [200 150 250 200]);
add_block('simulink/Commonly Used Blocks/Sum', [modelName '/Sum'], 'Inputs', '+++', 'Position', [300 100 330 140]);
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/Gain_InvMass'], 'Gain', num2str(1/m_star), 'Position', [370 100 420 140]);
add_block('simulink/Commonly Used Blocks/Integrator', [modelName '/Integrator1'], 'Position', [470 100 500 130]);
add_block('simulink/Commonly Used Blocks/Integrator', [modelName '/Integrator2'], 'Position', [530 100 560 130]);

% ✅ Correct export block
add_block('simulink/Sinks/To Workspace', [modelName '/To Workspace'], ...
    'VariableName', 'beam_disp', ...
    'SaveFormat', 'StructureWithTime', ...
    'Position', [600 150 650 180]);

% Connections
add_line(modelName, 'Sine Force/1', 'Sum/1');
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
simOut = sim(modelName);
