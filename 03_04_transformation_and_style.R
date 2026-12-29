# Day 03 & 04 - Data Transformation and Code Style
# 2026-12-28
# Chapter 3 - Data Transformation
# 1. Load packages
library(tidyverse)
library(nycflights13)
# 2. Explore the dataset
flights
glimpse(flights)
# 3. Filter rows based on conditions
flights |> filter(dep_delay > 120)
filter(flights, dep_delay > 120)
flights |> filter(arr_delay > 60)
flights |> filter(month ==1)
# 4. Multiple conditions
flights |> filter(month == 1 & dep_time > 60)
flights |> filter(month == 1| month == 2)
# Exercise 1
flights |> filter(month == 12 & dep_delay < 0)
flights |> filter(month == 1 | month == 3)
flights |> filter(dep_delay > 60 & arr_delay < 0)
# 5. The %in% operator
3 %in% c(1,3,5)
4 %in% c(1,3,5)
# Exercise 2
flights |> filter(month %in% c(2,4,6,8))
flights |> filter(month %in% c(6,7,8) & dep_delay > 30)
flights |> filter(dest %in% c("LAX", "SFO", "SEA"))
# 6. Sorting rows
flights |> arrange(dep_delay)
flights |> arrange(desc(dep_delay))
# 7. Combining multiple operations
flights |> filter(month == 12)|>arrange(desc(dep_delay))
# Exercise 3
flights |> filter(dest == "LAX") |> arrange(desc(dep_delay))
flights |> filter(month %in% c(6, 7, 8)) |> arrange(dep_delay)
flights |> filter(month == 12 & dep_delay >60) |> arrange(desc(distance))
# 8. Selecting colums
flights |> select(year, month, day, dep_delay, arr_delay)
flights |> filter(month == 12 & dep_delay > 60) |> arrange(desc(distance)) |> select(month, day, dep_delay, dest, distance)
flights |> select(year:day)
flights |> select(-year)
flights |> select(-(year:day))
flights |> select(starts_with("dep"))
flights |> select(ends_with("delay"))
flights |> select(contains("time"))
# Exercise 4
flights |> select(starts_with("arr"))
flights |> select(-(year:day))
flights |> select(contains("delay"))
flights |> 
  filter(dest == "LAX") |> 
  arrange(desc(arr_delay)) |> 
  select("month", "day", "dest", "arr_delay")
# 9. Creating new variables
flights |>
  mutate(gain = dep_delay - arr_delay) |>
  select(dep_delay, arr_delay, gain)
flights |>
  mutate(gain = dep_delay - arr_delay, hours = air_time / 60,
  speed = distance / hours) |>
  select(distance, air_time, hours, speed, gain)
# Exercise 5
flights |>
  mutate(distance_km = distance * 1.60934) |>
  select(distance, distance_km)
flights |>
  mutate(distance_km = distance * 1.60934,
  hours = air_time / 60,
  speed_kmh = distance_km / hours) |>
  select(hours, distance_km, speed_kmh)
flights |>
  filter(dest == "LAX") |>
  mutate(distance_km = distance * 1.60934,
  hours = air_time / 60,
  speed_kmh = distance_km / hours) |>
  select(month, day, dest, speed_kmh) |>
  arrange(desc(speed_kmh)) 
# 10. Removing duplicates
flights |> distinct(dest)
flights |> distinct(origin, dest)
flights |> distinct(dest, .keep_all = TRUE)
# Exercise 6
flights |> distinct(dest)
flights |> distinct(carrier)
flights |> distinct(dest, origin, .keep_all = TRUE)
# 11. Renaming columns
flights |> rename( departure_delay = dep_delay,
  arrival_delay = arr_delay)
# Exercise 7
flights |> rename(destination = dest, departure_airport = origin,
                  flight_duration = air_time) |>
  select(destination, departure_airport, flight_duration)
# 12. Relocating columns
flights |> relocate(dest, origin)
flights |> relocate(dest, .before = year)
flights |> relocate(dest, .after = day)
# Exercise 8
flights |> relocate(air_time, distance)
flights |> relocate(arr_delay, .after = dep_delay)
flights |> rename(destination = dest) |>
  relocate(destination, .before = month)
# 13. Grouping data
flights |> group_by(month)
flights |> group_by(carrier)
# 14. Summarizing data
flights |> summarize(mean_delay = mean(dep_delay, na.rm = TRUE))
flights |> 
  group_by(month) |>
  summarize(mean_delay = mean(dep_delay, na.rm = TRUE)) |>
  arrange(mean_delay)
# Exercise 9                      
flights |>
  group_by(carrier) |>
  summarise(mean_delay = mean(arr_delay, na.rm =TRUE)) |>
  arrange(desc(mean_delay))
# 15. Multiple summary statistics
flights |>
  group_by(carrier) |>
  summarize(
    total_flights = n(),
    mean_delay = mean(arr_delay, na.rm = TRUE),
    median_delay = median(arr_delay, na.rm = TRUE),
    max_delay = max(arr_delay, na.rm = TRUE),
    min_delay = min(arr_delay, na.rm = TRUE))
# Exercise 10
flights |>
  group_by(month) |>
  summarise(total_flights = n(),
            mean_delay = mean(dep_delay, na.rm = TRUE),
            median_delay = median(dep_delay, na.rm = TRUE),
            max_delay = max(dep_delay, na.rm = TRUE)) |>
  arrange(desc(total_flights))
# 16. Selecting specific rows
flights |> slice_max(dep_delay, n = 5)           
flights |> slice_min(dep_delay, n = 5)
flights |>
  group_by(month) |>
  slice_max(dep_delay, n = 1, with_ties = FALSE) |>
  select(month, day, dep_delay)
# Exercise 11
flights |> slice_max(arr_delay, n = 10)
flights |> 
  group_by(month) |>
  slice_max(air_time, n = 3, with_ties = FALSE)

flights |> 
  group_by(carrier) |> 
  summarise(total_flights = n(),
  mean_delay = mean(dep_delay, na.rm =TRUE)) |>
  slice_max(mean_delay, n = 5)
  
# Chapter 4 - Workflow: Code Style
library(tidyverse)
library(nycflights13)
# 1. Object names
mean_delay <- 10
total_flights <- 100
patient_age <- 25
gene_expression <- 3.5
# 2. Spaces
x <- 10
y <- 20
z <- x + y
c(1, 2, 3, 4)
mean(c(1, 2, 3), na.rm = TRUE)
# Exercise 1
patient_age <- 25
gene_expression <- c(2, 4, 6, 8, 10)
mean_expression <- mean(gene_expression,na.rm = TRUE)
# 3. Pipes and indentation
flights |>
  filter(month == 1) |>
  group_by(carrier) |>
  summarise(
    mean_delay = mean(dep_delay, na.rm = TRUE)
    )
# Exercise 2
flights |>
  filter(dest == "LAX") |>
  group_by(month) |>
  summarise(mean_delay = mean(arr_delay, na.rm = TRUE)) |>
  arrange(desc(mean_delay))
