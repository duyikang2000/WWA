function new_population = interpolate_population(population, idealPoint)
    % 假设 population 和 idealPoint 都是按第一个目标值排序的
    % 提取第一个目标值
    x_population = population(:, 1);
    y_population = population(:, 2);
    x_idealPoint = idealPoint(:, 1);
    y_idealPoint = idealPoint(:, 2);
    
    % 计算差商
    n = length(x_idealPoint);
    diff_div = zeros(n, n);
    diff_div(:, 1) = y_idealPoint - y_population(1); % 初始差商
    for j = 2:n
        for i = 1:(n-j+1)
            diff_div(i, j) = (diff_div(i+1, j-1) - diff_div(i, j-1)) / (x_idealPoint(i+j-1) - x_idealPoint(i));
        end
    end
    
    % 构建牛顿插值多项式
    new_population = zeros(size(population, 1), 2);
    for i = 1:size(population, 1)
        sum = diff_div(1, 1);
        prod_term = 1;
        for j = 2:n
            prod_term = prod_term * (x_population(i) - x_idealPoint(j-1));
            sum = sum + diff_div(1, j) * prod_term;
        end
        new_population(i, 2) = sum;
        % 假设第一个目标值与原始 population 相同
        new_population(i, 1) = x_population(i);
    end
end