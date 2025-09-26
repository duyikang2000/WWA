function R = UF8_draft(N)
    a = linspace(0,pi/2,10)';
    R = {cos(a)*cos(a'),cos(a)*sin(a'),sin(a)*ones(size(a'))};
end
