use TMS_DB;
go
--learner and enrollment date using inner join
SELECT
    L.Learner_Name,
    E.Enrollment_ID,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;
--finding the course name and count of enrollment
SELECT
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY C.Course_ID, C.Course_Name;
-- finding the batch and trainer name using equi 
SELECT
    B.Batch_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;
-- finding batches belonging to same course use self join
SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Course_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Course_ID = B2.Course_ID
WHERE B1.Batch_ID < B2.Batch_ID;

-- finding courses whose fees are greater than avg course
SELECT *
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);
--finding learners who have enrolled 
SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);
--finding no enrolled in learners using not exits
SELECT *
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);
--finding learners a_score greater than avg score
SELECT DISTINCT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);
--finding the highest fee course using a nested subquery
SELECT *
FROM Course
WHERE Fee = (
    SELECT MAX(Fee)
    FROM Course
);
