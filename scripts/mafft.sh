#!/bin/bash
#SBATCH --account=PAS0471
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=8G
#SBATCH --output=slurm-mafft-%j.output

# Bash strict setting
set -euo pipefail

# Define software
container=oras://community.wave.seqera.io/library/mafft:7.525--b219c32c68c81ccc

echo "## starting script mafft.sh"
date

## Arguments
fasta_file=$1
outfile=$2

# Run MAFFT
#apptainer exec $container mafft -h
apptainer exec $container mafft --auto --thread "$SLURM_CPUS_PER_TASK" "$fasta_file" > "$outfile"

echo "Successfully aligned the sequences using MAFFT"
date