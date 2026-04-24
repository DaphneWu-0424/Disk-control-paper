clc; clear; close all;

G1 = tf([5000], [1 1000]);
G2 = zpk([], [0 -20], 1);

K1 = 0.05;                      % 固定速度反馈
Ka_list = [60 80 100 120];
t = 0:0.001:1;

figure; hold on; grid on;

for i = 1:length(Ka_list)
    Ka = Ka_list(i);
    H1 = tf([K1 1], 1);
    sys = feedback(Ka * series(G1, G2), H1);
    [y, t1] = step(sys, t);
    plot(t1, y, 'LineWidth', 1.5);
end

legend('Ka=60','Ka=80','Ka=100','Ka=120');
title('固定 K1=0.05 时，不同 Ka 的输入响应');
xlabel('时间/s');
ylabel('输出');