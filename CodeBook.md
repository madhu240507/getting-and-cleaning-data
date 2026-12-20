# CodeBook

## Source data
UCI HAR Dataset (Human Activity Recognition Using Smartphones), collected from the accelerometer and gyroscope of a Samsung Galaxy S smartphone worn by 30 volunteers performing 6 activities.
Full description: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## Transformations performed by run_analysis.R
1. Merged the training and test sets (rbind), and added subject and activity columns (cbind).
2. Kept only the measurements on the mean and standard deviation (columns containing mean() or std()), giving 66 measurement variables.
3. Replaced activity codes 1-6 with descriptive activity names.
4. Renamed variables with descriptive names: t -> time, f -> frequency, Acc -> Accelerometer, Gyro -> Gyroscope, Mag -> Magnitude, BodyBody -> Body, mean -> Mean, std -> Std; punctuation removed.
5. Created a second tidy data set with the average of each variable for each subject and activity (180 rows = 30 subjects x 6 activities).

## Variables in tidy_data.txt (68 columns)

### Identifiers
- subject: integer 1-30, the volunteer who performed the activity
- activity: one of LAYING, SITTING, STANDING, WALKING, WALKING_DOWNSTAIRS, WALKING_UPSTAIRS

### Measurements (66 columns)
Each value is the average, per subject and activity, of a normalized measurement (range -1 to 1, no units).

Naming pattern: [time or frequency][Body or Gravity][Accelerometer or Gyroscope][Jerk][Magnitude][Mean or Std][X, Y or Z]

- time = signal in the time domain; frequency = signal after Fast Fourier Transform
- Accelerometer signals were originally in standard gravity units (g); Gyroscope signals in radians/second. Features were normalized and bounded within [-1, 1], so the values here are unitless.
- Mean = mean value; Std = standard deviation
- X, Y, Z = axis of the measurement (absent for Magnitude variables)

Examples: timeBodyAccelerometerMeanX, timeGravityAccelerometerStdY, frequencyBodyGyroscopeJerkMagnitudeMean
