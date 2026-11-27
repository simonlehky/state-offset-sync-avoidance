%% LOAD .MAT DATA
load_data_ctr = 0;

% double integrator
if ~coa
    filename = sprintf('mat/form%d_dididi.mat', scenario);
else
    filename = sprintf('mat/form%d_dididi_coa.mat', scenario);
end
if exist(filename, 'file')
    load_data_ctr = load_data_ctr + 1;
    load(filename, '-mat');
    fprintf(sprintf('INFO: File %s loaded.\n', filename));

    dididi_veh0 = out.form.signals.values(:,1:6);
    dididi_veh1 = out.form.signals.values(:,7:12);
    dididi_veh2 = out.form.signals.values(:,13:18);
    dididi_veh0_in = out.form_in.signals.values(:,1:3);
    dididi_veh1_in = out.form_in.signals.values(:,4:6);
    dididi_veh2_in = out.form_in.signals.values(:,7:9);
    dididi_offset01_ref = out.offsets.signals.values(:,1:6);
    dididi_offset12_ref = out.offsets.signals.values(:,7:12);
    dididi_veh1_coa_in = out.coa_in.signals.values(:,1:3);
    dididi_veh2_coa_in = out.coa_in.signals.values(:,4:6);
    dididi_time = out.tout;
    dididi_mu1 = out.mu1.signals.values;
    dididi_mu2 = out.mu2.signals.values;
    if coa
        dididi_elps1_phi = out.visu1_data.elps_phi.Data;
        dididi_elps1_a = out.visu1_data.elps_a.Data;
        dididi_elps1_b = out.visu1_data.elps_b.Data;
        dididi_elps1_X = out.visu1_data.elps_X.Data;
        dididi_elps2_phi = out.visu2_data.elps_phi.Data;
        dididi_elps2_a = out.visu2_data.elps_a.Data;
        dididi_elps2_b = out.visu2_data.elps_b.Data;
        dididi_elps2_X = out.visu2_data.elps_X.Data;
    end
    clear out
else
    fprintf(sprintf('WARN: File %s could not be loaded.\n', filename));
end