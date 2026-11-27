switch scenario
    case 1
        % leader initial conditions
        veh0.x0 = 0*dx; veh0.y0 = 0*dy; veh0.yaw0 = 0;
        veh0.dx0 = dx; veh0.dy0 = 0; veh0.dyaw0 = 0;
        % follower 1 initial conditions
        veh1.x0 = -1*dx; veh1.y0 = -1*dy; veh1.yaw0 = 0;
        veh1.dx0 = dx; veh1.dy0 = 0; veh1.dyaw0 = 0;
        % follower 2 initial conditions
        veh2.x0 = -2*dx; veh2.y0 = 1*dy; veh2.yaw0 = 0;
        veh2.dx0 = dx; veh2.dy0 = 0; veh2.dyaw0 = 0;
        % time-varying offsets
        delta01_1 = [0; 10; 0];
        delta12_1 = [0; -20; 0];
        delta01_2 = [10; 0; 0];
        delta12_2 = [10; 0; 0];
        % duration of offsets change
        t01_dur1 = 2.5;
        t01_dur2 = 2.5;
        t12_dur1 = 2.5;
        t12_dur2 = 2.5;
        % offsets change time
        t_change1 = 5;
        t_change2 = 12;
        % contribution from collision and obstacle avoidance
        use_col = 0;
        use_obs = 0;
    case 2
        % leader initial conditions
        veh0.x0 = 0; veh0.y0 = 0; veh0.yaw0 = 0;
        veh0.dx0 = dx; veh0.dy0 = dy; veh0.dyaw0 = 0;
        % follower 1 initial conditions
        veh1.x0 = -10; veh1.y0 = 0; veh1.yaw0 = 0;
        veh1.dx0 = dx; veh1.dy0 = dy; veh1.dyaw0 = 0;
        % follower 2 initial conditions
        veh2.x0 = -20; veh2.y0 = 0; veh2.yaw0 = 0;
        veh2.dx0 = dx; veh2.dy0 = dy; veh2.dyaw0 = 0;
        % time-varying offsets
        delta01_1 = [20; 0; 0];
        delta12_1 = [-10; 0; 0];
        delta01_2 = [20; 0; 0];
        delta12_2 = [-10; 0; 0];
        % duration of offsets change
        t01_dur1 = 2.5;
        t01_dur2 = 0;
        t12_dur1 = 2.5;
        t12_dur2 = 0;
        % offsets change time
        t_change1 = 2;
        t_change2 = 6;
        % contribution from collision and obstacle avoidance
        use_col = 1;
        use_obs = 0;
    case 3
        % leader initial conditions
        veh0.x0 = 0; veh0.y0 = 0; veh0.yaw0 = 0;
        veh0.dx0 = dx; veh0.dy0 = dy; veh0.dyaw0 = 0;
        % follower 1 initial conditions
        veh1.x0 = -10; veh1.y0 = 0; veh1.yaw0 = 0;
        veh1.dx0 = dx; veh1.dy0 = dy; veh1.dyaw0 = 0;
        % follower 2 initial conditions
        veh2.x0 = -20; veh2.y0 = 0; veh2.yaw0 = 0;
        veh2.dx0 = dx; veh2.dy0 = dy; veh2.dyaw0 = 0;
        % time-varying offsets
        delta01_1 = [10; 2.6; 0];
        delta12_1 = [0; -5.2; 0];
        delta01_2 = [20; 0; 0];
        delta12_2 = [-10; 0; 0]; 
        % duration of offsets change
        t01_dur1 = 2.5;
        t01_dur2 = 2.5;
        t12_dur1 = 2.5;
        t12_dur2 = 2.5;
        % offsets change time
        t_change1 = 5;
        t_change2 = t_change1 + t01_dur1 + 4;
        % contribution from collision and obstacle avoidance
        use_col = 1;
        use_obs = 0;
    case 4
        % leader initial conditions
        veh0.x0 = 0*dx; veh0.y0 = 0*dx; veh0.yaw0 = 0;
        veh0.dx0 = dx; veh0.dy0 = 0; veh0.dyaw0 = 0;
        % follower 1 initial conditions
        veh1.x0 = 0*dx; veh1.y0 = -1*dx; veh1.yaw0 = 0;
        veh1.dx0 = dx; veh1.dy0 = 0; veh1.dyaw0 = 0;
        % follower 2 initial conditions
        veh2.x0 = 0*dx; veh2.y0 = 1*dx; veh2.yaw0 = 0;
        veh2.dx0 = dx; veh2.dy0 = 0; veh2.dyaw0 = 0;
        % time-varying offsets
        delta01_1 = [0; 10; 0];
        delta12_1 = [0; -20; 0];
        delta01_2 = [0; 10; 0];
        delta12_2 = [0; -20; 0]; 
        % duration of offsets change
        t01_dur1 = 0;
        t01_dur2 = 0;
        t12_dur1 = 0;
        t12_dur2 = 0;
        % offsets change time
        t_change1 = 5;
        t_change2 = 15;
        % contribution from collision and obstacle avoidance
        use_col = 0;
        use_obs = 1;   
    otherwise
        fprintf('ERROR: Wrong scenario chosen!\n');
end
assert(t01_dur1 == t12_dur1);
assert(t01_dur2 == t12_dur2);
t01_dur = [t01_dur1; t01_dur2];
t12_dur = [t12_dur1; t12_dur2];

t_change = [t_change1, t_change2];

[veh0.x0, veh0.y0] = transformT([veh0.x0; veh0.y0], ang, veh0.x0, veh0.y0);
[veh1.x0, veh1.y0] = transformT([veh1.x0; veh1.y0], ang, veh0.x0, veh0.y0);
[veh2.x0, veh2.y0] = transformT([veh2.x0; veh2.y0], ang, veh0.x0, veh0.y0);  
[veh0.dx0, veh0.dy0] = transformT([veh0.dx0; veh0.dy0], ang, 0, 0);
[veh1.dx0, veh1.dy0] = transformT([veh1.dx0; veh1.dy0], ang, 0, 0);
[veh2.dx0, veh2.dy0] = transformT([veh2.dx0; veh2.dy0], ang, 0, 0);

% init position offsets
delta01_init = [veh0.x0-veh1.x0; veh0.y0-veh1.y0; veh0.yaw0-veh1.yaw0];
delta12_init = [veh1.x0-veh2.x0; veh1.y0-veh2.y0; veh1.yaw0-veh2.yaw0];

[tmp1, tmp2] = transformT(delta01_1(1:2), ang, 0, 0);
delta01_1(1:2) = [tmp1; tmp2];
[tmp1, tmp2] = transformT(delta12_1(1:2), ang, 0, 0);
delta12_1(1:2) = [tmp1; tmp2];
[tmp1, tmp2] = transformT(delta01_2(1:2), ang, 0, 0);
delta01_2(1:2) = [tmp1; tmp2];
[tmp1, tmp2] = transformT(delta12_2(1:2), ang, 0, 0); 
delta12_2(1:2) = [tmp1; tmp2];

[tmp1, tmp2] = transformT(max_pos, ang, veh0.x0, veh0.y0); 
max_pos = [tmp1; tmp2];

offsets = struct('delta01_init', delta01_init, 'delta12_init', delta12_init, ...
                 'delta01_1', delta01_1, 'delta12_1', delta12_1, ...
                 'delta01_2', delta01_2, 'delta12_2', delta12_2);

% create bus
OffsetsBus = struct2bus('OffsetsBus', offsets);
offsets_param = Simulink.Parameter;
offsets_param.Value    = offsets;
offsets_param.DataType = 'Bus: OffsetsBus';

%% FUNCTIONS
function [x, y] = transformT(X, ang, x0, y0)
    Y = [cos(ang), -sin(ang), x0; sin(ang), cos(ang), y0; 0, 0, 1]*[X; 1]; 
    x = Y(1); y = Y(2);
end