function R = DTLZ7_draft(N)
    [x,y]  = meshgrid(linspace(0,1,20));
    z      = 2*(3-x/2.*(1+sin(3*pi*x))-y/2.*(1+sin(3*pi*y)));
    nd     = reshape(NDSort([x(:),y(:),z(:)],1)==1,size(z));
    z(~nd) = nan;
    R      = {x,y,z};
end
