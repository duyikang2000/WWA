function Positions = initialization(SearchAgents_no, dim, ub, lb)
    ub_new = ub;
    lb_new = lb;

    % If each variable has a different lb and ub
    Positions = zeros(dim,SearchAgents_no);
    for i = 1:dim
        ub_i = ub_new(i);
        lb_i = lb_new(i);
        Positions(i,:) = rand(SearchAgents_no, 1) .* (ub_i - lb_i) + lb_i;
    end

    % Removed the transpose to ensure correct dimensions
end
