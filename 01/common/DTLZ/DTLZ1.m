function PopObj = DTLZ1(D,PopDec)
    PopDec = PopDec';
    g      = 100*(D-3+1+sum((PopDec(:,3:end)-0.5).^2-cos(20.*pi.*(PopDec(:,3:end)-0.5)),2));
    PopObj = 0.5*repmat(1+g,1,3).*fliplr(cumprod([ones(size(PopDec,1),1),PopDec(:,1:3-1)],2)).*[ones(size(PopDec,1),1),1-PopDec(:,3-1:-1:1)];
    PopObj = PopObj';
end
