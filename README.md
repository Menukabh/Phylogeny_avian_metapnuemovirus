# Create the whole genome and G gene phylogenetic tree of Avian metapneumovirus
The link to the paper is provided <https://www.mdpi.com/1999-4915/18/7/781>
```bash
#Use Jelmers entrez direct conda env
sbatch scripts/download_data_NCBI.sh
grep ">" data/aMPV_G_raw.fasta | wc -l
grep -c "^LOCUS" data/aMPV_G_raw.gb

# There are 599 fasta sequences and metadata in these files
grep ">" data/aMPV_G_raw.fasta > data/fasta_header.txt
grep "complete"  data/fasta_header.txt > complete_sequnce.txt
grep -iE "attachment glycoprotein|G gene" complete_sequnce.txt \
| grep -iv "complete genome" \
> data/complete_glycoprotein.fasta
```

```bash
## Construct phylogenetic tree using the whole genome sequence first
sed 's/^>//' data/complete_avian_metapne.txt | cut -d' ' -f1 > results/complete_meta_phylogeny/fasta_ids.txt
input_file=results/complete_meta_phylogeny/fasta_ids.txt
fasta_seq=data/aMPV_G_raw.fasta
outfile=results/complete_meta_phylogeny/ids_with_seq.fasta
sbatch scripts/seqkit.sh $input_file $fasta_seq $outfile

# Align sequences using MAFFT
sed '/^>/ s/ .*//' results/complete_meta_phylogeny/ids_with_seq.fasta > results/complete_meta_phylogeny/fasta_ids_rename.fasta
grep ">" results/complete_meta_phylogeny/fasta_ids_rename.fasta | wc -l

infile=results/complete_meta_phylogeny/fasta_ids_rename.fasta
outfile=results/complete_meta_phylogeny/MAFFT/full_avianmeta.fasta
sbatch scripts/mafft.sh "$infile" "$outfile"

## Create tree using IQ-tree and visulaize in iTOL
outdir=results/complete_meta_phylogeny/IQtree
sbatch ../Jillian/mcic-scripts/trees/iqtree.sh -i "$outfile" \
    -o "$outdir" \
    --nboot 1000

# use R to find out how many branches you have in your tree

# Download all the avian meta sequences
sbatch scripts/download_avian_meta.sh
grep ">" data/avianmeta_only/aMPV_G_raw.fasta | wc -l
grep -c "^LOCUS" data/avianmeta_only/aMPV_G_raw.gb
# There are 1146 fasta sequences and metadata in these files
grep ">" data/aMPV_G_raw.fasta > data/fasta_header.txt
grep "complete"  data/fasta_header.txt > complete_sequnce.txt
grep -iE "attachment glycoprotein|G gene" complete_sequnce.txt \
| grep -iv "complete genome" \
> data/complete_glycoprotein.fasta
grep ">" data/avianmeta_only/aMPV_G_raw.fasta >data/avianmeta_only/fasta_header.txt
```

```bash
## Construct phylogenetic tree using the whole sequence of G gene first- remove accession PP999759.1 becuase it is not G protein
sed 's/^>//' data/avianmeta_only/G_complete.txt | cut -d' ' -f1 > data/avianmeta_only/Gcomp_fasta_ids.txt
input_file=data/avianmeta_only/Gcomp_fasta_ids.txt
fasta_seq=data/avianmeta_only/aMPV_G_raw.fasta
outfile=results/avian_meta/complete_G/ids_with_seq.fasta
sbatch scripts/seqkit.sh $input_file $fasta_seq $outfile
# Align sequences using MAFFT
sed '/^>/ s/ .*//' results/avian_meta/complete_G/ids_with_seq.fasta > results/avian_meta/complete_G/fasta_ids_rename.fasta
grep ">" results/avian_meta/complete_G/fasta_ids_rename.fasta | wc -l
# Add fasta file of human accession NC_039199.1 and subtype D in file fasta_ids_rename.fasta
grep ">" results/avian_meta/complete_G/fasta_ids_rename.fasta | wc -l
infile=results/avian_meta/complete_G/fasta_ids_rename.fasta
outfile=results/avian_meta/complete_G/MAFFT/full_avianmeta.fasta
sbatch scripts/mafft.sh "$infile" "$outfile"

## Create tree using IQ-tree and visulaize in iTOL
outdir=results/avian_meta/complete_G/IQtree
mkdir $outdir
sbatch ../Jillian/mcic-scripts/trees/iqtree.sh -i "$outfile" \
    -o "$outdir" \
    --nboot 1000
    
grep -o ")" results/avian_meta/complete_G/IQtree/full_avianmeta.contree | wc -l
# Get the metadata in R
```

```bash
# Construct phylogeny of whole genome sequence of AMPV
# For the complete genome use this accession ID - KY474530.1, https://doi.org/10.3390/v16040508
# This paper even has ref seq per genotype: NC_039199,AY525843, - to  make consistent use NC_039199 as a outgroup.
sed 's/^>//' data/avianmeta_only/complete_genome.txt | cut -d' ' -f1 > data/avianmeta_only/complete_genome_fasta_ids.txt
input_file=data/avianmeta_only/complete_genome_fasta_ids.txt
fasta_seq=data/avianmeta_only/aMPV_G_raw.fasta
outfile=results/avian_meta/complete_seqeunce/ids_with_seq.fasta
sbatch scripts/seqkit.sh $input_file $fasta_seq $outfile

# Align sequences using MAFFT
sed '/^>/ s/ .*//' results/avian_meta/complete_seqeunce/ids_with_seq.fasta >results/avian_meta/complete_seqeunce/fasta_ids_rename.fasta
grep ">" results/avian_meta/complete_seqeunce/fasta_ids_rename.fasta | wc -l

# Add fasta file of human accession NC_039199.1 fasta_ids_rename.fasta
grep ">" results/avian_meta/complete_seqeunce/fasta_ids_rename.fasta | wc -l
infile=results/avian_meta/complete_seqeunce/fasta_ids_rename.fasta
outfile=results/avian_meta/complete_seqeunce/MAFFT/full_avianmeta.fasta
sbatch scripts/mafft.sh "$infile" "$outfile"

## Create tree using IQ-tree and visulaize in iTOL
outdir=results/avian_meta/complete_seqeunce/IQtree
sbatch ../Jillian/mcic-scripts/trees/iqtree.sh -i "$outfile" \
    -o "$outdir" \
    --nboot 1000
    
grep -o ")" results/avian_meta/complete_G/IQtree/full_avianmeta.contree | wc -l
# Get the metadata in R

```
