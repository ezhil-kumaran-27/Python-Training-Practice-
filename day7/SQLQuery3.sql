use TMS_DB;
go
--highes fees course enrollment repoort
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
WHERE C.Course_ID IN
(
    SELECT Course_ID
    FROM Course
    WHERE Fee =
    (
        SELECT MAX(Fee)
        FROM Course
    )
);

--above average atendance report
SELECT
    L.Learner_Name,
    SUM(CASE
        WHEN A.Attendance_Status = 'Present' THEN 1
        ELSE 0
    END) AS Total_Present
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY L.Learner_ID, L.Learner_Name
HAVING SUM(CASE
    WHEN A.Attendance_Status = 'Present' THEN 1
    ELSE 0
END) >
(
    SELECT AVG(CAST(Present_Count AS DECIMAL(10,2)))
    FROM
    (
        SELECT
            SUM(CASE
                WHEN Attendance_Status = 'Present' THEN 1
                ELSE 0
            END) AS Present_Count
        FROM Attendance
        GROUP BY Enrollment_ID
    ) AS X
);

--trainer Workload report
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
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))
    FROM
    (
        SELECT
            T2.Trainer_ID,
            COUNT(B2.Batch_ID) AS Batch_Count
        FROM Trainer T2
        LEFT JOIN Batch B2
            ON T2.Trainer_ID = B2.Trainer_ID
        GROUP BY T2.Trainer_ID
    ) AS TrainerCounts
);

SELECT * FROM Attendance;