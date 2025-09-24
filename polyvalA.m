function y = polyvalA(d,H,s)
    M = length(s);
    n = size(H,2);
    W = zeros(M, n+1);
    W(:,1) = 1;
    s = s(:);
    for k = 1:n
        w = s.*W(:,k);
        for j = 1:k
            w = w - H(j,k)*W(:,j);
        end
        W(:,k+1) = w/H(k+1,k);
    end
    y = W*d;
end