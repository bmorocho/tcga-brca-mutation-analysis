# tcga-brca-mutation-analysis

## Overview
SQL analysis of somatic mutation data from the TCGA Breast Invasive Carcinoma (BRCA) dataset sourced from cBioPortal (TCGA PanCancer Atlas 2018). This project covers data cleaning and exploratory mutation analysis across 969 unique breast cancer patients. The goal of this project is to showcase beginner to intermediate level SQL skills applied to real-world cancer genomics data.

---

## Dataset
- **Source:** cBioPortal — Breast Invasive Carcinoma (TCGA, PanCancer Atlas 2018). Data can be downloaded at cbioportal.org by searching for "Breast Invasive Carcinoma (TCGA, PanCancer Atlas)" and downloading the study data file data_mutations.txt
- **Disease:** Breast Invasive Carcinoma (BRCA)
- **Program:** TCGA
- **Total Mutations:** 126,252 rows (969 unique patients)
- **Columns (post-cleaning):** 5

---

## Tools Used
- MySQL Workbench
- cBioPortal

---

## Repository Structure
```
tcga-brca-mutation-analysis/
  README.md
  data-cleaning/
    01_drop_columns.sql
    02_blank_check.sql
  analysis/
    01_mutation_frequency_by_gene.sql
    02_most_common_mutation_type.sql
    03_classify_mutations.sql
    04_genes_above_avg_mutation_count.sql
    05_top_5_genes_per_mutation_type.sql
```

---

## Part 1 — Data Cleaning
cBioPortal processes and standardizes data before distribution, reducing the amount of cleaning needed for the TCGA-BRCA mutation dataset sourced from them.

1. **Drop columns** — The dataset contained 82 columns upon import. Columns were evaluated against the five analysis questions and 77 columns with no analytical relevance were dropped, retaining the following: Hugo_Symbol, Chromosome, Variant_Classification, Variant_Type, and Tumor_Sample_Barcode. Duplicate check was not performed since the one-row-per-mutation structure of MAF files means the same patient and gene can appear multiple times intentionally.
2. **Blank check** — Used conditional aggregation with COUNT and CASE WHEN to check for missing values across all 5 remaining columns. Missing value checks used = '' for TEXT columns and IS NULL for INT columns, as MySQL implicitly casts '' to 0 when compared against numeric columns. All 5 columns returned 0 missing values.

---

## Part 2 — Analysis

### Q1: Which gene has the highest mutation frequency across all samples?
**Skills:** GROUP BY, COUNT, ORDER BY, LIMIT, window functions (ROW_NUMBER), PARTITION BY — two approaches demonstrated

**Result:** TTN had the highest mutation frequency with 422 occurrences.

---

### Q2: What is the most common mutation type?
**Skills:** GROUP BY, COUNT, ORDER BY, LIMIT

**Result:** Missense_Mutation was the most common mutation type with 64,523 occurrences.

---

### Q3: Classify mutations as silent or non-silent and count each category.
**Skills:** CASE WHEN, COUNT, conditional aggregation

**Result:** 102,911 mutations were non-silent and 23,341 were silent.

---

### Q4: Find genes with a mutation count higher than the average number of reported mutations in this dataset.
**Skills:** Nested subqueries (two levels), GROUP BY, COUNT, AVG, WHERE, HAVING — two approaches demonstrated

**Result:** 6,812 out of 18,987 unique genes had a mutation count above the dataset average of ~6.65 mutations per gene.

---

### Q5: Rank the top 5 most mutated genes per mutation type.
**Skills:** ROW_NUMBER(), PARTITION BY, ORDER BY, GROUP BY, COUNT, subquery in FROM, WHERE

**Result:** 85 total results returned.

---

## Dashboard
Interactive dashboard visualizing key findings from this analysis, published on Tableau Public.

[View Dashboard](https://public.tableau.com/views/TCGA-BRCAMutationAnalysis/TCGA-BRCADashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

---

## SQL Skills Demonstrated
- SELECT, FROM, WHERE, GROUP BY, ORDER BY, LIMIT
- Aggregate functions: COUNT, AVG
- Conditional aggregation: COUNT(CASE WHEN ... END)
- Subqueries in FROM and WHERE, nested subqueries (two levels deep)
- Window functions: ROW_NUMBER() with PARTITION BY and ORDER BY
- Data cleaning: ALTER TABLE, DROP COLUMN
- NULL and blank value checks using IS NULL and = ''
- HAVING clause for post-aggregation filtering
