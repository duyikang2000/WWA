function plot_front(PF, problem)
% PLOT_FRONT 绘制给定问题的 Pareto 前沿图像。
%
%   输入参数:
%       PF       - 已获得的 Pareto 解集 (M x N matrix)
%       problem  - 包含问题名称与真实前沿数据的结构体
%
%   本函数根据目标维数选择二维或三维绘图方式，并与真实 Pareto 前沿进行对比展示。

figure(1);

numObjs = size(PF, 1); % 获取目标数量（即行数）

% 二维 Pareto 前沿绘制
if numObjs < 3
    plot(PF(1, :), PF(2, :), '*', 'DisplayName', 'Obtained Front');
    hold on;

    if isfield(problem, 'draft_real_pareto_front')
        realPF = problem.draft_real_pareto_front';
        plot(realPF(1, :), realPF(2, :), 'r', 'DisplayName', 'True Front');
    end
    
    hold off;
    xlabel('f_1');
    ylabel('f_2');

    grid on;
    legend('Location', 'best');

% 三维 Pareto 前沿绘制
else
    % 判断是否为特殊的 DTLZ5 或 DTLZ6 问题
    if isfield(problem, 'name') && (strcmp(problem.name, 'DTLZ5') || strcmp(problem.name, 'DTLZ6'))
        plot3(PF(1, :), PF(2, :), PF(3, :), '*', 'DisplayName', 'Obtained Front');
        hold on;

        if isfield(problem, 'draft_real_pareto_front')
            realPF = problem.draft_real_pareto_front';
            plot3(realPF(1, :), realPF(2, :), realPF(3, :), 'r', 'DisplayName', 'True Front');
        end

    else
        % 通用三维绘图方式，支持真实前沿为 surf 网格形式
        plot3(PF(1, :), PF(2, :), PF(3, :), '*', 'DisplayName', 'Obtained Front');
        hold on;

        if isfield(problem, 'draft_real_pareto_front')
            realPF = problem.draft_real_pareto_front;
            if iscell(realPF) && numel(realPF) == 3
                surf(realPF{1}, realPF{2}, realPF{3}, ...
                     'FaceAlpha', 1, 'EdgeColor', 'none', ...
                     'DisplayName', 'True Front');
            end
        end
    end

    hold off;
    xlabel('f1');
    ylabel('f2');
    zlabel('f3');
    grid on;
    legend('Location', 'best');
end

end
