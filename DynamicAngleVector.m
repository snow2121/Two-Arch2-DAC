function AngleVecSet = DynamicAngleVector(Population,Set)
% Calculate the dynamic angle vectors of each individual in the population.
    N = length(Population);
    M = length(Set(1,:));
    AngleVecSet = inf(N,M);
    for i=1:N 
        for j=1:M 
            p = 0;
            for k=1:M 
                p =((Population(i).obj(k)-Set(j,k))^2) + p;  
            end
            dAW = sqrt(p);
            dAB = Set(j,j)-Population(i).obj(j);
            AngleVecSet(i,j) = acosd((dAB/dAW));
        end
    end
end

