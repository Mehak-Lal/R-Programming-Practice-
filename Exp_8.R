##### LOAD THE DATASET ##### 
data(mtcars)
head(mtcars)



##### EXPLORE THE DATASET #####
str(mtcars)



##### VISUALIZE THE DATA ##### 
plot(mtcars$wt, mtcars$mpg, main="MPG vs Weight", xlab="Weight (1000lbs)", ylab="Miles Per Gallon")



##### ANALYZE THE DATA ##### 
model <- lm(mpg~wt, data=mtcars)
summary(model)
abline(model, col="pink")






##### PRACTICE QUESTION ##### 

### The mtcars dataset in R contains various attributes of different car models, such as miles per gallon (mpg), horsepower (hp), weight (wt), and more. Your task is to predict the fuel efficiency (mpg) of cars based on their weight (wt) and horsepower (hp). ### 


# Creating the regression model 
model1 <- lm(mpg~wt+hp, data=mtcars)
# Display the model summary 
summary(model1)
# Predict fuel efficiency 
predict(model1)
