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

%% PLOT FORMATION POSITION
figure;

% -------------------------------- LEADER ---------------------------------
subplot(1,3,2);

if exist('dididi_veh0', 'var')
    plot(dididi_veh0(:,2), dididi_veh0(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_veh0', 'var')
    plot(difdifdif_veh0(:,2), difdifdif_veh0(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_veh0', 'var')
    plot(ststst_veh0(:,2), ststst_veh0(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Leader');
xlabel('Coordinate $y$ [m]');
xlim([-1, 1]);
ylim([dididi_veh2(1,1)-5, dididi_veh0(end,1)+5]);

% ------------------------------- FOLLOWER 1 ------------------------------
subplot(1,3,1);

if exist('dididi_veh1', 'var')
    plot(dididi_veh1(:,2), dididi_veh1(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_veh1', 'var')
    plot(difdifdif_veh1(:,2), difdifdif_veh1(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_veh1', 'var')
    plot(ststst_veh1(:,2), ststst_veh1(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 1');
xlabel('Coordinate $y$ [m]');
xlim([-11, 1]);
ylabel('Coordinate $x$ [m]');
ylim([dididi_veh2(1,1)-5, dididi_veh0(end,1)+5]);

% ------------------------------- FOLLOWER 2 ------------------------------
subplot(1,3,3);

if exist('dididi_veh2', 'var')
    plot(dididi_veh2(:,2), dididi_veh2(:,1), linewidth=2, linestyle=ls(1), color=blue);
end
hold on;
if exist('difdifdif_veh2', 'var')
    plot(difdifdif_veh2(:,2), difdifdif_veh2(:,1), linewidth=2, linestyle=ls(2), color=orange);
end
if exist('ststst_veh2', 'var')
    plot(ststst_veh2(:,2), ststst_veh2(:,1), linewidth=2, linestyle=ls(3), color=yellow);
end
hold off;

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;
pbaspect([3 5 1]);

title('Follower 2');
xlabel('Coordinate $y$ [m]');
xlim([-1, 11]);
ylim([dididi_veh2(1,1)-5, dididi_veh0(end,1)+5]);

lgd = legend('DI-DI-DI', 'DIF-DIF-DIF', 'ST-ST-ST', ...
             location='SouthOutside', fontsize=14, orientation='horizontal');
lgd.Position = [0.35 0.05 0.3 0.05]; 

if name_fig
    sgtitle('\textbf{Straight move: position}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_xy.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end