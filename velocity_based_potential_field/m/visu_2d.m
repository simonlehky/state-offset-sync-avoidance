%% PARAMS
n = 3;  % number of agents
colors = ["#0072BD", "#D95319", "#EDB120"];
colors_lighter = ["#0B9EFF", "#EB8153", "#F3CA67"];

%% SET LATEX FONT
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% FIGURE SETUP
fig = figure;
ax = axes(fig);

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1920, 1080]);
box on;
grid on;
axis(ax, 'normal');
set(ax, dataaspectratiomode='auto', plotboxaspectratiomode='auto');

hold on;
plot(veh0(:,2), veh0(:,1), linewidth=2, color=colors(1), marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=14, markerfacecolor='auto', handlevisibility='off');
plot(veh1(:,2), veh1(:,1), linewidth=2, color=colors(2), marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=14, markerfacecolor='auto', handlevisibility='off');
plot(veh2(:,2), veh2(:,1), linewidth=2, color=colors(3), marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=14, markerfacecolor='auto', handlevisibility='off');

if coa
    % plot obstacles
    theta = linspace(0, 2*pi);
    for j = 1:size(obstacles, 2)
        cx = obstacles(1,j) + obstacles(3,j)*cos(theta);
        cy = obstacles(2,j) + obstacles(3,j)*sin(theta);
        fill(cy, cx, 'black', handlevisibility='off');
    end
end

% UI controls
text(1.09, 0.88, 'Zoom', interpreter='latex', fontsize=14, ...
    units='normalized', horizontalalignment='right');
zoom_slider = uicontrol(style='slider', min=5, max=50, value=20, ...
    units='normalized', position=[0.945, 0.2, 0.03, 0.6], ...
    backgroundcolor=[0.8 0.8 0.8], callback=@(src, event) adjust_zoom(src, ax));

h_fixed = gobjects(n,1);
time_handle = text(ax, 0.91, 0.97, '', units='normalized', horizontalalignment='left', ...
                   verticalalignment='top', fontsize=14, interpreter='latex', ...
                   backgroundcolor='white', margin=4, handlevisibility='off');
ellipse_handles = gobjects(2,1);
velocity_handles = gobjects(n,1);
acc_arrow_handles = gobjects(n,1);
acc_text_handles = gobjects(n,1);
acc_arrow_scale = 0.5;  % visual scaling of acceleration arrows
arrow_handles = gobjects(n-1,1);
offset_ref_handles = gobjects(3,1);
mu_handle = text(ax, 0.906, 0.93, '', units='normalized', horizontalalignment='left', ...
                 verticalalignment='top', fontsize=14, interpreter='latex', ...
                 backgroundcolor='white', margin=4, handlevisibility='off');

title(vid_title, fontsize=18);
subtitle(model_type, fontsize=14);
xlabel('Coordinate $y$ [m]');
ylabel('Coordinate $x$ [m]');

% store UI data
data.ax = ax;
data.h_fixed = h_fixed;
data.positions_fixed = [veh0(1,1:3); veh1(1,1:3); veh2(1,1:3)];     % initial position

data.base_xlim = [-25, 25];     % desired nominal horizontal window
data.view_margin = 1.2;         % zoom-out factor

x_center = mean(data.base_xlim);
x_half_span = diff(data.base_xlim)/2*data.view_margin;
data.fixed_xlim = [x_center - x_half_span, x_center + x_half_span];
xlim(ax, data.fixed_xlim);

guidata(fig, data);

%% VIDEO SETUP
if save_vid
    path = '../../videos/';     % possible to change path to save video
    if ~coa
        filename = strcat('form', num2str(scenario), '_', vid_name);
    else
        filename = strcat('form', num2str(scenario), '_', vid_name, '_coa');
    end
    filename = strcat(filename, '.mp4');
    
    % check if video file already exists
    if exist(strcat(path, filename), 'file')
        fprintf("INFO: File already exists. Press 'y' if you wish to delete it or 'n' otherwise.\n");
        while true
            cur_key = input('', 's');
            if strcmp(cur_key, 'y')
                delete(strcat(path, filename));
                fprintf('INFO: Original video deleted.\n');
                break;
            elseif strcmp(cur_key, 'n')
                fprintf('INFO: Visualization terminated. Choose different file name.\n');
                close(fig);
                return;
            else
                fprintf('WARN: Incorrect key pressed.\n');
            end
        end
    end
    vid = VideoWriter(strcat(path, filename), 'MPEG-4');
    vid.FrameRate = 30;
    
    open(vid);  % open video writer
end

%% SIMULATION LOOP
fprintf('INFO: Visualization started.\n');

for t = 1:length(time)-1
    X = [veh0(t,1:3); veh1(t,1:3); veh2(t,1:3)];
    dX = [veh0(t,4:6); veh1(t,4:6); veh2(t,4:6)];
    ddX = [veh0_in(t,1:3); veh1_in(t,1:3); veh2_in(t,1:3)];
    D = [veh0(t,1:2);
         veh0(t,1:2) - offset01_ref(t,1:2);
         veh0(t,1:2) - offset01_ref(t,1:2) - offset12_ref(t,1:2)];
    
    data.positions_fixed = X;
    guidata(fig, data);
    adjust_zoom(zoom_slider, ax);
    set(time_handle, string=sprintf('$t = %.2f~\\mathrm{s}$', time(t)));
    set(mu_handle, string=sprintf('$\\mu = %.2f$', mu(t)));

    if form_mode == "str" && coa
        % plot follower ellipses
        if isvalid(ellipse_handles(1))
            delete(ellipse_handles(1));
        end
        if isvalid(ellipse_handles(2))
            delete(ellipse_handles(2));
        end
        ellipse1 = get_ellipse(elps1_phi(t), elps1_a(t), elps1_b(t), elps1_X(:,t));
        ellipse2 = get_ellipse(elps2_phi(t), elps2_a(t), elps2_b(t), elps2_X(:,t));
    
        ellipse_handles(1) = patch(xdata=ellipse1(2,:), ydata=ellipse1(1,:), facecolor=colors_lighter(2), ...
            edgecolor=colors(2), linewidth=1.5, facealpha=0.25, handlevisibility='off');
        ellipse_handles(2) = patch(xdata=ellipse2(2,:), ydata=ellipse2(1,:), facecolor=colors_lighter(3), ...
            edgecolor=colors(3), linewidth=1.5, facealpha=0.25, handlevisibility='off');
    end

    for i = 1:n
        % plot agents positions
        if isvalid(h_fixed(i))
            delete(h_fixed(i));
        end
        h_fixed(i) = plot(X(i,2), X(i,1), 'o', markersize=14, ...
            markerfacecolor=colors(i), markeredgecolor=colors(i));

        % plot reference offsets positions
        if i ~= 1
            if isvalid(offset_ref_handles(i))
                delete(offset_ref_handles(i));
            end
            offset_ref_handles(i) = plot(D(i,2), D(i,1), 'x', markersize=13, linewidth=3, color=colors(i));
        end
        
        % position of plotted info for each agent
        switch i
            case 1
                y_plot = 4.5; x_plot = 0.75;
            case 2
                y_plot = -11.5; x_plot = 0.75;
            case 3
                y_plot = 4.5; x_plot = 0.75;
            otherwise
                y_plot = 4.5; x_plot = 0.75;
        end

        % plot velocity info
        if isvalid(velocity_handles(i))
            delete(velocity_handles(i));
        end
        velocity_handles(i) = text(X(i,2) + y_plot, X(i,1) + x_plot, ...
            sprintf('$|v_%d| = %.2f~\\mathrm{m/s}$', (i - 1), norm(dX(i,:))), ...
            fontsize=14, interpreter='latex', color=colors(i), ...
            backgroundcolor='white', margin=2, handlevisibility='off');

        % plot acceleration info
        if isvalid(acc_arrow_handles(i))
            delete(acc_arrow_handles(i));
        end
        if isvalid(acc_text_handles(i))
            delete(acc_text_handles(i));
        end
        if norm(ddX(i,:)) > 1e-2
            acc_arrow_handles(i) = quiver(X(i,2), X(i,1), ...
                acc_arrow_scale*ddX(i,2), acc_arrow_scale*ddX(i,1), 0, ...
                maxheadsize=0.8, color='black', linewidth=2.0, handlevisibility='off');
            acc_text_handles(i) = text(X(i,2) + y_plot, X(i,1) - x_plot, ...
                sprintf('$|a_%d| = %.2f~\\mathrm{m/s^2}$', (i - 1), norm(ddX(i,:))), ...
                fontsize=14, interpreter='latex', color=colors(i), ...
                backgroundcolor='white', margin=2, handlevisibility='off');
        end
        
        % plot communication topology arrows
        if i < n && isvalid(arrow_handles(i))
            delete(arrow_handles(i));
        end
        if plot_arrows && i < n
            arrow_handles(i) = quiver(X(i,2), X(i,1), X(i+1,2) - X(i,2), X(i+1,1) - X(i,1), ...
                0, maxheadsize=0.5, color='black', linewidth=1.5, handlevisibility='off');
        end
        adjust_zoom(zoom_slider, ax);
    end

    legend('Leader (L)', 'Follower 1 (F1)', 'L-F1 Reference offset', 'Follower 2 (F2)', ...
           'F1-F2 Reference offset', location='NorthWest', fontsize=14, orientation='vertical');
  
    if save_vid
        % capture frame and write to video
        frame = getframe(fig);
        writeVideo(vid, frame);
    end
    
    pause(Ts);
end

%% FINISH VIDEO
if save_vid
    close(vid);
    clear vid;
    fprintf('INFO: Video saved as ' + string(filename) + '.\n');
end

%% FUNCTIONS
function adjust_zoom(src, ax)   % adjust moving vertical window using axes aspect ratio
    data = guidata(src);
    centroid = mean(data.positions_fixed, 1);
    fixed_xlim = data.fixed_xlim;
    % get actual axes size in pixels
    ax_pos_px = getpixelposition(ax, true);
    ax_width_px = ax_pos_px(3);
    ax_height_px = ax_pos_px(4);

    % fixed horizontal span
    x_span = diff(fixed_xlim);

    % choose ylim span so that data units have equal visual scale
    y_span = x_span*ax_height_px/ax_width_px;
    half_y_span = y_span/2;

    set(ax, xlim=fixed_xlim, ylim=[centroid(1) - half_y_span, centroid(1) + half_y_span]);
    axis(ax, 'normal');
    set(ax, dataaspectratiomode='auto', plotboxaspectratiomode='auto');
end

function ellipse = get_ellipse(phi, a, b, O)
    theta = linspace(0, 2*pi, 200);
    R = [cos(phi), -sin(phi); sin(phi), cos(phi)];
    ellipse = R*[a*cos(theta); b*sin(theta)] + O;
end