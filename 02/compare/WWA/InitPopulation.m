function pop=InitPopulation(problem,SearchAgents)
individual.value=0;
individual.obj=0;
individual.rank=0;
individual.CrowdingDistance=0;
individual.DominateSet=[];
individual.DominatedCount=0;

popsize=SearchAgents;
pop=repmat(individual,popsize,1);
lower=problem.lower;
upper=problem.upper;
numVar=problem.numVar;

value=lower+(upper-lower).*rand(numVar,popsize);
for k=1:popsize
    %% 
	val=value(:,k);
	pop(k).value=val;
	[pop(k).obj,pop(k).sol]=problem.fun(val);
end