function R = DTLZ7_pareto(N)
    interval     = [0,0.251412,0.631627,0.859401];
    median       = (interval(2)-interval(1))/(interval(4)-interval(3)+interval(2)-interval(1));
    %X            = UniformPoint(N,3-1,'grid');
    X            = UniformPoint(N,3-1);
    X(X<=median) = X(X<=median)*(interval(2)-interval(1))/median+interval(1);
    X(X>median)  = (X(X>median)-median)*(interval(4)-interval(3))/(1-median)+interval(3);
    R            = [X,2*(3-sum(X/2.*(1+sin(3*pi.*X)),2))];
end
