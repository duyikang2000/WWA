% function xnew = Mutate(x, pm, VarMin, VarMax)
%     nVar = numel(x);
%     j = randi([1 nVar]);
%     dx = pm*(VarMax-VarMin);
%     lb = x(j) - dx;
%     if lb < VarMin
%         lb = VarMin;
%     end
%     ub = x(j) + dx;
%     if ub > VarMax
%         ub = VarMax;
%     end
%     xnew = x;
%     xnew(j) = unifrnd(lb, ub);
% end

function xnew = Mutate(x, pm, VarMin, VarMax)
    nVar = numel(x);
    j = randi([1 nVar]);
    % 确保使用第j个变量的上下界来计算dx
    dx = pm * (VarMax(j) - VarMin(j));
    lb = x(j) - dx;
    if lb < VarMin(j)
        lb = VarMin(j);
    end
    ub = x(j) + dx;
    if ub > VarMax(j)
        ub = VarMax(j);
    end
    xnew = x;
    xnew(j) = unifrnd(lb, ub);
end