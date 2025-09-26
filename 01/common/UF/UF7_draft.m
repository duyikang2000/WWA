function R = UF7_draft(N)
    R(:,1) = linspace(0,1,N)';
    R(:,2) = 1 - R(:,1);
end
