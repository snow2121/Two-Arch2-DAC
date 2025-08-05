function MaxSet = MaxProSet(ZW,O)
% Get the maximum projection set
    M = length(ZW);
    MaxSet = repmat(O, M, 1);
    for i=1:M
        MaxSet(i,i) = ZW(i);
    end

end

