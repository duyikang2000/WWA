% function pop=crowding_distance(pop,Front)
% numFront=length(Front);
% numObj=numel(pop(1).obj);
% for i=1:numFront
% 	F=Front{i};
% 	numF=length(F);
% 	obj=[pop(F).obj];	
% 	Distance=zeros(numF,numObj);
% 
% 	for j=1:numObj
% 		[obj_sort,I]=sort(obj(j,:));
% 		Distance(I(1),j)=inf;
% 		for k=2:numF-1
% 			Distance(I(k),j)=abs((obj_sort(k+1)-obj_sort(k-1))/...
% 				(obj_sort(end)-obj_sort(1)));
% 		end
% 		Distance(I(end),j)=inf;
% 	end
% 
% 	for j=1:numF
% 		pop(F(j)).CrowdingDistance=sum(Distance(j,:));
% 	end
% end

function pop = crowding_distance(pop, Front)
% 计算每个Front中个体的拥挤距离（Crowding Distance）
% 输入：
%   pop: 个体结构体数组，每个元素包含字段 .obj（目标函数值向量）
%   Front: 单元格数组，每个单元包含一个Front的索引列表
% 输出：
%   pop: 结构体数组，添加或更新 .CrowdingDistance 字段

numFront = length(Front);
numObj = numel(pop(1).obj);

% 初始化所有个体的拥挤距离为0
for i = 1:length(pop)
    pop(i).CrowdingDistance = 0;
end

for i = 1:numFront
    F = Front{i};               % 当前Front的个体索引
    numF = length(F);
    
    % 构建目标函数值矩阵 [numObj x numF]
    obj = reshape([pop(F).obj], numObj, numF);
    Distance = zeros(numF, numObj);  % 存储每个目标维度的局部距离

    for j = 1:numObj
        [obj_sort, I] = sort(obj(j, :));
        denom = obj_sort(end) - obj_sort(1);

        if denom == 0
            % 该目标上所有个体值相等，该维度无法区分，距离设为0
            Distance(:, j) = 0;
        else
            % 边界个体设置为inf
            Distance(I(1), j) = inf;
            Distance(I(end), j) = inf;

            % 中间个体根据相邻差值归一化
            for k = 2:numF - 1
                Distance(I(k), j) = abs((obj_sort(k + 1) - obj_sort(k - 1)) / denom);
            end
        end
    end

    % 计算总拥挤距离（所有目标维度的和）
    for j = 1:numF
        pop(F(j)).CrowdingDistance = sum(Distance(j, :));
    end
end
end
