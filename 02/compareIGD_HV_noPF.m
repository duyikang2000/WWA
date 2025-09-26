function compareIGD_HV_noPF(varargin)
% compareIGD_HV_noPF - 同一归一化参考点下比较 IGD 和 HV
% 输入：每个算法的非支配前沿矩阵，每行一个解，每列一个目标
num_alg = nargin;
fronts = varargin;
names = cell(1,num_alg);
for i = 1:num_alg
    names{i} = sprintf('Algorithm %d', i);
end

% ---- 保证每行一个解 ----
for i = 1:num_alg
    f = fronts{i};
    if size(f,1) < size(f,2)
        fronts{i} = f';
    end
end

% ---- 合并所有解，归一化 ----
all_fronts = vertcat(fronts{:});
min_vals = min(all_fronts, [], 1);
max_vals = max(all_fronts, [], 1);
range_vals = max_vals - min_vals;

% 归一化各算法解
for i = 1:num_alg
    fronts{i} = (fronts{i} - min_vals) ./ range_vals;
end
all_fronts_norm = (all_fronts - min_vals) ./ range_vals;

% ---- IGD 参考集 ----
ref_set = Nondominated(all_fronts_norm);

% ---- 计算 IGD ----
igd_vals = zeros(1, num_alg);
for i = 1:num_alg
    igd_vals(i) = IGD_rows(fronts{i}, ref_set);
end

% ---- HV 参考点 ----
ref_point = max(all_fronts_norm, [], 1) + 0.1;  % 归一化后稍大一点

hv_vals = zeros(1, num_alg);
for i = 1:num_alg
    hv_vals(i) = Hypervolume2D(fronts{i}, ref_point);
end

% ---- 输出结果 ----
fprintf('\n=== IGD (越小越好) ===\n');
for i = 1:num_alg
    fprintf('  %s: %.4f\n', names{i}, igd_vals(i));
end

fprintf('\n=== HV (越大越好) ===\n');
for i = 1:num_alg
    fprintf('  %s: %.4f\n', names{i}, hv_vals(i));
end

% ---- 相对提升率 ----
[~, worst_igd] = max(igd_vals);
igd_gain = (igd_vals(worst_igd) - igd_vals) ./ igd_vals(worst_igd) * 100;

[~, worst_hv] = min(hv_vals);
hv_gain = (hv_vals - hv_vals(worst_hv)) ./ hv_vals(worst_hv) * 100;

fprintf('\nIGD 相对提升率 (以最差算法 %s 为基准): %s %%\n', names{worst_igd}, num2str(igd_gain,'%.2f '));
fprintf('HV  相对提升率 (以最差算法 %s 为基准): %s %%\n', names{worst_hv}, num2str(hv_gain,'%.2f '));
end

%% ========== IGD 计算 ========== 
function val = IGD_rows(F, R)
    d = zeros(size(R,1),1);
    for j = 1:size(R,1)
        d(j) = min(sqrt(sum((F - R(j,:)).^2, 2)));
    end
    val = mean(d);
end

%% ========== Hypervolume 2D ========== 
function hv = Hypervolume2D(front, ref_point)
    front = unique(front,'rows');
    front = Nondominated(front);
    front = sortrows(front,1); 
    hv = 0;
    prev_f1 = ref_point(1);
    for i = size(front,1):-1:1
        dx = prev_f1 - front(i,1);
        dy = ref_point(2) - front(i,2);
        hv = hv + dx*dy;
        prev_f1 = front(i,1);
    end
end

%% ========== 非支配前沿 ========== 
function nd_set = Nondominated(P)
    n = size(P,1);
    is_dominated = false(n,1);
    for i = 1:n
        for j = 1:n
            if all(P(j,:) <= P(i,:)) && any(P(j,:) < P(i,:))
                is_dominated(i) = true;
                break;
            end
        end
    end
    nd_set = P(~is_dominated,:);
end
