#Count how many missing values are present in the airquality dataset.
data("airquality")
sum(is.na(airquality))

#Replace missing values in Ozone with the median instead of mean
airquality$Ozone[is.na(airquality$Ozone)] <- median(airquality$Ozone, na.rm = TRUE)

#Create a duplicate dataset from mtcars and remove the duplicates
mtcars_dup <- rbind(mtcars, mtcars)   # create duplicate dataset
mtcars_unique <- unique(mtcars_dup)   # remove duplicates

#Convert all car names in mtcars row names to uppercase
rownames(mtcars) <- toupper(rownames(mtcars))

#Convert the Species column in iris dataset into numeric codes (1, 2, 3)
iris$Species_num <- as.numeric(iris$Species)

