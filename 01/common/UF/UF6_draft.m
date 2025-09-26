function R = UF6_draft(N)
    R(:,1) = linspace(0,1,100)';
    R(:,2) = 1 - R(:,1);
    R(R(:,1)>0 & R(:,1)<1/4 | R(:,1)>1/2 & R(:,1)<3/4,:) = nan;
end
