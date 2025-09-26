function PopObj = UF9(D,X)
    X = X';
    J1 = 4 : 3 : D;
    J2 = 5 : 3 : D;
    J3 = 3 : 3 : D;
    Y  = X - 2*repmat(X(:,2),1,D).*sin(2*pi*repmat(X(:,1),1,D)+repmat(1:D,size(X,1),1)*pi/D);
    PopObj(1,:) = 0.5*(max(0,1.1*(1-4*(2*X(:,1)-1).^2))+2*X(:,1)).*X(:,2)   + 2*mean(Y(:,J1).^2,2);
    PopObj(2,:) = 0.5*(max(0,1.1*(1-4*(2*X(:,1)-1).^2))-2*X(:,1)+2).*X(:,2) + 2*mean(Y(:,J2).^2,2);
    PopObj(3,:) = 1-X(:,2)                                                  + 2*mean(Y(:,J3).^2,2);
end