function problem = set_problem(id,SearchAgents)
    problem.is_realPF=1;%真实pareto front是否可得到
    addpath('common/tools/');
    addpath('common/TP/');
    addpath('common/ZDT/');
    addpath('common/UF/');
    addpath('common/DTLZ/');
    switch id
	    case 'ZDT1'
		    problem.name='ZDT1';
		    problem.upper=ones(30,1);
		    problem.lower=zeros(30,1);
		    problem.numVar=30;
		    problem.fun=@(x)ZDT1(x);
		    problem.real_pareto_front=ZDT1_pareto(SearchAgents);
            problem.draft_real_pareto_front=ZDT1_draft(1000);
	    case 'ZDT2'
		    problem.name='ZDT2';
		    problem.upper=ones(30,1);
		    problem.lower=zeros(30,1);
		    problem.numVar=30;
		    problem.fun=@(x)ZDT2(x);
		    problem.real_pareto_front=ZDT2_pareto(SearchAgents);
            problem.draft_real_pareto_front=ZDT2_draft(1000);
	    case 'ZDT3'
		    problem.name='ZDT3';
		    problem.upper=ones(30,1);
		    problem.lower=zeros(30,1);
		    problem.numVar=30;
		    problem.fun=@(x)ZDT3(x);
		    problem.real_pareto_front=ZDT3_pareto(SearchAgents);
            problem.draft_real_pareto_front=ZDT3_draft(1000);
	    case 'ZDT4'
		    problem.name='ZDT4';
		    problem.lower=[0;-5*ones(9,1)];
		    problem.upper=[1;5*ones(9,1)];
		    problem.numVar=10;
		    problem.fun=@(x)ZDT4(x);
		    problem.real_pareto_front=ZDT4_pareto(SearchAgents);
            problem.draft_real_pareto_front=ZDT4_draft(1000);
	    case 'ZDT6'
		    problem.name='ZDT6';
		    problem.lower=zeros(10,1);
		    problem.upper=ones(10,1);
		    problem.numVar=10;
		    problem.fun=@(x)ZDT6(x);
		    problem.real_pareto_front=ZDT6_pareto(SearchAgents);
            problem.draft_real_pareto_front=ZDT6_draft(1000);
         case 'UF1'
            problem.name = 'UF1';
            problem.numVar = 30;
            problem.lower = [0; zeros(problem.numVar-1,1)-1];
            problem.upper = [ones(problem.numVar,1)];
            problem.fun = @(x)UF1(problem.numVar,x);
            problem.real_pareto_front = UF1_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF1_draft(1000);
        case 'UF2'
            problem.name = 'UF2';
            problem.numVar = 30;
            problem.lower = [zeros(problem.numVar,1)];
            problem.upper = [ones(problem.numVar,1)];
            problem.fun = @(x) UF2(problem.numVar,x);
            problem.real_pareto_front = UF2_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF2_draft(1000);
        case 'UF3'
            problem.name = 'UF3';
            problem.numVar = 30;
            problem.lower = [0; -ones(29,1)];
            problem.upper = [1; ones(29,1)];
            problem.fun = @(x) UF3(problem.numVar,x);
            problem.real_pareto_front = UF3_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF3_draft(1000);
        case 'UF4'
            problem.name = 'UF4';
            problem.numVar = 30;
            problem.lower = [0; zeros(problem.numVar-1,1)-2];
            problem.upper = [1; zeros(problem.numVar-1,1)+2];
            problem.fun = @(x) UF4(problem.numVar,x);
            problem.real_pareto_front = UF4_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF4_draft(1000);    
        case 'UF5'
            problem.name = 'UF5';
            problem.numVar = 30;
            problem.lower = [0; zeros(problem.numVar-1,1)-1];
            problem.upper = [ones(problem.numVar,1)];
            problem.fun = @(x) UF5(problem.numVar,x);
            problem.real_pareto_front = UF5_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF5_draft(1000);    
        case 'UF6'
            problem.name = 'UF6';
            problem.numVar = 30;
            problem.lower = [0; zeros(problem.numVar-1,1)-1];
            problem.upper = [ones(problem.numVar,1)];
            problem.fun = @(x) UF6(problem.numVar,x);
            problem.real_pareto_front = UF6_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF6_draft(1000);
        case 'UF7'
            problem.name = 'UF7';
            problem.numVar = 30;
            problem.lower = [0; zeros(problem.numVar-1,1)-1];
            problem.upper = [ones(problem.numVar,1)];
            problem.fun = @(x) UF7(problem.numVar,x);
            problem.real_pareto_front = UF7_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF7_draft(1000);
        case 'UF8'
            problem.name = 'UF8';
            problem.numVar = 30;
            problem.lower = [0; 0; zeros(problem.numVar-2,1)-2];
            problem.upper = [1; 1; zeros(problem.numVar-2,1)+2];
            problem.fun = @(x) UF8(problem.numVar,x);
            problem.real_pareto_front = UF8_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF8_draft(1000);
        case 'UF9'
            problem.name = 'UF9';
            problem.numVar = 30;
            problem.lower = [0; 0; zeros(problem.numVar-2,1)-2];
            problem.upper = [1; 1; zeros(problem.numVar-2,1)+2];
            problem.fun = @(x) UF9(problem.numVar,x);
            problem.real_pareto_front = UF9_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF9_draft(1000);
        case 'UF10'
            problem.name = 'UF10';
            problem.numVar = 30;
            problem.lower = [0; 0; zeros(problem.numVar-2,1)-2];
            problem.upper = [1; 1; zeros(problem.numVar-2,1)+2];
            problem.fun = @(x) UF10(problem.numVar,x);
            problem.real_pareto_front = UF10_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=UF10_draft(1000);
        case 'DTLZ1'
            problem.name = 'DTLZ1';
            problem.numVar = 7;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ1(problem.numVar,x);
            problem.real_pareto_front = DTLZ1_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ1_draft(1000);
        case 'DTLZ2'
            problem.name = 'DTLZ2';
            problem.numVar = 12;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ2(problem.numVar,x);
            problem.real_pareto_front = DTLZ2_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ2_draft(1000);
        case 'DTLZ3'
            problem.name = 'DTLZ3';
            problem.numVar = 12;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ3(problem.numVar,x);
            problem.real_pareto_front = DTLZ3_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ3_draft(1000);
        case 'DTLZ4'
            problem.name = 'DTLZ4';
            problem.numVar = 12;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ4(problem.numVar,x);
            problem.real_pareto_front = DTLZ4_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ4_draft(1000);
        case 'DTLZ5'
            problem.name = 'DTLZ5';
            problem.numVar = 12;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ5(problem.numVar,x);
            problem.real_pareto_front = DTLZ5_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ5_draft(1000);
        case 'DTLZ6'
            problem.name = 'DTLZ6';
            problem.numVar = 12;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ5(problem.numVar,x);
            problem.real_pareto_front = DTLZ5_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ6_draft(1000);
        case 'DTLZ7'
            problem.name = 'DTLZ7';
            problem.numVar = 21;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) DTLZ7(problem.numVar,x);
            problem.real_pareto_front = DTLZ7_pareto(SearchAgents); % 需提前导入真实前沿数据
            problem.draft_real_pareto_front=DTLZ7_draft(1000);
        case 'TP1'
            problem.name = 'TP1';
            problem.numVar = 10;
            problem.lower = zeros(problem.numVar,1);
            problem.upper = ones(problem.numVar,1);
            problem.fun = @(x) TP1(x);
            problem.real_pareto_front = TP1_pareto(SearchAgents); % 需提前导入真实前沿数据
    end
end

