function R = ZDT6_draft(N)
    minf1  = 0.280775;
    R(:,1) = linspace(minf1,1,N)';
    R(:,2) = 1 - R(:,1).^2;
end
