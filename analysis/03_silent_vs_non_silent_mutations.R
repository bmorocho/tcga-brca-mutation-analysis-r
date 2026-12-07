#load in package
library(tidyverse)

#read in dataset
brca <- read_csv("data/brca_cleaned_dataset.csv")

#Q3:How many mutations are silent vs non-silent?

#Classify mutations into silent vs non-silent
classify_mutations <- brca |>
  mutate(Mutation_group =
    if_else(Variant_Classification == "Silent", "Silent", "Non-Silent")) |>
  select(Mutation_group)

#Determine count for silent & non-silent mutations
silent_vs_nonsilent_count <- classify_mutations |>
  group_by(Mutation_group) |>
  summarize(mutation_count = n())

silent_vs_nonsilent_count
