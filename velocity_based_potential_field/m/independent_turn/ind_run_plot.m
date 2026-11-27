%% FORMATION IN 2D 
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'hohoho';

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

% run('plot/ind_plot_form');
run('plot/ind_plot_form_ECC');

%% POSITION IN 2D
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_2d');

%% ABSOLUTE POSITION AND VELOCITY
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_abs');

%% POSITION AND VELOCITY DIFFERENCES
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_diff');

%% INPUTS
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_in');

%% CONTROL INPUTS
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_in_ctrl');

%% POSITION AND VELOCITY OFFSETS
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_offset');

%% ERROR IN POSITION AND VELOCITY OFFSETS
clear; clc;
% COMPARE VEHICLE MODELS

% 1: independent turn
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/ind_plot_offset_error');