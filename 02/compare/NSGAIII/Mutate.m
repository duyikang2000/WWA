function y = Mutate(x, mu, sigma,problem)
    nVar = numel(x);

    nMu = ceil(mu * nVar);

    j = randsample(nVar, nMu);

    y = x;

    y(j) = x(j) + sigma(j) .* randn(nMu, 1);
    y = max(min(y, problem.upper), problem.lower);
end
