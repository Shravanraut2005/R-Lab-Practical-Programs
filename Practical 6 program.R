#Create a histogram of mpg from the mtcars dataset
hist(mtcars$mpg,
     main = "Histogram of MPG",
     xlab = "Miles Per Gallon",
     col = "lightblue",
     border = "black")

#Generate a scatterplot of hp vs wt from mtcars
plot(mtcars$wt, mtcars$hp,
     main = "Scatterplot of HP vs Weight",
     xlab = "Weight (1000 lbs)",
     ylab = "Horsepower",
     pch = 19,
     col = "darkgreen")

#Draw a boxplot of Ozone values from the airquality dataset
boxplot(airquality$Ozone,
        main = "Boxplot of Ozone Levels",
        ylab = "Ozone",
        col = "orange")

#Find the correlation between Sepal.Length and Sepal.Width in iris
cor(iris$Sepal.Length, iris$Sepal.Width)

#Create a pair plot of the first four columns of mtcars
pairs(mtcars[, 1:4],
      main = "Pair Plot of First Four Variables in mtcars")
