function CrowdDis = CrowdingDistanceDAV(PopObj,FrontNo)
    [N,M] = size(PopObj);
    if nargin < 2 
        FrontNo = ones(1,N); 
    end
    CrowdDis = inf(1,N); 
    Fronts   = setdiff(unique(FrontNo),inf); 
    p = 1/M; % According to the paper, p takes 1/M, where M is the target number.

    for f = 1 : length(Fronts) 
        Front = find(FrontNo==Fronts(f)); 
        FrontSize = length(Front); 

        if FrontSize > 2 
            D = pdist2(PopObj(Front,:), PopObj(Front,:), 'minkowski', p); 
            k = floor(log2(FrontSize));
            [~, idx] = sort(D, 2); 
            dist = zeros(1, FrontSize);
            for i = 1:FrontSize
                % Take the distances of the k nearest neighbors
                d = D(i, idx(i, 2:(k + 1)));
                dist(i) = (k - 1) / sum(1 ./ d);
            end

            CrowdDis(Front) = dist;
        end
    end
end