%Code based on the D. J. Higham. An Algorithmic Introduction to Numerical Simulation of Stochastic 
% Differential Equations. SIAM Review, 43(3):525–546, Jan. 2001.
% page 533, listing 5

N = 2^12;
T = 40;
dt = T/N;  
t = 0:dt:T;

f = @(X) X - X.^3;

rng(20);
dW = sqrt(dt)*randn(1,N);

c_values = [1.5, 1, 0.5, 0.1];
g = @(X, c) c*X;

X_0 = 1;

figure;
hold on;
for j = 1:length(c_values)
    c = c_values(j);
    X_sol = zeros(1,N+1);
    X_sol(1) = X_0;

    for i = 1:N
        X_sol(i+1) = X_sol(i) + f(X_sol(i))*dt + g(X_sol(i),c)*dW(i);
    end

    plot(t,X_sol, "LineWidth",1.5);
end

xlabel('Time, t');
ylabel('X(t)');
legend('c = 1.5','c = 1','c = 0.5', 'c = 0.1', 'Location','best');
set(gca, 'FontSize', 22)
grid on;
hold off;
