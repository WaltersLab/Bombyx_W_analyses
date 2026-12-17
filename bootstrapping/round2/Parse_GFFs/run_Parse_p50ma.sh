#!/bin/bash
#SBATCH -p intel
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 20
#SBATCH --mem=100GB
#SBATCH -t 03:00:00 
#SBATCH -J p50maParse
#SBATCH -o p50maParse-%j.out
#SBATCH -e p50maParse-%j.err

module load r/4.6.1

R CMD BATCH --no-save Parse_p50ma_GFF.R