%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

run('../str_load_data');
run('../str_obstacle_grid');

%% DATA CHECK
if load_data_ctr == 0
    fprintf(2, 'ERROR: No data loaded.\n');
    return;
end

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% GET DISTANCES
all_veh1_obs1 = [];
all_veh1_obs2 = [];
all_veh2_obs1 = [];
all_veh2_obs2 = [];

if exist('dididi_time', 'var')
    dididi_veh1_obs1 = vecnorm(dididi_veh1(:,1:2) - obstacles(1:2,1)', 2, 2);
    dididi_veh1_obs2 = vecnorm(dididi_veh1(:,1:2) - obstacles(1:2,2)', 2, 2);
    dididi_veh2_obs1 = vecnorm(dididi_veh2(:,1:2) - obstacles(1:2,1)', 2, 2);
    dididi_veh2_obs2 = vecnorm(dididi_veh2(:,1:2) - obstacles(1:2,2)', 2, 2);
    all_veh1_obs1 = [all_veh1_obs1; dididi_veh1_obs1];
    all_veh1_obs2 = [all_veh1_obs2; dididi_veh1_obs2];
    all_veh2_obs1 = [all_veh2_obs1; dididi_veh2_obs1];
    all_veh2_obs2 = [all_veh2_obs2; dididi_veh2_obs2];
end

%% CHECK SAFETY STATUS
status_color_veh1_obs1 = get_status_color(all_veh1_obs1, obstacles(3,1));
status_color_veh1_obs2 = get_status_color(all_veh1_obs2, obstacles(3,2));
status_color_veh2_obs1 = get_status_color(all_veh2_obs1, obstacles(3,1));
status_color_veh2_obs2 = get_status_color(all_veh2_obs2, obstacles(3,2));

%% PLOT FOLLOWER 1 DISTANCE TO ALL OBSTACLES
figure;

% ------------------------------ OBSTACLE 1 -------------------------------
ax1 = subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_obs1, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Obstacle 1');
xlabel('Time [s]');
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);
% plot min distance status (sets x-limits, then marker in upper right corner)
plot_status(ax1, dididi_time, status_color_veh1_obs1);

% ------------------------------ OBSTACLE 2 -------------------------------
ax2 = subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_obs2, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Obstacle 2');
xlabel('Time [s]');
ylim([0, 10*obstacles(3,2)]);
% plot min distance status (sets x-limits, then marker in upper right corner)
plot_status(ax2, dididi_time, status_color_veh1_obs2);

lgd = legend('DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05];

if name_fig
    sgtitle(['\textbf{Straight move with obstacle avoidance: DI F1 approaching safety ' ...
        'distance}'], fontsize=18);
end

%% SAVE FIGURE
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_safety_dist_obs_f1.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT FOLLOWER 2 DISTANCE TO ALL OBSTACLES
figure;

% ------------------------------ OBSTACLE 1 -------------------------------
ax3 = subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_obs1, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2 -- Obstacle 1');
xlabel('Time [s]');
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);
% plot min distance status (sets x-limits, then marker in upper right corner)
plot_status(ax3, dididi_time, status_color_veh2_obs1);

% ------------------------------ OBSTACLE 2 -------------------------------
ax4 = subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_obs2, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2 -- Obstacle 2');
xlabel('Time [s]');
ylim([0, 10*obstacles(3,2)]);
% plot min distance status (sets x-limits, then marker in upper right corner)
plot_status(ax4, dididi_time, status_color_veh2_obs2);

lgd = legend('DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05];

if name_fig
    sgtitle(['\textbf{Straight move with obstacle avoidance: DI F2 approaching safety ' ...
        'distance}'], fontsize=18);
end

%% SAVE FIGURE
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_safety_dist_obs_f2.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% FUNCTIONS
function status_color = get_status_color(distances, min_dist)
    distances = distances(isfinite(distances));     % ignore invalid samples
    if isempty(distances)
        status_color = 'black';    % no data
    elseif any(distances < min_dist)
        status_color = '#A2142F';  % distance violated
    else
        status_color = '#77AC30';  % distance respected
    end
end

function plot_status(ax, time, status_color)
    % call AFTER ylim is set: fixes x-limits to the data range and puts the
    % status marker in the upper right corner of the axes
    inset = 0.07;                   % distance from the corner as a fraction of the axis range
    xlim(ax, [min(time), max(time)]);
    xl = xlim(ax);
    yl = ylim(ax);
    hold(ax, 'on');
    plot(ax, xl(2) - inset*diff(xl), yl(2) - inset*diff(yl), 'o', markersize=15, ...
         markerfacecolor=status_color, markeredgecolor=status_color, handlevisibility='off');
    hold(ax, 'off');
end