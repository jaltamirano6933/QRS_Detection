function [TP, FP, FN] = match_detections(dets, ref, tol)
% Greedy 1-1 matching within tolerance samples.
dets = dets(:); ref = ref(:);
used = false(size(ref));
TP = 0;
for i = 1:numel(dets)
    dd = abs(ref - dets(i));
    [m, j] = min(dd);
    if ~isempty(m) && m <= tol && ~used(j)
        TP = TP + 1;
        used(j) = true;
        dets(i) = NaN; %#ok<AGROW>
    end
end
FP = sum(~isnan(dets));
FN = sum(~used);
end
