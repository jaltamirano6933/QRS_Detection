function out = enforce_refractory(idxs, rp, x)
% Keep peaks at least rp samples apart; if conflict, keep the higher amplitude.
idxs = sort(idxs(:));
out = [];
if isempty(idxs), return; end
lastIdx = -inf;
for k = 1:numel(idxs)
    i = idxs(k);
    if isempty(out) || i - lastIdx > rp
        out(end+1) = i; %#ok<AGROW>
        lastIdx = i;
    else
        % replace if newer has higher magnitude
        if abs(x(i)) > abs(x(lastIdx))
            out(end) = i;
            lastIdx = i;
        end
    end
end
end
