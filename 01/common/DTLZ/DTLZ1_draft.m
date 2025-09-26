function R = DTLZ1_draft(N)
    a = linspace(0,1,10)';
    R = {a*a'/2,a*(1-a')/2,(1-a)*ones(size(a'))/2};
end
