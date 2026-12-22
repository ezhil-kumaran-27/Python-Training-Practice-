USE TMS_PracticeDB;
GO

-- 1. Course Table
CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT,
    Fee DECIMAL(10,2)
);

-- 2. Trainer Table
CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

-- 3. Batch Table
CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);

-- 4. Enrollment Table
CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE DEFAULT GETDATE(),
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID)
);

-- 5. Attendance Table
CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent')),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

INSERT INTO Course VALUES
(1, 'Python Foundation', 23, 15000),
(2, 'Java Full Stack', 30, 20000),
(3, 'Data Analytics', 25, 18000);

INSERT INTO Trainer VALUES
(1, 'Bhavna Joshi', 'bhavna@gmail.com'),
(2, 'Amit Sharma', 'amit.trainer@gmail.com'),
(3, 'Neha Verma', 'neha.trainer@gmail.com');

INSERT INTO Batch VALUES
(101, 'Python Batch 2026', 1, 1),
(102, 'Java Batch 2026', 2, 2),
(103, 'Analytics Batch 2026', 3, 3);

INSERT INTO Enrollment VALUES
(1, 101, 101, '2026-12-14'),
(2, 102, 101, '2026-12-14'),
(3, 103, 102, '2026-12-15'),
(4, 104, 102, '2026-12-15'),
(5, 105, 103, '2026-12-16');

INSERT INTO Attendance VALUES
(1, 1, '2026-12-15', 'Present'),
(2, 2, '2026-12-15', 'Absent'),
(3, 3, '2026-12-16', 'Present'),
(4, 4, '2026-12-16', 'Absent'),
(5, 5, '2026-12-17', 'Present');

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(105, 'Priya', 'priya@gmail.com', 26, 'Bangalore');

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;


--Joins Operation one by one 
--inner join 
SELECT
    L.Learner_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;

    SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

    --Left join
    SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID,
    E.Batch_ID
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;

SELECT
    C.Course_ID,
    C.Course_Name,
    B.Batch_ID,
    B.Batch_Name
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID;

SELECT
    B.Batch_ID,
    B.Batch_Name,
    L.Learner_Name
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L
    ON E.Learner_ID = L.Learner_ID;

    SELECT
    B.Batch_ID,
    B.Batch_Name,
    COUNT(E.Learner_ID) AS Total_Learners
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    B.Batch_ID,
    B.Batch_Name;

    SELECT
    L.Learner_ID,
    L.Learner_Name,
    B.Batch_Name,
    A.Attendance_Date,
    A.Status
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Status = 'Absent';


SELECT
    C.Course_Name AS CourseName,
    B.Batch_Name AS BatchName,

    COUNT(DISTINCT E.Learner_ID) AS TotalLearners,

    SUM(
        CASE
            WHEN A.Status = 'Present' THEN 1
            ELSE 0
        END
    ) AS TotalPresent,

    SUM(
        CASE
            WHEN A.Status = 'Absent' THEN 1
            ELSE 0
        END
    ) AS TotalAbsent

FROM Batch B

INNER JOIN Course C
    ON B.Course_ID = C.Course_ID

LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID

LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID

GROUP BY
    C.Course_Name,
    B.Batch_Name;