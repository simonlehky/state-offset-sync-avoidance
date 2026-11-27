%% PARAMS
blue   = '#0072BD';
orange = '#D95319';
yellow = '#EDB120';
ls = {'-', ':', '--', '-.'};

run('../ind_load_data');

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
    case 'hohoho'       % harmonic oscillator
        veh0 = hohoho_veh0;
        veh1 = hohoho_veh1;
        veh2 = hohoho_veh2;
        model_type = 'harmonic oscillators';
end

%% PLOT FORMATION POSITION
subplot(1,2,1);

plot(veh0(:,2), veh0(:,1), linewidth=2, color=blue, marker='square', ...
    markerindices=numel(veh0(:,1)), markersize=9, markerfacecolor='auto');
hold on;
plot(veh1(:,2), veh1(:,1), linewidth=2, color=orange, marker='square', ...
    markerindices=numel(veh1(:,1)), markersize=9, markerfacecolor='auto');
plot(veh2(:,2), veh2(:,1), linewidth=2, color=yellow, marker='square', ...
    markerindices=numel(veh2(:,1)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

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
plot(veh1(:,5), veh1(:,4), linewidth=2, linestyle=ls(2), color=orange, marker='square', ...
    markerindices=numel(veh1(:,4)), markersize=9, markerfacecolor='auto');
plot(veh2(:,5), veh2(:,4), linewidth=2, linestyle=ls(3), color=yellow, marker='square', ...
    markerindices=numel(veh2(:,4)), markersize=9, markerfacecolor='auto');
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([1 1 1]);

title('Velocity');
xlabel('Velocity $\dot{y}$ [m/s]');
xlim([-inf, inf]);
ylabel('Velocity $\dot{x}$ [m/s]');
ylim([-inf, inf]);

legend('Leader', 'Follower 1', 'Follower 2', location='SouthEast', fontsize=14);

if name_fig
    sgtitle(['\textbf{Independent turn: formation of ' model_type '}'], fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/independent_turn/';
    filename = strcat(output_folder, 'ind_form_', string(model), '.pdf');
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end