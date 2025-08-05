function DA = UpdateDA(DA,New,MaxSize,p)
% Update DA

%------------------------------- Copyright --------------------------------
% Copyright (c) 2022 BIMK Group. You are free to use the PlatEMO for
% research purposes. All publications which use this platform or any code
% in the platform should acknowledge the use of "PlatEMO" and reference "Ye
% Tian, Ran Cheng, Xingyi Zhang, and Yaochu Jin, PlatEMO: A MATLAB platform
% for evolutionary multi-objective optimization [educational forum], IEEE
% Computational Intelligence Magazine, 2017, 12(4): 73-87".
%--------------------------------------------------------------------------

    %% Find the non-dominated solutions
    DA = [DA,New];
    ND = NDSort(DA.objs,1);
    DA = DA(ND==1);
    N  = length(DA);
    if N <= MaxSize
        return;
    end
    
    %% Select the extreme solutions first 选择每个目标的最大最小值的解
    Choose = false(1,N);
    [~,Extreme1] = min(DA.objs,[],1); %返回每列目标函数值的最小值，~ 表示忽略最小值的值，只获取索引。
    [~,Extreme2] = max(DA.objs,[],1); %找到每个目标函数的最大值的解在解集中的索引 Extreme2
    Choose(Extreme1) = true;  %标记 Extreme1 索引位置的解为被选择。
    Choose(Extreme2) = true;
    
    %% Delete or add solutions to make a total of K solutions be chosen by truncation
    if sum(Choose) > MaxSize  %当前选择的解数量超过了最大数量 MaxSize，则需要删除一些解。
        % Randomly delete several solutions
        Choosed = find(Choose);  %获取当前被选择的解的索引
        k = randperm(sum(Choose),sum(Choose)-MaxSize);
        Choose(Choosed(k)) = false;
    elseif sum(Choose) < MaxSize %如果当前选择的解数量少于最大数量 MaxSize，则需要通过截断策略添加解。
        % Add several solutions by truncation strategy
        Distance = inf(N);  % N x N，用于计算每对解之间的欧几里得距离

        %P范式计算拥挤度
        for i = 1 : N-1
            for j = i+1 : N
                Distance(i,j) = norm(DA(i).obj-DA(j).obj,p);  %计算解 i 和解 j 之间的欧几里得距离（p是距离的阶数，通常是2）
                Distance(j,i) = Distance(i,j);
            end
        end
        
        while sum(Choose) < MaxSize
            Remain = find(~Choose); %获取未被选择的解的索引
            %找到与已选择解中距离最小的解，并选择最远的一个。这是通过计算每个未选择解与已选择解之间的最小距离，然后选择最大值来实现的
            [~,x]  = max(min(Distance(~Choose,Choose),[],2)); 
            Choose(Remain(x)) = true; %将该解标记为被选择。
        end 
    end
    DA = DA(Choose);
end