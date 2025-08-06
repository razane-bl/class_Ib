getwd()
dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")

data <- read.csv(file.choose())
str(data)

#Age class is incorrect
data$age <- as.numeric(data$age)
class(data$age)

#Gender, diagnosis and smoker classes are incorrect
data$gender <- as.factor(data$gender)
data$diagnosis <- as.factor(data$diagnosis)
data$smoker <- as.factor(data$smoker)

#Binary factor for smoker 
data$smoker_num <- factor(data$smoker,
                          levels = c("No", "Yes"),
                          labels = c(0, 1))
str(data)
write.csv(data, file = "clean_data/patient_info_clean.csv")

