function R = UF9_pareto(N)
    R = UniformPoint(N,3);
    R(R(:,1)>(1-R(:,3))/4 & R(:,1)<(1-R(:,3))*3/4,:) = [];
end