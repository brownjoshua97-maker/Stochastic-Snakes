%Code based on the Higham Paper, page 533, listing 5

N = 2^12;
T = 40;
dt = T/N;  
t = 0:dt:T;

f = @(X) X - X.^3;

rng(20);
dW = sqrt(dt)*randn(1,N);

c = 0.5;
X0_values = [-2, -0.5, 0, 0.5, 2];

figure;
hold on;

for j = 1:length(X0_values)
    X_sol = zeros(1,N+1);
    X_sol(1) = X0_values(j);

    for i = 1:N
        X_sol(i+1) = X_sol(i) + f(X_sol(i))*dt + c*dW(i);
    end

    plot(t,X_sol,"LineWidth",1.5);
end

xlabel('Time, t');
ylabel('X(t)');
title('Solutions for g(X)=0.5, for different initial conditions');
legend('X(0) = -2','X(0) = -0.5','X(0) = 0','X(0) = 0.5','X(0) = 2', 'Location','best');
set(gca, 'FontSize', 22)
grid on;
hold off;


c_values = [1.5, 1, 0.5, 0.1];
X_0 = 1;

figure;
hold on;
for j = 1:length(c_values)
    c = c_values(j);
    X_sol = zeros(1,N+1);
    X_sol(1) = X_0;

    for i = 1:N
        X_sol(i+1) = X_sol(i) + f(X_sol(i))*dt + c*dW(i);
    end

    plot(t,X_sol, "LineWidth",1.5);
end

xlabel('Time, t');
ylabel('X(t)');
title('Solutions for g(X)=c for different values of c');
legend('c = 1.5','c = 1','c = 0.5', 'c = 0.1', 'Location','best');
set(gca, 'FontSize', 22)
grid on;
hold off;




c = 0.5;      
X_0 = 0;  
N = 2^16;
T = 550;
dt = T/N;
t = 0:dt:T;

seeds = [20, 21, 22, 23];

figure;
hold on;

for j = 1:length(seeds)
    rng(seeds(j));              
    dW = sqrt(dt)*randn(1,N);   

    X_sol = zeros(1,N+1);
    X_sol(1) = X_0;

    for i = 1:N
        X_sol(i+1) = X_sol(i) + (X_sol(i)-X_sol(i)^3)*dt + c*dW(i);
    end

    plot(t,X_sol,'LineWidth',1.5);

end

xlabel('Time, t');
ylabel('X(t)');
title('Solutions for g(X)=0.5, for different random seeds');
legend('Seed 20','Seed 21','Seed 22','Seed 23', 'Location','best');
set(gca, 'FontSize', 22)
ylim([-3.5,3.5])
xlim([500,550])
grid on;
hold off;
