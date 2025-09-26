function [xx, yy, zz] = sp(xs, x, xt, ys, y, yt, zs, z, zt, model)
    XS = [xs; x(:); xt];
    YS = [ys; y(:); yt];
    k = numel(XS);
    TS = linspace(0, 1, k);
    tt = linspace(0, 1, 1000);
    xx = spline(TS, XS, tt);
    yy = spline(TS, YS, tt);
    ztemp = abs(spline(TS, [0; z; 0], tt));
    xx = min(max(xx, model.boundary(1,1)), model.boundary(1,2));
    yy = min(max(yy, model.boundary(2,1)), model.boundary(2,2));
    zz_min = interp2(model.x_data, model.y_data, model.z_data, ...
                     xx(2:end-1), yy(2:end-1), 'linear');
    zz_mid = zz_min.*(ztemp(2:end-1)+1);
    zz = [zs, zz_mid, zt];
    zz = min(max(zz, model.boundary(3,1)), model.boundary(3,2));
end
