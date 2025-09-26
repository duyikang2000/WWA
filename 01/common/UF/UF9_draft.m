function R = UF9_draft(N)
    a = linspace(0,1,20)';
    x = a*a';
    y = a*(1-a');
    z = (1-a)*ones(size(a'));
    z(x>(1-z)/4 & x<(1-z)*3/4) = nan;
    R = {x,y,z};
end
