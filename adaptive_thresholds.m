function [thr_sig, thr_noise, peaks_idx] = adaptive_thresholds(maf1, fs)
% Simplified dual-threshold placeholder (signal vs noise) + peak picking.
% TODO: Replace with exact update rules (decay, contributions) from the paper.

% Peak picking on maf1
[pks, locs] = findpeaks(maf1, 'MinPeakDistance', round(0.15*fs)); %#ok<ASGLU>

% Initialize thresholds as percentiles
base = prctile(maf1, 75);
noise = prctile(maf1, 40);
thr_sig = 0.8*base;
thr_noise = 0.8*noise;

% Candidates above signal threshold
cand = find(maf1 > thr_sig);
% Reduce to local maxima near those regions
mask = ismember(locs, unique(arrayfun(@(c) c, locs)));
peaks_idx = locs(mask);
end
