function PopObj = DTLZ3(D,PopDec)
    PopDec = PopDec';
    g      = 100*(D-3+1+sum((PopDec(:,3:end)-0.5).^2-cos(20.*pi.*(PopDec(:,3:end)-0.5)),2));
    PopObj = repmat(1+g,1,3).*fliplr(cumprod([ones(size(PopDec,1),1),cos(PopDec(:,1:3-1)*pi/2)],2)).*[ones(size(PopDec,1),1),sin(PopDec(:,3-1:-1:1)*pi/2)];
    PopObj = PopObj';
end
