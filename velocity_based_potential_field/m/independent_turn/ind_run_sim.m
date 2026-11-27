clear;
clc;

%% PARAMS
save_mat = true;

veh0.model = 'ho';
veh1.model = 'ho';
veh2.model = 'ho';
veh_models = {veh0.model, veh1.model, veh2.model};

% choose scenario 
scenario = 1;   % independent turn

% choose formation scenario
veh0.rx = 0; veh0.ry = 0; veh0.ryaw = 0;
veh1.rx = -10; veh1.ry = 0; veh1.ryaw = 0;
veh2.rx = -20; veh2.ry = 0; veh2.ryaw = 0;
ang = 0;
radius = 10;
turn = 'left';

%% RUN SIMULATION
ind_init_form;
ind_ctrl_form;
ind_obstacle_grid;

out = sim('../../sim/independent_turn');
fprintf('INFO: Independent turn has been simulated.\n');

%% SAVE .MAT FILE
if save_mat
    output_folder = 'mat/';
    filename = sprintf('form%d_%s%s%s.mat', scenario, string(veh_models));
    save(fullfile(output_folder, filename), 'out');
    fprintf('INFO: Data saved to .mat file.\n');
end