%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

u_sat = 5;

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

%% PLOT ACCELERATION INPUT DDX
figure;

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_coa_in(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_coa_in(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_coa_in(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
% saturation
if exist('dididi_time', 'var')
    plot([0, dididi_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
    plot([0, dididi_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Acceleration $\ddot{x}$ [m/s$^2$]');
% ylim([-(u_sat+1), u_sat+1]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_coa_in(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_coa_veh2_in(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_coa_in(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
% saturation
if exist('dididi_time', 'var')
    plot([0, dididi_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
    plot([0, dididi_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
% ylim([-(u_sat+1), u_sat+1]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', 'Saturation', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: input $\ddot{x}$ from collision and obstacle avoidance}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_in_x_coa.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT ACCELERATION INPUT DDY
figure;

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_coa_in(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_coa_in(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_coa_in(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
% saturation
if exist('dididi_time', 'var')
    plot([0, dididi_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
    plot([0, dididi_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Acceleration $\ddot{y}$ [m/s$^2$]');
% ylim([-(u_sat+1), u_sat+1]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_coa_in(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_coa_veh2_in(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_coa_in(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
% saturation
if exist('dididi_time', 'var')
    plot([0, dididi_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
    plot([0, dididi_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
         handlevisibility='off');
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
% ylim([-(u_sat+1), u_sat+1]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', 'Saturation', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: input $\ddot{y}$ from collision and obstacle avoidance}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_in_y_coa.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end