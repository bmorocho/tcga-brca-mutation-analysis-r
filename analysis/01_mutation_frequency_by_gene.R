#load in package
library(tidyverse)

#read in dataset
brca <- read_csv("data/brca_cleaned_dataset.csv")

#Q1: Which gene has the highest mutation frequency across all samples?
gene_frequency <- brca |>
  group_by(Hugo_Symbol) |>
  summarize(Frequency = n()) |>
  filter(Frequency == max(Frequency))

gene_frequency
