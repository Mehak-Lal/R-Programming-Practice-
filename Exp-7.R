##### Bar Chart - Data Set used: BOD (inbuilt) #####

## View the first rows ##
head(BOD)


## Draw the bar chart ##
barplot(BOD$demand,
        names.arg = BOD$Time,
        main = "Bar Chart of BOD Data",
        xlab = "Time",
        ylab = "Demand",
        col = "lightblue")






##### Histogram - Data Set used: mtcars (inbuilt) #####
head(mtcars)


hist(mtcars$mpg,
     main = "Histogram of MPG",
     xlab = "Miles per Gallon (MPG)",
     col = "lightblue",
     border = "black")






##### Pie Chart #####
values <- c(10, 20, 30, 40)
labels <- c("A", "B", "C", "D")
pie(values,
    labels = labels,
    main = "Pie Chart",
    col = rainbow(length(values)))



       