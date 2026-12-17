#!/bin/bash
#SBATCH -p intel
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 20
#SBATCH --mem=100GB
#SBATCH -t 03:00:00 
#SBATCH -J p50TParse
#SBATCH -o p50TParse-%j.out
#SBATCH -e Bp50TParse-%j.err

module load r/4.6.1

R CMD BATCH --no-save Parse_Bmori_GFF.R