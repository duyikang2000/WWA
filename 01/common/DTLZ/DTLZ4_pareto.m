function R = DTLZ4_pareto(N)
    R = UniformPoint(N,3);
    R = R./repmat(sqrt(sum(R.^2,2)),1,3);
end
