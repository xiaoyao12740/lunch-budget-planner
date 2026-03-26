function lunch_plan=newgenerate_lunch_plan(budget,daynum)
lowprices=8*daynum;
    if budget<lowprices
        disp(['预算必须大于等于',lowprices,'元，请重新输入。']);
        budget=input('请输入你的午饭吃喝总预算：');
    end
    lunch_prices=8:20;
    num_lunch_prices=length(lunch_prices);
    drink_prices=[0,2,3,4,5:12];
    num_drink_prices=length(drink_prices);
    lunch_plan=zeros(daynum,2);
    remaining_budget=budget;
    rationality=0;
    while ~rationality
    for i=1:daynum
        while true
            lunch_price=lunch_prices(randi(num_lunch_prices));
            drink_price=drink_prices(randi(num_drink_prices));
            if remaining_budget<8
                lunch_price=8;
            end
            if remaining_budget-lunch_price<0
                drink_price=0;
            end
            lunch_plan(i,1)=lunch_price;
            lunch_plan(i,2)=drink_price;
            remaining_budget=remaining_budget-lunch_price-drink_price;
            if remaining_budget>=0
                break;
            else
                remaining_budget=remaining_budget+lunch_price+drink_price;
            end
        end
        if remaining_budget<8
            remaining_budget=remaining_budget+8;
        end
    end
    lunch_plan=lunch_plan(randperm(daynum),:);
    Remaining_budget=budget-sum(lunch_plan(:));
    if Remaining_budget<0
        rationality=0;
    else
        rationality=1;
    end
    end
    disp(['共计消费：',num2str(sum(lunch_plan(:))),'元。']);
    disp(['剩余预算：',num2str(Remaining_budget),'元。']);
end