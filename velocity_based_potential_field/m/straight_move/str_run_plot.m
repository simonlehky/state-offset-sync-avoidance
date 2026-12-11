%% FORMATION IN 2D
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'dididi';

% collision and obstacle avoidance
coa = false;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

% run('plot/str_plot_form');
run('plot/str_plot_form_ECC');

%% FORMATION IN 2D (DETAIL)
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'dididi';

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

% run('plot/str_plot_form_detail');
run('plot/str_plot_form_detail_ECC');

%% FORMATION IN 3D WITH OBSTACLE AVOIDANCE
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'dididi';

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 4;
name_fig = true;
save_fig = false;
if coa
    % obstacle avoidance params
    q = 2; eta = 670; rho = 7.9;
end

run('plot/str_plot_form_coa_3d');

%% POSITION IN 2D
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/str_plot_2d');

%% ABSOLUTE POSITION AND VELOCITY
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_abs');

%% POSITION AND VELOCITY DIFFERENCES
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = false;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/str_plot_diff');

%% INPUTS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 4;
name_fig = true;
save_fig = false;

run('plot/str_plot_in');

%% INPUTS FROM COLLISION AND OBSTACLE AVOIDANCE
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_in_coa');

%% JERK
clear; clc;
% COMPARE DIFFERENT POTENTIAL FIELDS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_jerk');

%% POSITION AND VELOCITY OFFSETS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_offset');

%% REFERENCE OFFSETS DIFFERENCE
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'dididi';

% collision and obstacle avoidance
coa = false;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 1;
name_fig = true;
save_fig = false;

run('plot/str_plot_offset_diff');

%% SAFETY DISTANCE CHECK FOR COLLISION AVOIDANCE
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_safety_dist_col');

%% SAFETY DISTANCE CHECK FOR OBSTACLE AVOIDANCE
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 4;
name_fig = true;
save_fig = false;

run('plot/str_plot_safety_dist_obs');

%% SAFETY DISTANCE CHECK FOR BOTH AVOIDANCES
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario_col = 2;
scenario_obs = 4;
name_fig = true;
save_fig = false;

run('plot/str_plot_safety_dist_ECC');

%% COLLISION AVOIDANCE ELLIPSE COEFFICIENTS IN TIME
clear; clc;
% CHOOSE VEHICLE MODEL
model = 'dididi';

% collision and obstacle avoidance
coa = true;
% 1: formation reconfig, 2: collision avoidance, 3: diamond-shape reconfig, 4: obstacle avoidance
scenario = 2;
name_fig = true;
save_fig = false;

run('plot/str_plot_ellipse_coeffs');

%% COMPARE DISTANCE- AND VELOCITY-DEPENDENT FIELDS
clear; clc;
% COMPARE VEHICLE MODELS

% collision and obstacle avoidance
coa = true;
name_fig = true;
save_fig = false;

run('plot/str_plot_compare_ECC');