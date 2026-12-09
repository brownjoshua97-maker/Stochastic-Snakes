clear; clc; close all;
rng(123)    % Ensures plot is the same every time code is ran to allow a fair comparison of the drift term

% Initial settings:
dt = 0.01;            %timesteps
T = 40;               %final time - chosen in order to allow the observation of the      long-term behaviour

N = 4000; 

% Parameters:
theta = 1.0;
c = 0.5;
X0 = 2.0;

% Pre-allocate:
t = linspace(0, T, N+1);
X_ou = zeros(1, N+1);
X_ou(1) = X0;
X_pure = zeros(1, N+1);
X_pure(1) = X0;
X_zero = zeros(1, N+1);

% Euler-Maruyama:
for n = 1:N
    xi = randn;
    X_ou(n+1) = X_ou(n) - theta*X_ou(n)*dt + c*sqrt(dt)*xi;
    X_pure(n+1) = X_pure(n) + c*sqrt(dt)*xi;
end

plot(t, X_ou, 'LineWidth', 3, 'DisplayName',['f(X) = -\theta X']), hold on;
plot(t, X_pure, 'LineWidth', 3, 'DisplayName',['f(X) =',num2str(0)]);
plot(t, X_zero, 'LineWidth', 3, 'DisplayName',['X(t) =',num2str(0)]);

xlabel('Time, t');
ylabel('X(t)');
title('Numerical Solutions for f(X) = -\theta X and f(X) = 0');
legend('Location', 'Best', 'NumColumns', 3);
grid on;
set(gca,'FontSize', 22);
hold off;

filename = 'negtheta_vs_zero_larget_v2.pdf';
saveas(gcf, filename);



