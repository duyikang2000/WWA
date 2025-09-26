function X = update(newX,X,i,problem,SearchAgents)
    newX.value = min(newX.value,problem.upper);
    newX.value = max(newX.value,problem.lower);
    newX.obj = problem.fun(newX.value);
    %% 保存P（i）
    saveP=X(i); %% 将旧解储存
    X(i)=newX;  %% 将新解加入
    [X,Front]=nondominate_sort(X,SearchAgents); %进行非支配排序
    X=crowding_distance(X,Front); %计算拥挤度距离
    if X(i).rank > saveP.rank % 新解比旧解的rank更大，则恢复为旧解
        X(i) = saveP;
    elseif (X(i).rank == saveP.rank && X(i).CrowdingDistance < saveP.CrowdingDistance) % 新旧的rank一致，则新解更拥挤则恢复为旧解
        X(i) = saveP;
    end
end