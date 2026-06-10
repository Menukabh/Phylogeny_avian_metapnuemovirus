#!/bin/bash
#SBATCH --account=PAS0471
#SBATCH --output=slurm-seqkit-%j.output
#SBATCH --cpus-per-task=4

#load software
module load miniconda3/24.1.2-py310
source activate /fs/project/PAS0471/jelmer/conda/seqkit

echo "## starting script seqkit.sh"
date

## Bash strict settings
set -euo pipefail

## Arguments
input_file=$1
fasta_seq=$2
outfile=$3

# Run Seqkit to extract sequences
seqkit grep -f "$input_file" "$fasta_seq" \
-o "$outfile"

echo "## Done with script"
date