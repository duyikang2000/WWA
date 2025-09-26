function [Archive_F,IGD,HV] = MORIME(SearchAgents, Max_iterations, problem)
    addpath('./compare/MORIME/');
    % Problem Configuration
    ObjectiveFunction = problem.fun;            % 目标函数句柄
    dim = problem.numVar;                       % 决策变量维度
    ub = problem.upper(:);                      % 上界（列向量）
    lb = problem.lower(:);                      % 下界（列向量）
    obj_no = numel(problem.real_pareto_front(1,:));                                  % 目标数

    % Algorithm Parameters
    max_iter = Max_iterations;                  % 最大迭代次数
    ArchiveMaxSize = SearchAgents;              % 档案最大容量
    Archive_X = zeros(dim, ArchiveMaxSize);     % 初始化解集（每列为一个解）
    Archive_F = ones(obj_no, ArchiveMaxSize) * inf; % 初始化目标值
    Archive_member_no = 0;                      % 当前档案个体数
    Best_rime_rate = inf * ones(obj_no, 1);     % 最佳目标值
    Best_rime = zeros(dim, 1);                  % 最佳解
    Rimepop = initialization(ArchiveMaxSize, dim, ub, lb);  % 初始种群 [dim × N]
    W = 5;                                       % 权重

    % Main loop
    for iter = 1:max_iter
        RimeFactor = (rand - 0.5) * 2 * cos((pi * iter / (max_iter / 10))) * ...
                     (1 - round(iter * W / max_iter) / W);
        E = sqrt(iter / max_iter);  % 探索因子

        % 个体更新
        Rime_rates = zeros(obj_no, ArchiveMaxSize);
        for i = 1:ArchiveMaxSize
            Rime_rates(:, i) = ObjectiveFunction(Rimepop(:, i));

            for j = 1:dim
                r1 = rand();
                if r1 < E
                    Rimepop(j, i) = Best_rime(j) + RimeFactor * ((ub(j) - lb(j)) * rand + lb(j));
                end
                % 归一化概率
                normalized_rime_rates = vecnorm(Rime_rates);
                normalized_rime_rates = normalized_rime_rates / max(normalized_rime_rates);
                r2 = rand();
                if r2 < normalized_rime_rates(i)
                    Rimepop(j, i) = Best_rime(j);
                end
            end
            % 边界控制
            Rimepop(:, i) = min(max(Rimepop(:, i), lb), ub);
        end

        % 再次评估目标
        for i = 1:ArchiveMaxSize
            Rime_rates(:, i) = ObjectiveFunction(Rimepop(:, i));
        end

        % 合并精英
        if Archive_member_no > 0
            Combined_X = [Rimepop, Archive_X(:, 1:Archive_member_no)];
            Combined_F = [Rime_rates, Archive_F(:, 1:Archive_member_no)];
        else
            Combined_X = Rimepop;
            Combined_F = Rime_rates;
        end

        % 非支配排序和拥挤度
        [fronts, ~] = NonDominatedSorting(Combined_F);
        crowdingDistances = CrowdingDistance(Combined_F, fronts);

        % 更新精英档案
        [Archive_X, Archive_F, Archive_member_no] = ...
            UpdateArchiveUsingNSGAII(fronts, crowdingDistances, Combined_X, Combined_F, ArchiveMaxSize);

        % 更新全局最优
        [~, bestIdx] = min(vecnorm(Archive_F));  % 可根据具体目标调整
        Best_rime = Archive_X(:, bestIdx);
        Best_rime_rate = Archive_F(:, bestIdx);

        % 显示进度
        % disp(['At iteration ', num2str(iter), ', MORIME has ', ...
        %       num2str(Archive_member_no), ' non-dominated solutions']);
    end
    % plot_front(Archive_F, problem);
    IGD = calculate_IGD(Archive_F',problem.real_pareto_front);
    % 计算超体积指标(HV)
    HV = calculate_HV(Archive_F',problem.real_pareto_front);
    rmpath('./compare/MORIME/');
end
