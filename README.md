Impact of COVID-19 on the relationship between mental health and indoor confinement

Introduction 
This project explores how COVID-19 has impacted the relationship between prolonged indoor confinement and mental health by examining datasets before and after the pandemic (Jikadara 2024; Salehin & Nazrul 2024). The analysis offers insights into the impact of quarantine on mental well-being and aims to contribute to ongoing efforts to improve mental health globally. 

Data pre-processing
The datasets were cleaned to ensure consistency. No missing values were observed in the post-COVID dataset. However, rows with missing values observed in the pre-COVID dataset were removed. Additionally, all variables of interest are categorical, so they were converted to factors for modelling, so no imputation or scaling techniques were used. 

Data Analysis
In the exploratory analysis of these datasets, it was determined that Key variables in both datasets include Days_Indoors and mental health indicators: Growing_Stress, Mood_Swings, Change_Habits, Work_Interest, Social_Weakness, and Coping_Struggles. Quarantine_frustrations is another key variable in the post-COVID dataset. Additionally, significant correlations were observed between Days Indoors and mental health indicators in the pre-COVID dataset, while no significant associations were observed in the post-COVID dataset.

Modelling
All variables of interest are categorical, with more than two levels (except for Coping_Struggles). Therefore, multinomial logistic regression and random forest were used to analyse pre-COVID and post-COVID datasets. To account for class imbalance, balanced accuracy was selected as the performance metric. 10-fold cross-validation was used on these datasets to determine the most effective configurations. Initially, multinomial logistic regression models were developed with Days_Indoors as the predictor and each mental health indicators as the response variable. These models showed limited accuracy, ranging from 36% to 43%, making them unreliable for predictions. Hence, models were developed with Days_Indoors as the response variable and all mental health indicators as the predictors. These models revealed that Growing_StressYes and Work_InterestYes were statistically significant in both the datasets at a 95% confidence level. However, the balanced accuracy had no significant improvement for the pre-COVID (51% to 57%) or post-COVID (47% to 53%) datasets.

Subsequently, random forest models were developed for both datasets These models significantly improved the balanced accuracies for the pre-COVID dataset, ranging from 78.06% to 81.04%. However, there was no improvement in the balanced accuracies for the post-COVID dataset despite hyperparameter tuning. 
  

Figure 1. ROC curves for multinomial regression model and random forest model for pre-COVID data


The ROC (Receiver Operating Characteristic) curves in figure 1 reveal that random forest models significantly improved performance for the pre-COVID data compared to the multinomial logistic regression models.
 
Figure 2. ROC curves for multinomial regression model and random forest model for post-COVID data


As seen in figure 2, all models for the post-COVID data have an AUC (Area Under the Curve) close to 0.5, indicating that these models lack discrimination ability and they are as good as random guessing (Narkhede 2018).

MeanDecreaseGini was used as the measure of variable importance and partial dependence plots were created to confirm the predictors' effects on the response variable. Considering these metrics, Growing_Stress and Work_Interest were revealed to be the most influential predictors for Days_Indoors in the pre-COVID dataset. In contrast, Mood_Swings and Changes_Habits were more influential in the post-COVID dataset. The pre-COVID data reveals that mental health indicators significantly impact indoor confinement.



Necessary improvements
The pre-COVID dataset consists of approximately 295,000 observations, whereas the post-COVID dataset contains only 850 observations. Therefore, it would be inappropriate to make assumptions or generalisations about the post-COVID data. The small size, coupled with class imbalance in the dataset may have attributed to the low accuracy observed across all models (Bradter et.al. 2022). Adjusting class weights by assigning more importance to minority classes may help counter class imbalance. 
Additionally, creating interaction terms between the mental health indicators may be insightful. For a comprehensive analysis, demographic factors like age and gender play an important role, but the pre-COVID dataset does not include age. Additionally, the pre-COVID dataset has a significantly higher proportion of male respondents (82.15%) compared to the female respondents (17.85%). For a robust analysis of the demographic, datasets with a balanced gender distribution and age information, along with mental health indicators may be required. 

Results
The primary challenges in this analysis were the smaller size of the post-COVID dataset and class imbalance. For future work, it would be beneficial to use datasets which have similar magnitude of observations, to assist generalisations and assumptions. Additionally, datasets should include proportionate gender distribution and additional demographic information for more comprehensive analysis. To address class-imbalance, metrics like precision and recall should be used alongside balanced accuracy and ROC-AUC to evaluate model performance. Stratified cross-validation may also help counter class imbalance. Although, this analysis fails to establish any relationship between the indoor confinement and mental health for the post-COVID dataset, the pre-COVID data analysis revealed that mental health indicators have a significant effect on days spent in indoor confinement. Specially factors like stress growth and interest in work play a significant role in prolonged indoor confinement.






















References

Bradter, U, Altringham, J D, Kunin , W E , Thom, T J, O’Connell, J, Benton, T G 2022
“Variable ranking and selection with random forest for unbalanced data”, Environmental Data Science, vol 1, doi: 10.1017/eds.2022.34

Jikadara B 2024, Mental Health Dataset, Kaggle, viewed 4 Jun 2024 <https://www.kaggle.com/datasets/bhavikjikadara/mental-health-dataset>

Narkhede, S 2018, Understanding AUC - ROC Curve, Towards Data Science, viewed 9 Aug 2024
<https://towardsdatascience.com/understanding-auc-roc-curve-68b2303cc9c5>

Salehin, I, Nazrul, A 2024, “The RHMCD-20 datasets for Depression and Mental Health Data Analysis with Machine Learning”, Mendeley Data, V2, doi: 10.17632/pxjmjyfdh2.2
<https://data.mendeley.com/datasets/pxjmjyfdh2/2>





