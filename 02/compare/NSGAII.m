function P = NSGAII(popsize,maxgen,problem) 
    addpath('compare\NSGAII\');
    %% 遗传算法参数
    GAParameters.popsize=popsize;
    GAParameters.maxgen=maxgen;
    GAParameters.pc=0.8;
    GAParameters.pm=0.4;

    %% 种群初始化
    P=initialize_pop(problem,GAParameters);

    %% 主程序
    k=0;
    while k<GAParameters.maxgen
	    [P,Front]=nondominate_sort(P,GAParameters.popsize);%非支配排序(nondominated sorting)
	    P=crowding_distance(P,Front);%计算拥挤度距离(crowding distance)
	    [P,~]=sort_pop(P);%按照非支配优先级排序和拥挤度距离大小对种群进行排序
	    Q=tournament_select(P,GAParameters.popsize);%锦标赛选择
	    %%遗传操作
	    value=[Q.value]; %Q.value是自变量取值
	    value=simulated_binary_cross(value,problem,GAParameters); %模拟二进制交叉
	    value=polynomal_mutate(value,problem,GAParameters); %多项式变异
	    obj = [];
        sol = [];
        for le = 1:GAParameters.popsize
            [o,s]=problem.fun(value(:,le));%计算目标值
            obj = [obj o];
            sol = [sol s];
        end
        %更新Q
	    for i=1 : GAParameters.popsize
		    Q(i).value=value(:,i);
		    Q(i).obj=obj(:,i);
            Q(i).sol=sol(:,i);
        end
	    R=[P;Q];%P和Q混合
	    [R,Front]=nondominate_sort(R,2*GAParameters.popsize);%非支配排序(nondominated sorting)
	    R=crowding_distance(R,Front);%计算拥挤度距离(crowding distance)
	    [R,~]=sort_pop(R);%按照非支配优先级排序和拥挤度距离对种群进行排序
	    P=R(1:GAParameters.popsize);%产生新一代群体
        k=k+1;%更新迭代次数
    end
    rmpath('./compare/NSGAII/');
end