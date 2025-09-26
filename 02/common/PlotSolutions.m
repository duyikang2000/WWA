function PlotSolutions(S, model, name) 
    % 创建图形窗口
    figure('Units', 'inches', 'Position', [2 2 9 7], ...
        'DefaultAxesFontName', 'Times New Roman', ...
        'DefaultTextFontName', 'Times New Roman');
    clf;
    
    % 绘制地形表面
    hMesh = mesh(model.x_data, model.y_data, model.z_data);
    hold on;
    colorbar; 
    box on;
    set(gcf, 'Color', [1 1 1]);
    axis tight;
    view(3); % 设置3D视角

    % 绘制禁区圆柱体
    hCylinders = gobjects(size(model.center, 1), 1);
    for k = 1:size(model.center, 1)
        cx = model.center(k, 1);
        cy = model.center(k, 2);
        radius = model.center(k, 3);

        [X_cylinder, Y_cylinder, Z_cylinder] = cylinder(radius, 50);
        Z_cylinder = Z_cylinder * (model.boundary(3,2) - model.boundary(3,1)) + model.boundary(3,1);
        X_cylinder = X_cylinder + cx;
        Y_cylinder = Y_cylinder + cy;

        color = [1,0,0];
        transparency = model.center(k,4);

        hCylinders(k) = surf(X_cylinder, Y_cylinder, Z_cylinder, ...
            'FaceColor', color, 'EdgeColor', 'none', 'FaceAlpha', transparency);
    end

    % 绘制起点
    hStart = gobjects(size(model.start, 1), 1);
    for i = 1:size(model.start, 1)
        hStart(i) = plot3(model.start(i,1), model.start(i,2), model.start(i,3)+0.2, ...
            'o', 'MarkerSize', 10, 'LineWidth', 2, ...
            'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'g');

        % 添加文本标注
        text(model.start(i,1), model.start(i,2), model.start(i,3)+2.5, ...
            sprintf('Start point'), 'FontSize', 18, 'FontWeight', 'bold', ...
            'Color', [0,0,0], 'HorizontalAlignment', 'center');

    end

    % 绘制终点
    hEnd = gobjects(size(model.end, 1), 1);
    for i = 1:size(model.end, 1)
        hEnd(i) = plot3(model.end(i,1), model.end(i,2), model.end(i,3)+0.2, ...
            '^', 'MarkerSize', 10, 'LineWidth', 2, ...
            'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'r');
        
        % 添加文本标注
        text(model.end(i,1), model.end(i,2), model.end(i,3)+2.5, ...
            sprintf('Task point %d', i), 'FontSize', 18, 'FontWeight', 'bold', ...
            'Color', [0,0,0], 'HorizontalAlignment', 'center');
    end


    % 绘制多条路径
    colorList = [1 1 0;  % 黄色
                 0 1 1;  % 青色
                 1 0 1;  % 紫色
                 0.85 0.33 0.1; % 橙色
                 0 0 0]; % 黑色
    hPaths = gobjects(length(S), 1);
    for i = 1:length(S)
        col = colorList(mod(i-1, size(colorList,1)) + 1, :);
        hPaths(i) = plot3(S(i).X, S(i).Y, S(i).Z, 'Color', col, 'LineWidth', 10);
    end

    % 设置坐标轴标签
    xlabel('X (km)', 'FontSize', 18, 'Interpreter', 'latex');
    ylabel('Y (km)', 'FontSize', 18, 'Interpreter', 'latex');
    zlabel('Z (100 m)', 'FontSize', 18, 'Interpreter', 'latex');
    
    % 设置图例
    legendEntries = {};
    legendHandles = [];

    if ~isempty(hStart)
        legendHandles(end+1) = hStart(1);
        legendEntries{end+1} = 'Start point';
    end
    if ~isempty(hEnd)
        legendHandles(end+1) = hEnd(1);
        legendEntries{end+1} = 'Task point';
    end
    if ~isempty(hCylinders)
        legendHandles(end+1) = hCylinders(1);
        legendEntries{end+1} = 'Hazardous areas';
    end
    if ~isempty(hPaths)
        for i = 1:length(hPaths)
            legendHandles(end+1) = hPaths(i);
            legendEntries{end+1} = sprintf('Path %d', i);
        end
    end

    legend(legendHandles, legendEntries, 'Location', 'northeastoutside', 'FontSize', 16);

    hold off;
end