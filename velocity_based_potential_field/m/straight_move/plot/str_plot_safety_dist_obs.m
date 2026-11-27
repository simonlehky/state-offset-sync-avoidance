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
if exist('difdifdif_time', 'var')
    difdifdif_veh1_obs1 = vecnorm(difdifdif_veh1(:,1:2) - obstacles(1:2,1)', 2, 2);
    difdifdif_veh1_obs2 = vecnorm(difdifdif_veh1(:,1:2) - obstacles(1:2,2)', 2, 2);
    difdifdif_veh2_obs1 = vecnorm(difdifdif_veh2(:,1:2) - obstacles(1:2,1)', 2, 2);
    difdifdif_veh2_obs2 = vecnorm(difdifdif_veh2(:,1:2) - obstacles(1:2,2)', 2, 2);
    all_veh1_obs1 = [all_veh1_obs1; difdifdif_veh1_obs1];
    all_veh1_obs2 = [all_veh1_obs2; difdifdif_veh1_obs2];
    all_veh2_obs1 = [all_veh2_obs1; difdifdif_veh2_obs1];
    all_veh2_obs2 = [all_veh2_obs2; difdifdif_veh2_obs2];
end
if exist('ststst_time', 'var')
    ststst_veh1_obs1 = vecnorm(ststst_veh1(:,1:2) - obstacles(1:2,1)', 2, 2);
    ststst_veh1_obs2 = vecnorm(ststst_veh1(:,1:2) - obstacles(1:2,2)', 2, 2);
    ststst_veh2_obs1 = vecnorm(ststst_veh2(:,1:2) - obstacles(1:2,1)', 2, 2);
    ststst_veh2_obs2 = vecnorm(ststst_veh2(:,1:2) - obstacles(1:2,2)', 2, 2);
    all_veh1_obs1 = [all_veh1_obs1; ststst_veh1_obs1];
    all_veh1_obs2 = [all_veh1_obs2; ststst_veh1_obs2];
    all_veh2_obs1 = [all_veh2_obs1; ststst_veh2_obs1];
    all_veh2_obs2 = [all_veh2_obs2; ststst_veh2_obs2];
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
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_obs1, linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_obs1, linewidth=2, linestyle=ls(3), color=yellow);
end
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
% plot min distance status
plot(ax1, 18.5, 47, 'o', markersize=15, markerfacecolor=status_color_veh1_obs1, ...
     markeredgecolor=status_color_veh1_obs1, handlevisibility='off');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Obstacle 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);

% ------------------------------ OBSTACLE 2 -------------------------------
ax2 = subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_obs2, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_obs2, linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_obs2, linewidth=2, linestyle=ls(3), color=yellow);
end
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
% plot min distance status
plot(ax2, 18.5, 47, 'o', markersize=15, markerfacecolor=status_color_veh1_obs2, ...
     markeredgecolor=status_color_veh1_obs2, handlevisibility='off');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Obstacle 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', location='SouthOutside', ...
             fontsize=14, orientation='horizontal');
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
    output_folder = '../../../fig/straight_mode/';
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
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_obs1, linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_obs1, linewidth=2, linestyle=ls(3), color=yellow);
end
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
% plot min distance status
plot(ax3, 18.5, 47, 'o', markersize=15, markerfacecolor=status_color_veh2_obs1, ...
     markeredgecolor=status_color_veh2_obs1, handlevisibility='off');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2 -- Obstacle 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);

% ------------------------------ OBSTACLE 2 -------------------------------
ax4 = subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_obs2, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_obs2, linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_obs2, linewidth=2, linestyle=ls(3), color=yellow);
end
yline(obstacles(3,1), linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
% plot min distance status
plot(ax4, 18.5, 47, 'o', markersize=15, markerfacecolor=status_color_veh2_obs2, ...
     markeredgecolor=status_color_veh2_obs2, handlevisibility='off');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2 -- Obstacle 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', location='SouthOutside', ...
             fontsize=14, orientation='horizontal');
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
    output_folder = '../../../fig/straight_mode/';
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