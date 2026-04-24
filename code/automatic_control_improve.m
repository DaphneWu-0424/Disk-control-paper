function automatic_control_improve
    clc; close all;

    % 创建界面
    fig = figure('Name','例3-20 参数实时调整','Position',[200 100 1000 600]);

    % 坐标轴1：输入响应
    ax1 = subplot(2,2,1,'Parent',fig);
    title(ax1,'单位阶跃输入响应');
    grid(ax1,'on');

    % 坐标轴2：扰动响应
    ax2 = subplot(2,2,2,'Parent',fig);
    title(ax2,'单位阶跃扰动响应');
    grid(ax2,'on');

    % 文本框显示性能指标
    txt = uicontrol('Style','text',...
        'Position',[650 80 300 180],...
        'FontSize',11,...
        'HorizontalAlignment','left');

    % Ka 滑块
    uicontrol('Style','text','Position',[80 40 80 20],'String','Ka');
    sliderKa = uicontrol('Style','slider',...
        'Min',20,'Max',200,'Value',100,...
        'Position',[160 40 250 20],...
        'Callback',@updatePlot);

    txtKa = uicontrol('Style','text',...
        'Position',[420 40 60 20],...
        'String','100');

    % K1 滑块
    uicontrol('Style','text','Position',[80 10 80 20],'String','K1');
    sliderK1 = uicontrol('Style','slider',...
        'Min',0,'Max',0.2,'Value',0.05,...
        'Position',[160 10 250 20],...
        'Callback',@updatePlot);

    txtK1 = uicontrol('Style','text',...
        'Position',[420 10 60 20],...
        'String','0.05');

    % 初始绘图
    updatePlot();

    function updatePlot(~,~)
        Ka = get(sliderKa,'Value');
        K1 = get(sliderK1,'Value');

        set(txtKa,'String',sprintf('%.2f',Ka));
        set(txtK1,'String',sprintf('%.3f',K1));

        % 模型
        G1 = tf([5000],[1 1000]);
        G2 = zpk([], [0 -20], 1);
        H1 = tf([K1 1],1);   % H1(s)=1+K1*s

        G = series(G1,G2);
        sys = feedback(Ka*G, H1);

        Gn = series(Ka*G1, H1);
        sysn = -feedback(G2, Gn);

        t = 0:0.001:1;

        % 输入响应
        cla(ax1);
        [y1,t1] = step(sys,t);
        plot(ax1,t1,y1,'LineWidth',1.5);
        title(ax1,['输入响应  Ka=',num2str(Ka,'%.2f'),', K1=',num2str(K1,'%.3f')]);
        xlabel(ax1,'时间/s'); ylabel(ax1,'输出');
        grid(ax1,'on');

        % 扰动响应
        cla(ax2);
        [y2,t2] = step(sysn,t);
        plot(ax2,t2,y2,'LineWidth',1.5);
        title(ax2,'扰动响应');
        xlabel(ax2,'时间/s'); ylabel(ax2,'输出');
        grid(ax2,'on');

        % 性能指标
        info = stepinfo(sys);
        y_final = dcgain(sys);
        ess = abs(1 - y_final);
        disturb_min = min(y2);

        str = sprintf([ ...
            '性能指标:\n' ...
            'RiseTime: %.4f s\n' ...
            'SettlingTime: %.4f s\n' ...
            'Overshoot: %.2f %%\n' ...
            'Peak: %.4f\n' ...
            'PeakTime: %.4f s\n' ...
            '稳态值: %.4f\n' ...
            '稳态误差 ess: %.6f\n' ...
            '扰动最小值: %.6e\n'], ...
            info.RiseTime, info.SettlingTime, info.Overshoot, ...
            info.Peak, info.PeakTime, y_final, ess, disturb_min);

        set(txt,'String',str);
    end
end