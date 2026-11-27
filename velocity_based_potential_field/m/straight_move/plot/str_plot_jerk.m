%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
violet = '#7E2F8E';
ls = {'-', ':', '--', '-.'};

u_sat = 5;
use_filter_for_derivative = true;
filter_window = 11;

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

%% COMPUTE JERK
if exist('dididi_time', 'var')
    dididi_veh1_jerk = derivative_signal(dididi_time, dididi_veh1_in, ...
                use_filter_for_derivative, filter_window);
    dididi_veh2_jerk = derivative_signal(dididi_time, dididi_veh2_in, ...
            use_filter_for_derivative, filter_window);
end
if exist('difdifdif_time', 'var')
    difdifdif_veh1_jerk = derivative_signal(difdifdif_time, difdifdif_veh1_in, ...
                use_filter_for_derivative, filter_window);
    difdifdif_veh2_jerk = derivative_signal(difdifdif_time, difdifdif_veh2_in, ...
            use_filter_for_derivative, filter_window);
end
if exist('ststst_time', 'var')
    ststst_veh1_jerk = derivative_signal(ststst_time, ststst_veh1_in, ...
                use_filter_for_derivative, filter_window);
    ststst_veh2_jerk = derivative_signal(ststst_time, ststst_veh2_in, ...
            use_filter_for_derivative, filter_window);
end

%% PLOT ACCELERATION INPUT DDX
figure;

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_jerk(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_jerk(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_jerk(:,1), linewidth=2, linestyle=ls(3), color=yellow);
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
ylabel("Jerk $x^{'''}$ [m/s$^3$]");
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_jerk(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_jerk(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_jerk(:,1), linewidth=2, linestyle=ls(3), color=yellow);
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
ylim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle("\textbf{Straight move: jerk $x^{'''}$}", fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_jerk_x.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%% PLOT ACCELERATION INPUT DDY
figure;

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,2,1);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh1_jerk(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh1_jerk(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh1_jerk(:,2), linewidth=2, linestyle=ls(3), color=yellow);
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
ylabel("Jerk $y^{'''}$ [m/s$^3$]");
ylim([-inf, inf]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,2,2);

if exist('dididi_time', 'var')
    plot(dididi_time, dididi_veh2_jerk(:,2), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_time', 'var')
    plot(difdifdif_time, difdifdif_veh2_jerk(:,2), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_time', 'var')
    plot(ststst_time, ststst_veh2_jerk(:,2), linewidth=2, linestyle=ls(3), color=yellow);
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
ylim([-inf, inf]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle("\textbf{Straight move: jerk $y^{'''}$}", fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_jerk_y.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end

%%
function dy = derivative_signal(t, y, use_filter, filter_window)
    t = t(:);
    % remove NaN/Inf samples
    valid = isfinite(t) & all(isfinite(y), 2);
    t = t(valid);
    y = y(valid, :);

    % filtering before numerical differentiation
    if use_filter
        y = smoothdata(y, 1, 'sgolay', filter_window);
    end
    dy = zeros(size(y));

    for i = 1:size(y, 2)
        dy(:, i) = gradient(y(:, i), t);
    end
end