function model = get_model()
    
    %% 模型基本参数 
    model.need_point = 10;
    model.control_point = 2;
    model.uav_point = 2;
    model.x_data = load('./data/x.mat').x;
    model.y_data = load('./data/y.mat').y;
    model.z_data = load('./data/z.mat').z;

    model.x_grid = model.x_data(1,:);
    model.y_grid = model.y_data(:,1);

    start_Idx = [7,6];
    %% 供应点
    model.start = zeros(1,3);
    for j = 1:2 
        model.start(1,j) = start_Idx(1,j);
    end
    model.start(1,3) = interp2(model.x_data, model.y_data, model.z_data, model.start(1,1), model.start(1,2), 'linear');

    %% 需求点
    end_Idx = [0.5,9.5;
               1.5,2.5;
               2.2,1.5;
               3,3.5;
               4.5,4.5;
               5.5,6.5;
               6.2,3.5;
               7.5,2.5;
               8.2,7.5;
               9.5,2.5;];
    % end_Idx = [0.5,9.5;
    %            8.5,9.5;
    %              3.2,1.5;
    %              6,3.5];
    model.end = zeros(model.need_point,3);
    for i = 1:model.need_point
        for j = 1:2 
            model.end(i,j) = end_Idx(i,j);
        end
        model.end(i,3) = interp2(model.x_data, model.y_data, model.z_data, model.end(i,1), model.end(i,2), 'linear');
    end

    %% 边界
    model.boundary = zeros(3,2);
    model.boundary(1,:) = [min(model.x_data(:)), max(model.x_data(:))];
    model.boundary(2,:) = [min(model.y_data(:)), max(model.y_data(:))];
    model.boundary(3,1) = min(model.z_data(:));
    model.boundary(3,2) = model.boundary(3,1)+(1+ 0.1)*(max(model.z_data(:))-model.boundary(3,1));

    %% 风险区域设计
    model.risk_data = zeros(size(model.x_data));  % 初始化风险矩阵
    [X, Y] = meshgrid(model.x_grid, model.y_grid);

    %% 设置险区域
    model.center = [4,4,1.5,0.2;%(x坐标，y坐标，半径)
                    2,2,1,0.4;
                    8,8,0.5,0.8;
                    2,8,1.5,0.8;
                    8,2,0.5,0.8;];

    D = sqrt((X - model.center(1,1)).^2 + (Y - model.center(1,2)).^2);
    model.risk_data(D <= model.center(1,3)) = model.center(1,4);
    D = sqrt((X - model.center(2,1)).^2 + (Y - model.center(2,2)).^2);
    model.risk_data(D <= model.center(2,3)) = model.center(2,4);
    D = sqrt((X - model.center(3,1)).^2 + (Y - model.center(3,2)).^2);
    model.risk_data(D <= model.center(3,3)) = model.center(3,4);
    D = sqrt((X - model.center(4,1)).^2 + (Y - model.center(4,2)).^2);
    model.risk_data(D <= model.center(4,3)) = model.center(4,4);
    D = sqrt((X - model.center(5,1)).^2 + (Y - model.center(5,2)).^2);
    model.risk_data(D <= model.center(5,3)) = model.center(5,4);
    

end
