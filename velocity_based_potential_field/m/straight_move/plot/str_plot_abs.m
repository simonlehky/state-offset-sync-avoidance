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

%% PLOT POSITION IN X COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([dididi_veh2(1,1)-10, dididi_veh0(end,1)+10]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([dididi_veh2(1,1)-10, dididi_veh0(end,1)+10]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([dididi_veh2(1,1)-120, dididi_veh0(end,1)+10]);

legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
       location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Straight move: coordinate $x$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_x.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT POSITION IN Y COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-12, 12]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-12, 2]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2(:,2), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-8, 12]);

legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
       location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Straight move: coordinate $y$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_y.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY IN DX COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([0, 20]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([0, 20]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2(:,4), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2(:,4), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2(:,4), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-10, 20]);

legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
       location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Straight move: velocity $\dot{x}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_dx.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY IN DY COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh0(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh0(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh0(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-6, 6]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-6, 6]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2(:,5), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2(:,5), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2(:,5), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-9, 6]);

legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
       location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Straight move: velocity $\dot{y}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_dy.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end