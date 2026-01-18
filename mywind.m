%跑net.slx时，先跑这个
clear; clc; close all;

t = (1:30)'; 
y_orig = [14.7; 14.8; 12.1; 15.3; 15.5; 14.5; 14.4; 15.1; 15.5; 15; ...
          14.8; 11.5; 12.8; 13; 14.6; 11.7; 14.1; 12.6; 12.4; 10.8; ...
          11.6; 9.9; 11.6; 13.3; 9.3; 10.9; 9.3; 8.6; 8.9; 11.3];

y_light  = y_orig * 0.6 + 3 + randn(30,1)*0.4; 
y_normal = y_orig; 
y_strong = y_orig * 1.0 + 5 + randn(30,1)*1.0; 

%核心参数
calc_stats = @(v) [mean(v), std(v), std(v)/mean(v)];
stats_L = calc_stats(y_light);
stats_N = calc_stats(y_normal);
stats_S = calc_stats(y_strong);


group_names = {'微风', '正常风', '大风'};

cat_groups = categorical(group_names, group_names, 'Ordinal', true);


figure('Color', 'w', 'Position', [100, 100, 1000, 650]);

subplot(2, 1, 1);
plot(t, y_light, 'g-o', 'LineWidth', 1.5, 'DisplayName', '微风'); hold on;
plot(t, y_normal, 'b-s', 'LineWidth', 1.5, 'DisplayName', '正常风');
plot(t, y_strong, 'r-^', 'LineWidth', 1.5, 'DisplayName', '大风');
grid on; ylabel('风速 (m/s)'); title('三种等级风速时间序列对比');
legend('Location', 'northeastoutside');


subplot(2, 2, 3);
bar(cat_groups, [stats_L(1), stats_N(1), stats_S(1)], 0.6, 'FaceColor', '#0072BD');
ylabel('平均风速 (m/s)'); title('平均水平对比');

subplot(2, 2, 4);
bar(cat_groups, [stats_L(3), stats_N(3), stats_S(3)], 0.6, 'FaceColor', '#D95319');
ylabel('湍流强度 (TI)'); title('波动剧烈程度对比');

fprintf('\n--- 核心参数统计 ---\n');
T = table([stats_L(1);stats_N(1);stats_S(1)], [stats_L(3);stats_N(3);stats_S(3)], ...
    'RowNames', group_names, 'VariableNames', {'平均风速_Mean', '湍流强度_TI'});
disp(T);

% y=[t,y_light];
% y=[t,y_normal];
% y=[t,y_strong];

y1=[t,y_light];
y2=[t,y_normal];
y3=[t,y_strong];
y=y1;