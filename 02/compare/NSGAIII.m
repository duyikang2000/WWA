function [F1] = NSGAIII(SearchAgents, Max_iterations, problem)
    addpath('compare\NSGAIII\');
    %% Problem Definition
    
    CostFunction = problem.fun;  % Cost Function
    
    nVar = problem.numVar;    % Number of Decision Variables
    VarMin = problem.lower;   % Lower Bound of Variables
    VarMax = problem.upper;   % Upper Bound of Variables
    
    nObj = numel(CostFunction(VarMin + rand(problem.numVar,1).*(VarMax - VarMin)));
    
    %% NSGA-II Parameters
    
    % Generating Reference Points
    nDivision = 10;
    Zr = GenerateReferencePoints(nObj, nDivision);
    
    MaxIt = Max_iterations;  % Maximum Number of Iterations
    
    nPop = SearchAgents;  % Population Size
    
    pCrossover = 0.5;       % Crossover Percentage
    nCrossover = 2*round(pCrossover*nPop/2); % Number of Parnets (Offsprings)
    
    pMutation = 0.5;       % Mutation Percentage
    nMutation = round(pMutation*nPop);  % Number of Mutants
    
    mu = 0.02;     % Mutation Rate
    
    sigma = 0.1*(VarMax-VarMin); % Mutation Step Size
    
    
    %% Colect Parameters
    
    params.nPop = nPop;
    params.Zr = Zr;
    params.nZr = size(Zr,2);
    params.zmin = [];
    params.zmax = [];
    params.smin = [];
    
    %% Initialization
    empty_individual.Position = [];
    empty_individual.Cost = [];
    empty_individual.Rank = [];
    empty_individual.DominationSet = [];
    empty_individual.DominatedCount = [];
    empty_individual.NormalizedCost = [];
    empty_individual.AssociatedRef = [];
    empty_individual.DistanceToAssociatedRef = [];
    
    pop = repmat(empty_individual, nPop, 1);
    for i = 1:nPop
        pop(i).Position = VarMin + rand(nVar,1).*(VarMax - VarMin);
        [pop(i).Cost,pop(i).sol] = CostFunction(pop(i).Position);
    end

    
    % Sort Population and Perform Selection
    [pop, F, params] = SortAndSelectPopulation(pop, params);
    
    
    %% NSGA-II Main Loop
    
    for it = 1:MaxIt
     
        % Crossover
        popc = repmat(empty_individual, nCrossover/2, 2);
        for k = 1:nCrossover/2
    
            i1 = randi([1 nPop]);
            p1 = pop(i1);
    
            i2 = randi([1 nPop]);
            p2 = pop(i2);
    
            [popc(k, 1).Position, popc(k, 2).Position] = Crossover(p1.Position, p2.Position,problem);
    
            [popc(k, 1).Cost,popc(k, 1).sol]= CostFunction(popc(k, 1).Position);
            [popc(k, 2).Cost,popc(k, 2).sol]= CostFunction(popc(k, 2).Position);
    
        end
        popc = popc(:);
    
        % Mutation
        popm = repmat(empty_individual, nMutation, 1);
        
        for k = 1:nMutation
    
            i = randi([1 nPop]);
            p = pop(i);
    
            popm(k).Position = Mutate(p.Position, mu, sigma,problem);
    
            [popm(k).Cost,popm(k).sol] = CostFunction(popm(k).Position);
    
        end
    
        % Merge
        pop = [pop
               popc
               popm]; %#ok
        
        % Sort Population and Perform Selection
        [pop, F, params] = SortAndSelectPopulation(pop, params);
        F1 = pop(F{1});
    end
    rmpath('compare\NSGAIII\');
end
