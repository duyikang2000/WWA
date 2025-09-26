function PopObj = DTLZ7(D,PopDec)
    PopDec = PopDec';
    PopObj = zeros(size(PopDec,1),3);
    g      = 1+9*mean(PopDec(:,3:end),2);
    PopObj(:,1:3-1) = PopDec(:,1:3-1);
    PopObj(:,3)     = (1+g).*(3-sum(PopObj(:,1:3-1)./(1+repmat(g,1,3-1)).*(1+sin(3*pi.*PopObj(:,1:3-1))),2));
    PopObj = PopObj';
end