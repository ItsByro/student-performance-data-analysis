SELECT * FROM student_db.worksheet
;

-- Question 1
SELECT `test preparation course` AS Test_prep,
	ROUND(AVG(`math score`), 1) AS Math,
	ROUND(AVG(`reading score`), 1) AS Reading,
	ROUND(AVG(`writing score`), 1) AS Writing
FROM student_db.worksheet
GROUP BY `test preparation course`
;

-- Question 2
SELECT lunch, 
	ROUND(AVG(`math score`), 1) AS Math,
    ROUND(AVG(`reading score`), 1)AS Reading,
    ROUND(AVG(`writing score`), 1) AS Writing
FROM student_db.worksheet
GROUP BY lunch
;

-- Question 3
SELECT `race/ethnicity` AS grp,
       ROUND(AVG(`math score`), 1)    AS Math,
       ROUND(AVG(`reading score`), 1) AS Reading,
       ROUND(AVG(`writing score`), 1) AS Writing,
       ROUND((AVG(`math score`) + AVG(`reading score`) + AVG(`writing score`)) / 3, 1) AS Overall,
       COUNT(*) AS Students
FROM student_db.worksheet
GROUP BY `race/ethnicity`
ORDER BY overall DESC;
