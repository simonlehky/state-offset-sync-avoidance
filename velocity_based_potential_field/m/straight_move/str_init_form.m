addpath('../');
format short;

% open library
if ~bdIsLoaded('lib_vehicle_dyn')
    open_system('../../sim/lib_vehicle_dyn');
    fprintf('INFO: Library lib_vehicle_dyn has been opened.\n')
end

%% INITIALIZATION
if scenario == 2
    max_time = 12;
else 
    max_time = 18;
end
max_pos = [max_time*dx; 0];

f = 50;     % [Hz]
Ts = 1/f;

%% VEHICLES PARAMS
% leader
veh0.u_sat = 5;    % maximum acceleration [m/s^2]
veh0.tau_x = 0.0370; veh0.tau_y = 0.0268; veh0.tau_yaw = 0; % first-order filter

% follower 1
veh1.u_sat = 5;    % maximum acceleration [m/s^2]
veh1.tau_x = 0.0370; veh1.tau_y = 0.0268; veh1.tau_yaw = 0; % first-order filter

% follower 2
veh2.u_sat = 5;    % maximum acceleration [m/s^2]
veh2.tau_x = 0.0370; veh2.tau_y = 0.0268; veh2.tau_yaw = 0; % first-order filter

%% GET POSITION AND VELOCITY INITIAL CONDITIONS AND OFFSETS
str_get_form_scen;

% use collision and obstacle avoidance
coa = (use_col + use_obs) > 0;

%% COLLISION AND OBSTACLE AVOIDANCE
% collision avoidance
col_prms = struct('eta_c', 300, 'rho_c', 0.18, 'a0', 4, 'a_v', 1.1, ...
    'b0', 3, 'k', 1.25, 'v_dz', 2.0, 'v_ij_min', 2.5, 'v_ij_max', 9.0);

% obstacle avoidance
obs_prms = struct('eta_o', 670, 'rho_o', 7.9, ...
    'k_min', 0.85, 'k_max', 6.7, 'zeta', 2.6, 'gamma_def', -1);

% create buses
ColPrmsBus = struct2bus('ColPrmsBus', col_prms);
col_prms_param = Simulink.Parameter;
col_prms_param.Value    = col_prms;
col_prms_param.DataType = 'Bus: ColPrmsBus';

ObsPrmsBus = struct2bus('ObsPrmsBus', obs_prms);
obs_prms_param = Simulink.Parameter;
obs_prms_param.Value    = obs_prms;
obs_prms_param.DataType = 'Bus: ObsPrmsBus';

VisuPrms(1) = Simulink.BusElement;
VisuPrms(1).Name = 'elps_phi';
VisuPrms(1).Dimensions = [1 1];
VisuPrms(2) = Simulink.BusElement;
VisuPrms(2).Name = 'elps_a';
VisuPrms(2).Dimensions = [1 1];
VisuPrms(3) = Simulink.BusElement;
VisuPrms(3).Name = 'elps_b';
VisuPrms(3).Dimensions = [1 1];
VisuPrms(4) = Simulink.BusElement;
VisuPrms(4).Name = 'elps_X';
VisuPrms(4).Dimensions = [2 1];
ElpsDataBus = Simulink.Bus;
ElpsDataBus.Elements = VisuPrms;

%% DISTURBANCE
% white noise
wn_amp = 0;
wn_smpl_time = Ts;
wn_gain = 1;

% pulse generator
pg_amp = 10;
pg_period = 0.4;
pg_pw = 10;  % [%]
pg_gain = 0;