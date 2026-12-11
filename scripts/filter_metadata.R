# Get the metadata of whole genome sequence of AMPV
library(Biostrings)
library(writexl)
library(tidyverse)
# Read all the metadata
metadata <- read.delim("data/avianmeta_only/metadata.tsv")
fasta <- readDNAStringSet("results/avian_meta/complete_seqeunce/MAFFT/full_avianmeta.fasta")
fasta_ids <- names(fasta)

meta_filtered <- metadata %>%
  filter(accession %in% fasta_ids)

write_xlsx(meta_filtered, "results/avian_meta/complete_seqeunce/complete_genome_meta.xlsx")

## Now combine this data with the fasta header to get the genotype info
metadata <- read_tsv("data/avianmeta_only/metadata.tsv", show_col_types = FALSE)

headers <- read_lines("data/avianmeta_only/fasta_header.txt") %>%
  tibble(header = .) %>%
  mutate(
    accession = str_extract(header, "(?<=^>)[^ ]+"),
    fasta_description = str_remove(header, "^>")
  )

combined <- metadata %>%
  left_join(headers, by = "accession")

head(combined)

# Again extract just the ones belonging to avian 
# metapnuemo with complete G sequence
meta_filtered <- combined %>%
  filter(accession %in% fasta_ids)

write_xlsx(meta_filtered, "results/avian_meta/complete_G/avian_meta_fil.xlsx")
