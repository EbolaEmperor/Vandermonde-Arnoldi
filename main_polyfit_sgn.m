f = @(x) sign(x);
n = 100;

grid = (0 : 499) / 499 * (2/3);
x = [grid-1, grid+1/3];
f_val = f(x);

M = 10000;
s = -1.1 : 1/M : 1.1;

h = figure;
set(h, "Position", [100, 100, 1200, 500]);

subplot(1, 2, 1);
coef = polyfit(x, f_val, n);
y = polyval(coef, s);
plot(s, y, 'LineWidth', 1.5);
ylim([-2, 2]);

grid1 = -1 : 1/M : -1/3;
y = polyval(coef, grid1);
err1 = max(abs(y + 1));

grid2 = 1/3 : 1/M : 1;
y = polyval(coef, grid2);
err2 = max(abs(y - 1));

err_V = max([err1, err2])

subplot(1, 2, 2);
[d, H] = polyfitA(x, f_val, n);
y = polyvalA(d, H, s);
plot(s, y, 'LineWidth', 1.5);
ylim([-2, 2]);

grid1 = -1 : 1/M : -1/3;
y = polyvalA(d, H, grid1);
err1 = max(abs(y + 1));

grid2 = 1/3 : 1/M : 1;
y = polyvalA(d, H, grid2);
err2 = max(abs(y - 1));

err_VA = max([err1, err2])