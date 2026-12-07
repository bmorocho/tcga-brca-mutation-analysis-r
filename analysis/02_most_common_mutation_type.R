#load in package
library(tidyverse)

#read in dataset
brca <- read_csv("data/brca_cleaned_dataset.csv")

#Q2: What is the most common mutation type (Variant_Classification) across all samples?
most_common_mutation <- brca |>
  group_by(Variant_Classification) |>
  summarize(mutation_count = n()) |>
  filter(mutation_count == max(mutation_count))

most_common_mutation
