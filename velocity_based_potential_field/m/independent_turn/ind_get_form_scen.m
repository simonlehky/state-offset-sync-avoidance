if scenario == 1
    use_col = false;
    use_obs = false;
else
    fprintf('ERROR: Wrong scenario chosen!\n');   
end

% leader initial conditions
veh0.x0 = veh0.rx; veh0.y0 = veh0.ry + radius; veh0.yaw0 = 0;
veh0.dx0 = veh0.omega*(veh0.y0-veh0.ry); veh0.dy0 = -veh0.omega*(veh0.x0-veh0.rx); veh0.dyaw0 = 0;
% follower 1 initial conditions
veh1.x0 = veh1.rx; veh1.y0 = veh1.ry + radius; veh1.yaw0 = 0;
veh1.dx0 = veh1.omega*(veh1.y0-veh1.ry); veh1.dy0 = -veh1.omega*(veh1.x0-veh1.rx); veh1.dyaw0 = 0;
% follower 2 initial conditions
veh2.x0 = veh2.rx; veh2.y0 = veh2.ry + radius; veh2.yaw0 = 0;
veh2.dx0 = veh2.omega*(veh2.y0-veh2.ry); veh2.dy0 = -veh2.omega*(veh2.x0-veh2.rx); veh2.dyaw0 = 0;

if strcmp(turn, 'left')
    % this scenario is initialized above
elseif strcmp(turn, 'right')
    [veh0.x0, veh0.y0] = mirrorX([veh0.x0; veh0.y0], veh0.ry);
    [veh1.x0, veh1.y0] = mirrorX([veh1.x0; veh1.y0], veh1.ry);
    [veh2.x0, veh2.y0] = mirrorX([veh2.x0; veh2.y0], veh2.ry); 
else 
    fprintf('ERROR: Invalid scenario properties.\n');
end

[veh0.x0, veh0.y0] = transformT([veh0.x0-veh0.rx; veh0.y0-veh0.ry], ang, veh0.rx, veh0.ry);
[veh1.x0, veh1.y0] = transformT([veh1.x0-veh0.rx; veh1.y0-veh0.ry], ang, veh0.rx, veh0.ry);
[veh2.x0, veh2.y0] = transformT([veh2.x0-veh0.rx; veh2.y0-veh0.ry], ang, veh0.rx, veh0.ry);  
[veh0.dx0, veh0.dy0] = transformT([veh0.dx0; veh0.dy0], ang, 0, 0);
[veh1.dx0, veh1.dy0] = transformT([veh1.dx0; veh1.dy0], ang, 0, 0);
[veh2.dx0, veh2.dy0] = transformT([veh2.dx0; veh2.dy0], ang, 0, 0);

% position offsets
delta01 = [veh0.x0-veh1.x0; veh0.y0-veh1.y0; veh0.yaw0-veh1.yaw0];
delta12 = [veh1.x0-veh2.x0; veh1.y0-veh2.y0; veh1.yaw0-veh2.yaw0];

% circles centers
[veh0.rx, veh0.ry] = transformT([veh0.rx-veh0.rx; veh0.ry-veh0.ry], ang, veh0.rx, veh0.ry);
[veh1.rx, veh1.ry] = transformT([veh1.rx-veh0.rx; veh1.ry-veh0.ry], ang, veh0.rx, veh0.ry);
[veh2.rx, veh2.ry] = transformT([veh2.rx-veh0.rx; veh2.ry-veh0.ry], ang, veh0.rx, veh0.ry);  

%% FUNCTIONS
function [x, y] = transformT(X, ang, tx, ty)
    Y = [cos(ang), -sin(ang), tx; sin(ang), cos(ang), ty; 0, 0, 1]*[X; 1]; 
    x = Y(1); y = Y(2);
end

function [x, y] = mirrorX(X, off)
    X(2) = X(2) - off;
    Y = [1, 0, 0; 0, -1, 0; 0, 0, 1]*[X; 1];
    x = Y(1); y = Y(2) + off;
end