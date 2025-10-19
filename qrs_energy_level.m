function [maf1, peaks_energy, thr_sig_out, thr_noise_out, aux] = qrs_energy_level(x_sq, fs)
% Energy level via moving average (MAF1) + adaptive thresholds.
N1 = max(1, round(0.15*fs));  % ~0.15 s
maf1 = movmean(x_sq, N1);

% Stabilizer (placeholder)
target = 0.5;
[maf1_stab, wstab_hist] = level_stabilizer(maf1, target, fs);

% Dual thresholds (placeholder rules)
[thr_sig, thr_noise, peaks_energy] = adaptive_thresholds(maf1_stab, fs);

thr_sig_out = thr_sig; thr_noise_out = thr_noise;
aux.maf1_stab = maf1_stab;
aux.wstab = wstab_hist;
end
