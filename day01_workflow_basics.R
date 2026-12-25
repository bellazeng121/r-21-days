# Day 1: Workflow Basics
# Date: December 17, 2026
# R for Data Science - Chapter 2
# Learning basic R syntax and functions
# 1. Arithmetic operators
10+5
10-5
10*5
10/5
2^3
2+3*4
(2+3)*4
# Exercise 1:Mutation frequency
(30/200)*100
# 2.Assignment operator
x<-3*4
x
x<-3*4
x
x+5
x
x<-x+5
x
# Exercise 2: Mutation frequency using assignment
total_sample <-200
mutated_sample <-50
mutation_frequency <-(mutated_sample/total_sample)*100
mutation_frequency
# 3. Object naming
mutation_count <-50
Mutation_count <-100
mutation_count
Mutation_count
# 4. Vectors
patient_age <- c(45,52,61,38,70)
patient_age
patient_age +1
# Character vector
genes <- c("TP53","BRCA1","BRCA2","PIK3CA")
genes
genes[1]
genes[3]
# 5. Functions and arguments
seq(from =1, to =10)
seq(from=0, to=20, by=5)
# Sine function
sin(pi/2)
pi
# Basic data analysis functions
mutation_count <- c(10,20,30,40,200)
rm(Mutation_count)
sum(mutation_count)
mean(mutation_count)
median(mutation_count)
length(mutation_count)
min(mutation_count)
max(mutation_count)
average_mutations <- mean(mutation_count)
average_mutations
seq(from=0, to=100, length.out=5)
seq(from=0, to=50, by=10)
seq(from=0, to=50,length.out=6)
my_variable<-10
# 7. Days 1 Final Practice
# Breast cancer mutation analysis
patient_id <- c("P01","P02","P03","P04","P05")
patient_age <- c(45,52,61,38,70)
mutation_count <-c(12,28,35,15,110)
total_patient <- length(patient_id)
total_patient
sum(mutation_count)
mean(patient_age)
average_age<-mean(patient_age)
median(mutation_count)
average_age
mutation_count[3]
seq(from=0, to=28, by=7)
seq(from=0, to=28, length.out=5)
total_sample<-200
mutated_sample<-40
mutation_frequency<-(mutated_sample/total_sample)*100
mutated_sample<-80
mutation_frequency
