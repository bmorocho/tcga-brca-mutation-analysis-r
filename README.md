# tcga-brca-mutation-analysis-r

## Overview
R analysis of somatic mutation data from the TCGA Breast Invasive Carcinoma (BRCA) dataset, using R and RStudio. This is a companion to my [SQL version of the same analysis](https://github.com/bmorocho/tcga-brca-mutation-analysis), reproducing the same five questions in R to confirm the results across both tools.

---

## Dataset
- **Source:** cBioPortal, TCGA Breast Invasive Carcinoma (PanCancer Atlas, 2018)
- **Disease:** Breast Invasive Carcinoma (BRCA)
- **Program:** TCGA
- **File:** `data/brca_cleaned_dataset.csv` (126,252 mutation records, 969 unique patients)
   * The data was cleaned in my SQL project before being exported for this analysis.
- **Columns:** 5

---

## Tools Used
- R
- RStudio
- tidyverse (dplyr, readr)

---

## Repository Structure
```
tcga-brca-mutation-analysis-r/
  README.md
  data/
    brca_cleaned_dataset.csv
  analysis/
    01_mutation_frequency_by_gene.R
    02_most_common_mutation_type.R
    03_silent_vs_non_silent_mutations.R
    04_genes_above_average_mutation_count.R
    05_top_genes_per_mutation_type.R
```

---

## Analysis

### Q1: Which gene has the highest mutation frequency across all samples?
**Skills:** group_by, summarize, n(), filter, max()

**Result:** TTN had the highest mutation frequency with 422 occurrences.

---

### Q2: What is the most common mutation type?
**Skills:** group_by, summarize, n(), filter, max()

**Result:** Missense_Mutation was the most common mutation type with 64,523 occurrences.

---

### Q3: Classify mutations as silent or non-silent and count each category.
**Skills:** mutate, if_else, group_by, summarize, n()

**Result:** 102,911 mutations were non-silent and 23,341 were silent.

---

### Q4: Find genes with a mutation count higher than the average number of reported mutations in this dataset.
**Skills:** group_by, summarize, n(), filter, mean()

**Result:** 6,812 out of 18,987 unique genes had a mutation count above the dataset average of ~6.65 mutations per gene.

---

### Q5: Rank the top 5 most mutated genes per mutation type.
**Skills:** count(), group_by, arrange, desc, filter, row_number()

**Result:** 85 total results returned.

---

## R Skills Demonstrated
- Loading data with readr (read_csv)
- Data manipulation with dplyr: filter, group_by, summarize, arrange, mutate, count
- Aggregate functions: n(), max(), mean()
- Conditional logic with if_else()
- Ranking within groups using row_number()
- Chaining steps with the native pipe (|>)
