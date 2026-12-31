# Day 05 & 06 - Data Tidying and Projects
# Chapter 5 - Data Tidying 
# 1. Loading packages
library(tidyverse)
# 2. Understanding tidy data
table1
table2
table3
# 3. Working with tidy data
table1 |> mutate(rate = cases / population * 100000)
# Exercise 1
table1 |>
  mutate(rate = cases / population * 100000) |>
  select(country, year, rate) |>
  arrange(desc(rate))
# 4. Pivoting longer
table4a
table4a |>
  pivot_longer(cols = c(`1999`, `2000`),
    names_to = "year",
    values_to = "cases")
# 5. Converting data types
table4a |>
  pivot_longer(cols = c(`1999`, `2000`),
    names_to = "year",
    values_to = "cases") |>
  mutate(year = as.integer(year))
# Exercise 2
table4b
table4b |>
  pivot_longer(cols = c(`1999`, `2000`),
               names_to = "year",
               values_to = "population") |>
  mutate(year = as.integer(year))
# 6. Pivoting multiple columns
table4b |>
  pivot_longer(cols = -country,
    names_to = "year",
    values_to = "population")
table4b |>
  pivot_longer(cols = `1999`:`2000`,
    names_to = "year",
    values_to = "population")
# Exercise 3
billboard
# 7. Pivoting the Billboard dataset
billboard_long <- billboard |>
  pivot_longer(cols = starts_with("wk"),
    names_to = "week",
    values_to = "rank")
billboard_long
# 8. Dropping missing values
billboard_long <- billboard |>
  pivot_longer(cols = starts_with("wk"),
    names_to = "week",
    values_to = "rank",
    values_drop_na = TRUE)

billboard_long
# 9. Extracting numbers
parse_number("wk12")
parse_number("25kg")
parse_number("$100.50")
parse_number("Day365")
billboard_long <-billboard_long |>
  mutate(week = parse_number(week))
# Exercise 4
billboard_long |>
  filter(rank == 1) |>
  select(artist, track, week, rank) |>
  arrange(week)
billboard_long |>
  filter(rank == 1) |>
  distinct(artist, track)
# 10. Pivoting wider
table2
table2 |>
  pivot_wider(names_from = type,
              values_from = count)
table2 |>
  pivot_wider(names_from = type,
              values_from = count)
# Exercise 5
table1
table1 |>
  select(country, year, cases) |>
  pivot_wider(names_from = year,
              values_from = cases)
# 11. Identifying columns
table1 |>
  pivot_wider(id_cols = country,
              names_from = year,
              values_from = cases)
# Exercise 6
table1 |>
  pivot_wider(id_cols = country,
              names_from = year,
              values_from = population)
# 12. Pivoting multiple values
table1 |>
  pivot_wider(id_cols = country,
              names_from = year,
              values_from = c(cases, population))
# Chapter 6 - Workflow: Scripts and Projects 
# 1. Working directory
getwd()
# 2. Listing files
list.files()
list.files(all.files = TRUE)
"/Users/bellazeng/R/r-21-days/penguin_boxplot.png"
"penguin_boxplot.png"
# 3. Absolute and relative paths
file.exists("/Users/bellazeng/R/r-21-days/penguin_boxplot.png")
file.exists("penguin_boxplot.png")
file.exists("hello_bella.csv")
# Exercise 7
file.exists("README.md")
file.exists("/Users/bellazeng/R/r-21-days/README.md")
file.exists("day05_06_data_tidying_and_projects.R")
# 4. Creating folders
dir.create("data")
dir.create("results")
dir.create("figures")
list.files()
# 5. Exporting data
write_csv(billboard_long, "results/billboard_long.csv")
file.exists("results/billboard_long.csv")
