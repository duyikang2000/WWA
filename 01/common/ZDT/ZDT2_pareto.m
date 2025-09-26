function R =ZDT2_pareto(N)
    R(:,1) = linspace(0,1,N)';
    R(:,2) = 1 - R(:,1).^2;
end