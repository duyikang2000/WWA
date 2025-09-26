function X = distance(X,SearchAgents)
    [~, indices] = sort([X.obj]);
    X = X(indices);
    for i = 1:SearchAgents
        if i == 1
            X(i).distance = 0;
        else
            X(i).distance = abs(X(i).obj - X(i-1).obj)/abs(X(i).obj);
        end
    end
end
