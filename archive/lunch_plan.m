function lunch_plan(total_budget)
    lunch_prices = 8:20; % 午饭价格范围
    drink_prices = [0, 2, 3, 4, 5:12]; % 饮品价格范围
    
    num_days = 31; % 一个月的天数
    lunch_plan = zeros(1, num_days); % 用来存储每天的午饭价格
    drink_plan = zeros(1, num_days); % 用来存储每天的饮品价格
    
    remaining_budget = total_budget; % 剩余的预算
    
    % 生成午饭吃饭的规划
    for day = 1:num_days
        valid_prices = lunch_prices(lunch_prices <= remaining_budget);
        lunch_price = valid_prices(randi(length(valid_prices)));
        lunch_plan(day) = lunch_price;
        remaining_budget = remaining_budget - lunch_price;
    end
    
    % 生成饮品喝的规划
    for day = 1:num_days
        valid_prices = drink_prices(drink_prices <= remaining_budget);
        drink_price = valid_prices(randi(length(valid_prices)));
        drink_plan(day) = drink_price;
        remaining_budget = remaining_budget - drink_price;
    end
    
    % 输出午饭和饮品的规划
    disp('午饭规划：')
    disp(lunch_plan)
    disp('饮品规划：')
    disp(drink_plan)
    
    % 输出剩余的钱
    disp('剩余的预算：')
    disp(remaining_budget)
end