-- Students Performance Analysis (MySQL)
-- Setup: see "How to run the SQL" in the README to import the data first.

CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

-- Preview the data
SELECT * FROM student_db.studentperformance_cleaned
;

-- Question 1
SELECT `test preparation course` AS Test_prep,
	ROUND(AVG(`math score`), 1) AS Math,
	ROUND(AVG(`reading score`), 1) AS Reading,
	ROUND(AVG(`writing score`), 1) AS Writing
FROM student_db.studentperformance_cleaned
GROUP BY `test preparation course`
;

-- Question 2
SELECT lunch, 
	ROUND(AVG(`math score`), 1) AS Math,
    ROUND(AVG(`reading score`), 1)AS Reading,
    ROUND(AVG(`writing score`), 1) AS Writing
FROM student_db.studentperformance_cleaned
GROUP BY lunch
;

-- Question 3
SELECT `race/ethnicity` AS grp,
       ROUND(AVG(`math score`), 1) AS Math,
       ROUND(AVG(`reading score`), 1) AS Reading,
       ROUND(AVG(`writing score`), 1) AS Writing,
       ROUND((AVG(`math score`) + AVG(`reading score`) + AVG(`writing score`)) / 3, 1) AS Overall,
       COUNT(*) AS Students
FROM student_db.studentperformance_cleaned
GROUP BY `race/ethnicity`
ORDER BY overall DESC;
