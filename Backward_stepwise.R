getwd()
setwd('/Users/pratham/Desktop/24tri2/BigData')
# Load necessary libraries
install.packages("pdp")
library(pdp)
library(tidyverse)
library(MASS)
library(modelr)
library(car)
library(moments)
library(tidymodels)
library(inspectdf)
library(ISLR)
library(nnet)
library(caret)
library(randomForest)
library(mlr)
library(randomForestExplainer)


# Load acar# Load and clean the data
data <- read_csv("/Users/pratham/Desktop/24tri2/BigData/Mental Health Dataset.csv")
data <- na.omit(data)
data$Days_Indoors <- as.factor(data$Days_Indoors)
data$Growing_Stress <- as.factor(data$Growing_Stress)
data$Changes_Habits<-as.factor(data$Changes_Habits)
data$Mood_Swings<-as.factor(data$Mood_Swings)
data$Coping_Struggles<-as.factor(data$Coping_Struggles)
data$Social_Weakness<-as.factor(data$Social_Weakness)
data$Work_Interest<-as.factor(data$Work_Interest)


set.seed(1896985)  # For reproducibility
split<-sample_n(data,287152, replace= FALSE)
i_s=initial_split(data, prop = 3/4)
data_test=testing(i_s)
data_train=training(i_s)



model1 <- multinom(Days_Indoors ~ Growing_Stress + Changes_Habits + Mood_Swings + Coping_Struggles + Social_Weakness + Work_Interest, data = data_train)
model1
summary(model1)
predictions_prob <- predict(model1, newdata = data_train, type = "probs")
predictions_prob
# Predict class labels
predictions_class <- predict(model1, newdata = data_train, type = "class")
predictions_class
cm <- confusionMatrix(predictions_class, data_test$Days_Indoors)
cm
mat<-bind_cols(Days_Indoors=data_train$Days_Indoors,preds_prob=predictions_prob,preds1= predictions_class)
mat


roc_curve(data = mat, truth = Days_Indoors, preds_prob)%>%autoplot()
summary_model<-summary(model1)

# Extract the coefficients and standard errors
coefficients <- summary_model$coefficients
standard_errors <- summary_model$standard.errors

# Compute z-values
z_values <- coefficients / standard_errors

# Compute p-values
p_values <- 2 * (1 - pnorm(abs(z_values)))

p_values

# Combine coefficients, standard errors, z-values, and p-values into a data frame
result <- data.frame(
  Coefficients = coefficients,
  Std_Errors = standard_errors,
  P_values = p_values
)


result


rf_model <- randomForest(Days_Indoors ~ Growing_Stress + 
                           Changes_Habits + Mood_Swings + 
                           Coping_Struggles + 
                           Social_Weakness + Work_Interest,
                         data = data_train, 
                        ntree = 100, random_state = 42)

y_pred <- predict(rf_model, newdata = data_train)
y_prob<-predict(rf_model, newdata = data_train, type = "prob")
conf_matrix <- confusionMatrix(y_pred, data_train$Days_Indoors)
conf_matrix

matrf<-bind_cols(Days_Indoors=data_train$Days_Indoors,preds_prob=y_prob,preds1= y_pred)
matrf


roc_curve(data = matrf, truth = Days_Indoors, preds_prob)%>%autoplot()
roc_curve(data = mat, truth = Days_Indoors, preds_prob)%>%autoplot()










rf_model
summary(rf_model)

varImp(rf_model)

importance(rf_model)
varImpPlot(rf_model)

png("varImpPlot.png", width = 1000, height = 800)
varImpPlot(rf_model)
dev.off()







summary_model<-summary(model1)
summary_model
# Extract the coefficients and standard errors
coefficients <- summary_model$coefficients
standard_errors <- summary_model$standard.errors

# Compute z-values
z_values <- coefficients / standard_errors

# Compute p-values
p_values <- 2 * (1 - pnorm(abs(z_values)))

p_values


importance <- importance(rf_model, type = 1)
importance





cv_splits <- vfold_cv(data, v = 10)

# Initialize an empty list to store results
results <- list()

# Perform k-fold cross-validation manually

y_pred <- predict(rf_model, newdata = data_test)
y_pred
conf_matrix <- confusionMatrix(y_pred, data_test$Days_Indoors)
conf_matrix

pdp_growing_stress <- partial(rf_model, pred.var = "Growing_Stress", plot = TRUE, prob = TRUE, which.class = 1)
pdp_growing_stress

 partial(rf_model, pred.var = "Work_Interest", plot = TRUE, prob = TRUE, which.class = 1)

# Partial dependence plot for Changes_Habits
 partial(rf_model, pred.var = "Changes_Habits", plot = TRUE, prob = TRUE, which.class = 1)

# Partial dependence plot for Mood_Swings
 partial(rf_model, pred.var = "Mood_Swings", plot = TRUE, prob = TRUE, which.class = 1)

# Partial dependence plot for Social_Weakness
  partial(rf_model, pred.var = "Social_Weakness", plot = TRUE, prob = TRUE, which.class = 1)

# Partial dependence plot for Coping_Struggles
  partial(rf_model, pred.var = "Coping_Struggles", plot = TRUE, prob = TRUE, which.class = 1)


importance(rf_model2)





##################  POST COVID  ############################

data1 <- read_csv("/Users/pratham/Desktop/24tri2/BigData/mental_health_finaldata_1.csv")
data1 <- na.omit(data1)
data1$Days_Indoors <- as.factor(data1$Days_Indoors)
data1$Growing_Stress <- as.factor(data1$Growing_Stress)
data1$Changes_Habits<-as.factor(data1$Changes_Habits)
data1$Mood_Swings<-as.factor(data1$Mood_Swings)
data1$Coping_Struggles<-as.factor(data1$Coping_Struggles)
data1$Social_Weakness<-as.factor(data1$Social_Weakness)
data1$Work_Interest<-as.factor(data1$Work_Interest)
data1$Quarantine_Frustrations<-as.factor(data1$Quarantine_Frustrations)
data1
set.seed(1896985)  # For reproducibility
i_s1=initial_split(data1, prop = 3/4)
data_test1=testing(i_s1)
data_train1=training(i_s1)
data_train1
model2 <- multinom(Days_Indoors ~ Growing_Stress + Changes_Habits + Mood_Swings + Coping_Struggles + Social_Weakness + Work_Interest, data = data_train1)
model2
summary(model2)
predictions_prob1 <- predict(model2, newdata = data_train1, type = "probs")
predictions_prob1
# Predict class labels
predictions_class1 <- predict(model2, newdata = data_train1, type = "class")
predictions_class1
cm1 <- confusionMatrix(predictions_class1, data_train1$Days_Indoors)
cm1
multi_post<-bind_cols(Days_Indoors=data_train1$Days_Indoors,preds_prob=predictions_prob1,preds1= predictions_class1)
multi_post


roc_curve(data = multi_post, truth = Days_Indoors, preds_prob)%>%autoplot()
summary_model
summary_model1<-summary(model2)

# Extract the coefficients and standard errors
coefficients1 <- summary_model1$coefficients
standard_errors1 <- summary_model1$standard.errors

# Compute z-values
z_values1<- coefficients1 / standard_errors1

# Compute p-values
p_values1 <- 2 * (1 - pnorm(abs(z_values1)))

p_values1

# Combine coefficients, standard errors, z-values, and p-values into a data frame
result <- data.frame(
  Coefficients = coefficients,
  Std_Errors = standard_errors,
  P_values = p_values
)


result



rf_model2 <- randomForest(Days_Indoors ~ Growing_Stress + 
                           Changes_Habits + Mood_Swings + 
                           Coping_Struggles + 
                           Social_Weakness + Work_Interest,
                         data = data_train1, 
                         ntree = 10, maxnodes= 50,random_state = 43)

y_pred2 <- predict(rf_model2, newdata = data_train1)
y_probs<-predict(rf_model2, newdata = data_train1, type = "prob")

conf_matrix2<- confusionMatrix(y_pred2, data_train1$Days_Indoors)
conf_matrix2

rf_post<-bind_cols(Days_Indoors=data_train1$Days_Indoors,
                      preds_prob=y_probs,
                      preds1= y_pred2)
multi_post


roc_curve(data = multi_post, 
          truth = Days_Indoors, preds_prob)%>%
  autoplot()





rf_model2
summary(rf_model1)


