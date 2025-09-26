 function PopObj=ZDT3(PopDec)
    PopDec = PopDec';
    PopObj(1,:) = PopDec(:,1);
    g = 1 + 9*mean(PopDec(:,2:end),2);
    h = 1 - (PopObj(1,:)./g).^0.5 - PopObj(1,:)./g.*sin(10*pi*PopObj(1,:));
    PopObj(2,:) = g.*h;
end