%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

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

%% CREATE DIFFERENCES
if exist('dididi_time', 'var')
    dididi_veh0_diff = get_diff(dididi_veh0);
    dididi_veh1_diff = get_diff(dididi_veh1);
    dididi_veh2_diff = get_diff(dididi_veh2);
end
if exist('difdifdif_time', 'var')
    difdifdif_veh0_diff = get_diff(difdifdif_veh0);
    difdifdif_veh1_diff = get_diff(difdifdif_veh1);
    difdifdif_veh2_diff = get_diff(difdifdif_veh2);
end
if exist('ststst_time', 'var')
    ststst_veh0_diff = get_diff(ststst_veh0);
    ststst_veh1_diff = get_diff(ststst_veh1);
    ststst_veh2_diff = get_diff(ststst_veh2);
end

%% PLOT FORMATION POSITION DIFFERENCE X
figure;

% -------------------------- LEADER: difference x -------------------------
subplot(1,3,2);
ax = gca; 

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0_diff(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0_diff(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([0, 0.4]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0_diff(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([0, 0.004]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Leader');
xlabel('Time [s]');
xlim([-inf, inf]);

% ------------------------ FOLLOWER 1: difference x -----------------------
subplot(1,3,1);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_diff(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_diff(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
ylabel('Difference $\delta x$ [m]');
ylim([0, 0.4]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_diff(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([0, 0.004]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);

% ------------------------ FOLLOWER 2: difference x -----------------------
subplot(1,3,3);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_diff(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_diff(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([0, 0.4]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_diff(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([0, 0.004]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05];

if name_fig
    sgtitle('\textbf{Straight move: position difference $\delta{x}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_diff_x.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT FORMATION POSITION DIFFERENCE Y
figure;

% -------------------------- LEADER: difference y -------------------------
subplot(1,3,2);
ax = gca; 

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0_diff(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0_diff(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.1, 0.1]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0_diff(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.001, 0.001]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Leader');
xlabel('Time [s]');
xlim([-inf, inf]);

% ------------------------ FOLLOWER 1: difference y -----------------------
subplot(1,3,1);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_diff(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_diff(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
ylabel('Difference $\delta y$ [m]');
ylim([-0.1, 0.1]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_diff(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.001, 0.001]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);

% ------------------------ FOLLOWER 2: difference y -----------------------
subplot(1,3,3);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_diff(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_diff(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.1, 0.1]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_diff(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.001, 0.001]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05];

if name_fig
    sgtitle('\textbf{Straight move: position difference $\delta{y}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_diff_y.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT FORMATION VELOCITY DIFFERENCE DX
figure;

% ------------------------- LEADER: difference dx -------------------------
subplot(1,3,2);
ax = gca; 

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0_diff(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0_diff(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0_diff(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Leader');
xlabel('Time [s]');
xlim([-inf, inf]);

% ----------------------- FOLLOWER 1: difference dx -----------------------
subplot(1,3,1);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_diff(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_diff(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
ylabel('Difference $\delta \dot{x}$ [m/s]');
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_diff(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);

% ----------------------- FOLLOWER 2: difference dx -----------------------
subplot(1,3,3);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_diff(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_diff(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_diff(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: velocity difference $\delta{\dot{x}}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_diff_dx.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT FORMATION VELOCITY DIFFERENCE DY
figure;

% ------------------------- LEADER: difference dy -------------------------
subplot(1,3,2);
ax = gca; 

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0_diff(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0_diff(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0_diff(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Leader');
xlabel('Time [s]');
xlim([-inf, inf]);

% ----------------------- FOLLOWER 1: difference dy -----------------------
subplot(1,3,1);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_diff(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_diff(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
ylabel('Difference $\delta \dot{y}$ [m/s]');
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_diff(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);

% ----------------------- FOLLOWER 2: difference dy -----------------------
subplot(1,3,3);
ax = gca;

yyaxis left;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_diff(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_diff(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
ylim([-0.13, 0.13]);
ax.YColor = 'black';

yyaxis right;
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_diff(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
ylim([-0.0013, 0.0013]);
ax.YAxis(2).Exponent = -2; 
ax.YColor = blue;
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: velocity difference $\delta{\dot{y}}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_diff_dy.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% FUNCTION
function x_diff = get_diff(x)
    x_diff = diff(x);
    x_diff = reshape(x_diff, size(x,1)-1, size(x,2));
    x_diff = [x_diff; x_diff(end,:)];
end