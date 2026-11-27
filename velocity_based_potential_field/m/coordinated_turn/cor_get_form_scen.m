if scenario == 1
    use_col = false;
    use_obs = false;
elseif scenario == 2
    use_col = false;
    use_obs = true;
else
    fprintf('ERROR: Wrong scenario chosen!\n');
end

omega_sign = 1;
% leader initial conditions
veh0.x0 = 0; veh0.y0 = 1*radius; veh0.yaw0 = 0;
veh0.dx0 = veh0.omega*veh0.y0; veh0.dy0 = -veh0.omega*veh0.x0; veh0.dyaw0 = 0;
% follower 1 initial conditions
veh1.x0 = 0; veh1.y0 = 2*radius; veh1.yaw0 = 0;
veh1.dx0 = veh1.omega*veh1.y0; veh1.dy0 = -veh1.omega*veh1.x0; veh1.dyaw0 = 0; 
% follower 2 initial conditions
veh2.x0 = 0; veh2.y0 = 3*radius; veh2.yaw0 = 0;
veh2.dx0 = veh2.omega*veh2.y0; veh2.dy0 = -veh2.omega*veh2.x0; veh2.dyaw0 = 0;
% position offsets
veh0.Dx0 = 0; veh0.Dy0 = 1*radius; veh0.Dyaw0 = 0; 
veh1.Dx0 = 0; veh1.Dy0 = 2*radius; veh1.Dyaw0 = 0;
veh2.Dx0 = 0; veh2.Dy0 = 3*radius; veh2.Dyaw0 = 0; 

if strcmp(turn, 'left')
    % this scenario is initialized above
elseif strcmp(turn, 'right')
    [veh0.x0, veh0.y0] = mirrorX([veh0.x0; veh0.y0], 0);
    [veh1.x0, veh1.y0] = mirrorX([veh1.x0; veh1.y0], 0);
    [veh2.x0, veh2.y0] = mirrorX([veh2.x0; veh2.y0], 0);  
    [veh0.Dx0, veh0.Dy0] = mirrorX([veh0.Dx0; veh0.Dy0], 0);
    [veh1.Dx0, veh1.Dy0] = mirrorX([veh1.Dx0; veh1.Dy0], 0);
    [veh2.Dx0, veh2.Dy0] = mirrorX([veh2.Dx0; veh2.Dy0], 0); 
    omega_sign = -1;
else 
    fprintf('ERROR: Invalid scenario properties.\n');
end

[veh0.x0, veh0.y0] = transformT([veh0.x0; veh0.y0], ang, veh0.rx, veh0.ry);
[veh1.x0, veh1.y0] = transformT([veh1.x0; veh1.y0], ang, veh1.rx, veh1.ry);
[veh2.x0, veh2.y0] = transformT([veh2.x0; veh2.y0], ang, veh2.rx, veh2.ry);  
[veh0.dx0, veh0.dy0] = transformT([veh0.dx0; veh0.dy0], ang, 0, 0);
[veh1.dx0, veh1.dy0] = transformT([veh1.dx0; veh1.dy0], ang, 0, 0);
[veh2.dx0, veh2.dy0] = transformT([veh2.dx0; veh2.dy0], ang, 0, 0);
[veh0.Dx0, veh0.Dy0] = transformT([veh0.Dx0; veh0.Dy0], ang, 0, 0);
[veh1.Dx0, veh1.Dy0] = transformT([veh1.Dx0; veh1.Dy0], ang, 0, 0);
[veh2.Dx0, veh2.Dy0] = transformT([veh2.Dx0; veh2.Dy0], ang, 0, 0);

% velocity offsets
veh0.dDx0 = omega_sign*veh0.omega*veh0.Dy0; veh0.dDy0 = -omega_sign*veh0.omega*veh0.Dx0; veh0.dDyaw0 = 0;
veh1.dDx0 = omega_sign*veh1.omega*veh1.Dy0; veh1.dDy0 = -omega_sign*veh1.omega*veh1.Dx0; veh1.dDyaw0 = 0;
veh2.dDx0 = omega_sign*veh2.omega*veh2.Dy0; veh2.dDy0 = -omega_sign*veh2.omega*veh2.Dx0; veh2.dDyaw0 = 0;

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