function plot_front(PF,name)
%ªÊ÷∆pareto«∞—ÿ
figure;
plot(PF(1,:),PF(2,:),'r*');
xlabel('f1');
ylabel('f2');
title(name);
grid on;