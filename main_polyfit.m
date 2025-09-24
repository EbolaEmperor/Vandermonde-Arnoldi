f = @(x) 1 ./ (1 + 25 * x.*x);
n = 700;
grid = (0 : n) / n;
% Chebyshev knots
x = cos(pi * grid);
f_val = f(x);

M = 1000;
bigGrid = (0 : M) / M;
s = bigGrid * 2 - 1;

h = figure;
set(h, "Position", [100, 100, 1200, 500]);

subplot(1, 2, 1);
coef = polyfit(x, f_val, n);
y = polyval(coef, s);
plot(s, y, 'LineWidth', 1.5);
% hold on
% scatter(x, f_val, 10, 'filled');

subplot(1, 2, 2);
[d, H] = polyfitA(x, f_val, n);
y = polyvalA(d, H, s);
plot(s, y, 'LineWidth', 1.5);
% hold on
% scatter(x, f_val, 10, 'filled');