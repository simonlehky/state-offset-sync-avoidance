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

%% CHOOSE DATA
switch model
    case 'dididi'
        offset01_ref = dididi_offset01_ref;
        offset12_ref = dididi_offset12_ref;
        time = dididi_time;
        model_type = 'DI models';
    case 'difdifdif'
        offset01_ref = difdifdif_offset01_ref;
        offset12_ref = difdifdif_offset12_ref;
        time = difdifdif_time;
        model_type = 'DI-FOF models';
    case 'ststst'
        offset01_ref = ststst_offset01_ref;
        offset12_ref = ststst_offset12_ref;
        time = ststst_time;
        model_type = 'ST models';
end

%% COMPUTE DIFF AND DDIFF OF OFFSET CHANGE
offset01_refD = diff(offset01_ref);
offset01_refDD = diff(offset01_refD);

offset12_refD = diff(offset12_ref);
offset12_refDD = diff(offset12_refD);

%% PLOT REFERENCE OFFSET CHANGE DERIVATIVES IN X COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

plot(time(1:end-1), offset01_refD(:,1), linewidth=2, linestyle=ls(1), color=blue);
hold on;
plot(time(1:end-2), offset01_refDD(:,1), linewidth=2, linestyle=ls(2), color=orange);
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
if strcmp(model, 'st')
    ylim([-0.0017, 0.0017]);
else
    ylim([-0.17, 0.17]);
end

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

plot(time(1:end-1), offset12_refD(:,1), linewidth=2, linestyle=ls(1), color=blue);
hold on;
plot(time(1:end-2), offset12_refDD(:,1), linewidth=2, linestyle=ls(2), color=orange);
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
if strcmp(model, 'st')
    ylim([-0.0017, 0.0017]);
else
    ylim([-0.17, 0.17]);
end

lgd = legend('First derivative', 'Second derivative', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle(['\textbf{Straight move: derivatives of reference offset in $x$ ' ...
             'coordinate of ' model_type ' }'], fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_%s_offset_diff_x.pdf', string(scenario), ...
                      string(model)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT REFERENCE OFFSET CHANGE DERIVATIVES IN Y COORDINATE
figure;

% ------------------------------- OFFSET01 --------------------------------
subplot(1,2,1);

plot(time(1:end-1), offset01_refD(:,2), linewidth=2, linestyle=ls(1), color=blue);
hold on;
plot(time(1:end-2), offset01_refDD(:,2), linewidth=2, linestyle=ls(2), color=orange);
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
if strcmp(model, 'st')
    ylim([-0.0017, 0.0017]);
else
    ylim([-0.17, 0.17]);
end

% ------------------------------- OFFSET12 --------------------------------
subplot(1,2,2);

plot(time(1:end-1), offset12_refD(:,2), linewidth=2, linestyle=ls(1), color=blue);
hold on;
plot(time(1:end-2), offset12_refDD(:,2), linewidth=2, linestyle=ls(2), color=orange);
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Follower 1 -- Follower 2');
xlabel('Time [s]');
xlim([-inf, inf]);
if strcmp(model, 'st')
    ylim([-0.0017, 0.0017]);
else
    ylim([-0.17, 0.17]);
end

lgd = legend('First derivative', 'Second derivative', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle(['\textbf{Straight move: derivatives of reference offset in $y$ ' ...
             'coordinate of ' model_type ' }'], fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_%s_offset_diff_y.pdf', string(scenario), ...
                      string(model)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end