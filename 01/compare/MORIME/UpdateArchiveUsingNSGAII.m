function [Archive_X, Archive_F, Archive_member_no] = UpdateArchiveUsingNSGAII(fronts, distances, Combined_X, Combined_F, ArchiveMaxSize)
    % 初始化
    Archive_X = [];
    Archive_F = [];
    Archive_member_no = 0;

    for f = 1:length(fronts)
        front = fronts{f};
        [~, I] = sort(-distances(front));  % 拥挤度降序排列
        front = front(I);

        if length(front) + Archive_member_no <= ArchiveMaxSize
            Archive_X = [Archive_X, Combined_X(:, front)];         % 按列组合决策变量
            Archive_F = [Archive_F, Combined_F(:, front)];         % 按列组合目标值
            Archive_member_no = Archive_member_no + length(front);
        else
            remaining = ArchiveMaxSize - Archive_member_no;
            Archive_X = [Archive_X, Combined_X(:, front(1:remaining))];
            Archive_F = [Archive_F, Combined_F(:, front(1:remaining))];
            Archive_member_no = ArchiveMaxSize;
            break;
        end
    end
end
