install.packages("ape")
library(ape)
tree <- read.tree("full_avianmeta.treefile")
length(tree$edge[tree$edge[,1] == Ntip(tree) + 1, 2])
root <- Ntip(tree) + 1
children <- tree$edge[tree$edge[,1] == root, 2]

count_tips <- function(node) {
  length(extract.clade(tree, node)$tip.label)
}

sapply(children, count_tips)