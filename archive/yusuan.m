% 输入预算金额
budget = input('请输入一个月中午吃喝想要花费的钱（248及以上）：');
% 确保输入预算金额不低于248
while budget < 248
    budget = input('请重新输入一个月中午吃喝想要花费的钱（248及以上）：');
end
% 生成每天中午饭和饮品的金额方案
lunch_prices = [8:20];
drink_prices = [0, 2, 3, 4, 5:12];
lunch_plan = [];
drink_plan = [];
remaining_budget = budget;
for i = 1:31
    % 随机选择一种午饭价格
    lunch_price = datasample(lunch_prices, 1);
    % 计算剩余金额
    remaining_budget = budget - sum(lunch_plan) - sum(drink_plan);
    % 确保剩余金额不低于8元（保证每天至少有8元午饭）
    if remaining_budget < 8
        remaining_budget = 0;
    end
    % 随机选择一种饮品价格
    drink_price = datasample(drink_prices, 1);
    % 判断剩余金额是否足够支付饮品
    if remaining_budget < drink_price
        drink_price = remaining_budget;
    end
    % 将当天的饭菜和饮品金额添加到方案中
    lunch_plan = [lunch_plan, lunch_price];
    drink_plan = [drink_plan, drink_price];
end
% 输出每天的饭菜和饮品金额方案
for i = 1:31
    fprintf('第%d天：午饭 %d 元，饮品 %d 元\n', i, lunch_plan(i), drink_plan(i));
end
% 计算剩余金额
remaining_budget = budget - sum(lunch_plan) - sum(drink_plan);
% 输出剩余金额
fprintf('余钱：%d 元\n', remaining_budget);
