%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

run('../cor_load_data');
run('../cor_obstacle_grid');

%% DATA CHECK
if load_data_ctr == 0
    fprintf(2, 'ERROR: No data loaded.\n');
    return;
end

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% GET DISTANCE
% harmonic oscillator
if exist('hohoho_time', 'var')
    hohoho_veh1_obs1 = vecnorm(hohoho_veh1(:,1:2) - obstacles(1:2,1)', 2, 2);
    hohoho_veh1_obs2 = vecnorm(hohoho_veh1(:,1:2) - obstacles(1:2,2)', 2, 2);
    hohoho_veh1_obs3 = vecnorm(hohoho_veh1(:,1:2) - obstacles(1:2,3)', 2, 2);
    
    hohoho_veh2_obs1 = vecnorm(hohoho_veh2(:,1:2) - obstacles(1:2,1)', 2, 2);
    hohoho_veh2_obs2 = vecnorm(hohoho_veh2(:,1:2) - obstacles(1:2,2)', 2, 2);
    hohoho_veh2_obs3 = vecnorm(hohoho_veh2(:,1:2) - obstacles(1:2,3)', 2, 2);
end

%% PLOT FOLLOWER 1 DISTANCE TO ALL OBSTACLES
figure;

% ------------------------------ OBSTACLE 1 -------------------------------
subplot(1,3,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1_obs1, linewidth=2, linestyle=ls(1), color=blue);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 1 -- Obstacle 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);

% ------------------------------ OBSTACLE 2 -------------------------------
subplot(1,3,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1_obs2, linewidth=2, linestyle=ls(1), color=blue);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 1 -- Obstacle 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

% ------------------------------ OBSTACLE 3 -------------------------------
subplot(1,3,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1_obs3, linewidth=2, linestyle=ls(1), color=blue);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 1 -- Obstacle 3');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle(['\textbf{Coordinated turn with obstacle avoidance: F1 approaching safety ' ...
        'distance}'], fontsize=18);
end

%% SAVE FIGURE
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_safety_dist_obs_f1.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT FOLLOWER 2 DISTANCE TO ALL OBSTACLES
figure;

% ------------------------------ OBSTACLE 1 -------------------------------
subplot(1,3,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2_obs1, linewidth=2, linestyle=ls(1), color=orange);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 2 -- Obstacle 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Distance $r$ [m]');
ylim([0, 10*obstacles(3,1)]);

% ------------------------------ OBSTACLE 2 -------------------------------
subplot(1,3,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2_obs2, linewidth=2, linestyle=ls(1), color=orange);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 2 -- Obstacle 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

% ------------------------------ OBSTACLE 3 -------------------------------
subplot(1,3,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2_obs3, linewidth=2, linestyle=ls(1), color=orange);
end

yline(obstacles(3,1), linewidth=2, linestyle='-', color='k', label='$R$', labelhorizontalalignment='left', ...
    labelverticalalignment='top', fontsize=14, interpreter='latex', handlevisibility='off');

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([2 3 1]);

title('Follower 2 -- Obstacle 3');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([0, 10*obstacles(3,2)]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle(['\textbf{Coordinated turn with obstacle avoidance: F2 approaching safety ' ...
        'distance}'], fontsize=18);
end

%% SAVE FIGURE
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_safety_dist_obs_f2.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end