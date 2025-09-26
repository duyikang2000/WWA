 
%% UF10
% x and y are columnwise, the imput x must be inside the search space and
% it could be a matrix
function PopObj = UF10(D,X)
    X = X';
    J1 = 4 : 3 : D;
    J2 = 5 : 3 : D;
    J3 = 3 : 3 : D;
    Y  = X - 2*repmat(X(:,2),1,D).*sin(2*pi*repmat(X(:,1),1,D)+repmat(1:D,size(X,1),1)*pi/D);
    Y  = 4*Y.^2 - cos(8*pi*Y) + 1;
    PopObj(1,:) = cos(0.5*X(:,1)*pi).*cos(0.5*X(:,2)*pi) + 2*mean(Y(:,J1),2);
    PopObj(2,:) = cos(0.5*X(:,1)*pi).*sin(0.5*X(:,2)*pi) + 2*mean(Y(:,J2),2);
    PopObj(3,:) = sin(0.5*X(:,1)*pi)                     + 2*mean(Y(:,J3),2);
end