clear;
clc;
close all;

% Locate experiment folders
root = fullfile(getenv('HOME'), 'Desktop', 'SemiScope', ...
    'experiments', '03_LED_Characterization');

dataDir = fullfile(root, 'data');
figDir = fullfile(root, 'figures');

% Import measurements
R = readtable(fullfile(dataDir, 'Red_LED_measurements.csv'));
Y = readtable(fullfile(dataDir, 'Yellow_LED_measurements.csv'));
G = readtable(fullfile(dataDir, 'Green_LED_measurements.csv'));
B = readtable(fullfile(dataDir, 'Blue_LED_measurements.csv'));
W = readtable(fullfile(dataDir, 'White_LED_measurements.csv'));

% Combined plot
figure('Color', 'w');
hold on;

plot(R.Vled, R.Iled_uA, 'ro-', 'LineWidth', 1.5);
plot(Y.Vled, Y.Iled_uA, 'o-', 'Color', [0.85 0.65 0], ...
    'LineWidth', 1.5);
plot(G.Vled, G.Iled_uA, 'go-', 'LineWidth', 1.5);
plot(B.Vled, B.Iled_uA, 'bo-', 'LineWidth', 1.5);
plot(W.Vled, W.Iled_uA, 'ko-', 'LineWidth', 1.5);

grid on;
xlabel('Forward Voltage (V)');
ylabel('Forward Current (\muA)');
title('SemiScope: LED Forward I-V Comparison');

legend('Red', 'Yellow', 'Green', 'Blue', 'White', ...
    'Location', 'northwest');

xlim([0 3]);
ylim([-1 27]);

hold off;

% Automatically save both figure formats
savefig(fullfile(figDir, 'LED_IV_Comparison.fig'));

exportgraphics(gcf, ...
    fullfile(figDir, 'LED_IV_Comparison.png'), ...
    'Resolution', 300);

% Quantitative comparison at 5 and 10 microamps
datasets = {R, Y, G, B, W};
colors = ["Red"; "Yellow"; "Green"; "Blue"; "White"];

V5 = zeros(5,1);
V10 = zeros(5,1);

for k = 1:5
    D = datasets{k};

    [I, idx] = unique(D.Iled_uA);
    V = D.Vled(idx);

    V5(k) = interp1(I, V, 5);
    V10(k) = interp1(I, V, 10);
end

results = table(colors, V5, V10, ...
    'VariableNames', {'LED', 'V_at_5uA', 'V_at_10uA'});

disp(results);

writetable(results, ...
    fullfile(dataDir, 'LED_comparison_summary.csv'));