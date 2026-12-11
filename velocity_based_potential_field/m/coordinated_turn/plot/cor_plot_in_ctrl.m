%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

u_sat = 5;

run('../cor_load_data');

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

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1_in_ctrl(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
% saturation
% if exist('hohoho_time', 'var')
%     plot([0, hohoho_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
%     plot([0, hohoho_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
% end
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
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2_in_ctrl(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
% saturation
% if exist('hohoho_time', 'var')
%     plot([0, hohoho_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
%     plot([0, hohoho_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
% end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles control input $u_\mathrm{x}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, sprintf('cor_form%s_in_ctrl_x.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT ACCELERATION INPUT DDY
figure;

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1_in_ctrl(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
% saturation
% if exist('hohoho_time', 'var')
%     plot([0, hohoho_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
%     plot([0, hohoho_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
% end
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
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2_in_ctrl(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
% saturation
% if exist('hohoho_time', 'var')
%     plot([0, hohoho_time(end)], [u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
%     plot([0, hohoho_time(end)], -[u_sat, u_sat], linewidth=1, linestyle=ls(3), color='black', ...
%          handlevisibility='off');
% end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 2');
xlabel('Time [s]');                                                     
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles control input $u_\mathrm{y}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, sprintf('cor_form%s_in_ctrl_y.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end