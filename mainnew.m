%main
budget=input('请输入你的午饭吃喝总预算：');
daynum=input('请输入要规划的天数（每天一顿午饭）：');
lunch_Data={'米饭加三素','米饭一荤一素','老碗面','茄汁炸蛋手工面','馄饨','羊汤烩面' ...%8元区，1-6
'茄汁酥肉手工面','茄汁刀削面','鸡蛋火腿炒面','羊汤泡馍','素锡纸包饭','炸酱老碗面' ...%9元区，7-12
'米饭一荤二素','茄汁炸蛋刀削面','鸡蛋肉炒面','羊肉泡馍','肉锡纸包饭','肉丝老碗面' ...%10元区，13-18
'米饭鸭腿一素','茄汁酥肉炸蛋手工面','馋嘴鱼丸','鸡排酱汁饭','黑椒肉锡纸包饭','333g自选菜' ...11元区,19-24
'新疆大盘鸡','黄焖鸡米饭','炒鸡泡馍','口水鸡米饭','羊肉烩面','牛肉酱汁饭' ...%12元区,25-30
'米饭鸭腿一荤','茄汁酥肉炸蛋豆腐刀削面','茶香鸡','半只鸭肉饭','馋嘴鱼丸加蛋菜','400g自选菜' ...%13元区
'米饭二荤二素','扣碗菜','馋嘴鱼丸加蛋菜面','433g麻辣烫/麻辣拌','麻辣香锅若干','自选菜若干' ...%14元区
'米饭鸭腿一荤一素','馋嘴牛柳','酸菜鱼','500g/麻辣烫/麻辣拌','麻辣香锅若干','自选菜若干' ...%15元区,43-48
'500g自选菜','麻辣拌或麻辣烫若干','馋嘴鱼','麻辣香锅若干','旋转小火锅若干' ...%16元区，49-53
'自选菜若干','麻辣拌或麻辣烫若干','馋嘴肥牛','麻辣香锅若干','旋转小火锅若干'};%17-20元区，54-58
drink_Data={'免费的玉米糁','免费的小米粥','免费的紫菜蛋花汤','免费的番茄鸡蛋汤','主食够了不喝吧' ...%0元区,1-5
'某宝矿泉水','某某小镇果味水','农夫三拳' ...%2元区6-8
'红茶','绿茶','可乐','茉莉花茶','某（xue)碧','枫(fen)达','百岁珊','果汁' ...%3元区，9-16
'1L红茶','1L绿茶','750ml可乐','1L茉莉花茶','750ml某（xue)碧','某萨姆奶茶','1L果汁','柠檬水' ...%4元区，17-24
'鲜榨西瓜汁','某（mai）动','小某(ming)同学','鲜榨橙汁','山楂果茶','水煮雪梨汁' ...%5元区,25-30
'珍珠奶茶','基础双水果果茶','炒酸奶小份' ...%6元区,31-33
'双份小料奶茶','基础双水果果茶单份小料','炒酸奶小份加小料' ...%7元区，34-36
'三份小料奶茶','各种茶味+奶茶','炒酸奶若干','大杯珍珠奶茶','大杯果茶','2L瓶装饮料' ...%8元区,37-42
'各种奶茶','各种果茶','炒酸奶若干','酸奶果茶' ...%9元区,43-46
'杨枝甘露','各种奶茶','各种果茶','炒酸奶若干','酸奶果味奶昔' ...%10元区,47-51
'各种奶茶','各种果茶','炒酸奶若干','酸奶奶昔'};%11-12元区,52-55
yorn=0;
while ~yorn
lunch_plan=newgenerate_lunch_plan(budget,daynum);
[h,l]=size(lunch_plan);
disp('午饭和饮品规划如下：');
for i=1:h
    dayplan=lunch_plan(i,:);
    if dayplan(1)==8
        lunch=lunch_Data(ceil(6*rand));
    elseif dayplan(1)==9
        lunch=lunch_Data(randi([7,12],1));
    elseif dayplan(1)==10
        lunch=lunch_Data(randi([13,18],1));
    elseif dayplan(1)==11
        lunch=lunch_Data(randi([19,24],1));
    elseif dayplan(1)==12
        lunch=lunch_Data(randi([25,30],1));
    elseif dayplan(1)==13
        lunch=lunch_Data(randi([31,36],1));
    elseif dayplan(1)==14
        lunch=lunch_Data(randi([37,42],1));
    elseif dayplan(1)==15
        lunch=lunch_Data(randi([43,48],1));
    elseif dayplan(1)==16
        lunch=lunch_Data(randi([49,53],1));
    else
        lunch=lunch_Data(randi([54,58],1));
    end
    if dayplan(2)==0
        drink=drink_Data(ceil(5*rand));
    elseif dayplan(2)==2
        drink=drink_Data(randi([6,8],1));
    elseif dayplan(2)==3
        drink=drink_Data(randi([9,16],1));
    elseif dayplan(2)==4
        drink=drink_Data(randi([17,24],1));
    elseif dayplan(2)==5
        drink=drink_Data(randi([25,30],1));
    elseif dayplan(2)==6
        drink=drink_Data(randi([31,33],1));
    elseif dayplan(2)==7
        drink=drink_Data(randi([34,36],1));
    elseif dayplan(2)==8
        drink=drink_Data(randi([37,42],1));
    elseif dayplan(2)==9
        drink=drink_Data(randi([43,46],1));
    elseif dayplan(2)==10
        drink=drink_Data(randi([47,51],1));
    else
        drink=drink_Data(randi([52,55],1));
    end
    fprintf('第%d天午餐如下：\n',i);
    fprintf('%d元的',dayplan(1))
    disp(lunch)
    fprintf('%d元的',dayplan(2))
    disp(drink)
end
yorn=input('你喜欢这样的规划吗（若不喜欢则输入0则为你重新规划）：');
end