#Perform a one-sample t-test to check if the mean mpg in mtcars differs from 20
t.test(mtcars$mpg, mu = 20)

#Compare Petal.Width across Species in iris using ANOVA
anova_model <- aov(Petal.Width ~ Species, data = iris)
summary(anova_model)


#Find the correlation between mpg and hp in mtcars
cor(mtcars$mpg, mtcars$hp)

#Perform a paired t-test on Sepal.Length and Sepal.Width in iris
t.test(iris$Sepal.Length, iris$Sepal.Width, paired = TRUE)

#Check if Ozone and Temp in airquality are significantly correlated
cor.test(airquality$Ozone, airquality$Temp, use = "complete.obs")
