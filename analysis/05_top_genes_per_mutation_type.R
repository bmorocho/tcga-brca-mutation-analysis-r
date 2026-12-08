#load in package
library(tidyverse)

#read in dataset
brca <- read_csv("data/brca_cleaned_dataset.csv")

#Q5: What are the top 5 genes for each mutation type?
top_genes_per_mutation_type <- brca |>
  count(Hugo_Symbol, Variant_Classification, name = "mutation_count") |>
  group_by(Variant_Classification) |>
  arrange(desc(mutation_count)) |>
  filter(row_number() <= 5)

top_genes_per_mutation_type
