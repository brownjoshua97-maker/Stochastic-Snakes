t_span = linspace(0,7, 100);
f = @(t,X) X - X.^3;
X0s = [2, 1, 0.01, 0, -0.01, -1, -2];

for i=1:7
    X0 = X0s(i);
    [t,X] = ode45(f, t_span, X0);
    plot(t, X, 'LineWidth', 3, 'DisplayName',['X(0) = ',num2str(X0)]), hold on;
end


xlabel("Time, t");
ylabel("X(t)");
title("Solutions for g(X)=0, for different initial conditions");
legend("Location", "northeast",  "NumColumns", 4);
grid on;
set(gca,'FontSize', 22);
hold off;
