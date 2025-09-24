function c = polyfit(x,f,n)
    A = x(:) .^ (0:n);
    cond_A = cond(A)
    c = A \ f(:);
end