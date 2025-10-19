% Lee métricas producidas por qrs_main
m100 = load('results/tables/metrics_100.mat');  % contiene SE, PPV, TP, FP, FN
% (si luego corres 119 y 203, descomenta)
% m119 = load('results/tables/metrics_119.mat');
% m203 = load('results/tables/metrics_203.mat');

records = [100];                 % agrega 119, 203 si los corres
SE  = [m100.SE];                 % [m100.SE, m119.SE, m203.SE]
PPV = [m100.PPV];                % [m100.PPV, m119.PPV, m203.PPV]

figure;
bar(records, [SE; PPV]');
legend('Sensitivity (SE)','PPV', ...
       'Location','southoutside','Orientation','horizontal');
xlabel('MIT-BIH Record'); ylabel('Percentage (%)');
title('QRS Detection Performance Comparison');
grid on;

if ~exist('results/figures','dir'), mkdir('results/figures'); end
saveas(gcf, 'results/figures/summary_results.png');
