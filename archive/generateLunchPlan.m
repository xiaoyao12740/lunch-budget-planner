function lunchPlan = generateLunchPlan(desiredBudget)
    % 午饭价格范围
    lunchPrices = 8:20;
    
    % 饮品价格范围
    drinkPrices = 0:12;
    
    % 生成所有可能的午饭和饮品组合
    [lunch, drink] = ndgrid(lunchPrices, drinkPrices);
    
    % 计算总花费
    totalCost = lunch + drink;
    
    % 找到最接近用户输入金额的方案
    [~, index] = min(abs(totalCost - desiredBudget));
    
    % 提取对应的午饭和饮品组合
    selectedLunch = lunch(index);
    selectedDrink = drink(index);
    
    % 计算剩余钱数
    remainingBudget = desiredBudget - (selectedLunch + selectedDrink);
    
    % 生成每天的午饭和饮品方案
    lunchPlan = struct('Day', 1:31, 'Lunch', selectedLunch, 'Drink', selectedDrink);
    
    % 输出结果
    disp('Generated Lunch Plan:');
    disp(lunchPlan);
    disp(['Remaining Budget: ', num2str(remainingBudget)]);
end