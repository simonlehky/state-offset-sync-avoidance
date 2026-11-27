%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
ls = {'-', ':', '--', '-.'};

run('../cor_load_data');
if coa
    run('../cor_obstacle_grid');
end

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
    case 'hohoho'
        veh0 = hohoho_veh0;
        veh1 = hohoho_veh1;
        veh2 = hohoho_veh2;
        model_type = 'harmonic oscillators';
end

%% PLOT FORMATION POSITION
subplot(1,2,1);

if coa && scenario == 2
    hold on;
    % plot obstacles
    theta = linspace(0, 2*pi);
    for i = 1:size(obstacles,2)
        xc = obstacles(3,i)*cos(theta) + obstacles(1,i); 
        yc = obstacles(3,i)*sin(theta) + obstacles(2,i); 
        fill(yc, xc, 'black', handlevisibility='off');
    end
end
plot(veh0(:,2), veh0(:,1), linewidth=2, linestyle=ls(1), color=blue, marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=9, markerfacecolor='auto');
hold on;
plot(veh1(:,2), veh1(:,1), linewidth=2, linestyle=ls(1), color=orange, marker='square', ...
    markerindices=numel(veh1(:,1)), markersize=9, markerfacecolor='auto');
plot(veh2(:,2), veh2(:,1), linewidth=2, linestyle=ls(1), color=yellow, marker='square', ...
    markerindices=numel(veh2(:,1)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
if ~coa
    pbaspect([1 1 1]);
else
    pbaspect([2 3 1]);
end

title('Position');
xlabel('Coordinate $y$ [m]');
xlim([-inf, inf]);
ylabel('Coordinate $x$ [m]');
ylim([-inf, inf]);

legend('Leader', 'Follower 1', 'Follower 2', location='SouthEast', fontsize=14);

%% PLOT FORMATION VELOCITY
subplot(1,2,2);

plot(veh0(:,5), veh0(:,4), linewidth=2, linestyle=ls(1), color=blue, marker='square', ...
    markerindices=numel(veh0(:,4)), markersize=9, markerfacecolor='auto');
hold on;
plot(veh1(:,5), veh1(:,4), linewidth=2, linestyle=ls(1), color=orange, marker='square', ...
    markerindices=numel(veh1(:,4)), markersize=9, markerfacecolor='auto');
plot(veh2(:,5), veh2(:,4), linewidth=2, linestyle=ls(1), color=yellow, marker='square', ...
    markerindices=numel(veh2(:,4)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
if ~coa
    pbaspect([1 1 1]);
else
    pbaspect([2 3 1]);
end

title('Velocity');
xlabel('Velocity $\dot{y}$ [m/s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

legend('Leader', 'Follower 1', 'Follower 2', location='SouthEast', fontsize=14);

if name_fig
    if ~coa
        sgtitle(sprintf('\\textbf{Coordinated turn: formation of %s}', model_type), interpreter='latex', fontsize=18);
    else
        sgtitle(sprintf('\\textbf{Coordinated turn: formation of %s with obstacle avoidance}', ...
                model_type), interpreter='latex', fontsize=18);
    end
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/coordinated_turn/';
    if ~coa
        filename = strcat(output_folder, sprintf('cor_form%s_%s.pdf', string(scenario), model));
    else
        filename = strcat(output_folder, sprintf('cor_form%s_%s_coa.pdf', string(scenario), model));
    end
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end