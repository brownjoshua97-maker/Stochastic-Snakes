randn('state',100)              % fix the seed (modern MATLAB: rng(100))

%%%%%%%%%%%% Parameters - change these %%%%%%%%%%%%
theta = 1;                      % mean-reversion rate
c     = 0.5;                    % noise level
Xzero = 0;                      % initial value (start away from 0 to see decay)
T = 200; N = 2000; dt = T/N;     % theta*dt = 0.01, well inside dt < 2/theta



dW = sqrt(dt)*randn(1,N);       % increments ~ N(0,dt)
W  = cumsum(dW);                % discretized Brownian path W(1),...,W(N)

%%%%%%%%%%%% EM for f = -theta*X, g = c %%%%%%%%%%%%
a = 1 - theta*dt;
n = 1:N;
X = a.^n .* (Xzero + c*cumsum(a.^(-n) .* dW));                    % mean-square estimate over time


%%%%%%%%%%%% f = 0 case: dX = c dW %%%%%%%%%%%%
% EM is exact here: X(t) = Xzero + c*W(t)
Xf0 = Xzero + c*W;

%%%%%%%%%%%% Plot %%%%%%%%%%%%
t  = 0:dt:T;
sd = c/sqrt(2*theta);           % stationary std of the exact OU process

plot(t,[Xzero,X],'b-','Linewidth',1.5), hold on
plot(t,Xzero*exp(-theta*t),'m-.','Linewidth',1.5)        % E[X(t)] for OU
plot([0,T],[2*sd,2*sd],'k:',[0,T],[-2*sd,-2*sd],'k:')    % +/- 2 stationary std
hold off
legend('EM, f = -\theta X','E[X(t)] = X_0 e^{-\theta t}', ...
    '\pm 2 stationary std','Location','best')
xlabel('t','FontSize',12), ylabel('X','FontSize',12)
title(sprintf('\\theta = %g, c = %g, \\Delta t = %g',theta,c,dt),'FontSize',14)