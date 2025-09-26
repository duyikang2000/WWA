function R = DTLZ2_draft(N)
    a = linspace(0,pi/2,10)';
    R = {sin(a)*cos(a'),sin(a)*sin(a'),cos(a)*ones(size(a'))};
end
