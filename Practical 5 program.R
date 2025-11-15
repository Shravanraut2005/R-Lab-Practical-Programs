#Perform binning on Sepal.Length from iris into categories: Short, Medium, Long
iris$SepalLengthCat <- cut(
  iris$Sepal.Length,
  breaks = 3,                       # split into 3 equal-width bins
  labels = c("Short", "Medium", "Long")
)

#Convert Species column in iris into dummy variables (One-Hot Encoding)
library(dplyr)
library(tidyr)

iris_dummies <- iris %>%
  mutate(id = row_number()) %>%
  pivot_wider(names_from = Species,
              values_from = Species,
              values_fn = length,
              values_fill = 0)
#Normalize the mpg column in mtcars dataset (Min-Max Normalization)
mtcars$mpg_normalized <- (mtcars$mpg - min(mtcars$mpg)) /
  (max(mtcars$mpg) - min(mtcars$mpg))

#Standardize the Sepal.Width column in iris (Z-Score Standardization)
iris$SepalWidth_z <- scale(iris$Sepal.Width)

#Create a new feature in mtcars: efficiency = mpg / hp
mtcars$efficiency <- mtcars$mpg / mtcars$hp
