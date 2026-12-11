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

%% GET REAL OFFSET
if exist('dididi_time', 'var')
    dididi_offset01 = dididi_veh0 - dididi_veh1;
    dididi_offset12 = dididi_veh1 - dididi_veh2;
end

%% PLOT POSITION OFFSET IN X COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01_ref(:,1), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01(:,1), linewidth=2, linestyle=ls(2), color=blue);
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
ylabel('Coordinate $x$');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12_ref(:,1), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12(:,1), linewidth=2, linestyle=ls(2), color=blue);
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

lgd = legend('Reference', 'DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: vehicles position offsets in $x$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_offset_x.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT POSITION OFFSET IN Y COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01_ref(:,2), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01(:,2), linewidth=2, linestyle=ls(2), color=blue);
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
ylabel('Coordinate $y$');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12_ref(:,2), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12(:,2), linewidth=2, linestyle=ls(2), color=blue);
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

lgd = legend('Reference', 'DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: vehicles position offsets in $y$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_offset_y.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY OFFSET IN X COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, zeros(size(dididi_time)), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01(:,4), linewidth=2, linestyle=ls(2), color=blue);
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
ylabel('Coordinate $x$');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, zeros(size(dididi_time)), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12(:,4), linewidth=2, linestyle=ls(2), color=blue);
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

lgd = legend('Reference', 'DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: vehicles velocity offsets in $x$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_offset_dx.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT VELOCITY OFFSET IN Y COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, zeros(size(dididi_time)), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset01(:,5), linewidth=2, linestyle=ls(2), color=blue);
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
ylabel('Coordinate $y$');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, zeros(size(dididi_time)), linewidth=2, linestyle=ls(1), color='black');
end
hold on;
if exist('dididi_time', 'var')
    plot(dididi_time, dididi_offset12(:,5), linewidth=2, linestyle=ls(2), color=blue);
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

lgd = legend('Reference', 'DI-DI-DI', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: vehicles velocity offsets in $y$ coordinate}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_offset_dy.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end