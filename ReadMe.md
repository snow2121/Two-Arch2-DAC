# Two-Arch2-DAC: A Two-Stage DAV-Iε+ Cooperative Framework for Many-Objective Optimization

This repository hosts the implementation of the Two-Arch2-DAC algorithm, a novel evolutionary algorithm designed to address many-objective optimization problems (MaOPs) by balancing convergence and diversity effectively.

MaOPs face significant challenges from dimensionality catastrophe, leading to convergence decay and diversity loss. Traditional two-archive strategies struggle with this balance due to the local convergence bias of the Iε+ index. Two-Arch2-DAC introduces a two-stage collaborative architecture:
1. The DAV-dominated stage reconstructs convergence archives using dynamic angle vector (DAV)-based dominance relations, retaining globally dominant solutions;
2. The Iε+-assisted stage refines solutions within dominance layers to enhance local convergence.

This synergistic mechanism between DAV and Iε+ overcomes the limitations of traditional methods. Extensive experiments on 16 benchmark functions from DTLZ and WFG series (with 5, 8, 10, 12 and 15 objectives) demonstrate that Two-Arch2-DAC outperforms six mainstream many-objective evolutionary algorithms in both convergence and diversity metrics.

The repository includes complete source code, experiment scripts, and documentation to reproduce results. It supports easy configuration of objective dimensions and benchmark problems, facilitating further research and application in complex high-dimensional optimization scenarios. Researchers and practitioners can leverage this implementation to explore advanced many-objective optimization solutions.