clear;
clc;

%% PARAMS
save_mat = true;

veh0.model = 'ho';
veh1.model = 'ho';
veh2.model = 'ho';
veh_models = {veh0.model, veh1.model, veh2.model};

% choose scenario 
scenario = 1;   % coordinated turn
% scenario = 2;   % obstacle avoidance

% choose formation scenario
veh0.rx = 0; veh0.ry = 0; veh0.ryaw = 0;
veh1.rx = veh0.rx; veh1.ry = veh0.ry; veh1.ryaw = veh0.ryaw;
veh2.rx = veh0.rx; veh2.ry = veh0.ry; veh2.ryaw = veh0.ryaw;
ang = 0;
radius = 10;
turn = 'left';

%% RUN SIMULATION
cor_init_form;
cor_ctrl_form;
cor_obstacle_grid;

out = sim('../../sim/coordinated_turn');
fprintf('INFO: Coordinated turn has been simulated.\n');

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