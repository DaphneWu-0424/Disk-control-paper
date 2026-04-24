clc; clear;

Ka = 100;
K1 = 0.05;

G1 = tf([5000], [1 1000]);
G2 = zpk([], [0 -20], 1);

% 3-19：只有位置反馈
sys_319 = feedback(Ka * series(G1, G2), 1);

% 3-20：位置反馈 + 速度反馈
H1 = tf([K1 1], 1);
sys_320 = feedback(Ka * series(G1, G2), H1);

% 输入响应性能
info_319 = stepinfo(sys_319);
info_320 = stepinfo(sys_320);

% 稳态误差
ess_319 = abs(1 - dcgain(sys_319));
ess_320 = abs(1 - dcgain(sys_320));

% 表格
ResultCompare = table( ...
    [info_319.RiseTime; info_320.RiseTime], ...
    [info_319.SettlingTime; info_320.SettlingTime], ...
    [info_319.Overshoot; info_320.Overshoot], ...
    [ess_319; ess_320], ...
    'VariableNames', {'RiseTime','SettlingTime','Overshoot','Ess'}, ...
    'RowNames', {'OnlyPositionFeedback_319','PositionVelocityFeedback_320'});

disp(ResultCompare);