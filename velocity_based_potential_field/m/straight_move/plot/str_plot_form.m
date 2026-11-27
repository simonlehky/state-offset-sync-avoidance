%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

indeces = @(arr) numel(arr(:,1));

run('../str_load_data');
if coa && scenario == 4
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

%% PLOT FORMATION POSITION
subplot(1,2,1);

if scenario == 4
    hold on;
    % plot obstacles
    theta = linspace(0, 2*pi);
    for i = 1:size(obstacles,2)
        xc = obstacles(3,i)*cos(theta) + obstacles(1,i); 
        yc = obstacles(3,i)*sin(theta) + obstacles(2,i); 
        fill(yc, xc, 'black', handlevisibility='off');
    end
end
plot(veh0(:,2), veh0(:,1), linewidth=2, linestyle=ls(1), color=blue, marker='square', ...
    markerindices=indeces(veh0(:,1)), markersize=9, markerfacecolor='auto');
hold on;
plot(veh1(:,2), veh1(:,1), linewidth=2, linestyle=ls(1), color=orange, marker='square', ...
    markerindices=indeces(veh1(:,1)), markersize=9, markerfacecolor='auto');
plot(veh2(:,2), veh2(:,1), linewidth=2, linestyle=ls(1), color=yellow, marker='square', ...
    markerindices=indeces(veh2(:,1)), markersize=9, markerfacecolor='auto');
% if scenario == 2 || scenario == 3
%     % initial positions
%     plot(veh0(1,2), veh0(1,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=blue, markerfacecolor='#FFFFFF', handlevisibility='off');
%     plot(veh1(1,2), veh1(1,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=orange, markerfacecolor='#FFFFFF', handlevisibility='off');
%     plot(veh2(1,2), veh2(1,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=yellow, markerfacecolor='#FFFFFF', handlevisibility='off');
%     % final position
%     plot(veh0(end,2), veh0(end,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=blue, markerfacecolor='#FFFFFF', handlevisibility='off');
%     plot(veh1(end,2), veh1(end,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=orange, markerfacecolor='#FFFFFF', handlevisibility='off');
%     plot(veh2(end,2), veh2(end,1), linewidth=2, linestyle='none', marker='square', ...
%         markersize=9, markeredgecolor=yellow, markerfacecolor='#FFFFFF', handlevisibility='off');
% end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
if ~coa
    pbaspect([1 1 1]);
else
    pbaspect([2 3 1]);
end

title('Position');
xlabel('Coordinate $y$ [m]');
xlim([-30, 30]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, veh0(end,1)+5]);

legend('Leader', 'Follower 1', 'Follower 2', location='SouthEast', fontsize=14);

%% PLOT FORMATION VELOCITY
subplot(1,2,2);

plot(veh0(:,5), veh0(:,4), linewidth=2, linestyle=ls(1), color=blue, marker='square', ...
    markerindices=numel(veh0(:,4)), markersize=9, markerfacecolor='auto');
hold on;
plot(veh1(:,5), veh1(:,4), linewidth=2, linestyle=ls(1), color=orange, marker='square', ...
    markerindices=numel(veh1(:,4)), markersize=9, markerfacecolor='auto');
plot(veh2(:,5), veh2(:,4), linewidth=2, linestyle=ls(1), color=yellow, marker='square', ...
    markerindices=numel(veh2(:,4)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
if ~coa
    pbaspect([1 1 1]);
else
    pbaspect([2 3 1]);
end

title('Velocity');
xlabel('Velocity $\dot{y}$ [m/s]');
xlim([-7, 7]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([0, 20]);

legend('Leader', 'Follower 1', 'Follower 2', location='SouthEast', fontsize=14);

if name_fig
    if ~coa
        sgtitle(sprintf('\\textbf{Straight move: formation of %s}', model_type), interpreter='latex', fontsize=18);
    else
        sgtitle(sprintf('\\textbf{Straight move: formation of %s with obstacle avoidance}', ...
                model_type), interpreter='latex', fontsize=18);
    end
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    if ~coa
        filename = strcat(output_folder, sprintf('str_form%s_%s_2d.pdf', string(scenario), model));
    else
        filename = strcat(output_folder, sprintf('str_form%s_%s_2d_coa.pdf', string(scenario), model));
    end
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end