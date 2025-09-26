function [rep,IGD,HV] = MOPSO(nPop,MaxIt,problem) 
    addpath('compare\MOPSO\');
    VarSize = [problem.numVar 1];   % 决策变量矩阵的大小

    %% MOPSO 参数
    nRep = 30;            % 存储库大小
    w = 0.5;              % 惯性权重
    wdamp = 0.99;         % 惯性权重衰减率
    c1 = 1;               % 个体学习系数
    c2 = 2;               % 全局学习系数
    nGrid = 7;            % 每个维度的网格数
    alpha = 0.1;          % 膨胀率
    beta = 2;             % 领导者选择压力
    gamma = 2;            % 删除选择压力
    mu = 0.7;             % 变异率

    %% 初始化一个结构体
    empty_particle.Position = [];%自变量的取值
    empty_particle.Velocity = [];%速度取值
    empty_particle.Cost = [];%适应度值
    empty_particle.Best.Position = [];%最好的自变量取值
    empty_particle.Best.Cost = [];%最好的适应度值取值
    empty_particle.IsDominated = [];%是否被支配
    empty_particle.GridIndex = [];
    empty_particle.GridSubIndex = [];
    pop = repmat(empty_particle, nPop, 1);
    
    for i = 1:nPop 
        pop(i).Position = unifrnd(problem.lower, problem.upper, VarSize);%初始化自变量
        pop(i).Velocity = zeros(VarSize);%初始化速度
        pop(i).Cost = problem.fun(pop(i).Position);%初始化适应度值
        % 更新个体最优
        pop(i).Best.Position = pop(i).Position;%初始化阶段每个个体都是最优的
        pop(i).Best.Cost = pop(i).Cost;%初始化阶段每个自变量值都是最优的
    end

    % 确定支配关系
    pop = DetermineDomination(pop);%此函数用于寻找第一层有哪些个体
    rep = pop(~[pop.IsDominated]);%选择未被支配的粒子
    Grid = CreateGrid(rep, nGrid, alpha);%在解空间内创建一个网格
    for i = 1:numel(rep)
        rep(i) = FindGridIndex(rep(i), Grid);
    end

    %% MOPSO 主循环
    for it = 1:MaxIt 
        for i = 1:nPop
            leader = SelectLeader(rep, beta);
            pop(i).Velocity = w*pop(i).Velocity ...
                +c1*rand(VarSize).*(pop(i).Best.Position-pop(i).Position) ...
                +c2*rand(VarSize).*(leader.Position-pop(i).Position);
            pop(i).Position = pop(i).Position + pop(i).Velocity; 
            pop(i).Position = max(pop(i).Position, problem.lower);
            pop(i).Position = min(pop(i).Position, problem.upper); 
            pop(i).Cost = problem.fun(pop(i).Position);
            % 应用变异
            pm = (1-(it-1)/(MaxIt-1))^(1/mu);
            if rand<pm
                NewSol.Position = Mutate(pop(i).Position, pm, problem.lower,problem.upper);
                NewSol.Cost = problem.fun(NewSol.Position);
                if Dominates(NewSol, pop(i))
                    pop(i).Position = NewSol.Position;
                    pop(i).Cost = NewSol.Cost;
                elseif Dominates(pop(i), NewSol)
                    % 无需操作
                else
                    if rand<0.5
                        pop(i).Position = NewSol.Position;
                        pop(i).Cost = NewSol.Cost;
                    end
                end
            end
            if Dominates(pop(i), pop(i).Best)
                pop(i).Best.Position = pop(i).Position;
                pop(i).Best.Cost = pop(i).Cost;

            elseif Dominates(pop(i).Best, pop(i))
                % 无需操作     
            else
                if rand<0.5
                    pop(i).Best.Position = pop(i).Position;
                    pop(i).Best.Cost = pop(i).Cost;
                end
            end

        end
        % 将非支配粒子添加到存储库
        rep = [rep
             pop(~[pop.IsDominated])]; %#ok
        % 确定新存储库成员的支配关系
        rep = DetermineDomination(rep);
        % 仅保留存储库中的非支配成员
        rep = rep(~[rep.IsDominated]);
        % 更新网格
        Grid = CreateGrid(rep, nGrid, alpha);
        % 更新网格索引
        for i = 1:numel(rep)
            rep(i) = FindGridIndex(rep(i), Grid);
        end
        % 检查存储库是否已满
        if numel(rep)>nRep
            Extra = numel(rep)-nRep;
            for e = 1:Extra
                rep = DeleteOneRepMemebr(rep, gamma);
            end 
        end
        % 惯性权重衰减
        w = w*wdamp; 
        % PlotCosts(ref, rep,number);
        % plot_front([rep.Cost],problem)
    end



    % 计算反世代距离(IGD),综合性指标
    IGD = calculate_IGD([rep.Cost]',problem.real_pareto_front);
    % 计算超体积指标(HV),综合性指标
    HV = calculate_HV([rep.Cost]',problem.real_pareto_front);
    rmpath('compare\MOPSO\');
end
