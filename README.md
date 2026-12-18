# Students Performance Analysis

## About
An Excel-style analysis of exam scores from 1,000 students, using pivot tables and charts to look at how test prep, lunch type, and group relate to scores. 
Dataset: https://www.kaggle.com/datasets/spscientist/students-performance-in-exams

## Tools
ONLYOFFICE Spreadsheet Editor (cleaning, pivot tables, charts), MySQL

## Data
1,000 students, 8 columns: gender, race/ethnicity (groups A to E), parental level of education, lunch, test preparation course, and math, reading and writing scores.

## Cleaning steps
- Fixed capital letters in text columns
- Checked for empty cells and duplicates (none found)
- Kept the 0 math score in row 60 as a real low score
- Fixed a mistake I made: I merged "some high school" into "high school", then caught it and fixed it

## Questions and findings
### 1. Do students who finished the test prep course score higher?
Students who completed the test preparation course scored higher on average in all three subjects, with the biggest gap in writing (74.4 vs 64.5).

![Average scores by test prep](images/Test_Prep_Avg_Scores.png)

### 2. Do scores differ by lunch type (free/reduced vs standard)?
Students with standard lunch scored higher than students with free/reduced lunch in all three subjects. The gap was biggest in math (70.0 vs 58.9). This shows a link, but it doesn't prove that lunch causes the difference.

![Average scores by Lunch](images/Lunch_Type_Avg_Scores.png)

### 3. Which group (A to E) has the highest average scores?
Group E had the highest average scores in all three subjects (73.8 in math), and Group A had the lowest. The dataset doesn't explain what the groups mean, and the group sizes differ (89 to 319 students).

![Average scores by Group](images/Avg_Scores_Group.png)

## What I learned
- Pivot tables make it fast to compare averages across groups.
- Showing a pattern is not the same as proving a cause, and the data only shows patterns.
- Checking my cleaning against the original data helped me catch a mistake.
- Deepened my understanding of SQL basics(GROUP BY, AVG, ROUND) and learned how to import cleaned data from OnlyOffice Spreadsheet Editor (as a .csv) into MySQL.

## How to run the SQL
1. Open MySQL Workbench and run the first part of
   `student_performance_analysis.sql` (it creates the `student_db` database).
2. Right-click `student_db` → Table Data Import Wizard → choose
   `StudentsPerformance_cleaned.csv` → select **Create new table** and name it
   `students` → finish.
3. Run the 3 question queries.
 
## Files
- StudentsPerformance.csv (original)
- StudentsPerformance_cleaned.xlsx
- StudentPerformance_cleaned.csv
- student_performance_analysis.sql
