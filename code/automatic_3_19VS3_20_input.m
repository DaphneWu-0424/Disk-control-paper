clc; clear; close all;

Ka = 100;
K1 = 0.05;

G1 = tf([5000], [1 1000]);
G2 = zpk([], [0 -20], 1);

% 3-19：只有位置反馈
sys_319 = feedback(Ka * series(G1, G2), 1);

% 3-20：位置反馈 + 速度反馈
H1 = tf([K1 1], 1);   % H(s)=1+K1*s
sys_320 = feedback(Ka * series(G1, G2), H1);

t = 0:0.001:1;

figure;
hold on; grid on;
[y1, t1] = step(sys_319, t);
[y2, t2] = step(sys_320, t);

plot(t1, y1, 'LineWidth', 1.5);
plot(t2, y2, 'LineWidth', 1.5);

legend('例3-19：只有位置反馈', '例3-20：位置+速度反馈');
title(['3-19 与 3-20 输入响应对比  (Ka=', num2str(Ka), ', K1=', num2str(K1), ')']);
xlabel('时间/s');
ylabel('输出');