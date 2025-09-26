%% 绘制帕累托前沿
clc;
clear;
close all;
warning off;
% 添加路径
addpath('common');
addpath('indicator\');
addpath('data');
addpath('compare\');
%% 参数设置
SearchAgents = 30;       % 种群规模
Max_iterations = 100;    % 最大迭代次数

%% 问题初始化
% name = ["ZDT1","ZDT2","ZDT3","ZDT4", ...
%         "ZDT6","UF1","UF2","UF3","UF4","UF5","UF6","UF7","UF8","UF9","UF10", ...
%         "DTLZ1","DTLZ2","DTLZ3","DTLZ4","DTLZ5","DTLZ6","DTLZ7"];
name = "ZDT1";
problem = set_problem(name,SearchAgents);   % 问题定义

%%
W = WWA(SearchAgents, 100, problem);
N = NSGAII(SearchAgents, 300, problem);
F = NSGAIII(SearchAgents, 300, problem);
M = MOPSO(SearchAgents, 250, problem);
R = MORIME(SearchAgents, 1500, problem); 

%%
rmpath('common');
rmpath('indicator\');
rmpath('data');
rmpath('compare\');

%%
colors = [ ...
    0.0000 0.4470 0.7410;
    0.8500 0.3250 0.0980;
    0.9290 0.6940 0.1250;
    0.4940 0.1840 0.5560;
    0.4660 0.6740 0.1880];


markerstyles = {'o', 's', 'd', '^', 'v'};
markersize = 8; 
markeredgewidth = 1.5; 
if numel(problem.real_pareto_front(1,:)) > 2
    figure('Units', 'inches', 'Position', [2 2 8 6], ...
       'DefaultAxesFontName', 'Times New Roman', ...
       'DefaultTextFontName', 'Times New Roman');
    ranks_WWA = find([W.rank] == 1);
    PF_WWA = [W(ranks_WWA).obj];

    ranks_NSGAII = find([N.rank] == 1);
    PF_NSGAII = [N(ranks_NSGAII).obj];

    PF_MOPSO = [M.Cost];
    PF_MORIME = R;
    PF_NSGAIII = [F.Cost];

    plot3(PF_WWA(1, :), PF_WWA(2, :), PF_WWA(3, :),markerstyles{1},...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(1,:), ...
        'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
        'DisplayName', 'WWA');
    hold on;

    plot3(PF_NSGAII(1, :), PF_NSGAII(2, :), PF_NSGAII(3, :),markerstyles{2}, ...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(2,:), ...
        'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
        'DisplayName', 'NSGA-II');
    hold on;

    plot3(PF_MOPSO(1, :), PF_MOPSO(2, :), PF_MOPSO(3, :),markerstyles{3}, ...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(3,:), ...
        'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
        'DisplayName', 'MOPSO');
    hold on;

    plot3(PF_MORIME(1, :), PF_MORIME(2, :), PF_MORIME(3, :),markerstyles{4}, ...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(4,:), ...
        'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
        'DisplayName', 'MORIME');
    hold on;

    plot3(PF_NSGAIII(1, :), PF_NSGAIII(2, :), PF_NSGAIII(3, :),markerstyles{5}, ...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(5,:), ...
        'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
        'DisplayName', 'NSGA-III');
    hold on;
    if isfield(problem, 'draft_real_pareto_front')
        realPF = problem.draft_real_pareto_front;
        if iscell(realPF) && numel(realPF) == 3
            surf(realPF{1}, realPF{2}, realPF{3}, ...
                 'FaceAlpha', 0.6, 'EdgeColor', 'none', ...
                 'FaceColor', [0.5 0.5 0.5], ...  % 中性灰色
                 'DisplayName', 'True Front');
        end
    end

    xlabel('The objective function f1', 'FontSize', 12);
    ylabel('The objective function f2', 'FontSize', 12);
    zlabel('The objective function f3', 'FontSize', 12);

    grid on;
    box on;
    legend('Location', 'best', 'FontSize', 10);
    set(gca, 'FontSize', 11, 'LineWidth', 1.1);

    % 保存图像
    % nameFig = strcat('./data/ParetoFig/',name,'.fig');
    % savefig(nameFig);
    % 
    % namePDF = strcat('./data/ParetoFig/',name,'.pdf');
    % exportgraphics(gcf,namePDF,'ContentType', 'vector');
    return;
end
%%

realPF = problem.draft_real_pareto_front';
figure('Units', 'inches', 'Position', [2 2 8 6], ...
    'DefaultAxesFontName', 'Times New Roman', ...
    'DefaultTextFontName', 'Times New Roman', ...
    'Color', 'w');
hold on;
grid on;
box on;
xlabel('Algorithm', 'FontSize', 16);
ylabel('The objective function f1', 'FontSize', 16);
zlabel('The objective function f2', 'FontSize', 16);

set(gca, 'FontSize', 14, 'LineWidth', 1.5); 
view(45, 25); 
xlim([0 10]);

xticks([1 3 5 7 9]);
xticklabels({'WWA', 'NSGA-II', 'MOPSO', 'MORIME', 'NSGA-III'});

x_positions = [1, 3, 5, 7, 9]; 

ranks_WWA = find([W.rank] == 1);
PF_WWA = [W(ranks_WWA).obj];
x_WWA = ones(1, size(PF_WWA, 2)) * x_positions(1);
plot3(x_WWA, PF_WWA(1,:), PF_WWA(2,:), markerstyles{1}, ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(1,:), ...
    'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
    'DisplayName', 'WWA');

xx_real = ones(1, size(realPF, 2)) * x_positions(1);
plot3(xx_real, realPF(1,:), realPF(2,:), '-', ...
    'Color', colors(1,:), 'LineWidth', 2, 'HandleVisibility', 'off');

ranks_NSGAII = find([N.rank] == 1);
PF_NSGAII = [N(ranks_NSGAII).obj];
x_NSGAII = ones(1, size(PF_NSGAII, 2)) * x_positions(2);
plot3(x_NSGAII, PF_NSGAII(1,:), PF_NSGAII(2,:), markerstyles{2}, ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(2,:), ...
    'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
    'DisplayName', 'NSGA-II');

xx_real = ones(1, size(realPF, 2)) * x_positions(2);
plot3(xx_real, realPF(1,:), realPF(2,:), '-', ...
    'Color', colors(2,:), 'LineWidth', 2, 'HandleVisibility', 'off');

PF_MOPSO = [M.Cost];
x_MOPSO = ones(1, size(PF_MOPSO, 2)) * x_positions(3);
plot3(x_MOPSO, PF_MOPSO(1,:), PF_MOPSO(2,:), markerstyles{3}, ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(3,:), ...
    'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
    'DisplayName', 'MOPSO');

xx_real = ones(1, size(realPF, 2)) * x_positions(3);
plot3(xx_real, realPF(1,:), realPF(2,:), '-', ...
    'Color', colors(3,:), 'LineWidth', 2, 'HandleVisibility', 'off');

PF_MORIME = R;
x_MORIME = ones(1, size(PF_MORIME, 2)) * x_positions(4);
plot3(x_MORIME, PF_MORIME(1,:), PF_MORIME(2,:), markerstyles{4}, ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(4,:), ...
    'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
    'DisplayName', 'MORIME');

xx_real = ones(1, size(realPF, 2)) * x_positions(4);
plot3(xx_real, realPF(1,:), realPF(2,:), '-', ...
    'Color', colors(4,:), 'LineWidth', 2, 'HandleVisibility', 'off');

PF_NSGAIII = [F.Cost];
x_NSGAIII = ones(1, size(PF_NSGAIII, 2)) * x_positions(5);
plot3(x_NSGAIII, PF_NSGAIII(1,:), PF_NSGAIII(2,:), markerstyles{5}, ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', colors(5,:), ...
    'MarkerSize', markersize, 'LineWidth', markeredgewidth, ...
    'DisplayName', 'NSGAIII');

xx_real = ones(1, size(realPF, 2)) * x_positions(5);
plot3(xx_real, realPF(1,:), realPF(2,:), '-', ...
    'Color', colors(5,:), 'LineWidth', 2, 'HandleVisibility', 'off');

legend('Location', 'northeast', 'FontSize', 14, 'Box', 'off');
hold off;
view(45, 30);

% nameFig = strcat('./data/ParetoFig/',name,'.fig');
% savefig(nameFig);
% 
% namePDF = strcat('./data/ParetoFig/',name,'.pdf');
% exportgraphics(gcf,namePDF,'ContentType', 'vector');
