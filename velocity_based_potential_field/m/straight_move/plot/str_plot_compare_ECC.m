%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
colors = {blue, orange, yellow};

font_size = 17;
show_leader = false;

% distance- and velocity-dependent potentials
file_col_new = fullfile('..', 'mat', 'form2_new.mat');
file_col_old = fullfile('..', 'mat', 'form2_old.mat');
file_obs_new = fullfile('..', 'mat', 'form4_new.mat');
file_obs_old = fullfile('..', 'mat', 'form4_old.mat');
align_old = true;   % true only if the old runs use another timing/obstacles

% obstacles
run('../str_obstacle_grid');
obs_new = obstacles;
obs_old = obs_new;

xlims = {[-10, 90], [10, 110], [70, 170]};
ylims = {[-7, 7], [-25, 5], [-5, 25]};
yticks_h = {[-6, -3, 0, 3, 6], [-22, -16, -10, -4, 2], [-2, 4, 10, 16, 22]};

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% LOAD RUNS
col_new = load_run(file_col_new);
col_old = load_run(file_col_old);
obs_n = load_run(file_obs_new);
obs_o = load_run(file_obs_old);

%% SHIFTS ALONG X
dx = zeros(1, 3);
if align_old
    dx(1) = pass_point(col_new) - pass_point(col_old);
    if isnan(dx(1))
        dx(1) = 0;
        fprintf(2, 'WARN: the followers do not pass each other in one of the runs; no shift in (a).\n');
    end
    dx(2) = obs_new(1,1) - obs_old(1,1);
    dx(3) = obs_new(1,2) - obs_old(1,2);
    fprintf('INFO: old paths shifted along x by %.1f m (a), %.1f m (b), %.1f m (c).\n', dx);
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
    hold(ax(k), 'on');
end

%% PLOT
% -------------------------------- EXCHANGE -------------------------------
if show_leader
    plot(ax(1), col_new.p{1}(:,2), col_new.p{1}(:,1), linewidth=2, linestyle='-', color=colors{1});
end
h_leg = {gobjects(1, 2), gobjects(1), gobjects(1)};   % solid-line handles for the legends, per panel
for i = 2:3
    plot(ax(1), col_old.p{i}(:,2), col_old.p{i}(:,1) + dx(1), linewidth=2, linestyle='--', color=colors{i});
    h_leg{1}(i-1) = plot(ax(1), col_new.p{i}(:,2), col_new.p{i}(:,1), linewidth=2, linestyle='-', color=colors{i});
end

% ------------------------------- OBSTACLES -------------------------------
for l = 1:2
    a = ax(l + 1);
    i = l + 1;
    draw_obstacle(a, obs_new(:,l), 0, true);
    if any(obs_old(:,l) ~= obs_new(:,l)) || dx(l + 1) ~= 0
        draw_obstacle(a, obs_old(:,l), dx(l + 1), false);
    end
    plot(a, obs_o.p{i}(:,2), obs_o.p{i}(:,1) + dx(l + 1), linewidth=2, linestyle='--', color=colors{i});
    h_leg{l + 1} = plot(a, obs_n.p{i}(:,2), obs_n.p{i}(:,1), linewidth=2, linestyle='-', color=colors{i});
end

for k = 1:3
    hold(ax(k), 'off');
    set(ax(k), fontsize=font_size);
    box(ax(k), 'on');
    grid(ax(k), 'on');
    xlim(ax(k), ylims{k});
    ylim(ax(k), xlims{k});
    xticks(ax(k), yticks_h{k});
    pbaspect(ax(k), [w, side, 1]);
    xlabel(ax(k), 'Position $y$ [m]');
end
ylabel(ax(1), 'Position $x$ [m]');

leg_names = {'{\boldmath$p$}$_1$', '{\boldmath$p$}$_2$'};
leg_items = {leg_names, leg_names(1), leg_names(2)};
leg_loc = {'NorthEast', 'NorthEast', 'NorthEast'};
for k = 1:3
    lgd = legend(ax(k), h_leg{k}, leg_items{k}, location=leg_loc{k}, fontsize=font_size, ...
                 interpreter='latex');
    % lgd.ItemTokenSize = [15, 18];
end

%% SAVE FIGURE
if save_fig
    output_folder = '../../../fig/straight_move/';
    tags = {'col', 'obs1', 'obs2'};
    px = zeros(1, 3);  py = zeros(1, 3);
    for k = 1:3
        filename = strcat(output_folder, sprintf('compare_fields_%s.pdf', tags{k}));
        exportgraphics(ax(k), filename, ContentType='vector');
        tmp = [tempname, '.png'];
        exportgraphics(ax(k), tmp, Resolution=300);
        info = imfinfo(tmp);
        px(k) = info.Width;  py(k) = info.Height;
        delete(tmp);
    end
    fprintf('INFO: Figures saved.\n');
    fprintf('INFO: subfigure widths (0.9816 in total): %.4f, %.4f, %.4f\\linewidth\n', 0.9816*px/sum(px));
    fprintf('INFO: panel heights relative to the first: %.3f, %.3f, %.3f\n', py/py(1));
end

%% FUNCTIONS
function r = load_run(filename)
    % positions of three vehicles; velocity-dependent model has 6 states per
    % vehicle and distance-dependent model has 4 states per vehicle
    S = load(filename, 'out');
    X = S.out.form.signals.values;
    n = size(X, 2)/3;
    r.t = S.out.tout(:);
    r.p = cell(1, 3);
    for i = 1:3
        r.p{i} = X(:, (i-1)*n + (1:2));
    end
    fprintf('INFO: %s loaded (%d samples, %.2f s).\n', filename, numel(r.t), r.t(end));
end

function xp = pass_point(r)
    k = find(diff(sign(r.p{2}(:,1) - r.p{3}(:,1))) ~= 0, 1);
    if isempty(k)
        xp = NaN;
    else
        xp = (r.p{2}(k,1) + r.p{3}(k,1))/2;
    end
end

function draw_obstacle(ax, o, dx, filled)
    pos = [o(2) - o(3), o(1) + dx - o(3), 2*o(3), 2*o(3)];
    if filled
        rectangle(ax, position=pos, curvature=[1 1], facecolor='k', edgecolor='k');
    else
        rectangle(ax, position=pos, curvature=[1 1], facecolor='none', edgecolor='k', ...
                  linestyle='--', linewidth=1);
    end
end