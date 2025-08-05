classdef Two_Arch2_DAC < ALGORITHM
% <multi/many> <real/binary/permutation>
% Two-archive algorithm 2
% CAsize --- --- Convergence archive size
% p      --- --- The parameter of fractional distance


    methods
        function main(Algorithm,Problem)
            %% Parameter setting
            [CAsize,p] = Algorithm.ParameterSet(Problem.N,1/Problem.M); 

            %% Generate random population
            Population = Problem.Initialization();
    
            M = Problem.M;
            ZB = Inf(1, M);  
            ZW = -Inf(1, M); 

            [CA,ZB,ZW] = UpdateCA_DAV([],Population,CAsize,ZB,ZW);
            DA = UpdateDA([],Population,Problem.N,p); 

            %% Optimization
            while Algorithm.NotTerminated(DA)
                [ParentC,ParentM] = MatingSelection(CA,DA,Problem.N);
                Offspring         = [OperatorGA(Problem,ParentC,{1,20,0,0}),OperatorGA(Problem,ParentM,{0,0,1,20})];
                [CA,ZB,ZW] = UpdateCA_DAC(CA,Offspring,CAsize,ZB,ZW);
                DA = UpdateDA(DA,Offspring,Problem.N,p);
            end
        end
    end
end