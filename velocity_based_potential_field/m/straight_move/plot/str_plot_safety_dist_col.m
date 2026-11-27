%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

min_dist = 3;

run('../str_load_data');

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
all_dist = [];

if exist('dididi_time', 'var')
    dididi_veh1_veh2_coa = vecnorm(dididi_veh1(:,1:2) - dididi_veh2(:,1:2), 2, 2);
    dididi_veh2_veh1_coa = vecnorm(dididi_veh2(:,1:2) - dididi_veh1(:,1:2), 2, 2);
    all_dist = [all_dist, dididi_veh1_veh2_coa];
end
if exist('difdifdif_time', 'var')
    difdifdif_veh1_veh2_coa = vecnorm(difdifdif_veh1(:,1:2) - difdifdif_veh2(:,1:2), 2, 2);
    difdifdif_veh2_veh1_coa = vecnorm(difdifdif_veh2(:,1:2) - difdifdif_veh1(:,1:2), 2, 2);
    all_dist = [all_dist, difdifdif_veh1_veh2_coa];
end
if exist('ststst_time', 'var')
    ststst_veh1_veh2_coa = vecnorm(ststst_veh1(:,1:2) - ststst_veh2(:,1:2), 2, 2);
    ststst_veh2_veh1_coa = vecnorm(ststst_veh2(:,1:2) - ststst_veh1(:,1:2), 2, 2);
    all_dist = [all_dist, ststst_veh1_veh2_coa];
end

%% CHECK SAFETY STATUS
status_color_veh1_veh2 = get_status_color(all_dist, min_dist);

%% PLOT DISTANCE BETWEEN FOLLOWERS
figure;

% ------------------------------ FOLLOWER 1 -------------------------------
ax1 = subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_veh2_coa, linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_veh2_coa, linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_veh2_coa, linewidth=2, linestyle=ls(3), color=yellow);
end
yline(min_dist, linewidth=2, linestyle=ls(1), color='black', label='$R$', labelhorizontalalignment='left', ...
      labelverticalalignment='top', fontsize=14, handlevisibility='off', interpreter='latex');
% plot min distance status
plot(ax1, 18.5, 14, 'o', markersize=15, markerfacecolor=status_color_veh1_veh2, ...
     markeredgecolor=status_color_veh1_veh2, handlevisibility='off');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Distance $r$ [m]');
ylim([0, 15]);
yticks([0, 3, 5, 10, 15]);

% ------------------------------ FOLLOWER 2 -------------------------------
ax2 = subplot(1,2,2);
delete(ax2);

pos = get(ax1, 'position')';
pos(1) = 0.5 - pos(3)/2;
set(ax1, position=pos);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', location='SouthOutside', ...
             fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move with collision avoidance: DI F1 approaching DI F2}', ...
        fontsize=18);
end

%% SAVE FIGURE
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_safety_dist_col_f1_f2.pdf', string(scenario)));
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