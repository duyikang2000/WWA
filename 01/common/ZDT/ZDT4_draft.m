function R = ZDT4_draft(N)
    R(:,1) = linspace(0,1,N)';
    R(:,2) = 1 - R(:,1).^0.5;
end
