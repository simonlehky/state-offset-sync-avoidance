%% FORMATION IN 2D 
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'hohoho';

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

% run('plot/cor_plot_form');
run('plot/cor_plot_form_ECC');

%% FORMATION IN 3D WITH OBSTACLE AVOIDANCE
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'hohoho';

% collision and obstacle avoidance
coa = true;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;
if coa
    % obstacle avoidance params
    q = 2; eta = 670; rho = 7.9;
end

run('plot/cor_plot_form_coa_3d');

%% POSITION IN 2D
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_2d');

%% ABSOLUTE POSITION AND VELOCITY
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_abs');

%% POSITION AND VELOCITY DIFFERENCES
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_diff');

%% INPUTS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/cor_plot_in');

%% CONTROL INPUTS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_in_ctrl');

%% INPUTS FROM COLLISION AND OBSTACLE AVOIDANCE
clear; clc;
% COMPARE DIFFERENT POTENTIAL FIELDS

% collision and obstacle avoidance
coa = true;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_in_coa');

%% POSITION AND VELOCITY OFFSETS 
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_offset');

%% ERROR IN POSITION AND VELOCITY OFFSETS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_offset_error');

%% SAFETY DISTANCE CHECK FOR OBSTACLE AVOIDANCE
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: coordinated turn, 2: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/cor_plot_safety_dist_obs');