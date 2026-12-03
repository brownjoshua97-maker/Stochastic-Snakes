randn('state',100)
T = 1; N = 500; dt = T/N;
% set the state of randn
dW = sqrt(dt)*randn(1,N); % increments
W = cumsum(dW);
% cumulative sum
theta = 5; c = 1;k
 
plot([0:dt:T],[0,W],'r-')
% plot W against t
xlabel('t','FontSize',16)
ylabel('W(t)','FontSize',16,'Rotation',0)