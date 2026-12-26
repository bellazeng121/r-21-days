# Day 2: Data Visualization
# R for Data Science_Chapter 1
# Learning data visualization with ggplot2
# 1. Load packages
library(tidyverse)
library(palmerpenguins)
# 2. Explore the penguins dataset
penguins
View(penguins)
glimpse(penguins)
nrow(penguins)
ncol(penguins)
penguins$species
penguins$body_mass_g
penguins$flipper_length_mm
penguins$body_mass_g[1]
# 3.Creating a ggplot
ggplot(data=penguins)
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))+geom_point()
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g,color=species))+geom_point()
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g,shape=species))+geom_point()
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g,color=species,shape=species))+geom_point()
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g,color=species))+geom_point(size=3,alpha=0.5)
# Exercise 1
ggplot(data=penguins, mapping=aes(x=bill_length_mm, y=bill_depth_mm, color=species, shape=species))+geom_point(size=3,alpha=0.6)
# 5. Adding a trend line
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))+geom_point()+geom_smooth(method="lm")
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g,color=species))+geom_point()+geom_smooth(method="lm")
# 6. Local mapping
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))+geom_point(aes(color=species))+geom_smooth(method="lm",se=FALSE)
# 7. Adding labels
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))+geom_point(aes(color=species, size=2, alpha=0.6))+geom_smooth(method="lm",se=FALSE)+labs(title ="Flipper Length and Body Mass", subtitle ="Comparison across three penguin species", x="Flipper Length (mm)",y="Body Mass (g)", color="Species", caption="Source: Palmer Penguins")+theme_classic()
ggplot(data=penguins, mapping=aes(x=flipper_length_mm, y=body_mass_g))+geom_point(aes(color=species), size=2, alpha=0.6)+geom_smooth(method="lm",se=FALSE, color="black")+labs(title ="Relationship Between Flipper Length and Body Mass", subtitle ="Adelie, Chinstrap and Gentoo Penguins", x="Flipper Length (mm)",y="Body Mass (g)", color="Species", caption="Source: Palmer Penguins")+theme_classic()
# 8. Bar plot
ggplot(data = penguins,mapping = aes(x = species)) +geom_bar()
ggplot(data = penguins,mapping = aes(x = species, fill = species)) +geom_bar()       
# 9. Histogram
ggplot(data = penguins, mapping = aes(x = body_mass_g))+geom_histogram()
ggplot(data = penguins, mapping = aes(x = body_mass_g))+geom_histogram(binwidth = 200, fill = "skyblue", color = "white" )
ggplot(data = penguins, mapping = aes(x = body_mass_g))+geom_histogram(bins = 15, fill = "pink", color = "black" )
# Exercise 2
ggplot(data = penguins, mapping = aes(x = flipper_length_mm))+geom_histogram(binwidth = 5, fill = "pink",color="white")+labs(title = "Distribution of Penguin Flipper Length", x = "Flipper Length (mm)", y = "Count")+theme_classic()
# 10. Boxplot
ggplot(data = penguins, mapping = aes(x = species, y = body_mass_g, fill = species))+geom_boxplot()+theme_classic()
# 11. Save the boxplot
ggsave(filename = "penguin_boxplot.png", width = 8, height = 6, dpi = 300)
