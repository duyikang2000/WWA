%% 数据已运行完毕，可直接运行main01
clc;
clear;
close all;
warning off;

addpath('./common/');
addpath('./compare/');
[problem,model] = set_problem();
SearchAgents = 30;
%%
wwX = WWA(SearchAgents,100,problem);
IIIX = NSGAIII(SearchAgents,100,problem);
[MORIMX,Mor_sol] = MORIME(SearchAgents,100,problem);
nsX = NSGAII(SearchAgents,100,problem);
moX = MOPSO(SearchAgents,100,problem);
%%
save('WWA.mat','wwX');
save('NSGAII.mat',"nsX");
save('MOPSO.mat',"moX");
save('NSGAIII.mat',"IIIX");
save('MORIME.mat',"MORIMX");
save('MORIME_sol.mat',"Mor_sol"); 




