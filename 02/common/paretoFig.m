function paretoFig(wwX,nsX,moX,IIIX,MORIMX)

    ww_ranks = find([wwX.rank] == 1);
    ns_ranks = find([nsX.rank] == 1);
    mo_front = [moX.Cost];
    iii_front = [IIIX.Cost];

    ww_front = reshape([wwX(ww_ranks).obj], [], length(ww_ranks))';
    ns_front = reshape([nsX(ns_ranks).obj], [], length(ns_ranks))';
    mo_front = reshape(mo_front, [], length(moX))';
    iii_front = reshape(iii_front, [], length(IIIX))';
    ri_front = MORIMX';

    colors = [ ...
        0.0000 0.4470 0.7410;
        0.8500 0.3250 0.0980;
        0.9290 0.6940 0.1250;
        0.4940 0.1840 0.5560;
        0.4660 0.6740 0.1880];
    markerstyles = {'o', 's', 'd', '^', 'v'};  
    markersize = 8; 
    markeredgewidth = 1.5; 

    figure('Color', 'w', 'Position', [100, 100, 800, 600]);
    hold on; grid on; box on;

    distThresh = 500;
    plotAndLabel(ww_front, markerstyles{1}, colors(1,:), 'WWA', distThresh);
    plotAndLabel(ns_front, markerstyles{2}, colors(2,:), 'NSGA-II', distThresh);
    plotAndLabel(mo_front, markerstyles{3}, colors(3,:), 'MOPSO', distThresh);
    plotAndLabel(iii_front, markerstyles{4}, colors(4,:), 'NSGA-III', distThresh);
    plotAndLabel(ri_front, markerstyles{5}, colors(5,:), 'MORIME', distThresh);
    xlabel('$f_1$', 'FontSize', 28, 'Interpreter', 'latex');
    ylabel('$f_2$', 'FontSize', 28, 'Interpreter', 'latex');

    hLegend = legend('Location', 'northeast', 'FontSize', 16, 'Interpreter', 'latex');
    set(hLegend, 'Box', 'off', 'Color', 'none');
    set(gca, 'FontName', 'Times New Roman', 'FontSize', 16, 'LineWidth', 1);
    axis tight;
    compareIGD_HV_noPF(ww_front, ns_front, mo_front, iii_front, ri_front);
end

function plotAndLabel(front, marker, color, name, distThresh)
    plot(front(:,1), front(:,2), marker, ...
        'MarkerEdgeColor','k','MarkerFaceColor',color, ...
        'MarkerSize',8,'LineWidth',1.5,'DisplayName',name);
    front_unique = unique(front,'rows');
    selected = true(size(front_unique,1),1);
    for i = 1:size(front_unique,1)
        if ~selected(i)
            continue;
        end
        d = sqrt((front_unique(i+1:end,1)-front_unique(i,1)).^2 + ...
                 (front_unique(i+1:end,2)-front_unique(i,2)).^2);
        idx = find(d < distThresh);
        if ~isempty(idx)
            selected(idx+i) = false;
        end
    end
    sparsePoints = front_unique(selected,:);
    
    if name == "NSGA-II"
        text(sparsePoints(:,1)-12, sparsePoints(:,2)-0.01, ...
        arrayfun(@(x,y) sprintf('(%0.2f,%0.2f)',x,y), sparsePoints(:,1), sparsePoints(:,2), 'UniformOutput', false), ...
        'FontSize',10,'Color',color,'Interpreter','none');
    else
        text(sparsePoints(:,1)+0.01, sparsePoints(:,2)+0.01, ...
        arrayfun(@(x,y) sprintf('(%0.2f,%0.2f)',x,y), sparsePoints(:,1), sparsePoints(:,2), 'UniformOutput', false), ...
        'FontSize',10,'Color',color,'Interpreter','none');
    end
end