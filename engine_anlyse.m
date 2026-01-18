
t = out.ScopeData1.time;
rotor_speed = out.ScopeData1.signals(1).values; % 转子角速度 wr (pu)
active_p    = out.ScopeData1.signals(2).values; % 有功功率 P (pu)
reactive_q  = out.ScopeData1.signals(3).values; % 无功功率 Q (pu)
voltage_3ph = out.ScopeData1.signals(4).values; % 三相电压 (pu)



apparent_s = sqrt(active_p.^2 + reactive_q.^2); 
pf = abs(active_p) ./ apparent_s;

pf(apparent_s == 0) = 1; 


avg_pf = mean(pf);


figure('Color', 'w', 'Name', '风机并网仿真特性分析');


subplot(3, 1, 1);
plot(t, active_p, 'LineWidth', 1.5, 'Color', '#0072BD');
hold on;
plot(t, reactive_q, 'LineWidth', 1.5, 'Color', '#D95319');
ylabel('功率 (pu)'); title('有功/无功功率对比'); 
legend('有功 P', '无功 Q'); grid on;


subplot(3, 1, 2);
plot(t, pf, 'LineWidth', 1.5, 'Color', '#77AC30');
hold on;

line([t(1) t(end)], [avg_pf avg_pf], 'Color', 'r', 'LineStyle', '--', 'LineWidth', 1.2);
ylabel('Power Factor'); title('实时功率因数 (PF)');
grid on; ylim([0 1.1]); 

text(t(end)*0.7, avg_pf + 0.05, ['平均 PF = ', num2str(avg_pf, '%.3f')], 'Color', 'r', 'FontWeight', 'bold');


subplot(3, 1, 3);
plot(t, voltage_3ph, 'LineWidth', 1.5, 'Color', '#7E2F8E');
ylabel('V (pu)'); title('三相电压'); 
xlabel('时间 (s)'); grid on;