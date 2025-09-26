%%此函数用于寻找第一层有哪些个体
function pop = DetermineDomination(pop)
    nPop = numel(pop);%统计有多少个个体
    for i = 1:nPop
        pop(i).IsDominated = false;%先将所有个体都设为没有被支配(IsDominated=0)
    end
    for i = 1:nPop-1
        for j = i+1:nPop
            if Dominates(pop(i), pop(j))%如果pop(i)比pop(j)好，则pop(j)的被支配关系设为1
               pop(j).IsDominated = true;
            end
            if Dominates(pop(j), pop(i))
               pop(i).IsDominated = true;%如果pop(j)比pop(i)好，则pop(i)的被支配关系设为1
            end
        end
    end
end