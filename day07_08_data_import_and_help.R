# Day 07 & 08 - Data Import and Getting Help
# Chapter 7 - Data Import
# 1. Loading packages
library(tidyverse)
# 2. Importing CSV files
billboard_imported <- read_csv("results/billboard_long.csv")
billboard_imported
# 3. Handling missing values
patients <- read_csv(
  "patient_id,age
  P001,56
  P002,unknown
  P003,43")
patients
patients_clean <- read_csv(
  "patient_id,age
  P001,56
  P002,unknown
  P003,43",
  na = "unknown")
patients_clean
patients
patients_clean
# 4. Handling multiple missing values
patients2 <- read_csv(
  "patient_id,age
P001,56
P002,unknown
P003,43
P004,N/A
P005,?
P006,35",
  na = c("unknown", "N/A", "?"))
patients2
# 5. Specifying column names
patients3 <- read_csv(
"P001,56
P002,43
P003,35
P004,62")
patients3
patients4 <- read_csv(
"P001,56
P002,43
P003,35
P004,62",
  col_names = FALSE)
patients4
patients5 <- read_csv(
"P001,56
P002,43
P003,35
P004,62",
  col_names = c("patient_id", "age"))
patients5
patients3
patients4
patients5
# 6. Skipping rows
patients6 <- read_csv(
  "UCLA Medical Center Data collected in 2026
patient_id,age
P001,56
P002,43
P003,35",
  skip = 2)
patients6
# Exercise 1
patients7 <- read_csv("UCLA Research Laboratory
Breast Cancer Study
January 2027
patient_id,age
P001,56
P002,unknown
P003,43
P004,N/A", skip = 3, na = c("unknown", "N/A"))
patients7
# 7. Specifying column types
patients8 <- read_csv(
"patient_id,age
1001,56
1002,43
1003,35")
patients8
patients9 <- read_csv(
"patient_id,age
1001,56
1002,43
1003,35",
  col_types = "cd")
patients9
# Exercise 2
patients10 <- read_csv(
"patient_id,age,gene_expression,diagnosis_date
1001,56,12.85,2025-03-12
1002,43,8.32,2025-05-16
1003,35,15.78,2025-06-20",
col_types = "cidD")
patients10
patients10$gene_expression
# 8. Identifying parsing problems
patients11 <- read_csv(
"patient_id,age,gene_expression
1001,56,12.85
1002,unknown,8.32
1003,35,15.78",
  col_types = "cid")
patients11
# Exercise 3
problems(patients10)
problems(patients11)
patients12 <- read_csv(
"patient_id,age,gene_expression
1001,56,12.85
1002,unknown,8.32
1003,35,15.78",
  col_types = "cid",
na = "unknown")
patients12
problems(patients12)
# 9. Selecting columns during import
billboard_selected <- read_csv(
  "results/billboard_long.csv",
  col_select = c(artist, track, rank))
billboard_selected
# Exercise 4
billboard_week <- read_csv(
  "results/billboard_long.csv",
  col_select = c(artist, week, rank))
billboard_week
# 10. Importing multiple CSV files
billboard_imported |>
  filter(week == 1) |>
  write_csv("results/week1.csv")

billboard_imported |>
  filter(week == 2) |>
  write_csv("results/week2.csv")
list.files("results")
billboard_combined <- read_csv(
  c("results/week1.csv", "results/week2.csv"))
billboard_combined
billboard_combined <- read_csv(
  c("results/week1.csv", "results/week2.csv"),
  id = "source_file")
billboard_combined
# Exercise 5
billboard_imported |>
  filter(week == 3) |>
  write_csv("results/week3.csv")

billboard_three_weeks <- read_csv(
  c("results/week1.csv",
    "results/week2.csv",
    "results/week3.csv"),
  id = "filename")
billboard_three_weeks 
# 11. Checking imported data
billboard_three_weeks |>
  count(filename)
billboard_three_weeks |>
  count(filename, week)
# 12. Saving and reading RDS files
write_rds(patients10, "results/patients10.rds")

patients_rds <- read_rds("results/patients10.rds")

patients_rds

# Exercise 6
write_rds(billboard_three_weeks, "results/billboard_three_weeks.rds")
billboard_rds <- read_rds("results/billboard_three_weeks.rds")
billboard_rds

# Chapter 8 - Workflow: Getting Help
# 1. Getting help with functions
?read_csv

# 2. Reading function documentation

billboard_sample <- read_csv(
  "results/billboard_long.csv",
  n_max = 5)

billboard_sample

nrow(billboard_imported)
nrow(billboard_sample)
# 3. Searching for help

??csv
# 4. Understanding packages and functions

?readr::read_csv

?dplyr::filter

?stats::filter
# 5. Understanding error messages

# Common errors:
# object not found
# could not find function
# unexpected symbol

# Exercise 7
billboard_rds |>
  dplyr::filter(rank == 1)
