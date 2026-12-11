addpath('../');
format short;

% open library
if ~bdIsLoaded('lib_vehicle_dyn')
    open_system('../../sim/lib_vehicle_dyn');
    fprintf('INFO: Library lib_vehicle_dyn has been opened.\n')
end

%% INITIALIZATION
max_ang = pi;
max_time = 30;

f = 50;     % [Hz]
Ts = 1/f;

%% VEHICLES PARAMS
% leader
if scenario == 2
    veh0.omega = 0.2;   % angular velocity
else
    veh0.omega = 0.4;
end
veh0.u_sat = 5;     % maximum acceleration [m/s^2]
veh0.tau_x = 0.0370; veh0.tau_y = 0.0268; veh0.tau_yaw = 0; % first-order filter

% follower 1
if scenario == 2
    veh1.omega = 0.2;   % angular velocity
else
    veh1.omega = 0.4;
end
veh1.u_sat = 5;     % maximum acceleration [m/s^2]
veh1.tau_x = 0.0370; veh1.tau_y = 0.0268; veh1.tau_yaw = 0; % first-order filter

% follower 2
if scenario == 2
    veh2.omega = 0.2;   % angular velocity
else
    veh2.omega = 0.4;
end
veh2.u_sat = 5;     % maximum acceleration [m/s^2]
veh2.tau_x = 0.0370; veh2.tau_y = 0.0268; veh2.tau_yaw = 0; % first-order filter

%% GET POSITION AND VELOCITY INITIAL CONDITIONS AND OFFSETS
cor_get_form_scen;

% use collision and obstacle avoidance
coa = (use_col + use_obs) > 0;

%% COLLISION AND OBSTACLE AVOIDANCE
% collision avoidance
col_prms = struct('eta_c', 0, 'rho_c', 0, 'R', 0, 'a0', 0, 'a_v', 0, ...
    'b0', 0, 'k', 0, 'v_dz', 0, 'v_ij_min', 0, 'v_ij_max', 0);

% obstacle avoidance
obs_prms = struct('eta_o', 500, 'rho_o', 4, ...
    'k_min', 0.0, 'k_max', 2.0, 'zeta', 1.5, 'gamma_def', -1);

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