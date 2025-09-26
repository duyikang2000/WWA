function R = DTLZ6_pareto(N)
    R = [0:1/(N-1):1;1:-1/(N-1):0]';
    R = R./repmat(sqrt(sum(R.^2,2)),1,size(R,2));
    R = [R(:,ones(1,3-2)),R];
    R = R./sqrt(2).^repmat([3-2,3-2:-1:0],size(R,1),1);
end
