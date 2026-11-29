# Student Performance Analysis using R

## Overview
This beginner-level R project explores the relationship between student attendance status and academic grades using a sample dataset of 20 students.

## Objectives
- Create and inspect a student dataset.
- Generate descriptive statistics.
- Compare grade distributions between attendance groups.
- Calculate average grades by attendance status.
- Fit and review a linear regression model.
- Visualize the results using boxplots and bar charts.

## Dataset
The dataset is created directly in the R script and contains:
- `Student_ID`: Student identifier (1–20)
- `Grade`: Student grade
- `Attendance`: Attendance status (`Yes` or `No`)

**Note:** Attendance is recorded as a categorical Yes/No value, not as an attendance percentage. The dataset is small and illustrative, so findings should not be generalized to a larger student population or interpreted as evidence of causation.

## Tools and Concepts
- R
- Data frames
- Descriptive statistics
- Categorical data
- Data visualization (`boxplot`, `barplot`)
- Grouped summaries (`aggregate`)
- Linear regression (`lm`)

## How to Run
1. Install [R](https://www.r-project.org/) and optionally [RStudio](https://posit.co/download/rstudio-desktop/).
2. Download or clone this repository.
3. Open `student_performance_analysis.R` in RStudio.
4. Run the script.

No external dataset or additional R packages are required.

## Project Structure
```text
Student-Performance-Analysis-R/
├── student_performance_analysis.R
├── README.md
└── .gitignore
```

## Scope and Limitations
This project uses only 20 sample records. Attendance is binary, and the regression model estimates the difference in average grades between the two attendance categories. The analysis does not establish that attendance causes a change in grades.

## Author
[Add your name and GitHub profile here.](https://github.com/medha-sk)
