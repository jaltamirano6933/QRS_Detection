function [ecg, fs, ann_locs] = load_mitdb_record(rec, baseDir)
% Load MIT-BIH record using WFDB if available; otherwise look for a .mat fallback.
recpath = fullfile(baseDir, rec);
hea = [recpath '.hea'];
if exist(hea, 'file')
    try
        [sig, fields] = rdsamp(recpath);   % WFDB
        ecg = sig(:,1);
        fs = fields.sampling_frequency;
        ann_locs = rdann(recpath,'atr');   % WFDB annotations (R-peak samples)
        return;
    catch
        warning('WFDB toolbox not available or failed. Expecting MAT fallback.');
    end
end

matf = [recpath '.mat'];
if exist(matf, 'file')
    S = load(matf);
    assert(isfield(S,'ecg') && isfield(S,'fs'), 'MAT must contain ecg, fs');
    ecg = S.ecg(:);
    fs = S.fs;
    if isfield(S,'ann_locs'); ann_locs = S.ann_locs(:); else; ann_locs = []; end
else
    error('Record not found: %s (need WFDB files or a MAT with ecg, fs, ann_locs)', recpath);
end
end
