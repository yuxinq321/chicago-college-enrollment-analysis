#load the dataset 
setwd("D:/STAT 481")
dataset <- read.csv("CPS_ES-HS_ProgressReport_2011-2012.csv")


str(dataset)
summary(dataset)

data <- dataset[,c(8,9,10, 13,17,20,21,24, 25, 23)]
colnames(data)[1:10] <- c("x1","x2","x3","x4","x5","x6","x7","x8","x9","Y")
summary(data)

# Get descriptive statistics for all numeric columns
# Includes minimum, 1st Quantile, median,mean, 
#3rd Quantile, and Maximum for every variables
summary(data)

#Include variance, standard deviation, and sample sizes for every variables
library(psych)
describe(data)

#Frequency table of the indicator variables x9
x9_counts <- table(data$x9)
x9_counts
# 0   1 
# 312 243
barplot(x9_counts, main = "CPS School Data",
        xlab = "Probation", ylab = "Number of CPS schools")

#Histogram for each variables
par(mfrow = c(3, 4), mar = c(2, 2, 2, 2))
for(col in names(data)){
  hist(data[[col]], main = paste("Histogram of", col), ylab = col)
}
par(mfrow = c(1, 1))

##2 Multiple Linear Regression Analysis
data_clean <- na.omit(data)
MLR <- lm(Y~x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9, data = data_clean)
summary(MLR)

#VIF Check  
#Lists the VIF values for each variable individually
library(car)
vif_values <- vif(MLR)
print(vif_values)
# x1        x2        x3        x4        x5        x6        x7 
# 4.412981  1.875466  1.583707 29.289103 32.780012 11.587422  3.502900 
# x8        x9 
# 2.962817  2.832663 

# refit the model without x5
model_reduced1 <- lm(Y ~ x1 + x2 + x3 + x4 + x6 + x7 + x8 + x9, data = data_clean)
vif(model_reduced1)
# x1        x2        x3        x4        x6        x7        x8 
# 4.395634  1.873523  1.557304 11.901912  9.180288  3.423573  2.890060 
# x9 
# 2.703349

#refit the model without x4 and x5
model_reduced2 <- lm(Y ~ x1 + x2 + x3 + x6 + x7 + x8 + x9, data = data_clean)
vif(model_reduced2)
# x1       x2       x3       x6       x7       x8       x9 
# 4.395029 1.771837 1.542979 2.557268 3.172587 2.877598 2.680117 

#2.2 Initial Regression Model
MLR2 <- model_reduced2
summary(model_reduced2)
aov(model_reduced2)

#Model Assumption Check

#Linearity check
par(mfrow=c(3,3))
plot(x = data_clean$x1, y = MLR2$residuals, main = "x1")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x2, y = MLR2$residuals, main = "x2")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x3, y = MLR2$residuals, main = "x3")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x6, y = MLR2$residuals, main = "x6")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x7, y = MLR2$residuals, main = "x7")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x8, y = MLR2$residuals, main = "x8")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x9, y = MLR2$residuals, main = "x9")
abline(h=0, col = "red", lty = 2)
par(mfrow = c(1,1))
# Since the residuals are randomly scattered, it appears that the linearity condition is met

#Independence Check
#Since this is not a time-series data, we do not need to check this assumption.

#Normality Check
qqnorm(MLR2$residuals)
qqline(MLR2$residuals)
shapiro.test(MLR2$residuals)

#The normality assumption is met.

#Equal Variance Check
par(mfrow=c(2,2))
plot(MLR2)
par(mfrow = c(1,1))
#The equal variance assumption is met.

##Transformation on an Y Variable
library(MASS)
trans <- boxcox(Y ~ x1 + x2 + x6 + x7 + x8 + x9,
                data=data_clean,
                plotit=F,
                lambda = seq(-3, 3, by=0.125))

maxyentry <- which.max(trans$y) # obtain index number of largest y
trans$x[maxyentry] # obtain lambda value
#[1] 0

#For lambda = 0, use log transformation
#Add new column to data frame with transformed variable
data_clean$logy <- log(data_clean$Y)

##Analysis after transformation of Y
MLR3 <- lm(logy~x1 + x2 + x3 + x6 + x7 + x8 + x9, data=data_clean)
summary(MLR3)
anova(MLR3)

#Model Assumption Check after Transformation

#Linearity check
par(mfrow=c(3,3))
plot(x = data_clean$x1, y = MLR3$residuals, main = "x1")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x2, y = MLR3$residuals, main = "x2")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x3, y = MLR3$residuals, main = "x3")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x6, y = MLR3$residuals, main = "x6")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x7, y = MLR3$residuals, main = "x7")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x8, y = MLR3$residuals, main = "x8")
abline(h=0, col = "red", lty = 2)
plot(x = data_clean$x9, y = MLR3$residuals, main = "x9")
abline(h=0, col = "red", lty = 2)
par(mfrow = c(1,1))
#The linearity assumption is met.

#Independence Check
#Since this is not a time-series data, we do not require to check this assumption.

#Normality Check
qqnorm(MLR3$residuals)
qqline(MLR3$residuals)
shapiro.test(MLR3$residuals)
#The normality assumption is met.

#Equal Variance Check
par(mfrow=c(2,2))
plot(MLR3)
par(mfrow = c(1,1))
#The equal variance assumption is met.

#Hypothesis Tests
#Hypotheses: H_0: Beta_1 = Beta_2 =...= Beta_9 = 0
#            H_1: At least one Beta_j != 0

#Test Statistic
summary(MLR3) #view F-test results in the summary output
#F =2.647

#P-Value
#p-value = P(F>2.647)
pvalue <- 1 - pf(2.647, df1 = 6, df2 = 67)
pvalue#0.0260169

#Decision
#Since p-value < alpha = 0.05, Reject H_0

#Conclusion
#We conclude that there is at least one predictor which explains some of
#the variation of Y 

#Partial T- Test
summary(MLR3)# View individual t-test results in the summary output

#Test Beta_1
#Hypotheses: H_0:Beta_1 = 0
#            H_1:Beta_1 != 0

#Test Statistic
#t = 1.000

#P-value = 0.32085

#Decision: Since p-value(0.32085) is greater than significance level of 0.05,
#we do not reject H_0.

#Conclusion: There is evidence that x1 is not significant in predicting the
#response variable.


#Test Beta_2
#Hypotheses: H_0:Beta_2 = 0
#            H_1:Beta_2 != 0

#Test Statistic
#t = -1.783

#P-value = 0.07925

#Decision: Since p-value(0.07925) is greater than significance level of 0.05,
#we do not reject H_0.

#Conclusion: There is evidence that x2 is not significant in predicting the
#response variable.


#Test Beta_3
#Hypotheses: H_0:Beta_3 = 0
#            H_1:Beta_3 != 0

#Test Statistic
#t = -0.452

#P-value = 0.65264

#Decision: Since p-value(0.65264) is greater than significance level of 0.05,
#we do not reject H_0.

#Conclusion: There is evidence that x3 is not significant in predicting the
#response variable.

#Test Beta_6
#Hypotheses: H_0:Beta_6 = 0
#            H_1:Beta_6 != 0

#Test Statistic
#t = 2.246

#P-value = 0.02804

#Decision: Since p-value(0.02804) is below the significance level of 0.05,
#, reject H_0.

#Conclusion: There is evidence that x6 is significant in predicting the
#response variable.


#Test Beta_7
#Hypotheses: H_0:Beta_7 = 0
#            H_1:Beta_7 != 0

#Test Statistic
#t = 0.592

#P-value = 0.55572

#Decision: Since p-value(0.55572) is greater than significance level of 0.05,
#we do not reject H_0.

#Conclusion: There is evidence that x7 is not significant in predicting the
#response variable.


#Test Beta_8
#Hypotheses: H_0:Beta_8 = 0
#            H_1:Beta_8 != 0

#Test Statistic
#t = -2.674

#P-value = 0.00944

#Decision: Since p-value(0.00944) is below the significance level of 0.05,
#, reject H_0.

#Conclusion: There is evidence that x8 is significant in predicting the
#response variable.


#Test Beta_9
#Hypotheses: H_0:Beta_9 = 0
#            H_1:Beta_9 != 0

#Test Statistic
#t = 1.424

#P-value = 0.15911

#Decision: Since p-value(0.15911) is greater than significance level of 0.05,
#we do not reject H_0.

#Conclusion: There is evidence that x9 is not significant in predicting the
#response variable.

#Variable Selection: Backward Elimination
#include only the transformed Y in the dataset 
data1 <- data.frame(logy = data_clean$logy,x1 = data_clean$x1,
                    x2 = data_clean$x2, x3 = data_clean$x3,
                    x6 = data_clean$x6, x7 = data_clean$x7,
                    x8 = data_clean$x8,x9 = data_clean$x9) 
full <- lm(logy~.,data = data1)
MLR4 <-stepAIC(full, data = dataset1, direction = "backward" ) 
summary(MLR4)
anova(MLR4)

#Model Assumption Check for the Final Model

#Linearity Check
par(mfrow=c(2,2))
plot(x = data1$x2, y = MLR4$residuals, main ="x2")
abline(h=0, col = "red", lty = 2)
plot(x = data1$x6, y = MLR4$residuals, main ="x6")
abline(h=0, col = "red", lty = 2)
plot(x = data1$x8, y = MLR4$residuals, main ="x8")
abline(h=0, col = "red", lty = 2)
par(mfrow = c(1,1))
#The Normality assumption is met.

#Independence Check 
#Not required since not time-series data


#Normality Check
qqnorm(MLR4$residuals)
qqline(MLR4$residuals)
shapiro.test(MLR4$residuals)
#The normality assumption is met.

#Equal Variance Check (top left corner)
par(mfrow=c(2,2))
plot(MLR4)
par(mfrow = c(1,1))
#The normality assumption is met.

#VIF Check
vif(MLR4)
#no multicollinearity present







