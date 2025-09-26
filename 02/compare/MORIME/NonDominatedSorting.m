function [fronts, maxFront] = NonDominatedSorting(F)
    % F is now of size 2 × N (2 objectives, N individuals)

    N = size(F, 2);  % number of individuals
    [S, n, frontNumbers] = deal(cell(N, 1));
    [rank, distances] = deal(zeros(N, 1));
    front = 1;
    maxFront = 0;

    % Calculate domination
    for i = 1:N
        S{i} = [];
        n{i} = 0;
        for j = 1:N
            if dominates(F(:, i), F(:, j))
                S{i} = [S{i}, j];
            elseif dominates(F(:, j), F(:, i))
                n{i} = n{i} + 1;
            end
        end
        if n{i} == 0
            rank(i) = 1;
            if isempty(frontNumbers{front})
                frontNumbers{front} = i;
            else
                frontNumbers{front} = [frontNumbers{front}, i];
            end
        end
    end

    % Assign fronts
    while ~isempty(frontNumbers{front})
        Q = [];
        for i = frontNumbers{front}
            for j = S{i}
                n{j} = n{j} - 1;
                if n{j} == 0
                    rank(j) = front + 1;
                    Q = [Q, j];
                end
            end
        end
        front = front + 1;
        frontNumbers{front} = Q;
    end
    maxFront = front - 1;

    % Organize fronts
    fronts = cell(maxFront, 1);
    for i = 1:maxFront
        fronts{i} = frontNumbers{i};
    end
end
