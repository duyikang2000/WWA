function [y, S] = MyCost(Position, model) % Position, model
    s = struct();
    S = [];
    f1 = 0;
    f2 = 0;
    %% 生成序列，用来判断无人机所经过的起点
    uav_line = linspace(0.1, 0.9, model.uav_point + 1);
    for i = 1:model.uav_point
        if i < model.uav_point %% 处理边界点归属
            idx = Position(1:model.need_point) >= uav_line(i) & Position(1:model.need_point) < uav_line(i+1);
        else
            idx = Position(1:model.need_point) >= uav_line(i) & Position(1:model.need_point) <= uav_line(i+1); % 最后一段闭区间
        end
        if all(idx)
            y = [Inf; Inf];
            s.X = []; s.Y = []; s.Z = [];
            S = [s;s];
            return;
        end
    end
    %% 生成需求点优先级
    need_priority = zeros(2, model.need_point);
    for i = 1:model.need_point 
        need_priority(1,i) = i;              % 记录编号
        need_priority(2,i) = Position(i);    % 随机优先级
    end
    need_priority = sortrows(need_priority', 2)';% 升序排列
    start_position = model.start;
    total_col = reshape(Position(model.need_point + 1:end), 3, [])';

    for i = 1:model.uav_point 

        %% 设置单个无人机的目标函数值
        s.X = []; s.Y = []; s.Z = [];
        idx = find(need_priority(2,:) >= uav_line(i) & need_priority(2,:) <= uav_line(i+1));
        selected_points = need_priority(1, idx);
        selected_points_length = numel(selected_points);
        for j = 1:selected_points_length+1
            %% 进行插值
            if j == 1 %% 起点到需求j
                start_pt = start_position;
                end_pt = model.end(selected_points(j),:);
                endIdx = selected_points(j)*model.control_point;
                begIdx = endIdx - model.control_point + 1;
            elseif j == selected_points_length+1 %% 起点到需求j
                start_pt = model.end(selected_points(j-1),:);
                end_pt = start_position;
                endIdx = (model.need_point+i)*model.control_point;
                begIdx = endIdx - model.control_point + 1;
            else
                start_pt = model.end(selected_points(j-1),:);
                end_pt = model.end(selected_points(j),:); %j的下一个值
                endIdx = selected_points(j)*model.control_point;
                begIdx = endIdx - model.control_point + 1;
            end


            ctrl_x = total_col(begIdx:endIdx,1);
            ctrl_y = total_col(begIdx:endIdx,2);
            ctrl_z = total_col(begIdx:endIdx,3);

            % %% 控制点
            % 定义波动值，可以是固定值，也可以按比例计算
            delta = max(model.center(:,4));

            % X方向边界
            minX = max(min(start_pt(1), end_pt(1)) - delta,model.boundary(1,1));
            maxX = min(max(start_pt(1), end_pt(1)) + delta,model.boundary(1,2));
            ctrl_x = minX + ctrl_x .* (maxX - minX);

            % Y方向边界
            minY = max(min(start_pt(2), end_pt(2)) - delta,model.boundary(2,1));
            maxY = min(max(start_pt(2), end_pt(2)) + delta,model.boundary(2,2));
            ctrl_y = minY + ctrl_y .* (maxY - minY);
            
            [a, b, c] = sp(start_pt(1), ctrl_x, end_pt(1), ...
                           start_pt(2), ctrl_y, end_pt(2), ...
                           start_pt(3), ctrl_z, end_pt(3), model);
            s.X = [s.X, a]; s.Y = [s.Y, b]; s.Z = [s.Z, c];



        end
        risk_map = interp2(model.x_data, model.y_data, model.risk_data, s.X, s.X, 'linear', 0.5);
        low = sum(risk_map == 0.2);
        mid = sum(risk_map == 0.4);
        hig = sum(risk_map == 0.8);
        f2 = f2 + 2 * low + 4 * mid + 8 * hig;
        %% 目标函数1
        %
        dx = diff(s.X);
        dy = diff(s.Y);
        dz = diff(s.Z);
        f1 = f1 + 0.5*sum(sqrt(dx.^2 + dy.^2 + dz.^2));
        %
        temp_z = s.Z - mean(s.Z);
        f1 = f1 + 0.3*sqrt(sum(temp_z.^2) / numel(temp_z));
        %
        temp_curve = zeros(1, numel(s.Z) - 2);
        for ind = 2:numel(s.Z) - 1
            Q1 = [s.X(ind-1), s.Y(ind-1), s.Z(ind-1)];
            Q2 = [s.X(ind), s.Y(ind), s.Z(ind)];
            Q3 = [s.X(ind+1), s.Y(ind+1), s.Z(ind+1)];
            temp_curve(ind - 1) = Deflectionangle(Q1, Q2, Q3);
        end
        f1 = f1 + 0.2*sum(abs(diff(temp_curve))) ;
        S = [S;s];
    end
    y = [f1;f2];
end






