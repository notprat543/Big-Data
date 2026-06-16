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
i_s



model1 <- multinom(Days_Indoors ~ Growing_Stress + Changes_Habits + Mood_Swings + Coping_Struggles + Social_Weakness + Work_Interest, data = data_train)

predictions_prob <- predict(model1, newdata = data_test, type = "probs")
predictions_prob
# Predict class labels
predictions_class <- predict(model1, newdata = data_test, type = "class")
predictions_class
mat<-bind_cols(Days_Indoors=data_test$Days_Indoors,preds_prob=predictions_prob,preds1= predictions_class)
mat


rf_model <- randomForest(Days_Indoors ~ Growing_Stress + 
                           Changes_Habits + Mood_Swings + 
                           Coping_Struggles + 
                           Social_Weakness + Work_Interest,
                         data = data_train, 
                         ntree = 100, random_state = 42)

y_pred <- predict(rf_model, newdata = data_test)
y_prob<-predict(rf_model, newdata = data_test, type = "prob")


matrf<-bind_cols(Days_Indoors=data_test$Days_Indoors,preds_prob=y_prob,preds1= y_pred)
matrf



roc_matrfpre <- roc_curve(data = matrf, truth = Days_Indoors, preds_prob)
roc_matpre <- roc_curve(data = mat, truth = Days_Indoors, preds_prob)

# Add a column to distinguish between the two ROC curves
roc_matrfpre$Model <- 'Random forest model'
roc_matpre$Model <- 'Multinomial logistic regression model'
roc_matrfpre
# Combine the two ROC data frames
roc_combined <- bind_rows(roc_matrfpre, roc_matpre)
roc_combined
# Plot the combined ROC curves
ggplot(roc_combined, aes(x = 1 - specificity, y = sensitivity, color = Model)) +
  geom_path() +
  geom_abline(linetype = "dashed") +
  labs(title = "ROC Curves for the pre-COVID dataset",
       x = "1 - Specificity",
       y = "Sensitivity") +
  theme_minimal() +theme(legend.position = "bottom")+
  scale_color_manual(values = c("Random forest model" = "lightpink", "Multinomial logistic regression model" = "lightgreen"))





roc_matrf <- roc_curve(data = matrf, truth = Days_Indoors, preds_prob)
roc_mat <- roc_curve(data = mat, truth = Days_Indoors, preds_prob)
library(ggplot2)
# Create individual plots


# Combine the plots into one chart using patchwork
library(patchwork)
plot_matrf + plot_mat









#################POSTCOVID######################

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
predictions_prob1 <- predict(model2, newdata = data_test1, type = "probs")
predictions_prob1
# Predict class labels
predictions_class1 <- predict(model2, newdata = data_test1, type = "class")
predictions_class1

multi_post<-bind_cols(Days_Indoors=data_test1$Days_Indoors,multi_prob=predictions_prob1,preds1= predictions_class1)
multi_post



rf_model2 <- randomForest(Days_Indoors ~ Growing_Stress + 
                            Changes_Habits + Mood_Swings + 
                            Coping_Struggles + 
                            Social_Weakness + Work_Interest,
                          data = data_train1, 
                          ntree = 10, maxnodes= 50,random_state = 43)

y_pred2 <- predict(rf_model2, newdata = data_test1)
y_prob1s<-predict(rf_model2, newdata = data_test1, type = "prob")



rf_post<-bind_cols(Days_Indoors=data_test1$Days_Indoors,
                   multi_probs=y_prob1s,
                   preds2= y_pred2)
rf_post
multi_post

roc_postrf <- roc_curve(data = rf_post, truth = Days_Indoors, multi_probs)
roc_postmulti <- roc_curve(data = multi_post, truth = Days_Indoors, multi_prob)


# Add a column to distinguish between the two ROC curves
roc_postrf$Model <- 'Random forest model'
roc_postmulti$Model <- 'Multinomial logistic regression model'

# Combine the two ROC data frames
roc_combined1 <- bind_rows(roc_postrf, roc_postmulti)

# Plot the combined ROC curves
ggplot(roc_combined1, aes(x = 1 - specificity, y = sensitivity, color = Model)) +
  geom_path() +
  geom_abline(linetype = "dashed") +
  labs(title = "ROC Curves for the post-COVID dataset",
       x = "1 - Specificity",
       y = "Sensitivity") +
  theme_minimal() +theme(legend.position = "bottom")+
  scale_color_manual(values = c("Random forest model" = "lightpink", "Multinomial logistic regression model" = "lightgreen"))

#####################PDP#######################
pdp_growing_stress <- pdp::partial(rf_model2, pred.var = "Growing_Stress", 
                              plot = TRUE, rug = TRUE,
                              chull = TRUE)
pdp_growing_stress
pdp_growing_stress <- partial(rf_model2, pred.var = "Growing_Stress", 
                              train = data_train1)

autoplot(pdp_growing_stress) + ggtitle("Partial Dependence Plot: Growing_Stress")


