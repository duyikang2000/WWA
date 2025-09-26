function Score = calculate_IGD(P,Q)
    Distance = min(pdist2(Q,P),[],2); 
    Score    = mean(Distance);
    
end