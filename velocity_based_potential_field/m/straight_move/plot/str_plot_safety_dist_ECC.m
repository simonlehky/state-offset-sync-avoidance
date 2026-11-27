%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
colors = {blue, orange, yellow};
ls = {'-', ':', '--', '-.'};
model_names = {'DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST'};

min_dist = 3;

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% COLLISION-AVOIDANCE RUN: DISTANCE BETWEEN THE FOLLOWERS
scenario = scenario_col;
run('../str_load_data');
if load_data_ctr == 0
    fprintf(2, 'ERROR: No data loaded for scenario %d.\n', scenario_col);
    return;
end

col = struct('t', {}, 'd', {}, 'k', {});
if exist('dididi_time', 'var')
    col(end+1) = struct('t', dididi_time, ...
        'd', vecnorm(dididi_veh1(:,1:2) - dididi_veh2(:,1:2), 2, 2), 'k', 1);
end
if exist('difdifdif_time', 'var')
    col(end+1) = struct('t', difdifdif_time, ...
        'd', vecnorm(difdifdif_veh1(:,1:2) - difdifdif_veh2(:,1:2), 2, 2), 'k', 2);
end
if exist('ststst_time', 'var')
    col(end+1) = struct('t', ststst_time, ...
        'd', vecnorm(ststst_veh1(:,1:2) - ststst_veh2(:,1:2), 2, 2), 'k', 3);
end

clear('-regexp', '^(dididi|difdifdif|ststst)_');

%% OBSTACLE-AVOIDANCE RUN: DISTANCES TO THE OBSTACLE CENTERS
scenario = scenario_obs;
run('../str_load_data');
run('../str_obstacle_grid');
if load_data_ctr == 0
    fprintf(2, 'ERROR: No data loaded for scenario %d.\n', scenario_obs);
    return;
end

obs1 = struct('t', {}, 'd', {}, 'k', {});
obs2 = struct('t', {}, 'd', {}, 'k', {});
if exist('dididi_time', 'var')
    obs1(end+1) = struct('t', dididi_time, ...
        'd', vecnorm(dididi_veh1(:,1:2) - obstacles(1:2,1)', 2, 2), 'k', 1);
    obs2(end+1) = struct('t', dididi_time, ...
        'd', vecnorm(dididi_veh2(:,1:2) - obstacles(1:2,2)', 2, 2), 'k', 1);
end
if exist('difdifdif_time', 'var')
    obs1(end+1) = struct('t', difdifdif_time, ...
        'd', vecnorm(difdifdif_veh1(:,1:2) - obstacles(1:2,1)', 2, 2), 'k', 2);
    obs2(end+1) = struct('t', difdifdif_time, ...
        'd', vecnorm(difdifdif_veh2(:,1:2) - obstacles(1:2,2)', 2, 2), 'k', 2);
end
if exist('ststst_time', 'var')
    obs1(end+1) = struct('t', ststst_time, ...
        'd', vecnorm(ststst_veh1(:,1:2) - obstacles(1:2,1)', 2, 2), 'k', 3);
    obs2(end+1) = struct('t', ststst_time, ...
        'd', vecnorm(ststst_veh2(:,1:2) - obstacles(1:2,2)', 2, 2), 'k', 3);
end

%% LAYOUT
fig_pos = [100, 100, 1000, 600];
W = fig_pos(3);  H = fig_pos(4);
box_l = [0.1300, 0.1100, 0.3347, 0.8150];
box_r = [0.5703, 0.1100, 0.3347, 0.8150];
side = min(box_l(3)*W, box_l(4)*H);
x0 = box_l(1)*W;
x1 = (box_r(1) + box_r(3))*W;
y0 = (box_l(2) + box_l(4)/2)*H - side/2;
gap = 0.055*W;
w = (x1 - x0 - 2*gap)/3;

fig = figure(position=fig_pos);
ax = gobjects(1, 3);
for k = 1:3
    ax(k) = axes(fig, position=[(x0 + (k-1)*(w + gap))/W, y0/H, w/W, side/H]);
end

%% PLOT
h = gobjects(1, numel(colors));

ylim_obs1 = [3, 16];
ylim_obs2 = [3, 16];
frac = (obstacles(3,1) - ylim_obs1(1))/diff(ylim_obs1);
ytop_col = 11.25;
ylim_col = [(min_dist - frac*ytop_col)/(1 - frac), ytop_col];

% ------------------------- FOLLOWER 1 -- FOLLOWER 2 ----------------------
h = plot_panel(ax(1), col, min_dist, ...
    sprintf('$\\|${\\boldmath$p$}$_{12}\\|_2 = %g\\,\\mathrm{m}$', min_dist), colors, ls, h);
% title(ax(1), 'Follower 1 -- Follower 2');
ylabel(ax(1), 'Distance [m]');
ylim(ax(1), ylim_col);
yticks(ax(1), unique([min_dist, 5, 10]));

% ------------------------- FOLLOWER 1 -- OBSTACLE 1 ----------------------
h = plot_panel(ax(2), obs1, obstacles(3,1), ...
    sprintf('$R_1 = %g\\,\\mathrm{m}$', obstacles(3,1)), colors, ls, h);
% title(ax(2), 'Follower 1 -- Obstacle 1');
ylim(ax(2), ylim_obs1);
yticks(ax(2), unique([obstacles(3,1), 10, 15]));

% ------------------------- FOLLOWER 2 -- OBSTACLE 2 ----------------------
h = plot_panel(ax(3), obs2, obstacles(3,2), ...
    sprintf('$R_2 = %g\\,\\mathrm{m}$', obstacles(3,2)), colors, ls, h);
% title(ax(3), 'Follower 2 -- Obstacle 2');
ylim(ax(3), ylim_obs2);
yticks(ax(3), unique([obstacles(3,2), 10, 15]));

% ------------------------------- ALL PANELS ------------------------------
for k = 1:3
    set(ax(k), fontsize=17);
    box(ax(k), 'on');
    grid(ax(k), 'on');
    pbaspect(ax(k), [w, side, 1]);
    xlabel(ax(k), 'Time [s]');
    xticks(ax(k), [0, 5, 10, 15]);
end

loaded = find(isgraphics(h));
if numel(loaded) > 1
    hd = gobjects(1, numel(loaded));
    hold(ax(3), 'on');
    for n = 1:numel(loaded)
        k = loaded(n);
        hd(n) = plot(ax(3), nan, nan, linewidth=2, linestyle=ls{k}, color=colors{k});
    end
    hold(ax(3), 'off');
    lgd = legend(ax(3), hd, model_names(loaded), fontsize=17, orientation='horizontal');
    lgd.Position = [0.35 0.05 0.3 0.05];
end

if name_fig
    sgtitle(fig, '\textbf{Straight move: safety distances in collision and obstacle avoidance}', ...
        fontsize=18);
end

%% SAVE FIGURE
if save_fig
    output_folder = '../../../fig/straight_move/';
    tags = {'col', 'obs1', 'obs2'};
    px = zeros(1, 3);  py = zeros(1, 3);
    for k = 1:3
        filename = strcat(output_folder, sprintf('str_form%d_form%d_safety_dist_%s.pdf', ...
            scenario_col, scenario_obs, tags{k}));
        exportgraphics(ax(k), filename, ContentType='vector');
        % measure the exported size (labels included) to get the subfigure widths
        tmp = [tempname, '.png'];
        exportgraphics(ax(k), tmp, Resolution=300);
        info = imfinfo(tmp);
        px(k) = info.Width;  py(k) = info.Height;
        delete(tmp);
    end
    fprintf('INFO: Figures saved.\n');
    fprintf('INFO: subfigure widths (0.99 in total): %.3f, %.3f, %.3f\\linewidth\n', 0.99*px/sum(px));
    fprintf('INFO: panel heights relative to the first: %.3f, %.3f, %.3f\n', py/py(1));
end

%% FUNCTIONS
function h = plot_panel(ax, data, thr, thr_label, colors, ls, h)
    hold(ax, 'on');
    for n = 1:numel(data)
        k = data(n).k;
        h(k) = plot(ax, data(n).t, data(n).d, linewidth=2, linestyle=ls{k}, color=colors{k});
    end
    yline(ax, thr, linewidth=2, linestyle='-', color='black', label=thr_label, ...
          labelhorizontalalignment='right', labelverticalalignment='top', fontsize=17, ...
          handlevisibility='off', interpreter='latex');
    hold(ax, 'off');
    if ~isempty(data)
        xlim(ax, [min(arrayfun(@(s) s.t(1), data)), max(arrayfun(@(s) s.t(end), data))]);
    end
end