
# Assigning variables using combine function
name <- c ("Greg", "Paul", "Kim")
age <- c (47, 52, 34)
gender <- c("M", "M", "F")

# Assigning a data frame to a variable
friends <- data.frame(name, age, gender)

# This means I want to list 
friends$name

# Selects all rows and columns 
friends[ , ]

# Selects all rows and columns 
friends[1,1:3]

friends[friends$age<50,1:2]

# You only need to run this once in your machine
install.packages("tidyverse")

# tidyverse package 
library(tidyverse)

friends %>%
  select(name, age) %>%
  filter(age < 50) 
  arrange(age)