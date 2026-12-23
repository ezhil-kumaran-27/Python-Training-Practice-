use TMS_DB
go
--1 part a
SELECT *
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);
SELECT *
FROM Learner
WHERE Age = (
    SELECT MAX(Age)
    FROM Learner
);
SELECT *
FROM Assessment_Score
WHERE Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);
--part b
--in
SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);
--in and inner join
SELECT *
FROM Course
WHERE Course_ID IN (
    SELECT B.Course_ID
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
);
--not in 
SELECT *
FROM Learner
WHERE Learner_ID NOT IN (
    SELECT Learner_ID
    FROM Enrollment
    WHERE Learner_ID IS NOT NULL
);
--part c
-- exists
SELECT *
FROM Learner L
WHERE EXISTS(
SELECT 1
FROM Enrollment E
WHERE E.Learner_ID = L.Learner_ID);

--not exists
SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    WHERE B.Course_ID = C.Course_ID
);
--part d any and all
SELECT *
FROM Course
WHERE Fee > ANY (
    SELECT Fee
    FROM Course
);

SELECT *
FROM Course C
WHERE Fee > ALL (
    SELECT C2.Fee
    FROM Course C2
    WHERE C2.Course_ID <> C.Course_ID
);
--11 part e
SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    C.Fee
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
WHERE C.Fee = (
    SELECT MAX(Fee)
    FROM Course
);
--12
SELECT
    C.Course_Name,
    E.Learner_ID,
    A.Score
FROM Assessment_Score A
INNER JOIN Enrollment E
    ON A.Enrollment_ID = E.Enrollment_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
WHERE A.Score = (
    SELECT MAX(A2.Score)
    FROM Assessment_Score A2
    INNER JOIN Enrollment E2
        ON A2.Enrollment_ID = E2.Enrollment_ID
    INNER JOIN Batch B2
        ON E2.Batch_ID = B2.Batch_ID
    WHERE B2.Course_ID = C.Course_ID
);
--13
WITH LearnerAttendance AS
(
    SELECT
        L.Learner_ID,
        L.Learner_Name,
        COUNT(A.Attendance_ID) AS Attendance_Count
    FROM Learner L
    LEFT JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    LEFT JOIN Attendance A
        ON E.Enrollment_ID = A.Enrollment_ID
    GROUP BY
        L.Learner_ID,
        L.Learner_Name
)
SELECT *
FROM LearnerAttendance
WHERE Attendance_Count > (
    SELECT AVG(CAST(Attendance_Count AS DECIMAL(10,2)))
    FROM LearnerAttendance
);
--14 part f
SELECT
    C.Course_Name,
    ISNULL(D.Total_Enrollments, 0) AS Total_Enrollments
FROM Course C
LEFT JOIN
(
    SELECT
        B.Course_ID,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Batch B
    LEFT JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY B.Course_ID
) D
    ON C.Course_ID = D.Course_ID;

    --15
WITH TrainerLoad AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
)
SELECT *
FROM TrainerLoad
WHERE Total_Batches > (
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerLoad
);

--compare the course fee from another
SELECT
    C1.Course_Name AS Course_1,
    C1.Fee AS Course_1_Fee,
    C2.Course_Name AS Course_2,
    C2.Fee AS Course_2_Fee
FROM Course C1
INNER JOIN Course C2
    ON C1.Fee > C2.Fee;

--higher fee than python course
SELECT
    C1.Course_Name,
    C1.Fee
FROM Course C1
INNER JOIN Course C2
    ON C1.Fee > C2.Fee
WHERE C2.Course_Name = 'Python Foundation';

-- lowest-scoring finding

SELECT* FROM Assessment_Score WHERE Score = (SELECT MIN(Score) FROM Assessment_Score);
SELECT * FROM Learner WHERE Age >(SELECT AVG(Age) FROM Learner);



SELECT Learner_ID, Learner_Name, Age
FROM Learner;
--finding the learners entrolled in the python or java course

SELECT *
FROM Learner
WHERE Learner_ID IN
(
    SELECT E.Learner_ID
    FROM Enrollment E
    INNER JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    INNER JOIN Course C
        ON B.Course_ID = C.Course_ID
    WHERE C.Course_Name IN
    ('Python Foundation', 'Java Full Stack')
);

SELECT *
FROM Learner
WHERE Learner_ID = ANY
(
    SELECT E.Learner_ID
    FROM Enrollment E
    INNER JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    INNER JOIN Course C
        ON B.Course_ID = C.Course_ID
    WHERE C.Course_Name IN
    ('Python Foundation', 'Java Full Stack')
);

SELECT *
FROM Learner L
WHERE EXISTS
(
    SELECT 1
    FROM Enrollment E
    INNER JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    INNER JOIN Course C
        ON B.Course_ID = C.Course_ID
    WHERE E.Learner_ID = L.Learner_ID
      AND C.Course_Name IN
      ('Python Foundation', 'Java Full Stack')
);

--course the have no enrollments

SELECT *
FROM Course C
WHERE NOT EXISTS
(
    SELECT 1
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    WHERE B.Course_ID = C.Course_ID
);

--finding trainer handling more batches than the average trainer

SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(B.Batch_ID) AS Total_Batches
FROM Trainer T
LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
GROUP BY T.Trainer_ID, T.Trainer_Name
HAVING COUNT(B.Batch_ID) >
(
    SELECT AVG(Batch_Count)
    FROM
    (
        SELECT COUNT(Batch_ID) AS Batch_Count
        FROM Batch
        GROUP BY Trainer_ID
    ) AS X
);

--learners with above-average assessment scores
SELECT
    L.Learner_ID,
    L.Learner_Name,
    A.Score
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);

-- Course with above-average enrollment
SELECT
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
INNER JOIN Batch B
    ON C.Course_ID = B.Course_ID
INNER JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY C.Course_ID, C.Course_Name
HAVING COUNT(E.Enrollment_ID) > (
    SELECT AVG(CAST(Total_Count AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(E2.Enrollment_ID) AS Total_Count
        FROM Course C2
        LEFT JOIN Batch B2
            ON C2.Course_ID = B2.Course_ID
        LEFT JOIN Enrollment E2
            ON B2.Batch_ID = E2.Batch_ID
        GROUP BY C2.Course_ID
    ) AS X
);
--learners with attendace above the average learner attendance
SELECT
    L.Learner_ID,
    L.Learner_Name,
    COUNT(A.Attendance_ID) AS Total_Attendance
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY L.Learner_ID, L.Learner_Name
HAVING COUNT(A.Attendance_ID) > (
    SELECT AVG(CAST(Total_Count AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(A2.Attendance_ID) AS Total_Count
        FROM Learner L2
        LEFT JOIN Enrollment E2
            ON L2.Learner_ID = E2.Learner_ID
        LEFT JOIN Attendance A2
            ON E2.Enrollment_ID = A2.Enrollment_ID
        GROUP BY L2.Learner_ID
    ) AS X
);

use TMS_DB;
GO
--Part a
SELECT
    L.Learner_Name,
    L.Learner_ID,
    E.Enrollment_ID,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;

SELECT
    C.Course_Name,
    C.Fee,
    E.Enrollment_ID
FROM Course C
INNER JOIN Batch B
    ON C.Course_ID = B.Course_ID
INNER JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID;

SELECT
    B.Batch_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

SELECT
    L.Learner_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

--part b
SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Course_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Course_ID = B2.Course_ID
WHERE B1.Batch_ID < B2.Batch_ID;

SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Trainer_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Trainer_ID = B2.Trainer_ID
WHERE B1.Batch_ID < B2.Batch_ID;

--part c
SELECT *
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);

SELECT *
FROM Learner
WHERE Age > (
    SELECT AVG(Age)
    FROM Learner
);
SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);

SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    WHERE B.Course_ID = C.Course_ID
);

--part d

SELECT *
FROM Course C
WHERE Fee > ANY (
    SELECT C2.Fee
    FROM Course C2
    WHERE C2.Course_ID <> C.Course_ID
);

SELECT *
FROM Course C
WHERE Fee > ALL (
    SELECT C2.Fee
    FROM Course C2
    WHERE C2.Course_ID <> C.Course_ID
);

--part e--
SELECT *
FROM Learner L
WHERE L.Learner_ID IN (
    SELECT E.Learner_ID
    FROM Enrollment E
    WHERE E.Batch_ID IN (
        SELECT B.Batch_ID
        FROM Batch B
        WHERE B.Course_ID IN (
            SELECT Course_ID
            FROM Course
            WHERE Fee = (
                SELECT MAX(Fee)
                FROM Course
            )
        )
    )
);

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
SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(B.Batch_ID) AS Total_Batches
FROM Trainer T
LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
GROUP BY
    T.Trainer_ID,
    T.Trainer_Name
HAVING COUNT(B.Batch_ID) > (
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(Batch_ID) AS Batch_Count
        FROM Batch
        GROUP BY Trainer_ID
    ) X
);

--bounes challenge

SELECT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    INNER JOIN Attendance A
        ON E.Enrollment_ID = A.Enrollment_ID
    WHERE E.Learner_ID = L.Learner_ID
);

