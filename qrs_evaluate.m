function [SE, PPV, TP, FP, FN] = qrs_evaluate(qrs_inds, ann_locs, fs)
% Evaluate with ±100 ms tolerance by default.
tol = round(0.10*fs);
[TP, FP, FN] = match_detections(qrs_inds, ann_locs, tol);
SE  = 100*TP / max(1,(TP+FN));
PPV = 100*TP / max(1,(TP+FP));
end
