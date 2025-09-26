function ang = Deflectionangle(Q1, Q2, Q3)
    % 计算两个向量
    A = Q2 - Q1;
    B = Q3 - Q2;

    % 计算模长
    normA = norm(A);
    normB = norm(B);

    % 判断是否有效
    if normA < 1e-8 || normB < 1e-8
        ang = 1e3;  % 或者 ang = NaN，如果你想明确标记异常
        return;
    end

    % 计算夹角（并限制在合法范围）
    cos_theta = dot(A, B) / (normA * normB);
    cos_theta = min(max(cos_theta, -1), 1);  % 防止数值误差导致 acos 出错
    ang = acos(cos_theta);
end
