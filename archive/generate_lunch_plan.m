function lunch_plan = generate_lunch_plan(budget,daynum)
    m = 8 * daynum;
    % 检查预算是否小于每天八元最低预算
    if budget < m
        fprintf('预算必须大于等于%f元，请重新输入。',m);
    end

    % 中午饭价格范围
    lunch_prices = 8:20;
    num_lunch_prices = length(lunch_prices);

    % 饮品价格范围
    drink_prices = [0, 2, 3, 4, 5:12];
    num_drink_prices = length(drink_prices);

    % 生成每天的午饭和饮品规划
    lunch_plan = zeros(31, 2);
    remaining_budget = budget;

    for i = 1:31
        % 随机选择午饭和饮品价格
        lunch_price = lunch_prices(randi(num_lunch_prices));
        drink_price = drink_prices(randi(num_drink_prices));

        % 如果剩余预算不足以支付午饭，则选择最低价的午饭
        if remaining_budget < 8
            lunch_price = 8;
        end

        % 如果剩余预算不足以支付饮品，则选择不喝饮品
        if remaining_budget - lunch_price < 0
            drink_price = 0;
        end

        % 更新每天的午饭和饮品规划
        lunch_plan(i, 1) = lunch_price;
        lunch_plan(i, 2) = drink_price;

        % 更新剩余预算
        remaining_budget = remaining_budget - lunch_price - drink_price;

        % 如果剩余预算小于8元，则设置午饭价格为8元
        if remaining_budget < 8
            remaining_budget = remaining_budget + 8;
        end
    end

    % 输出午饭和饮品规划
    disp('每天午饭和饮品规划：');
    disp(lunch_plan);

    % 输出剩余预算
    disp(['剩余预算：', num2str(remaining_budget), '元。']);
end
