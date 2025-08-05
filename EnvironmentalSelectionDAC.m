function [Population,FrontNo,CrowdDis] = EnvironmentalSelectionDAC(Population,N,AngleVecSets)
% The environmental selection of DAVMOEA

    %% Non-dominated sorting 
    [FrontNo,MaxFNo] = NDSort(AngleVecSets,N);
    Next = FrontNo < MaxFNo; 
    
    %% Calculate the crowding distance of each solution 
    CrowdDis = CrowdingDistanceDAV(Population.objs,FrontNo); 
    
    %% Calculate fitness
    Last = find(FrontNo==MaxFNo);
    if ~isempty(Last)

        LastPop = Population(Last);
        N_Last = length(Last);
        
        LastObj = LastPop.objs;

        LastObj = (LastObj-repmat(min(LastObj),N_Last,1))./(repmat(max(LastObj)-min(LastObj),N_Last,1));
        I = zeros(N_Last);
        for i = 1 : N_Last
            for j = 1 : N_Last
                I(i,j) = max(LastObj(i,:)-LastObj(j,:));
            end
        end
        C = max(abs(I));
        CombinedRank = sum(-exp(-I./repmat(C,N_Last,1)/0.05)) + 1;
        
        [~,Rank] = sort(CombinedRank,'descend');
        
        Next(Last(Rank(1:N-sum(Next)))) = true;
    end
    
    %% Population for next generation
    Population = Population(Next);
    FrontNo    = FrontNo(Next);
    CrowdDis   = CrowdDis(Next);
end