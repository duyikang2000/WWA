function PopObj = DTLZ4(D,PopDec)
    PopDec = PopDec';
    PopDec(:,1:3-1) = PopDec(:,1:3-1).^100;
    g      = sum((PopDec(:,3:end)-0.5).^2,2);
    PopObj = repmat(1+g,1,3).*fliplr(cumprod([ones(size(g,1),1),cos(PopDec(:,1:3-1)*pi/2)],2)).*[ones(size(g,1),1),sin(PopDec(:,3-1:-1:1)*pi/2)];
    PopObj = PopObj';
end
