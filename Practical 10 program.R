#Perform K-means clustering with K = 4 on the iris dataset and compare with species labels
set.seed(123)

iris_numeric <- iris[, 1:4]          # only numeric columns
k4_model <- kmeans(iris_numeric, centers = 4)

table(Cluster = k4_model$cluster, Species = iris$Species)

#Apply clustering on mtcars using mpg, hp, and wt. Interpret clusters
#Run K-means (K = 3 as default choice)
set.seed(123)

mtcars_sub <- mtcars[, c("mpg", "hp", "wt")]
k_mtcars <- kmeans(mtcars_sub, centers = 3)

k_mtcars$cluster

#Use the elbow method to find optimal number of clusters for iris
library(factoextra)

fviz_nbclust(iris_numeric, kmeans, method = "wss") +
  labs(title = "Elbow Method for Optimal K (iris)")

#Visualize clusters using PCA-based scatterplot (factoextra)
set.seed(123)
k3 <- kmeans(iris_numeric, centers = 3)

fviz_cluster(k3, data = iris_numeric,
             ellipse.type = "convex",
             geom = "point",
             main = "PCA Cluster Visualization (Iris)")

#Create a subset of iris with only Sepal.Length and Sepal.Width and cluster it
iris_small <- iris[, c("Sepal.Length", "Sepal.Width")]

set.seed(123)
k2 <- kmeans(iris_small, centers = 2)

plot(iris_small,
     col = k2$cluster,
     pch = 19,
     main = "K-means Clustering on Sepal Features")
points(k2$centers, col = 1:2, pch = 8, cex = 2)

