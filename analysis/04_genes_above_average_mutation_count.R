#load in package
library(tidyverse)

#read in dataset
brca <- read_csv("data/brca_cleaned_dataset.csv")

#Q4: Which genes have more mutations than the average gene?

#Exploratory step - Determine mutation count
mutation_count <- brca |>
  group_by(Hugo_Symbol) |>
  summarize(count = n())

mutation_count

#Exploratory step - Determine avg mutation count
avg_mutation_count <- mutation_count |>
  summarize(avg_num = mean(count))

avg_mutation_count

#Identify genes with mutation count > avg mutation count
genes_count_above_avg <- brca |>
  group_by(Hugo_Symbol) |>
  summarize(count = n()) |>
  filter(count > mean(count))

genes_count_above_avg
