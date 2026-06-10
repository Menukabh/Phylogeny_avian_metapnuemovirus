#!/bin/bash
#SBATCH --account=PAS0471
#SBATCH --time=03:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --output=slurm-human-metapneumovirus_%j.output

## Bash strict settings
set -euo pipefail

# Load conda env
module load miniconda3/24.1.2-py310
conda activate /fs/ess/PAS0471/jelmer/conda/entrez-direct/

echo "Start to download metapneumovirus genome from NCBI"
date

## Download the dataset from NCBI of the metapneumovirus genome
esearch -db nucleotide \
  -query '"human metapneumovirus"[Organism] AND G gene' \
| efetch -format fasta > data/human_meta/hMPV_G_raw.fasta

# Download the metadata in Genbank format
esearch -db nucleotide \
  -query '"human metapneumovirus"[Organism] AND G gene' \
| efetch -format gb > data/human_meta/hMPV_G_raw.gb

echo "Done with script"
date