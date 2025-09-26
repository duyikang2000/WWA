function crowdingDistances = CrowdingDistance(Combined_F, fronts)
    % Combined_F 每一列为一个个体的目标函数值（即目标为行，个体为列）
    % 初始化拥挤度数组
    crowdingDistances = zeros(1, size(Combined_F, 2));  % 现在是行向量，列代表个体

    % 遍历每一个等级 front
    for f = 1:length(fronts)
        front = fronts{f};
        if isempty(front)
            continue;
        end

        % 取出当前 front 的目标函数值（仍为列向量格式）
        F = Combined_F(:, front);  % 维度为 M × N
        [M, N] = size(F);  % M: 目标个数, N: 当前 front 中的个体数

        % 当前 front 的拥挤度
        frontDistances = zeros(1, N);

        % 每一个目标单独处理
        Fmax = max(F, [], 2);  % 每行最大值（每个目标）
        Fmin = min(F, [], 2);  % 每行最小值（每个目标）

        for i = 1:M
            [~, rank] = sort(F(i, :));  % 按第 i 个目标值排序
            frontDistances(rank(1)) = inf;
            frontDistances(rank(end)) = inf;

            for j = 2:N-1
                if Fmax(i) ~= Fmin(i)
                    frontDistances(rank(j)) = frontDistances(rank(j)) + ...
                        (F(i, rank(j+1)) - F(i, rank(j-1))) / (Fmax(i) - Fmin(i));
                else
                    frontDistances(rank(j)) = frontDistances(rank(j)) + 0;
                end
            end
        end

        % 赋值回主数组
        crowdingDistances(front) = frontDistances;
    end

    % 将结果转置为列向量返回（与原接口兼容）
    crowdingDistances = crowdingDistances';
end
