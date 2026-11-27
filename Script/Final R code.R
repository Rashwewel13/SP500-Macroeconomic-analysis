# Load libraries
install.packages("ggplot2")
install.packages("car")
install.packages("lmtest")
install.packages("olsrr")
install.packages("corrplot")
library(ggplot2)
library(car)
library(lmtest)
library(olsrr)
library(corrplot)

# Read dataset
data <- read.csv("Final Data Set 7-1.csv")

# Quick look
head(data)
summary(data)

#Histograms
hist(data$SP500, col="skyblue", breaks=20, 
     main="Histogram of S&P 500", xlab="S&P 500", probability=TRUE)
lines(density(data$SP500), col="red", lwd=2)
x <- seq(min(data$SP500), max(data$SP500), length = 100) 
y <- dnorm(x, mean = mean(data$SP500), sd = 
             sd(data$SP500)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2)) 

hist(data$Industrial_Production, col="skyblue", breaks=20, 
     main="Histogram of Industrial_Production ", xlab="Industrial_Production", probability=TRUE)
lines(density(data$Industrial_Production), col="red", lwd=2)
x <- seq(min(data$Industrial_Production), max(data$Industrial_Production), length = 100) 
y <- dnorm(x, mean = mean(data$Industrial_Production), sd = 
             sd(data$Industrial_Production)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))

hist(data$Producer_Price_Index, col="skyblue", breaks=20, 
     main="Histogram of Producer_Price_Index", xlab="Producer_Price_Index", probability=TRUE)
lines(density(data$Producer_Price_Index), col="red", lwd=2)
x <- seq(min(data$Producer_Price_Index), max(data$Producer_Price_Index), length = 100) 
y <- dnorm(x, mean = mean(data$Producer_Price_Index), sd = 
             sd(data$Producer_Price_Index)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))

hist(data$Federal_Funds_Effective_Rate, col="skyblue", breaks=20, 
     main="Histogram of Federal_Funds_Effective_Rate", xlab="Federal_Funds_Effective_Rate", probability=TRUE)
lines(density(data$Federal_Funds_Effective_Rate), col="red", lwd=2)
x <- seq(min(data$Federal_Funds_Effective_Rate), max(data$Federal_Funds_Effective_Rate), length = 100) 
y <- dnorm(x, mean = mean(data$Federal_Funds_Effective_Rate), sd = 
             sd(data$Federal_Funds_Effective_Rate)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))

hist(data$Personal_Income, col="skyblue", breaks=20, 
     main="Histogram of Personal_Income", xlab="Personal_Income", probability=TRUE)
lines(density(data$Personal_Income), col="red", lwd=2)
x <- seq(min(data$Personal_Income), max(data$Personal_Income), length = 100) 
y <- dnorm(x, mean = mean(data$Personal_Income), sd = 
             sd(data$Personal_Income)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))


hist(data$Consumer_Sentiment, col="skyblue", breaks=20, 
     main="Histogram of Consumer_Sentiment", xlab="Consumer_Sentiment", probability=TRUE)
lines(density(data$Consumer_Sentiment), col="red", lwd=2)
x <- seq(min(data$Consumer_Sentiment), max(data$Consumer_Sentiment), length = 100) 
y <- dnorm(x, mean = mean(data$Consumer_Sentiment), sd = 
             sd(data$Consumer_Sentiment)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))

hist(data$UNEMPLOYMENT_RATE, col="skyblue", breaks=20, 
     main="Histogram of UNEMPLOYMENT_RATE", xlab="UNEMPLOYMENT_RATE", probability=TRUE)
lines(density(data$UNEMPLOYMENT_RATE), col="red", lwd=2)
x <- seq(min(data$UNEMPLOYMENT_RATE), max(data$UNEMPLOYMENT_RATE), length = 100) 
y <- dnorm(x, mean = mean(data$UNEMPLOYMENT_RATE), sd = 
             sd(data$UNEMPLOYMENT_RATE)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))


hist(data$CONSUMER_PRICE_INDEX, col="skyblue", breaks=20, 
     main="Histogram of CONSUMER_PRICE_INDEX", xlab="CONSUMER_PRICE_INDEX", probability=TRUE)
lines(density(data$CONSUMER_PRICE_INDEX), col="red", lwd=2)
x <- seq(min(data$CONSUMER_PRICE_INDEX), max(data$CONSUMER_PRICE_INDEX), length = 100) 
y <- dnorm(x, mean = mean(data$CONSUMER_PRICE_INDEX), sd = 
             sd(data$CONSUMER_PRICE_INDEX)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))

hist(data$LN.GDP., col="skyblue", breaks=20, 
     main="Histogram of LN.GDP.", xlab="LN.GDP.", probability=TRUE)
lines(density(data$LN.GDP.), col="red", lwd=2)
x <- seq(min(data$LN.GDP), max(data$LN.GDP), length = 100) 
y <- dnorm(x, mean = mean(data$LN.GDP), sd = 
             sd(data$LN.GDP)) 
lines(x, y, col = "blue", lwd = 2, lty = 2) 
legend("topright",legend = c("Density", "Normal Curve"),col = c( "red","blue"),lwd = 2,lty = c(1, 
                                                                                               2))
#Boxplots
boxplot(data$SP500, col="skyblue", main="Boxplot of S&P 500")
boxplot(data$Industrial_Production, col="skyblue", main="Boxplot of Industrial_Production")
boxplot(data$Producer_Price_Index, col="skyblue", main="Boxplot of Producer_Price_Index")
boxplot(data$Federal_Funds_Effective_Rate, col="skyblue", main="Boxplot of Federal_Funds_Effective_Rate")
boxplot(data$Personal_Income, col="skyblue", main="Boxplot of Personal_Income")
boxplot(data$Consumer_Sentiment, col="skyblue", main="Boxplot of Consumer_Sentiment")
boxplot(data$UNEMPLOYMENT_RATE, col="skyblue", main="Boxplot of UNEMPLOYMENT_RATE")
boxplot(data$CONSUMER_PRICE_INDEX, col="skyblue", main="Boxplot of CONSUMER_PRICE_INDEX")
boxplot(data$LN.GDP., col="skyblue", main="Boxplot of LN.GDP.")

$Scatter plots
plot(data$UNEMPLOYMENT_RATE, data$SP500,
     main="Scatterplot: S&P 500 vs Unemployment Rate",
     xlab="Unemployment Rate", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ UNEMPLOYMENT_RATE, data=data), col="red", lwd=2)
corval1<-cor(data$UNEMPLOYMENT_RATE, data$SP500)
mtext(paste("Correlation =", round(corval1, 3)),side = 1, line = 4, col = "black") 

plot(data$Industrial_Production, data$SP500,
     main="Scatterplot: S&P 500 vs Industrial_Production",
     xlab="Industrial_Production", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ Industrial_Production, data=data), col="red", lwd=2)
corval2<-cor(data$Industrial_Production, data$SP500)
mtext(paste("Correlation =", round(corval2, 3)),side = 1, line = 4, col = "black") 


plot(data$Producer_Price_Index, data$SP500,
     main="Scatterplot: S&P 500 vs Producer_Price_Index",
     xlab="Producer_Price_Index", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ Producer_Price_Index, data=data), col="red", lwd=2)
corval3<-cor(data$Producer_Price_Index, data$SP500)
mtext(paste("Correlation =", round(corval3, 3)),side = 1, line = 4, col = "black") 


plot(data$Federal_Funds_Effective_Rate, data$SP500,
     main="Scatterplot: S&P 500 vs ",
     xlab="Federal_Funds_Effective_Rate", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ Federal_Funds_Effective_Rate, data=data), col="red", lwd=2)
corval4<-cor(data$Federal_Funds_Effective_Rate, data$SP500)
mtext(paste("Correlation =", round(corval4, 3)),side = 1, line = 4, col = "black") 

plot(data$Personal_Income, data$SP500,
     main="Scatterplot: S&P 500 vs Personal_Income",
     xlab="Personal_Income", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ , data=data), col="red", lwd=2)
corval5<-cor(data$Personal_Income, data$SP500)
mtext(paste("Correlation =", round(corval5, 3)),side = 1, line = 4, col = "black") 


plot(data$Consumer_Sentiment, data$SP500,
     main="Scatterplot: S&P 500 vs Consumer_Sentiment",
     xlab="Consumer_Sentiment", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ Consumer_Sentiment, data=data), col="red", lwd=2)
corval6<-cor(data$Consumer_Sentiment, data$SP500)
mtext(paste("Correlation =", round(corval6, 3)),side = 1, line = 4, col = "black") 

plot(data$UNEMPLOYMENT_RATE, data$SP500,
     main="Scatterplot: S&P 500 vs UNEMPLOYMENT_RATE",
     xlab="UNEMPLOYMENT_RATE", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ UNEMPLOYMENT_RATE, data=data), col="red", lwd=2)
corval7<-cor(data$UNEMPLOYMENT_RATE, data$SP500)
mtext(paste("Correlation =", round(corval7, 3)),side = 1, line = 4, col = "black") 


plot(data$CONSUMER_PRICE_INDEX, data$SP500,
     main="Scatterplot: S&P 500 vs CONSUMER_PRICE_INDEX",
     xlab="CONSUMER_PRICE_INDEX", ylab="S&P 500", col="blue")
abline(lm(SP500 ~CONSUMER_PRICE_INDEX , data=data), col="red", lwd=2)
corval8<-cor(data$CONSUMER_PRICE_INDEX, data$SP500)
mtext(paste("Correlation =", round(corval8, 3)),side = 1, line = 4, col = "black") 


plot(data$LN.GDP., data$SP500,
     main="Scatterplot: S&P 500 vs LN.GDP.",
     xlab="LN.GDP.", ylab="S&P 500", col="blue")
abline(lm(SP500 ~ LN.GDP., data=data), col="red", lwd=2)
corval9<-cor(data$LN.GDP., data$SP500)
mtext(paste("Correlation =", round(corval9, 3)),side = 1, line = 4, col = "black") 






#Correlation Analysis
cor_data <- data[,c("SP500","Industrial_Production","Producer_Price_Index",
                    "Federal_Funds_Effective_Rate","Personal_Income",
                    "Consumer_Sentiment","UNEMPLOYMENT_RATE",
                    "CONSUMER_PRICE_INDEX","LN.GDP.")]

cor_matrix <- cor(cor_data, use="complete.obs")
cor_matrix
corrplot(cor_matrix, method="color", type="upper", 
         addCoef.col="black", tl.col="black", tl.srt=45)



# Full model
model <- lm(SP500 ~ Industrial_Production + Producer_Price_Index +
              Federal_Funds_Effective_Rate + Personal_Income +
              Consumer_Sentiment + UNEMPLOYMENT_RATE +
              CONSUMER_PRICE_INDEX + LN_GDP, data=data)


summary(model)


#Checking model assumptions

#Checking Multicollinearity 
vif_values<- vif(model) 
vif_values
vif_df <- data.frame(Variable = names(vif_values),VIF = vif_values) 
ggplot(vif_df, aes(x = reorder(Variable, VIF), y = VIF)) + 
  geom_bar(stat = "identity", fill = "steelblue") + 
  geom_hline(yintercept = 5, color = "red", linetype = "dashed") + 
  geom_hline(yintercept = 10, color = "darkred", linetype = "dotted") + 
  coord_flip() + 
  labs(title = "Variance Inflation Factor (VIF) for Predictors", 
       x = "Variables", 
       y = "VIF Value") + 
  theme_minimal() 

#Addressing Multicollinearity 

# Model 1: Remove CPI
modelA <- lm(SP500 ~ Industrial_Production + Producer_Price_Index + 
               Federal_Funds_Effective_Rate + Personal_Income + 
               Consumer_Sentiment + UNEMPLOYMENT_RATE + LN_GDP, data = data)

# Model 2: Remove LN_GDP
modelB <- lm(SP500 ~ Industrial_Production + Producer_Price_Index + 
               Federal_Funds_Effective_Rate + Personal_Income + 
               Consumer_Sentiment + UNEMPLOYMENT_RATE +CONSUMER_PRICE_INDEX, data = data)
summary(modelA)$adj.r.squared
summary(modelB)$adj.r.squared

AIC(model1); BIC(model1)
AIC(model2); BIC(model2)

cor(predict(model1), data$SP500)
cor(predict(model2), data$SP500)

summary(modelA)
summary(modelB)


#We choose model B

#Linearity

# Scatter plot
# Fit simple linear regression with only Industrial_Production
model_simple <- lm(SP500 ~ Industrial_Production, data = data)

# Scatter plot
plot(data$Industrial_Production, data$SP500,
     main = "SP500 vs Industrial Production",
     xlab = "Industrial Production",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple, col = "red", lwd = 2)



model_simple2 <- lm(SP500 ~ Producer_Price_Index, data = data)

# Scatter plot
plot(data$Producer_Price_Index, data$SP500,
     main = "SP500 vs Producer_Price_Index",
     xlab = "Producer Price Index",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple2, col = "red", lwd = 2)

model_simple3 <- lm(SP500 ~ Federal_Funds_Effective_Rate, data = data)

# Scatter plot
plot(data$Federal_Funds_Effective_Rate, data$SP500,
     main = "SP500 vs Federal Funds Effective Rate",
     xlab = "Federal Funds Effective Rate",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple3, col = "red", lwd = 2)


model_simple4 <- lm(SP500 ~  Personal_Income, data = data)

# Scatter plot
plot(data$Personal_Income, data$SP500,
     main = "SP500 vs  Personal Income",
     xlab = " Personal Income",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple4, col = "red", lwd = 2)



model_simple5 <- lm(SP500 ~  Consumer_Sentiment, data = data)

# Scatter plot
plot(data$Consumer_Sentiment, data$SP500,
     main = "SP500 vs  Consumer Sentiment",
     xlab = " Consumer Sentiment",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple5, col = "red", lwd = 2)


model_simple6 <- lm(SP500 ~  UNEMPLOYMENT_RATE, data = data)

# Scatter plot
plot(data$UNEMPLOYMENT_RATE, data$SP500,
     main = "SP500 vs  Unemplyment Rate",
     xlab = " Unemployment Rate",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple6, col = "red", lwd = 2)

model_simple7 <- lm(SP500 ~ CONSUMER_PRICE_INDEX, data = data)

# Scatter plot
plot(data$CONSUMER_PRICE_INDEX, data$SP500,
     main = "SP500 vs Consumer Price Index",
     xlab = " Consumer Price Index",
     ylab = "SP500",
     pch = 19, col = "blue")

# Add regression line
abline(model_simple7, col = "red", lwd = 2)

#Normality

hist(residuals(modelB), main="Histogram of Residuals", xlab="Residuals")
qqnorm(residuals(modelB))
qqline(residuals(modelB), col="red")

shapiro.test(residuals(modelB))


#Homoscedasticity

#Homoscedasticity
# Get the standardized residuals from the model
standardized_residuals <- rstandard(modelB)

# Get the fitted (predicted) values from the model
fitted_values <- fitted(modelB)

# Plot the standardized residuals against the fitted values
plot(fitted_values, standardized_residuals,
     main = "Standardized Residuals vs Fitted Values",
     xlab = "Fitted (Predicted) Values",
     ylab = "Standardized Residuals")

# Add a horizontal line at y=0 for reference
abline(h = 0, col = "red", lty = 2)

#Breusch–Pagan Test
library(lmtest)
bptest(modelB)

#Autocorrelation

# Durbin–Watson test
library(lmtest)
dwtest(model)

summary(modelB)
anova(modelB)

forward <- ols_step_forward_p(modelB, pent=0.05)
forward

#reduced model

reduced_model <- lm(SP500 ~ Industrial_Production + Producer_Price_Index + 
                      Personal_Income + UNEMPLOYMENT_RATE +CONSUMER_PRICE_INDEX, data = data)
summary(reduced_model)

anova(reduced_model)

