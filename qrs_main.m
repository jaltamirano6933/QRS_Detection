function qrs_main(rec)
% QRS main pipeline for a single record (e.g., '100')
% Usage: qrs_main('100')

if nargin < 1, rec = '100'; end
baseDir = fullfile(fileparts(mfilename('fullpath')), '..');
dataDir = fullfile(baseDir, 'data', 'mitdb');
outFigDir = fullfile(baseDir, 'results', 'figures');
outTabDir = fullfile(baseDir, 'results', 'tables');
if ~exist(outFigDir, 'dir'); mkdir(outFigDir); end
if ~exist(outTabDir, 'dir'); mkdir(outTabDir); end

[ecg, fs, ann_locs] = load_mitdb_record(rec, dataDir);

% 1) Preprocess: BPF 5–25 Hz
ecg_f = qrs_preproc(ecg, fs);

% 2) Aux signals
x_sq   = ecg_f.^2;
x_diff = [0; diff(x_sq)];

% 3) Energy level (MAF1) + adaptive thresholds
[maf1, peaks_energy, thr_sig, thr_noise, aux] = qrs_energy_level(x_sq, fs); %#ok<ASGLU>

% 4) Energy variation (MAF2) + criteria around peaks_energy
[maf2, peaks_var] = qrs_energy_variation(x_diff, fs, peaks_energy); %#ok<ASGLU>

% 5) Final decision + refractory
qrs_inds = qrs_detect(ecg_f, maf1, maf2, peaks_energy, peaks_var, fs);

% 6) Evaluation
[SE, PPV, TP, FP, FN] = qrs_evaluate(qrs_inds, ann_locs, fs);

% 7) Plots & save
qrs_plots(ecg, ecg_f, maf1, maf2, qrs_inds, ann_locs, fs, outFigDir, rec);
save(fullfile(outTabDir, ['metrics_' rec '.mat']), 'SE','PPV','TP','FP','FN');

fprintf('Record %s -> SE=%.2f%%, PPV=%.2f%%  (TP=%d, FP=%d, FN=%d)\n', ...
        rec, SE, PPV, TP, FP, FN);
end
