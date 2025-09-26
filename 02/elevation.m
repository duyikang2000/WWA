% clc;
% clear;
% close all;
% 
% %% 加载子目录
% addpath('common\');
% addpath('compare\WWA\');
% addpath('compare\NSGAII\');
% addpath('compare\MOPSO\');
% 
% %% 加载数据
% wwX = load('./WWA.mat').wwX;
% nsX = load('./NSGAII.mat').nsX;
% moX = load('./MOPSO.mat').moX;
% IIIX = load('./NSGAIII.mat').IIIX;
% MORIMX = load('./MORIME.mat').MORIMX;
% Mor_sol = load('./MORIME_sol.mat').Mor_sol;
% 
% %% 辅助函数：统一提取目标函数矩阵
% get_obj_matrix = @(S) reshape([S.obj], 2, []).';
% 
% % 提取 rank = 1 的解
% ww_rank1 = wwX([wwX.rank] == 1);
% ns_rank1 = nsX([nsX.rank] == 1);
% 
% try
%     ww_obj = get_obj_matrix(ww_rank1);  % [n x 2]
%     ns_obj = get_obj_matrix(ns_rank1);
%     MORIMX = MORIMX';
% 
% 
% catch
%     error('请确认 wwX/nsX 中 obj 字段为 [1x2] 或 [2x1] 向量。');
% end
% 
% % 提取 MOPSO 的目标值
% if isstruct(moX)
%     if isfield(moX, 'obj')
%         mo_obj = reshape([moX.obj], 2, []).';
%         n3_obj = reshape([IIIX.obj], 2, []).';
%     elseif isfield(moX, 'Cost')
%         mo_obj = reshape([moX.Cost], 2, []).';
%         n3_obj = reshape([IIIX.Cost], 2, []).';
%     else
%         error('MOPSO 数据中缺少 obj 或 Cost 字段。');
%     end
% else
%     mo_obj = moX;  % 万一是直接的矩阵
% end
% 
% %% 设置比较精度
% tol = 50;
% 
% % 初始化提升记录
% improvement_f2_vs_ns = [];
% improvement_f2_vs_mo = [];
% 
% improvement_f1_vs_ns = [];
% improvement_f1_vs_mo = [];
% 
% %% 比较1：当 f1 相同时，比较 f2（越小越好）
% for i = 1:size(ww_obj, 1)
%     ww_f1 = ww_obj(i, 1);
%     ww_f2 = ww_obj(i, 2);
% 
%     % 找 ns 中 f1 接近的解
%     idx_ns = abs(ns_obj(:,1) - ww_f1) < tol;
%     if any(idx_ns)
%         avg_ns_f2 = mean(ns_obj(idx_ns, 2));
%         imp = (avg_ns_f2 - ww_f2) / avg_ns_f2;
%         improvement_f2_vs_ns(end+1) = imp;
%     end
% 
%     % 找 mo 中 f1 接近的解
%     idx_mo = abs(mo_obj(:,1) - ww_f1) < tol;
%     if any(idx_mo)
%         avg_mo_f2 = mean(mo_obj(idx_mo, 2));
%         imp = (avg_mo_f2 - ww_f2) / avg_mo_f2;
%         improvement_f2_vs_mo(end+1) = imp;
%     end
% end
% 
% %% 比较2：当 f2 相同时，比较 f1（越小越好）
% for i = 1:size(ww_obj, 1)
%     ww_f2 = ww_obj(i, 2);
%     ww_f1 = ww_obj(i, 1);
% 
%     % 找 ns 中 f2 接近的解
%     idx_ns = abs(ns_obj(:,2) - ww_f2) < tol;
%     if any(idx_ns)
%         avg_ns_f1 = mean(ns_obj(idx_ns, 1));
%         imp = (avg_ns_f1 - ww_f1) / avg_ns_f1;
%         improvement_f1_vs_ns(end+1) = imp;
%     end
% 
%     % 找 mo 中 f2 接近的解
%     idx_mo = abs(mo_obj(:,2) - ww_f2) < tol;
%     if any(idx_mo)
%         avg_mo_f1 = mean(mo_obj(idx_mo, 1));
%         imp = (avg_mo_f1 - ww_f1) / avg_mo_f1;
%         improvement_f1_vs_mo(end+1) = imp;
%     end
% end
% 
% %% 输出结果（百分数表示）
% fprintf('=========== 结果 ===========\n');
% fprintf('当 f1 相同时 f2 提升:\n');
% if ~isempty(improvement_f2_vs_ns)
%     fprintf('  相对于 NSGAII: %.2f%%\n', mean(improvement_f2_vs_ns)*100);
% else
%     fprintf('  相对于 NSGAII: 无匹配解\n');
% end
% 
% if ~isempty(improvement_f2_vs_mo)
%     fprintf('  相对于 MOPSO:  %.2f%%\n', mean(improvement_f2_vs_mo)*100);
% else
%     fprintf('  相对于 MOPSO:  无匹配解\n');
% end
% 
% fprintf('当 f2 相同时 f1 提升:\n');
% if ~isempty(improvement_f1_vs_ns)
%     fprintf('  相对于 NSGAII: %.2f%%\n', mean(improvement_f1_vs_ns)*100);
% else
%     fprintf('  相对于 NSGAII: 无匹配解\n');
% end
% 
% if ~isempty(improvement_f1_vs_mo)
%     fprintf('  相对于 MOPSO:  %.2f%%\n', mean(improvement_f1_vs_mo)*100);
% else
%     fprintf('  相对于 MOPSO:  无匹配解\n');
% end




















clc;
clear;
close all;

%% 加载子目录
addpath('common\');
addpath('compare\WWA\');
addpath('compare\NSGAII\');
addpath('compare\MOPSO\');

%% 加载数据
wwX = load('./WWA.mat').wwX;
nsX = load('./NSGAII.mat').nsX;
moX = load('./MOPSO.mat').moX;
IIIX = load('./NSGAIII.mat').IIIX;
MORIMX = load('./MORIME.mat').MORIMX;
Mor_sol = load('./MORIME_sol.mat').Mor_sol;

%% 辅助函数：统一提取目标函数矩阵
get_obj_matrix = @(S) reshape([S.obj], [], 2);

% 提取 rank = 1 的解（假设非支配解）
ww_rank1 = wwX([wwX.rank] == 1);
ns_rank1 = nsX([nsX.rank] == 1);

try
    ww_obj = get_obj_matrix(ww_rank1);  % [n x 2]
    ns_obj = get_obj_matrix(ns_rank1);
catch
    error('请确认 wwX/nsX 中 obj 字段为 [1x2] 或 [2x1] 向量。');
end

% 提取其他算法的目标函数值
mo_obj = reshape([moX.Cost], 2, [])';
n3_obj = reshape([IIIX.Cost], 2, [])';
mor_obj = MORIMX';

%% 设置比较精度
tol = 50;

% 初始化提升记录
improvement_f2_vs_ns = [];
improvement_f2_vs_mo = [];
improvement_f2_vs_n3 = [];
improvement_f2_vs_mor = [];

improvement_f1_vs_ns = [];
improvement_f1_vs_mo = [];
improvement_f1_vs_n3 = [];
improvement_f1_vs_mor = [];

%% 比较1：当 f1 相同时，比较 f2（越小越好）
for i = 1:size(ww_obj, 1)
    ww_f1 = ww_obj(i, 1);
    ww_f2 = ww_obj(i, 2);

    % NSGAII
    idx_ns = abs(ns_obj(:,1) - ww_f1) < tol;
    if any(idx_ns)
        avg_ns_f2 = mean(ns_obj(idx_ns, 2));
        imp = (avg_ns_f2 - ww_f2) / avg_ns_f2;
        improvement_f2_vs_ns(end+1) = imp;
    end

    % MOPSO
    idx_mo = abs(mo_obj(:,1) - ww_f1) < tol;
    if any(idx_mo)
        avg_mo_f2 = mean(mo_obj(idx_mo, 2));
        imp = (avg_mo_f2 - ww_f2) / avg_mo_f2;
        improvement_f2_vs_mo(end+1) = imp;
    end

    % NSGAIII
    idx_n3 = abs(n3_obj(:,1) - ww_f1) < tol;
    if any(idx_n3)
        avg_n3_f2 = mean(n3_obj(idx_n3, 2));
        imp = (avg_n3_f2 - ww_f2) / avg_n3_f2;
        improvement_f2_vs_n3(end+1) = imp;
    end

    % MORIME
    idx_mor = abs(mor_obj(:,1) - ww_f1) < tol;
    if any(idx_mor)
        avg_mor_f2 = mean(mor_obj(idx_mor, 2));
        imp = (avg_mor_f2 - ww_f2) / avg_mor_f2;
        improvement_f2_vs_mor(end+1) = imp;
    end
end

%% 比较2：当 f2 相同时，比较 f1（越小越好）
for i = 1:size(ww_obj, 1)
    ww_f2 = ww_obj(i, 2);
    ww_f1 = ww_obj(i, 1);

    % NSGAII
    idx_ns = abs(ns_obj(:,2) - ww_f2) < tol;
    if any(idx_ns)
        avg_ns_f1 = mean(ns_obj(idx_ns, 1));
        imp = (avg_ns_f1 - ww_f1) / avg_ns_f1;
        improvement_f1_vs_ns(end+1) = imp;
    end

    % MOPSO
    idx_mo = abs(mo_obj(:,2) - ww_f2) < tol;
    if any(idx_mo)
        avg_mo_f1 = mean(mo_obj(idx_mo, 1));
        imp = (avg_mo_f1 - ww_f1) / avg_mo_f1;
        improvement_f1_vs_mo(end+1) = imp;
    end

    % NSGAIII
    idx_n3 = abs(n3_obj(:,2) - ww_f2) < tol;
    if any(idx_n3)
        avg_n3_f1 = mean(n3_obj(idx_n3, 1));
        imp = (avg_n3_f1 - ww_f1) / avg_n3_f1;
        improvement_f1_vs_n3(end+1) = imp;
    end

    % MORIME
    idx_mor = abs(mor_obj(:,2) - ww_f2) < tol;
    if any(idx_mor)
        avg_mor_f1 = mean(mor_obj(idx_mor, 1));
        imp = (avg_mor_f1 - ww_f1) / avg_mor_f1;
        improvement_f1_vs_mor(end+1) = imp;
    end
end

%% 输出结果（百分数表示）
fprintf('=========== 结果 ===========\n');
fprintf('当 f1 相同时 f2 提升:\n');
if ~isempty(improvement_f2_vs_ns)
    fprintf('  相对于 NSGAII:  %.2f%%\n', max(improvement_f2_vs_ns)*100);
else
    fprintf('  相对于 NSGAII:  Inf\n');
end

if ~isempty(improvement_f2_vs_mo)
    fprintf('  相对于 MOPSO:   %.2f%%\n', max(improvement_f2_vs_mo)*100);
else
    fprintf('  相对于 MOPSO:   Inf\n');
end

if ~isempty(improvement_f2_vs_n3)
    fprintf('  相对于 NSGAIII: %.2f%%\n', max(improvement_f2_vs_n3)*100);
else
    fprintf('  相对于 NSGAIII: Inf\n');
end

if ~isempty(improvement_f2_vs_mor)
    fprintf('  相对于 MORIME:  %.2f%%\n', max(improvement_f2_vs_mor)*100);
else
    fprintf('  相对于 MORIME:  Inf\n');
end

fprintf('当 f2 相同时 f1 提升:\n');
if ~isempty(improvement_f1_vs_ns)
    fprintf('  相对于 NSGAII:  %.2f%%\n', max(improvement_f1_vs_ns)*100);
else
    fprintf('  相对于 NSGAII:  Inf\n');
end

if ~isempty(improvement_f1_vs_mo)
    fprintf('  相对于 MOPSO:   %.2f%%\n', max(improvement_f1_vs_mo)*100);
else
    fprintf('  相对于 MOPSO:   Inf\n');
end

if ~isempty(improvement_f1_vs_n3)
    fprintf('  相对于 NSGAIII: %.2f%%\n', max(improvement_f1_vs_n3)*100);
else
    fprintf('  相对于 NSGAIII: Inf\n');
end

if ~isempty(improvement_f1_vs_mor)
    fprintf('  相对于 MORIME:  %.2f%%\n', max(improvement_f1_vs_mor)*100);
else
    fprintf('  相对于 MORIME:  Inf\n');
end
