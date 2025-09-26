clc;
clear;
close all;
warning off;
addpath('./common/');
addpath('./compare/');
[problem,model] = set_problem();
SearchAgents = 30;
%%
wwX = load('./WWA.mat').wwX;
nsX = load('./NSGAII.mat').nsX;
moX = load('./MOPSO.mat').moX;
IIIX = load('./NSGAIII.mat').IIIX;
MORIMX = load('./MORIME.mat').MORIMX;
Mor_sol = load('./MORIME_sol.mat').Mor_sol;
%%
PlotSolutions(wwX(1).sol, model,'WWA'); 
PlotSolutions(nsX(1).sol, model,'NSGAII'); 
PlotSolutions(moX(1).sol, model,'MOPSO');
PlotSolutions(IIIX(1).sol, model,'NSGAIII');
PlotSolutions(Mor_sol(1).sol, model,'MORIME');
paretoFig(wwX,nsX,moX,IIIX,MORIMX);




