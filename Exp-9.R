##### A Custom Function : FIBONACCI SERIES ##### 



## 10 Terms ## 
fibo <- function(n) {
  a <- 0
  b <- 1
  cat("Fibonacci Series: ")
  for (i in 1:n) {
    cat(a, " ")
    num <- a + b
    a <- b
    b <- num
  }
}
terms <- 10
fibo(terms)





## 5 Terms ## 
fibo <- function(n) {
  a <- 0
  b <- 1
  cat("Fibonacci Series: ")
  for (i in 1:n) {
    cat(a, " ")
    num <- a + b
    a <- b
    b <- num
  }
}
terms <- 5
fibo(terms)





## 15 Terms ##
fibo <- function(n) {
  a <- 0
  b <- 1
  cat("Fibonacci Series: ")
  for (i in 1:n) {
    cat(a, " ")
    num <- a + b
    a <- b
    b <- num
  }
}
terms <- 15
fibo(terms)








##### Using Built-in Functions #####

numbers <- c(10, 20, 30, 40, 50)
cat("Mean of numbers:", mean(numbers), "\n")
cat("Sum of numbers:", sum(numbers), "\n")








##### Packages and CRAN ##### 

# Install and load the package
install.packages("ggplot2")
library(ggplot2)
# Create the dataset
data <- data.frame(
  x = c(1, 2, 3, 4),
  y = c(2, 4, 6, 8)
)
# Generate the scatter plot
ggplot(data, aes(x = x, y = y)) +
  geom_point() +
  ggtitle("Simple Scatter Plot") +
  xlab("X-axis") +
  ylab("Y-axis")
