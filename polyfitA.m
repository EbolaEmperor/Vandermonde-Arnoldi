function [d,H] = polyfitA(x,f,n)
    x = x(:); f = f(:);
    m = length(x);
    Q = zeros(length(f),n+1);
    Q(:,1) = 1;
    H = zeros(n+1,n);
    for k = 1:n
        q = x.*Q(:,k);
        for j = 1:k
            H(j,k) = Q(:,j)'*q/m;
            q = q - H(j,k)*Q(:,j);
        end
        H(k+1,k) = norm(q)/sqrt(m);
        Q(:,k+1) = q/H(k+1,k);
    end
    d = Q\f;
end