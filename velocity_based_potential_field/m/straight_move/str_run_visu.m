clear;
clc;

%% PARAMS
save_vid = true;
plot_arrows = false;

model = 'dididi';

% choose scenario 1: move sideways, 2: switch position, 3: diamond shape, 4: obstacle avoidance
scenario = 2;

% use collision and obstacle avoidance
coa = true;

% load obstacles
if coa && scenario == 4
    str_obstacle_grid;
else
    obstacles = [];
end

%% CHOOSE VISU TYPE
visu = '2d';

%% LOAD DATA
str_load_data;
switch model
    case 'dididi'       % double integrator
        veh0 = dididi_veh0;
        veh1 = dididi_veh1;
        veh2 = dididi_veh2;
        veh0_in = dididi_veh0_in;
        veh1_in = dididi_veh1_in;
        veh2_in = dididi_veh2_in;
        offset01_ref = dididi_offset01_ref;
        offset12_ref = dididi_offset12_ref;
        mu1 = dididi_mu1;
        mu2 = dididi_mu2;
        mu = mu1;   % mu variables are identical
        time = dididi_time;
        if coa
            elps1_phi = dididi_elps1_phi;
            elps1_a = dididi_elps1_a;
            elps1_b = dididi_elps1_b;
            elps1_X = dididi_elps1_X;
            elps2_phi = dididi_elps2_phi;
            elps2_a = dididi_elps2_a;
            elps2_b = dididi_elps2_b;
            elps2_X = dididi_elps2_X;
        end
        model_type = 'Double integrator models';
        vid_name = 'str_dididi';
end

%% RUN VISU
if strcmp(visu, '2d')
    f = 50;     % [Hz]
    Ts = 1/f;
    use_axis_equal = true;
    form_mode = 'str';
    vid_title = 'Straight move';

    % start visualization
    run('../visu_2d');
end