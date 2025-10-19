function qrs_inds = qrs_detect(ecg_f, maf1, maf2, peaks_energy, peaks_var, fs)
% Decision by intersecting energy and variation candidates + refractory.
cand = intersect(peaks_energy(:), peaks_var(:));
rp = round(0.150*fs);  % ~150 ms
qrs_inds = enforce_refractory(cand, rp, ecg_f);
end
