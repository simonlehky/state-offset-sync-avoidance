clear;
clc;

%% PARAMS
save_vid = true;

model = 'hohoho';

% choose scenario 1: independent turn
scenario = 1;

% use collision and obstacle avoidance
coa = false;

% load obstacles
if coa
    ind_obstacle_grid;
else
    obstacles = [];
end

%% CHOOSE VISU TYPE
visu = '2d';

%% LOAD DATA
ind_load_data;
switch model
    case 'hohoho'       % harmonic oscillator
        veh0 = hohoho_veh0;
        veh1 = hohoho_veh1;
        veh2 = hohoho_veh2;
        time = hohoho_time;
        model_type = 'Harmonic oscillator models';
        vid_name = 'ind_hohoho';
end

%% RUN VISU
if strcmp(visu, '2d')
    f = 50;     % [Hz]
    Ts = 1/f;
    use_axis_equal = true;
    form_mode = 'ind';
    vid_title = 'Independent turn';

    % start visualization
    run('../visu_2d');
end