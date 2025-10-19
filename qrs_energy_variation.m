function [maf2, peaks_variation] = qrs_energy_variation(x_diff, fs, peaks_energy)
% Energy variation via MAF2 over derivative of squared signal.
N2 = max(1, round(0.2*fs));  % ~0.2 s
maf2 = movmean(x_diff, N2);

% Apply variation criteria around energy peaks (placeholder)
peaks_variation = check_variation_criteria(maf2, peaks_energy, fs);
end
