USE TMS_DB
go

--Course enrollment having more than the avg enrollment
SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
JOIN Batch B ON C.Course_ID = B.Course_ID
JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
GROUP BY C.Course_ID, C.Course_Name
HAVING COUNT(E.Enrollment_ID) >
(
    SELECT AVG(CAST(Total_Count AS DECIMAL(10,2)))
    FROM
    (
        SELECT COUNT(E2.Enrollment_ID) AS Total_Count
        FROM Course C2
        JOIN Batch B2 ON C2.Course_ID = B2.Course_ID
        JOIN Enrollment E2 ON B2.Batch_ID = E2.Batch_ID
        GROUP BY C2.Course_ID
    ) AS X
);

--WITH USING COMMON TABLE EXPRESSION

--with CTE_NAME AS{
--SELECT COLUMNS
WITH CourseWiseEnrollment AS
(
    SELECT
        C.Course_ID,
        C.Course_Name,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Course C
    LEFT JOIN Batch B
        ON C.Course_ID = B.Course_ID
    LEFT JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY C.Course_ID, C.Course_Name
)
SELECT *
FROM CourseWiseEnrollment
ORDER BY Total_Enrollments DESC;

--TRAINER PERFORMANCE REPORT
WITH TraninerPerformance As
(
    SELECT T.Trainer_ID,T.Trainer_Name, Count(B.Batch_ID) as Total_Batches
    FROM Trainer T
    LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
    GROUP BY T.Trainer_ID, T.Trainer_Name
    )
SELECT *
FROM TraninerPerformance ORDER BY Total_Batches DESC;
--Learner Assessment Report

WITH LearnerAssessment AS
(
    SELECT
        L.Learner_ID,
        L.Learner_Name,
        COUNT(A.Assessment_ID) AS Total_Assessments,
        SUM(A.Score) AS Total_Score,
        AVG(A.Score) AS Average_Score
    FROM Learner L
    LEFT JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    LEFT JOIN Assessment_Score A
        ON E.Enrollment_ID = A.Enrollment_ID
    GROUP BY L.Learner_ID, L.Learner_Name
)
SELECT *
FROM LearnerAssessment
ORDER BY Average_Score DESC;

--Coursewise enrollment summary
WITH CourseWiseEnrollment AS
(
    SELECT
        C.Course_ID,
        C.Course_Name,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Course C
    LEFT JOIN Batch B
        ON C.Course_ID = B.Course_ID
    LEFT JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY C.Course_ID, C.Course_Name
)
SELECT *
FROM CourseWiseEnrollment
ORDER BY Total_Enrollments DESC;
--Trainer-wise Batch summary
WITH TrainerWiseBatch AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY T.Trainer_ID, T.Trainer_Name
)
SELECT *
FROM TrainerWiseBatch
ORDER BY Total_Batches DESC;

--Learner wise Average Aseessment Score
WITH LearnerWiseScore As
(
    SELECT 
        L.Learner_ID,
        L.Learner_Name,
        COUNT(A.Assessment_ID) As Total_Assessments,
        AVG(A.Score) As Average_Score
    FROM Learner L
    LEFT JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    LEFT JOIN Assessment_Score A
        on E.Enrollment_ID = A.Enrollment_ID
    GROUP BY L.Learner_ID, L.Learner_Name
)
SELECT * FROM LearnerWiseScore ORDER BY Average_Score DESC;

--course wise learner ranking with trianer name
SELECT
    C.Course_Name,
    T.Trainer_Name,
    L.Learner_Name,
    A.Score,
    DENSE_RANK() OVER (
        PARTITION BY C.Course_ID
        ORDER BY A.Score DESC
    ) AS Course_Rank
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
JOIN Course C
    ON B.Course_ID = C.Course_ID
JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID
JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;

--taking out of top 3 learner per course

    WITH LearnerRanking AS
(
    SELECT
        C.Course_Name,
        T.Trainer_Name,
        L.Learner_Name,
        A.Score,
        DENSE_RANK() OVER (
            PARTITION BY C.Course_ID
            ORDER BY A.Score DESC
        ) AS Course_Rank
    FROM Learner L
    JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    JOIN Course C
        ON B.Course_ID = C.Course_ID
    JOIN Trainer T
        ON B.Trainer_ID = T.Trainer_ID
    JOIN Assessment_Score A
        ON E.Enrollment_ID = A.Enrollment_ID
)
SELECT *
FROM LearnerRanking
WHERE Course_Rank <= 3
ORDER BY Course_Name, Course_Rank;