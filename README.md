# ANALYTICAL WORKFLOW OF "SCALABLE AND EFFICIENT FUNCTIONAL CONNECTIVITY MODELLING"

### _*By*_ Pili, Arman N., Marx, Andres J., and Fletcher Jr., Robert J.

## Description of Repository

This code repository contains the code of the analytical workflow implemented in Pili et al. (2026). 

### Paper citation

Pili, A. N., Marx, A. J., Fletcher, R. J. (2026). Scalable and Efficient Functional Connectivity Modelling. Landscape Ecology.


### Asbtract

*Context*: Modelling connectivity at fine resolutions and broad extents (“large scale”) can capture species’ movements, identify local corridors and barriers, and reveal multi-scale connectivity patterns critical for conservation. However, computational demands limit the application of existing connectivity modelling approaches at these scales

*Objectives*: We developed a spatial partitioning approach for large-scale connectivity modelling that preserves spatial accuracy while maintaining computational feasibility.

*Methods*: Our approach integrates the spatial absorbing Markov chain (SAMC) framework within a tiling pipeline comprising four steps: (1) partitioning landscapes into spatial tiles; (2) adding outer buffers to each tile, with buffer distances informed by species-specific dispersal kernels; (3) modelling connectivity within each buffered tile using SAMC; (4) merging outputs. We applied our approach to a large landscape comprising c.10 million pixels (100,000 km2, 100–m resolution). We assessed the sensitivity of spatial accuracy to tile number and buffer size. We benchmarked runtime and memory across tiling and parallelisation configurations and against Omniscape, a common approach for large-scale connectivity modelling.

*Results*: Spatial accuracy of connectivity predictions closely matched non-tiled implementation when buffer distances were ≥ 95th percentile of species’ dispersal kernels. Increasing tile number yielded multi-fold reductions in runtime and peak memory usage. Parallelisation further accelerated computation by over an order of magnitude, but at the expense of increased memory requirements. Under the tested configurations, tiled SAMC also achieved substantially shorter runtimes (29 to 186 × faster) than Omniscape.

*Conclusion*: Our tiling approach enables reliable and scalable connectivity modelling, addressing long-standing methodological constraints of large-scale conservation planning and assessments.


### Repository structure

To reproduce the workflow, make sure to create the following folders within the repository, and download data files at (https://figshare.com/s/afb7eae2e031ed01fb5b)

- **./data/** # contains subfolders of the modelling landscape  ([?]_stack.tif) and metadata ([?].rds).
- **./figures** # path for figures
- **./functions** # contains functions
- **./functions/SAMC_tiling.R** # function for tiling and bufferingthe landscape (Steps 1 and 2 of our tiling approach).
- **./functions/SAMC_benchmarking.R** # function for modelling the connectivity on each tile and merging tiled outputs (Steps 3 and 4 of our tiling approach). Included are scripts for benchmarking runtime of the tiling pipeline. Note: bechmarking memory was only possible through hpc's slurm job accounting.
- **./input** # contains subfolders of buffered tiles of the modelling landscape.
- **./output** # contains the raw outputs of our tiling approach (merged connectivity maps) and the results of the sensitivity and benchmarking analysis.
- **./scripts** # contains scripts
- **./scripts**
- **./scripts/0_dataPreparation.Rmd** # This script contains the R pipeline for creating modelling landscapes. For demonstration, we showed here how to create neutral landscape (10 million grid cells).
- **./scripts/01_TilingandBuffering.Rmd** # This script contains the R pipeline for tiling and buffering the landscape, which is steps 1 and 2 of our tiling approach.
- **./scripts/02_SAMCandMerging.Rmd** # This script contains the R pipeline for modelling connectivity on each buffered tile and merging the outputs of buffered tiles, which correspond to steps 3 and 4 of our tiling approach.
- **./scripts/03_SensitivityAnalysis.Rmd** # This script contains the R pipeline for the sensitivity analysis of spatial accuracy due to tiling and buffering.
- **./scripts/04_benchmarking.Rmd** # This script contains the R pipeline for the benchmarking of runtime and maximum memory usage.
- **./scripts/05_Omniscape.txt** # This script contains the script used to run connectivity models in Omniscape.
