clc; clear; close all;

G1 = tf([5000], [1 1000]);
G2 = zpk([], [0 -20], 1);

Ka = 100;                       % 固定放大器增益
K1_list = [0 0.02 0.05 0.08];
t = 0:0.001:1;

figure; hold on; grid on;

for i = 1:length(K1_list)
    K1 = K1_list(i);
    H1 = tf([K1 1], 1);
    sys = feedback(Ka * series(G1, G2), H1);
    [y, t1] = step(sys, t);
    plot(t1, y, 'LineWidth', 1.5);
end

legend('K1=0','K1=0.02','K1=0.05','K1=0.08');
title('固定 Ka=100 时，不同 K1 的输入响应');
xlabel('时间/s');
ylabel('输出');