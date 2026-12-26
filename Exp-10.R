##### Create a dataset with missing values ##### 
data <- data.frame(
  Column1 = c(1,2,NA,4),
  Column2 = c(5,NA,7,8)
)
print(data)




##### Removing rows containing missing values ##### 
data_remove <- na.omit(data)
print(data_remove)





##### Input missing values using the mean ##### 
data_inputed <- data
data_inputed$Column1[is.na(data_inputed$Column1)] <- mean(data$Column1, na.rm = TRUE)
data_inputed$Column2[is.na(data_inputed$Column2)] <- mean(data$Column2, na.rm = TRUE)
print(data_inputed)







##### Data Normalization ##### 
normalize <- function(x) {
  return((x - min(x)) / (max(x) - min(x)))
}
data_normalized <- as.data.frame(lapply(data_inputed, normalize))
print(data_normalized)









##### Data Standardization ##### 
standardize <- function(x) {
  return((x - mean(x)) / sd(x))
}
data_standardized <- as.data.frame(lapply(data_inputed, standardize))
print(data_standardized)








##### Remove duplicate rows ##### 
data_unique <- unique(data_inputed)
print(data_unique)

