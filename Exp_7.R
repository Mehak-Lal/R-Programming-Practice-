######## BINOMIAL DISTRIBUTION ######## 

##### dbinom() Function #####

### Calculate the probability of obtaining heads in an experiment of flipping a fair coin 10 times. Also, plot to visualize the probabilities for each possible outcome (number of heads). ###


## To calculate the probabilities ##

# Probability of getting exactly 3 heads in 10 tosses 
dbinom(3, size=10, prob=1/5)
# Probability of getting exactly 0,1,2,...,10 successes in 10 tosses
probabilities = dbinom(x=c(0:10), size=10, prob=1/5)
df = data.frame(probabilities)
df


## To visualize the graphs of the calculated probabilities ##

# Plotting
plot(probabilities, type="b", main="Probabilities", xlab="X", ylab="Probabilities", col="red")
barplot(probabilities, main="Probabilities", xlim=c(0,11), ylim=c(0,1), col="yellow")







##### pbinom() Function #####

### Calculate the probability of obtaining 20 or fewer heads in an experiment of flipping a fair coin 50 times. Also, construct a cumulative probability table and plot to visualize the probabilities. ###


## To calculate the probabilities ##

# Probability of getting 20 or fewer heads from 50 tosses of a coin
pbinom(20, size=50, prob=0.5)
prob = pbinom(0:20, size=50, prob=0.5)
df1 = data.frame(prob)
df1


## To visualize the graphs of the calculated probabilities ##

# Plotting
plot(prob, type="b", main="Probabilities", xlab="X", ylab="Probabilities", col="red")







##### qbinom() Function ##### 

### How many heads will have a probability of 0.25 will come out when a coin is tossed 51 times. ###

# Probability 
qbinom(p=0.25, size=51, prob=1/2)






##### rbinom() Function ##### 

### Find 8 random values from a sample  of 150 with probability of 0.4. ###

# Probability 
rbinom (n=8, size=150, prob=0.4)











######## GEOMETRIC DISTRIBUTION ######## 


##### dgeom() Function ##### 

### Calculate the probability of experiencing exactly 3 failures before achieving the first success, where the probability of success in a Bernoulli trial is 0.2. Also, visualize the probability mass function (PMF) of the geometric distribution for the first 10 trials. ### 


## To calculate PMF values ##

# Probability of exactly 3 failures 
gp1 = dgeom(3,0.2)
gp1 
# First 10 trials (means 0 to 9 failures)
trials = 0:9
pmf = dgeom(x=trials, prob=0.2)
pmf_table = data.frame(Number_of_failures = trials, Proability=pmf)
pmf_table


## To visualize the PMF values  ##

# Plotting the graph 
barplot(pmf, 
        names.arg = trials, 
        main = "PMF of the Geometric Distribution", 
        xlab = "No. of failures",
        ylab = "Probability",
        col = "purple")








##### pgeom() Function #####

### Calculate the cumulative probability of experiencing at most 3 failures before achieving the first success, where the probability of success in a Bernoulli trial is 0.2. Also, visualize the probability mass function (PMF) of the geometric distribution for the first 10 trials. ###


## To calculate PMF values ##

# First 10 trials (means 0 to 9)
trials = 0:9
pmf1 = pgeom(q=trials, prob=0.2)
pmf_table1 = data.frame(Number_of_failures = trials, Probability = pmf)
pmf_table1


## To visualize the PMF values ## 

# Plotting the graph
barplot(pmf1,
        names.arg = trials,
        main = "PMF of the Geometric Distribution",
        xlab = "No. of failures",
        ylab = "Probabilty",
        col = "yellow")









######## POISSON DISTRIBUTION ########


##### dpois() Function #####

### A bookstore sells an average of 4 books per hour. What is the probability that the bookstore sells exactly 2 books in a given hour? Additionally, visualize the probability mass function (PMF) of the Poisson distribution for the number of books sold from 0 to 10 in one hour. ###


## To calculate the probabilities ## 

# Poisson distribution 
Prob1 = dpois(x=2, lambda=4)
cat("Probability of selling exactly 2 books : ", Prob1, "\n")
# Possible book sales (0 to 10)
k_values = 0:10
pmf2 = dpois (x=k_values, lambda=4)
df2 = data.frame(Number_of_success = k_values, Probability=pmf2)
df2


## To visualize the graph ## 

# Plotting the graph 
barplot(pmf2,
        names.arg = k_values, 
        main = "PMF of the Poisson Distribution", 
        xlab = "No. of successes",
        ylab = "Probability",
        col = "lightpink")








##### ppois() Function ##### 

### A bookstore sells an average of 4 books per hour. What is the probability that the bookstore sells up to 2 books in a given hour? Additionally, visualize the probability mass function (PMF) of the Poisson distribution for the number of books sold from 0 to 10 in one hour. ### 

## To calculate the probabilities ##
# Poisson distribution for selling up to 2 books P(X<=2)
Prob2 = ppois(q=2, lambda=4)
cat("Probability of selling up to 2 books : ", Prob2, "\n")
# Possible book sales (0 to 10)
k_values = 0:10
pmf3 = ppois (q=k_values, lambda=4)
df3 = data.frame(Number_of_success = k_values, Probability=pmf3)
df3

## To visualize the graph ## 
# Plotting the graph 
barplot(pmf3,
        names.arg = k_values, 
        main = "PMF of the Poisson Distribution", 
        xlab = "No. of successes",
        ylab = "Probability",
        col = "lightyellow")









##### NORMAL DISTRIBUTION ##### 


##### dnorm() Function ##### 

x=seq(from=-15,to=15,by=0.1)
x
y=dnorm(x,mean(x),sd(x))
y
#png(file="dnorm.png")
plot(x,y,type="l",main="normal distribution",xlab="x",ylab="pmf")
#dev.off()


##### pnorm() Function #####

x1=seq(from=-10,to=10,by=0.1)
x1
y1=pnorm(x1,mean=2.5,sd=2)
y1
#png(file="pnorm.png")
plot(x1,y1,type="l",main="normal distribution",xlab="x",ylab="pmf")
#dev.off()


##### pnorm() Function #####

x2=seq(from=0,to=1,by=0.02)
x2
y2=qnorm(x2,mean(x2),sd=(x2))
plot(x2,y2,type="o",main="normal distribution",xlab="x",ylab="pmf")


##### qnorm() Function #####

z=rnorm(10000,mean=90,sd=5)
hist(z,main="normal distribution",breaks=50,xlab="z",col="red",border="blue")














##### EXAMPLE ##### 


##### Draw a normal distribution with a mean=60 and a standard deviation=15. Shade the top 20% of the area under the normal density curve. #####
a=seq(15, 105, length=200)
b=dnorm(a, mean=60, sd=15)
plot(a, b, type="l", xaxt="n")
axis(1, at=c(15,30,45,60,75,90,105))
a=seq(72, 105, length=100)
b=dnorm(a, mean=60, sd=15)
polygon(c(72, a, 105), c(0,b,0), col="lightgreen")
text(80, 0.005, "20%")














##### PRACTICE QUESTION - 1 ##### 
### If 10% of the Screws produced by an automatic machine are defective, find the probability that out of 20 screws selected at random,there are (i) Exactly 2 defective (ii) At least 2 defectives (iii) Between 1 and 3 defectives.



## Given Parameters for Binomial Distribution ##
# n = 20 (number of trials/screws selected)
# p = 0.10 (probability of selecting a defective screw)


# (i) Exactly 2 defective
prob_exactly_2 <- dbinom(x = 2, size = 20, prob = 0.10)
cat("(i) Probability of exactly 2 defectives: ", prob_exactly_2, "\n")


# (ii) At least 2 defectives
prob_at_least_2 <- 1 - pbinom(q = 1, size = 20, prob = 0.10)
cat("(ii) Probability of at least 2 defectives: ", prob_at_least_2, "\n")


# (iii) Between 1 and 3 defectives
prob_between_1_3 <- sum(dbinom(x = 1:3, size = 20, prob = 0.10))
cat("(iii) Probability between 1 and 3 defectives: ", prob_between_1_3, "\n")









##### PRACTICE QUESTION - 2 ##### 
### Consider a computer system with Poisson job-arrival stream at an average of 2 per minute. Determine the probability that in any one-minute interval there will be (i) 0 jobs (ii) Exactly 3 jobs (iii) at most 3 arrivals. ###


## Given Parameter for Poisson Distribution ##
# lambda = 2 (average rate of job arrivals per minute)


# (i) 0 jobs
prob_0_jobs <- dpois(x = 0, lambda = 2)
cat("(i) Probability of 0 jobs: ", prob_0_jobs, "\n")


# (ii) Exactly 3 jobs
prob_exactly_3 <- dpois(x = 3, lambda = 2)
cat("(ii) Probability of exactly 3 jobs: ", prob_exactly_3, "\n")


# (iii) At most 3 arrivals
prob_at_most_3 <- ppois(q = 3, lambda = 2)
cat("(iii) Probability of at most 3 arrivals: ", prob_at_most_3, "\n")












##### PRACTICE QUESTION - 3 ##### 
### The weekly wages of 1000 workmen are normally distributed around a mean of Rs. 70 with S.D of Rs 5. Estimate the number of workers whose weekly wages will be (i) Between Rs 69 and Rs 72 (ii) Less than Rs 69 (iii) More than Rs 72.


# Given Parameters for Normal Distribution
# mean = 70, sd = 5
# total_workers = 1000 (To estimate the number of workers, multiply probability by 1000)
total_workers <- 1000


# (i) Between Rs 69 and Rs 72
prob_between_69_72 <- pnorm(72, mean = 70, sd = 5) - pnorm(69, mean = 70, sd = 5)
workers_between <- prob_between_69_72 * total_workers
cat("(i) Estimated number of workers between Rs 69 and Rs 72: ", round(workers_between), "\n")


# (ii) Less than Rs 69
prob_less_69 <- pnorm(69, mean = 70, sd = 5)
workers_less <- prob_less_69 * total_workers
cat("(ii) Estimated number of workers earning less than Rs 69: ", round(workers_less), "\n")


# (iii) More than Rs 72
prob_more_72 <- 1 - pnorm(72, mean = 70, sd = 5)
workers_more <- prob_more_72 * total_workers
cat("(iii) Estimated number of workers earning more than Rs 72: ", round(workers_more), "\n")
