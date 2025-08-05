function [ZB,ZW] = HisBestWorstPoint(Population,ZB,ZW)
    %Determine historical extreme points and historical extreme points
    N = length(Population);
    M = length(ZB);
    for i=1:M
        b = ZB(i); 
        w = ZW(i);
        for j=1:N
            if Population(j).obj(i) < b
                b = Population(j).obj(i);
            end
            if Population(j).obj(i) > w
                w = Population(j).obj(i);
            end
        end
        ZB(i) = b;
        ZW(i) = w;
    end
end

