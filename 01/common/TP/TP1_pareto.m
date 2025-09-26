function R = TP1_pareto(N)
R(:,1) = linspace(0,1,N)';
R(:,2) = -((R(:,1)-0.6).^3-0.4^3)/(0.6^3+0.4^3);
end
