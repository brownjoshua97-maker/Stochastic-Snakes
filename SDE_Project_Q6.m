clear; clc; close all;
seed = 20;
T = 40; 
dt = 0.01; 
N = T/dt; 
t = 0:dt:T;

f = @(X) X - X.^3;
g = @(X,c) c*X;

X0    = 1;                    
cvals = [1.5, 1, 0.5, 0.1];

rng(seed);
dW = sqrt(dt)*randn(1,N);      % same Brownian path for every c

figure;
for i = 1:4
    c = cvals(i);
    X = zeros(1,N+1);  X(1) = X0;
    for j = 1:N
        X(j+1) = X(j) + f(X(j))*dt + g(X(j),c)*dW(j);
    end
    plot(t, X, 'LineWidth', 3, 'DisplayName', ['c = ',num2str(c)]), hold on;
end
xlabel("Time, t");
ylabel("X(t)");
legend("Location", "north", "NumColumns", 1);
grid on;
set(gca,'FontSize', 22);
hold off;

filename = 'cX_differentc.png';
saveas(gcf, filename);
