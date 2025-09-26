function [y1,y2]=Crossover(Parent1,Parent2,problem)
    % alpha=problem.numVar;
    % y1=alpha.*x1+(1-alpha).*x2;
    % y2=alpha.*x2+(1-alpha).*x1;
    % y1 = max(min(y1, problem.upper), problem.lower);
    % y2 = max(min(y2, problem.upper), problem.lower);

    % Simulated binary crossover
    % Simulated binary crossover
    Parent1 = Parent1';
    Parent2 = Parent2';
    N = 1;
    D = problem.numVar;
    disC = 20;
    proC = 1;
    beta = zeros(N,D);
    mu = rand(N,D);
    beta(mu<=0.5) = (2*mu(mu<=0.5)).^(1/(disC+1));
    beta(mu>0.5) = (2-2*mu(mu>0.5)).^(-1/(disC+1));
    beta = beta.*(-1).^randi([0,1],N,D);
    beta(rand(N,D)<0.5) = 1;
    beta(repmat(rand(N,1)>proC,1,D)) = 1;
    Offspring = [(Parent1+Parent2)/2+beta.*(Parent1-Parent2)/2
    (Parent1+Parent2)/2-beta.*(Parent1-Parent2)/2];
    y1 = Offspring(1,:)';
    y2 = Offspring(2,:)';
    y1 = max(min(y1, problem.upper), problem.lower);
    y2 = max(min(y2, problem.upper), problem.lower);
end