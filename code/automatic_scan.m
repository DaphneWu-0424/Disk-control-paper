clc; clear;

% 模型
G1 = tf([5000], [1 1000]);      % 电机线圈模型
G2 = zpk([], [0 -20], 1);       % 负载模型 1/(s(s+20))

% 参数范围
Ka_list = [60 80 100 120];
K1_list = [0 0.02 0.05 0.08];

% 保存结果
result = [];

for i = 1:length(Ka_list)
    for j = 1:length(K1_list)
        Ka = Ka_list(i);
        K1 = K1_list(j);

        % 闭环系统
        H1 = tf([K1 1], 1);     % H1(s)=1+K1*s
        sys = feedback(Ka * series(G1, G2), H1);

        % 性能指标
        info = stepinfo(sys);
        y_final = dcgain(sys);
        ess = abs(1 - y_final);

        % 保存
        result = [result;
            Ka, K1, info.RiseTime, info.SettlingTime, info.Overshoot, ess];
    end
end

% 显示结果
disp('    Ka       K1      RiseTime    SettlingTime    Overshoot    Ess');
disp(result);

% 转成表格
ResultTable = array2table(result, ...
    'VariableNames', {'Ka','K1','RiseTime','SettlingTime','Overshoot','Ess'});

disp(ResultTable);

% 可选：保存为 csv
writetable(ResultTable, 'example320_scan_result.csv');