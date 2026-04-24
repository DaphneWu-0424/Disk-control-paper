clc; clear; close all;

Ka = 100;
K1 = 0.05;

G1 = tf([5000], [1 1000]);      % 电机线圈模型
G2 = zpk([], [0 -20], 1);       % 负载模型 1/(s(s+20))
H1 = tf([K1 1], 1);             % 反馈通道 H1(s)=1+K1*s

% 输入端闭环传递函数
G = series(G1, G2);
sys = feedback(Ka * G, H1);

% 扰动端闭环传递函数
Gn = series(Ka * G1, H1);
sysn = -feedback(G2, Gn);

t = 0:0.001:1;

figure(1);
step(sys, t); grid on;
title('例3-20 单位阶跃输入响应');

figure(2);
step(sysn, t); grid on;
title('例3-20 单位阶跃扰动响应');

info_sys = stepinfo(sys);
disp('输入响应性能指标：');
disp(info_sys);

y_final = dcgain(sys);
ess = abs(1 - y_final);
fprintf('稳态值 = %.6f\n', y_final);
fprintf('稳态误差 = %.6f\n', ess);

[y2, t2] = step(sysn, t);
fprintf('扰动响应最小值 = %.6e\n', min(y2));

disp('闭环极点：');
disp(pole(sys));

