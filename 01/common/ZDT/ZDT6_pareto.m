function R = ZDT6_pareto(N)
    %ZDT6的真实pareto front函数
    minf1  = 0.280775;
    R(:,1) = linspace(minf1,1,N)';
    R(:,2) = 1 - R(:,1).^2;
end