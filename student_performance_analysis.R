# Student Performance Analysis using R
# Dataset: 20 students with grades and attendance status

# 1. Create the dataset
students <- data.frame(
  Student_ID = 1:20,
  Grade = c(78, 85, 92, 65, 70, 88, 56, 48, 95, 76,
            66, 25, 100, 89, 84, 50, 37, 60, 79, 95),
  Attendance = c("Yes", "No", "Yes", "Yes", "No", "No",
                 "Yes", "No", "Yes", "No", "Yes", "No",
                 "Yes", "Yes", "No", "No", "Yes", "No",
                 "Yes", "No")
)

# 2. Inspect the dataset
print(students)
str(students)

# 3. Generate descriptive statistics
summary(students)

# 4. Treat attendance as a categorical variable
students$Attendance <- factor(students$Attendance,
                              levels = c("No", "Yes"))

# 5. Compare grade distributions by attendance status
boxplot(
  Grade ~ Attendance,
  data = students,
  main = "Attendance Status vs Academic Performance",
  xlab = "Attendance Status",
  ylab = "Grade",
  col = c("lightblue", "lightgreen")
)

# 6. Calculate average grade for each attendance group
average_grades <- aggregate(
  Grade ~ Attendance,
  data = students,
  FUN = mean
)
print(average_grades)

# 7. Count students in each attendance group
attendance_counts <- table(students$Attendance)
print(attendance_counts)

# 8. Fit a linear regression model
model <- lm(Grade ~ Attendance, data = students)

# 9. Review regression results
summary(model)

# 10. Visualize average grades by attendance status
barplot(
  average_grades$Grade,
  names.arg = average_grades$Attendance,
  main = "Average Grade by Attendance Status",
  xlab = "Attendance Status",
  ylab = "Average Grade",
  col = c("lightblue", "lightgreen")
)
