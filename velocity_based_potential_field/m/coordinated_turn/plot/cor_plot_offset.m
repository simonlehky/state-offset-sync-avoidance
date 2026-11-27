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

%% GET REAL OFFSET
% harmonic oscillator
if exist('hohoho_time', 'var')
    hohoho_offset01 = hohoho_veh0 - hohoho_veh1;
    hohoho_offset12 = hohoho_veh1 - hohoho_veh2;
end

%% GET REFERENCE OFFSET
if exist('hohoho_time', 'var')
    offset01_ref = hohoho_offset0_ref - hohoho_offset1_ref;
    offset12_ref = hohoho_offset1_ref - hohoho_offset2_ref;
end

%% PLOT POSITION OFFSET IN X COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset01_ref(:,1), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset01(:,1), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset12_ref(:,1), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset12(:,1), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('Reference', 'HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles position offsets in $x$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_x.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT POSITION OFFSET IN Y COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset01_ref(:,2), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset01(:,2), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Coordinate $y$ [m]');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset12_ref(:,2), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset12(:,2), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('Reference', 'HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles position offsets in $y$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_y.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY OFFSET IN X COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset01_ref(:,4), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset01(:,4), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset12_ref(:,4), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset12(:,4), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('Reference', 'HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles velocity offsets in $x$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_dx.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY OFFSET IN Y COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset01_ref(:,5), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset01(:,5), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{y}$ [m/s]');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, offset12_ref(:,5), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('hohoho_time', 'var')
    plot(hohoho_time, hohoho_offset12(:,5), linewidth=2, linestyle=ls(2), color=blue);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('Reference', 'HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: vehicles velocity offsets in $y$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_dy.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end