%[需求点1，2，3，4]
%[供应点-->需求点1，需求点1-->需求点2，需求点2-->供应点]
function [problem,model] = set_problem()
    model = get_model();
    problem.name='UAV';
    problem.lower = [];
    problem.upper = [];
    problem.numVar = 0;
    
    %% 设置需求点序列
    for i = 1:model.need_point
        problem.lower = [problem.lower;0.1*ones(1,1)];
        problem.upper = [problem.upper;0.9*ones(1,1)];
    end
    
    %% 设置点范围
    for i = 1:(model.need_point+model.uav_point)*3*model.control_point
        problem.lower = [problem.lower;zeros(1,1)];
        problem.upper = [problem.upper;ones(1,1)];
    end
    problem.numVar = numel(problem.lower);
    problem.fun = @(x)MyCost(x,model);
end