function [CA,ZB,ZW] = UpdateCA_DAC(CA,New,MaxSize,ZB,ZW)
% Update CA

    CA = [CA,New];
    N  = length(CA);
    if N <= MaxSize
        return;
    end
    [ZB,ZW] = HisBestWorstPoint(CA,ZB,ZW);
    O = ZB;
    Set = MaxProSet(ZW,O);
    AngleVecSets = DynamicAngleVector(CA,Set);
    [CA,~,~] = EnvironmentalSelectionDAC(CA,MaxSize,AngleVecSets);
end