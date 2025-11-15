#Build a logistic regression model predicting am (0 = automatic, 1 = manual) in mtcars using hp and wt
model_log <- glm(am ~ hp + wt, data = mtcars, family = binomial)
summary(model_log)

#Construct a decision tree to classify Species in the iris dataset
library(rpart)
library(rpart.plot)

tree_model <- rpart(Species ~ ., data = iris, method = "class")
rpart.plot(tree_model)

#Calculate confusion matrix and accuracy for Q1 (logistic regression model)
pred_prob <- predict(model_log, type = "response")
pred_class <- ifelse(pred_prob > 0.5, 1, 0)

table(Predicted = pred_class, Actual = mtcars$am)

mean(pred_class == mtcars$am)

#Plot the ROC curve for the logistic regression model in Q1
library(pROC)

roc_obj <- roc(mtcars$am, pred_prob)
plot(roc_obj, main = "ROC Curve for Logistic Regression")
auc(roc_obj)   # AUC value

#Compare logistic regression and decision tree performance on the iris dataset
library(nnet)

log_iris <- multinom(Species ~ ., data = iris)
log_pred <- predict(log_iris)
log_acc <- mean(log_pred == iris$Species)
log_acc

#Decision Tree Accuracy
tree_pred <- predict(tree_model, type = "class")
tree_acc <- mean(tree_pred == iris$Species)
tree_acc

#Comparison
data.frame(
  Model = c("Logistic Regression", "Decision Tree"),
  Accuracy = c(log_acc, tree_acc)
)

