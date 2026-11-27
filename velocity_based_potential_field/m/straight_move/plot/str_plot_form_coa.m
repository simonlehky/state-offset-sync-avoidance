%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

run('../str_load_data');
if coa
    run('../str_obstacle_grid');
end

%% DATA CHECK
if load_data_ctr == 0
    fprintf(2, 'ERROR: No data loaded.\n');
    return;
end

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% CHOOSE DATA
switch model
    case 'dididi'
        veh0 = dididi_veh0;
        veh1 = dididi_veh1;
        veh2 = dididi_veh2;
        model_type = 'double integrators';
    case 'difdifdif'
        veh0 = difdifdif_veh0;
        veh1 = difdifdif_veh1;
        veh2 = difdifdif_veh2;
        model_type = 'double integrators with FOF';
    case 'ststst'
        veh0 = ststst_veh0;
        veh1 = ststst_veh1;
        veh2 = ststst_veh2;
        model_type = 'single-track models';
end

%% CREATE POTENTIAL FIELD
% create grid
x_min = -30;
y_min = -40;
x_max = 270;
y_max = 40;
x_vals = x_min:0.1:x_max;
y_vals = y_min:0.1:y_max;
[XX, YY] = meshgrid(x_vals, y_vals);

U = zeros(size(XX));
% compute potential
for i = 1:size(obstacles, 2)
    sigma = obstacles(1:2,i);
    R = obstacles(3,i);
    
    r = sqrt((XX - sigma(1)).^2 + (YY - sigma(2)).^2);
    % repulsive potential based on exponential decay
    U = U + eta.*exp(-((r - R)./rho).^q);
end

%% LIMIT POTENTIAL FIELD TO eta
U(U > eta) = NaN;

%% PLOT POSITION IN POTENTIAL FIELD
figure; 

surf(YY, XX, U, edgecolor='none');
hold on;

% colorbar;
colormap bone;
view(45, 30);
set(gca, projection='perspective');
camlight headlight; 
lighting gouraud;

xq0 = min(max(veh0(:,1), x_min), x_max);
yq0 = min(max(veh0(:,2), y_min), y_max);
xq1 = min(max(veh1(:,1), x_min), x_max);
yq1 = min(max(veh1(:,2), y_min), y_max);
xq2 = min(max(veh2(:,1), x_min), x_max);
yq2 = min(max(veh2(:,2), y_min), y_max);

Z0 = interp2(x_vals, y_vals, U, xq0, yq0, 'linear');
Z1 = interp2(x_vals, y_vals, U, xq1, yq1, 'linear');
Z2 = interp2(x_vals, y_vals, U, xq2, yq2, 'linear');

zoff = 0.02*(max(U(:)) - min(U(:)));
z_const  = max(U(:)) + zoff; 
Z0 = Z0 + zoff;
Z1 = Z1 + zoff;
Z2 = Z2 + zoff;

Ns = 360;   % number of samples per circle
theta = linspace(0, 2*pi, Ns);
for j = 1:size(obstacles, 2)
    cx = obstacles(1,j) + obstacles(3,j)*cos(theta);
    cy = obstacles(2,j) + obstacles(3,j)*sin(theta);
    cxq = min(max(cx, x_min), x_max);
    cyq = min(max(cy, y_min), y_max);
    plot3(cy, cx, z_const*ones(size(cx)), linewidth=2, color='black');
end

v0 = plot3(veh0(:,2), veh0(:,1), Z0, linewidth=2, linestyle=ls(1), color=blue, marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=9, markerfacecolor='auto');
v1 = plot3(veh1(:,2), veh1(:,1), Z1, linewidth=2, linestyle=ls(1), color=orange, marker='square', ...
    markerindices=numel(veh1(:,1)), markersize=9, markerfacecolor='auto');
v2 = plot3(veh2(:,2), veh2(:,1), Z2, linewidth=2, linestyle=ls(1), color=yellow, marker='square', ...
    markerindices=numel(veh2(:,1)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

xlabel('Coordinate $y$ [m]');
xlim([y_min, y_max]);
ylabel('Coordinate $x$ [m]');
ylim([x_min, x_max]);
zlabel('Potential $U$');
zlim([-inf, 1.1*eta]);

% legend([v0, v1, v2], {'Leader', 'Follower 1', 'Follower 2'}, location='NorthEast', fontsize=14);

if name_fig
    sgtitle(sprintf('\\textbf{Straight move: formation of %s with obstacle avoidance}', ...
            model_type), interpreter='latex', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, renderer='opengl');      
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    if ~coa
        filename = strcat(output_folder, sprintf('str_form%s_%s_3d.pdf', string(scenario), model));
    else
        filename = strcat(output_folder, sprintf('str_form%s_%s_3d_coa.pdf', string(scenario), model));
    end
    print(h, '-dpdf', '-r1000', filename);
    fprintf('INFO: Figure saved.\n');
end