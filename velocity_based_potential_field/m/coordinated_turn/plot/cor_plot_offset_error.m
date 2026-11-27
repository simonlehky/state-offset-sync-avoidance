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

%% GET REAL OFFSET AND REFERENCE OFFSET
% harmonic oscillator
if exist('hohoho_time', 'var')
    hohoho_offset01 = hohoho_veh0 - hohoho_veh1;
    hohoho_offset12 = hohoho_veh1 - hohoho_veh2;
    hohoho_offset01_ref = hohoho_offset0_ref - hohoho_offset1_ref;
    hohoho_offset12_ref = hohoho_offset1_ref - hohoho_offset2_ref;
end

%% COMPUTE NORM
if exist('hohoho_time', 'var')
    norm_hohoho01_pos = sqrt(sum((hohoho_offset01_ref(:,1:3) - hohoho_offset01(:,1:3)).^2,2));
    norm_hohoho12_pos = sqrt(sum((hohoho_offset12_ref(:,1:3) - hohoho_offset12(:,1:3)).^2,2));
    norm_hohoho01_vel = sqrt(sum((hohoho_offset01_ref(:,4:6) - hohoho_offset01(:,4:6)).^2,2));
    norm_hohoho12_vel = sqrt(sum((hohoho_offset12_ref(:,4:6) - hohoho_offset12(:,4:6)).^2,2));
end

%% PLOT ERROR IN POSITION OFFSET
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, norm_hohoho01_pos, linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Offset error');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, norm_hohoho12_pos, linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: error in vehicles position offsets}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_error_xy.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT ERROR IN VELOCITY OFFSET
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

if exist('hohoho_time', 'var')
    plot(hohoho_time, norm_hohoho01_vel, linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Leader -- Follower 1');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Offset error');
ylim([-inf, inf]);

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

if exist('hohoho_time', 'var')
    plot(hohoho_time, norm_hohoho12_vel, linewidth=2, linestyle=ls(1), color=blue);
end

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
ylim([-inf, inf]);

lgd = legend('HO-HO-HO', location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Coordinated turn: error in vehicles velocity offsets}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    filename = strcat(output_folder, 'cor_offset_error_dxdy.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end