%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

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

%% PLOT POSITION IN X COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh0(:,1), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1(:,1), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2(:,1), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, inf]);

legend('HO-HO-HO', location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Coordinated turn: coordinate $x$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_x.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT POSITION IN Y COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh0(:,2), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1(:,2), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2(:,2), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-inf, inf]);

legend('HO-HO-HO', location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Coordinated turn: coordinate $y$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_y.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY IN DX COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh0(:,4), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1(:,4), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2(:,4), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

legend('HO-HO-HO', location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Coordinated turn: velocity $\dot{x}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_dx.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY IN DY COORDINATE
figure;

% -------------------------------- LEADER ---------------------------------
subplot(3,1,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh0(:,5), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Leader');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(3,1,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh1(:,5), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 1');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(3,1,3);

if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_veh2(:,5), linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([7 1 1]);

title('Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-inf, inf]);

legend('HO-HO-HO', location='South', fontsize=14, orientation='horizontal');

if name_fig
    sgtitle('\textbf{Coordinated turn: velocity $\dot{y}$}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_dy.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end