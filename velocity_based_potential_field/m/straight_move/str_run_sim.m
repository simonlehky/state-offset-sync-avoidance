clear;
clc;

%% PARAMS
save_mat = true;

veh0.model = 'di';
veh1.model = 'di';
veh2.model = 'di';
veh_models = {veh0.model, veh1.model, veh2.model};

% choose scenario 
scenario = 1;     % formation reconfiguration
% scenario = 2;     % switch positions with collision avoidance
% scenario = 3;     % switch positions with diamond-shape reconfiguration
% scenario = 4;     % obstacle avoidance

% choose formation scenario
x00 = 0; y00 = 0;
ang = 0;
dx = 10; dy = 0;

%% RUN SIMULATION
str_init_form;
str_ctrl_form;
str_obstacle_grid;

out = sim('../../sim/straight_move');
fprintf('INFO: Straight move has been simulated.\n');

%% SAVE .MAT FILE
if save_mat
    output_folder = 'mat/';
    if ~coa
        filename = sprintf('form%d_%s%s%s.mat', scenario, string(veh_models));
    else
        filename = sprintf('form%d_%s%s%s_coa.mat', scenario, string(veh_models));
    end
    save(fullfile(output_folder, filename), 'out');
    fprintf('INFO: Data saved to .mat file.\n');
end