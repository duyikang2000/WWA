function PrintPaths(Position, model)
% 打印无人机路径文字说明
% 输入:
%   Position - MyCost的输入编码向量
%   model - 包含 start, end, need_point, uav_point

% 生成需求点优先级
need_priority = zeros(2, model.need_point);
for i = 1:model.need_point
    need_priority(1,i) = i;          % 编号
    need_priority(2,i) = Position(i); % 随机优先级
end
need_priority = sortrows(need_priority', 2)'; % 升序排列

% UAV分段
uav_line = linspace(0.1, 0.9, model.uav_point + 1);

for uav = 1:model.uav_point
    fprintf('无人机 %d 路径说明:\n', uav);
    
    % 起点
    fprintf('  起点: (%.2f, %.2f, %.2f)\n', model.start(1), model.start(2), model.start(3));
    
    % 当前无人机访问的需求点
    if uav < model.uav_point
        idx = find(need_priority(2,:) >= uav_line(uav) & need_priority(2,:) < uav_line(uav+1));
    else
        idx = find(need_priority(2,:) >= uav_line(uav) & need_priority(2,:) <= uav_line(uav+1)); % 最后一段闭区间
    end
    selected_points = need_priority(1, idx);
    
    % 打印受灾点
    for j = 1:length(selected_points)
        pt_idx = selected_points(j);
        fprintf('  受灾点 %d: (%.2f, %.2f, %.2f)\n', pt_idx, ...
            model.end(pt_idx,1), model.end(pt_idx,2), model.end(pt_idx,3));
    end
    
    % 终点（返回起点）
    fprintf('  终点: (%.2f, %.2f, %.2f)\n\n', model.start(1), model.start(2), model.start(3));
end
end
