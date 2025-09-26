%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%input：
% pop:第一层的个体
% nGrid: 每个维度划分几段
% alpha: 边界扩展因子
%%output:
% Grid: 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function Grid = CreateGrid(pop, nGrid, alpha)
    c = [pop.Cost];
    cmin = min(c, [], 2);%每个目标的最小值
    cmax = max(c, [], 2);%每个目标的最大值
    dc = cmax-cmin;%成本范围
    cmin = cmin-alpha*dc;
    cmax = cmax+alpha*dc;
    nObj = size(c, 1);
    empty_grid.LB = [];
    empty_grid.UB = [];
    Grid = repmat(empty_grid, nObj, 1);
    for j = 1:nObj
        cj = linspace(cmin(j), cmax(j), nGrid+1);
        Grid(j).LB = [-inf cj];
        Grid(j).UB = [cj +inf];
    end
end