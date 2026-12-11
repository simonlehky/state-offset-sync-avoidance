%% LOAD .MAT DATA
load_data_ctr = 0;

% harmonic oscillator
if ~coa
    filename = sprintf('mat/form%d_hohoho.mat', scenario);
else
    filename = sprintf('mat/form%d_hohoho_coa.mat', scenario);
end
if exist(filename, 'file')
    load_data_ctr = load_data_ctr + 1;
    load(filename, '-mat');
    fprintf(sprintf('INFO: File %s loaded.\n', filename));

    hohoho_veh0 = out.form.signals.values(:,1:6);
    hohoho_veh1 = out.form.signals.values(:,7:12);
    hohoho_veh2 = out.form.signals.values(:,13:18);
    hohoho_veh0_in = out.form_in.signals.values(:,1:3);
    hohoho_veh1_in = out.form_in.signals.values(:,4:6);
    hohoho_veh2_in = out.form_in.signals.values(:,7:9);
    hohoho_veh0_in_ctrl = out.form_in_ctrl.signals.values(:,1:3);
    hohoho_veh1_in_ctrl = out.form_in_ctrl.signals.values(:,4:6);
    hohoho_veh2_in_ctrl = out.form_in_ctrl.signals.values(:,7:9);
    hohoho_offset0_ref = out.offsets.signals.values(:,1:6);
    hohoho_offset1_ref = out.offsets.signals.values(:,7:12);
    hohoho_offset2_ref = out.offsets.signals.values(:,13:18);
    hohoho_veh1_coa_in = out.coa_in.signals.values(:,1:3);
    hohoho_veh2_coa_in = out.coa_in.signals.values(:,4:6);
    hohoho_time = out.tout;
    clear out
else
    fprintf(sprintf('WARN: File %s could not be loaded.\n', filename));
end