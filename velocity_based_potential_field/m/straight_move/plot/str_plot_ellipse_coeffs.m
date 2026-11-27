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
        elps1_a = dididi_elps1_a;
        elps1_b = dididi_elps1_b;
        time = dididi_time;
        model_type = 'double integrators';
    case 'difdifdif'
        elps1_a = difdifdif_elps1_a;
        elps1_b = difdifdif_elps1_b;
        time = difdifdif_time;
        model_type = 'double integrators with FOF';
    case 'ststst'
        elps1_a = ststst_elps1_a;
        elps1_b = ststst_elps1_b;
        time = ststst_time;
        model_type = 'single-track models';
end

%% PLOT ELLIPSE COEFFICIENTS
elps1_a = squeeze(elps1_a);
elps1_b = squeeze(elps1_b);

% ------------------------------ SEMI-AXIS A ------------------------------
subplot(2,1,1);

plot(time, elps1_a, linewidth=2, linestyle=ls(1), color=blue);

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;

title('Ellipse coefficient $a$');
xlim([-inf, inf]);
ylabel('Axis magnitude');
% ylim([0.75, 2.25]);

% ------------------------------ SEMI-AXIS B ------------------------------
subplot(2,1,2);

plot(time, elps1_b, linewidth=2, linestyle=ls(1), color=orange);

set(gca, fontsize=14);
set(gcf, position=[100, 100, 1000, 600]);
box on;
grid on;

title('Ellipse coefficient $b$');
xlabel('Time [s]');
xlim([-inf, inf]);
ylabel('Axis magnitude');
% ylim([0.75, 2.25]);

if name_fig
    sgtitle('\textbf{Straight move with collision avoidance: ellipse coefficients}', fontsize=18);
end

%% SAVE FIGURE 
if save_fig
    h = gcf;
    set(h, paperpositionmode='auto');         
    set(h, paperorientation='landscape');
    output_folder = '../../../fig/straight_move/';
    filename = strcat(output_folder, sprintf('str_form%s_ellipse_coeffs.pdf', string(scenario)));
    print(gcf, '-dpdf', filename);
    fprintf('INFO: Figure saved.\n');
end