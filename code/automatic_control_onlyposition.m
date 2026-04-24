clc; clear; close all;

Ka = 100;   % 你可以改成 10、80、100 等做测试

% 模型
G1 = tf([5000], [1 1000]);      % 电机线圈模型
G2 = zpk([], [0 -20], 1);       % 负载模型 1/(s(s+20))

% 只有位置反馈：反馈通道 H(s)=1
G = series(G1, G2);
sys = feedback(Ka * G, 1);

% 扰动端闭环传递函数
sysn = -feedback(G2, Ka * G1);

t = 0:0.001:1;

% 输入响应
figure(1);
step(sys, t); 
grid on;
title(['例3-19 单位阶跃输入响应（只有位置反馈）, Ka=', num2str(Ka)]);
xlabel('时间/s');
ylabel('输出');

% 扰动响应
figure(2);
step(sysn, t); 
grid on;
title(['例3-19 单位阶跃扰动响应（只有位置反馈）, Ka=', num2str(Ka)]);
xlabel('时间/s');
ylabel('输出');

% 性能指标
info_sys = stepinfo(sys);
disp('========== 例3-19 输入响应性能指标 ==========');
disp(info_sys);

y_final = dcgain(sys);
ess = abs(1 - y_final);
fprintf('稳态值 = %.6f\n', y_final);
fprintf('稳态误差 ess = %.6e\n', ess);

[y2, t2] = step(sysn, t);
fprintf('扰动响应最小值 = %.6e\n', min(y2));

disp('闭环极点：');
disp(pole(sys));