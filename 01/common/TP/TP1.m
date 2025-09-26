function PopObj = TP1(PopDec)
    PopDec = PopDec';
    PopObj(1,:) = PopDec(:,1);
    g = mean(PopDec(:,2:end),2);
    h = -((PopObj(:,1)-0.6).^3-0.4^3)/(0.6^3+0.4^3);
    s = 1./(PopDec(:,1)+0.2);
    PopObj(2,:) = h + g.*s;
end