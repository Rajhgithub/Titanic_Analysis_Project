# Titanic Survival Analysis

# Install required packages
packages <- c("tidyverse", "ggplot2")
installed <- packages %in% rownames(installed.packages())
if (any(!installed)) install.packages(packages[!installed])

# Load libraries
library(tidyverse)

# Load dataset
data <- read.csv("data/titanic.csv")

# Preview dataset
head(data)
str(data)
summary(data)

# Data Cleaning
# Handle missing Age values (replace with median)
data$Age[is.na(data$Age)] <- median(data$Age, na.rm = TRUE)

# Convert categorical variables
data$Survived <- factor(data$Survived, labels = c("No", "Yes"))
data$Pclass <- factor(data$Pclass, labels = c("1st", "2nd", "3rd"))
data$Sex <- as.factor(data$Sex)


# Graphical Analysis
# 1. Survival count
ggplot(data, aes(x = Survived, fill = Survived)) +
  geom_bar() +
  labs(title = "Titanic Survival Count") +
  theme_minimal()

# 2. Survival by Gender
ggplot(data, aes(x = Sex, fill = Survived)) +
  geom_bar(position = "dodge") +
  labs(title = "Survival by Gender") +
  theme_minimal()

# 3. Survival by Passenger Class
ggplot(data, aes(x = Pclass, fill = Survived)) +
  geom_bar(position = "dodge") +
  labs(title = "Survival by Passenger Class") +
  theme_minimal()

# 4. Age distribution by Survival
ggplot(data, aes(x = Survived, y = Age, fill = Survived)) +
  geom_boxplot() +
  labs(title = "Age Distribution by Survival") +
  theme_minimal()


# Graph
p1 <- ggplot(data, aes(x = Age, fill = Survived)) +
  geom_histogram(binwidth = 5)

print(p1) 


# 5. Heatmap - Survival by Class & Gender
ggplot(data, aes(x = Pclass, y = Sex, fill = Survived)) +
  geom_tile() +
  labs(title = "Survival by Gender and Class") +
  theme_minimal()

# Save cleaned dataset
write.csv(data, "data/titanic_clean.csv", row.names = FALSE)

print("Analysis complete. Cleaned dataset saved in data/titanic_clean.csv")
