#Calculate the mean, median, mode, and standard deviation of Petal.Width from iris
# Mean
mean(iris$Petal.Width)

# Median
median(iris$Petal.Width)

# Mode function
get_mode <- function(x) {
  ux <- unique(x)
  ux[which.max(tabulate(match(x, ux)))]
}

get_mode(iris$Petal.Width)

# Standard Deviation
sd(iris$Petal.Width)

#Draw a histogram of mpg from the mtcars dataset
hist(mtcars$mpg,
     main = "Histogram of MPG",
     xlab = "MPG",
     ylab = "Frequency",
     col = "lightblue",
     border = "black")

#Create a scatterplot of hp vs mpg from mtcars
plot(mtcars$hp, mtcars$mpg,
     main = "Scatterplot of HP vs MPG",
     xlab = "Horsepower (HP)",
     ylab = "Miles Per Gallon (MPG)",
     pch = 19,
     col = "blue")


#Generate a boxplot for Ozone in the airquality dataset
boxplot(airquality$Ozone,
        main = "Boxplot of Ozone Levels",
        ylab = "Ozone",
        col = "orange")


#Find the variance of Sepal.Width in the iris dataset
var(iris$Sepal.Width)
