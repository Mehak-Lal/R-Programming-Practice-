##### Line Chart - Data Set used: pressure (inbuilt) #####
head(pressure)


plot(pressure$temperature,
     pressure$pressure,
     type = "l",
     main = "Line Chart of Pressure Data",
     xlab = "Temperature",
     ylab = "Pressure")






##### Scatter Plot - Data Set used: airquality (inbuilt) #####
head(airquality)


plot(airquality$Temp,
     airquality$Ozone,
     main = "Scatter Plot of Air Quality Data",
     xlab = "Temperature",
     ylab = "Ozone",
     pch = 19,
     col = "green")






##### Box Plot - Data Set used: mtcars (inbuilt) ##### 
head(mtcars)


boxplot(mpg ~ factor(cyl),
        data = mtcars,
        main = "Box Plot of MPG by Cylinder",
        xlab = "Number of Cylinders",
        ylab = "Miles per Gallon (MPG)",
        col = c("red", "green", "blue"))












