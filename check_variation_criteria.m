function peaks_var = check_variation_criteria(maf2, peaks_energy, fs)
% Placeholder for the 3 variation criteria around energy peaks.
% For now, accept those with positive area change over ~0.2s window.
win = max(1, round(0.2*fs));
peaks_var = [];
for k = 1:numel(peaks_energy)
    i = peaks_energy(k);
    a = max(1, i-win); b = min(length(maf2), i+win);
    if sum(maf2(a:b)) > 0
        peaks_var(end+1) = i; %#ok<AGROW>
    end
end
peaks_var = unique(peaks_var);
end
