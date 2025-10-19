function qrs_plots(ecg, ecg_f, maf1, maf2, qrs_inds, ann_locs, fs, outDir, rec)
% Mostrar figuras EN PANTALLA y guardar PNGs.

if ~exist(outDir,'dir'), mkdir(outDir); end
t = (0:numel(ecg)-1)/fs;

%% --------- FIGURA 1: Pipeline (señal y detecciones) ----------
f1 = figure('Name',sprintf('Record %s — Pipeline', rec), ...
            'Visible','on','WindowStyle','normal');  % <-- visible
plot(t, ecg, 'DisplayName','ECG raw'); hold on;
plot(t, ecg_f, 'DisplayName','ECG BPF');

yl = ylim;
if ~isempty(qrs_inds)
    stem(qrs_inds/fs, yl(2)*0.9*ones(size(qrs_inds)), 'filled', ...
         'DisplayName','Detected QRS');
end
if ~isempty(ann_locs)
    stem(ann_locs/fs, yl(2)*0.8*ones(size(ann_locs)), ...
         'o','DisplayName','Annotations');
end
xlabel('Time (s)'); ylabel('Amplitude');
legend('Location','best'); grid on;
title(sprintf('Record %s — Pipeline', rec));

% Guardar sin cerrar
saveas(f1, fullfile(outDir, sprintf('pipeline_%s.png', rec)));
drawnow;

%% --------- FIGURA 2: Features (MAF1 y MAF2) ----------
f2 = figure('Name','Features (MAF1 / MAF2)', ...
            'Visible','on','WindowStyle','normal');  % <-- visible
tiledlayout(2,1);

nexttile;
plot(t, maf1); xlabel('Time (s)'); ylabel('MAF1');
title('Energy level (MAF1)'); grid on;

nexttile;
plot(t, maf2); xlabel('Time (s)'); ylabel('MAF2');
title('Energy variation (MAF2)'); grid on;

% Guardar sin cerrar
saveas(f2, fullfile(outDir, sprintf('features_%s.png', rec)));
drawnow;

end
