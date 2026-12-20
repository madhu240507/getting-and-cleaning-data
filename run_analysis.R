# run_analysis.R
# Merges the UCI HAR training and test sets, extracts mean and std
# measurements, labels them descriptively, and writes a tidy data set
# of averages per subject and activity.

library(dplyr)

# Download and unzip the data if it is not already in the working directory
if (!file.exists("UCI HAR Dataset")) {
  url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
  download.file(url, destfile = "dataset.zip", mode = "wb")
  unzip("dataset.zip")
}

# Read the label files
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("id", "feature"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

# Read the training data
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$feature)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")

# Read the test data
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$feature)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")

# 1. Merge training and test sets into one data set
merged <- cbind(rbind(subject_train, subject_test),
                rbind(y_train, y_test),
                rbind(x_train, x_test))

# 2. Extract only the mean and standard deviation measurements
selected <- grep("mean\\(\\)|std\\(\\)", features$feature)
extracted <- merged[, c(1, 2, selected + 2)]

# 3. Use descriptive activity names
extracted$code <- activities$activity[extracted$code]
names(extracted)[2] <- "activity"

# 4. Label the data set with descriptive variable names
names(extracted) <- gsub("\\.", "", names(extracted))
names(extracted) <- gsub("^t", "time", names(extracted))
names(extracted) <- gsub("^f", "frequency", names(extracted))
names(extracted) <- gsub("Acc", "Accelerometer", names(extracted))
names(extracted) <- gsub("Gyro", "Gyroscope", names(extracted))
names(extracted) <- gsub("Mag", "Magnitude", names(extracted))
names(extracted) <- gsub("BodyBody", "Body", names(extracted))
names(extracted) <- gsub("mean", "Mean", names(extracted))
names(extracted) <- gsub("std", "Std", names(extracted))

# 5. Create a second tidy data set with the average of each variable
#    for each activity and each subject
tidy_data <- extracted %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

write.table(tidy_data, "tidy_data.txt", row.name = FALSE)
