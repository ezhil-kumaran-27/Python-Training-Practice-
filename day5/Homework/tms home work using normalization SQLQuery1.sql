CREATE DATABASE TMS_DB;
GO
USE TMS_DB;
GO


USE TMS_DB;
GO

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    City VARCHAR(100) NOT NULL,
    Created_At DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Description VARCHAR(255),
    Fee DECIMAL(10,2) NOT NULL
        CHECK (Fee > 0),
    Duration_Weeks INT NOT NULL
        CHECK (Duration_Weeks > 0)
);
GO


CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE
);
GO


CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Capacity INT NOT NULL DEFAULT 30
        CHECK (Capacity > 0),
    Status VARCHAR(20) NOT NULL DEFAULT 'Active'
        CHECK (Status IN ('Active', 'Completed', 'Upcoming')),

    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),

    FOREIGN KEY (Trainer_ID)
        REFERENCES Trainer(Trainer_ID),

    CHECK (End_Date >= Start_Date)
);
GO

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Status VARCHAR(20) NOT NULL DEFAULT 'Active'
        CHECK (Status IN ('Active', 'Completed', 'Cancelled')),

    FOREIGN KEY (Learner_ID)
        REFERENCES Learner(Learner_ID),

    FOREIGN KEY (Batch_ID)
        REFERENCES Batch(Batch_ID),

    CONSTRAINT UQ_Learner_Batch
        UNIQUE (Learner_ID, Batch_ID)
);
GO

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Attendance_Status VARCHAR(10) NOT NULL DEFAULT 'Present'
        CHECK (Attendance_Status IN ('Present', 'Absent', 'Late')),

    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID),

    CONSTRAINT UQ_Enrollment_Date
        UNIQUE (Enrollment_ID, Attendance_Date)
);
GO

CREATE TABLE Assessment_Score (
    Assessment_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2) NOT NULL
        CHECK (Score >= 0),
    Max_Score DECIMAL(5,2) NOT NULL DEFAULT 100
        CHECK (Max_Score > 0),
    Assessment_Date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),

    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID),

    CHECK (Score <= Max_Score)
);
GO

SELECT name
FROM sys.tables
ORDER BY name;


INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Phone, City)
VALUES
(101, 'Amit', 'amit@gmail.com', '9876543210', 'Salem'),
(102, 'Nisha', 'nisha@gmail.com', '9876543211', 'Chennai'),
(103, 'Ravi', 'ravi@gmail.com', '9876543212', 'Salem'),
(104, 'Priya', 'priya@gmail.com', '9876543213', 'Coimbatore'),
(105, 'Karan', 'karan@gmail.com', '9876543214', 'Bangalore'),
(106, 'Divya', 'divya@gmail.com', '9876543215', 'Madurai');



INSERT INTO Course
(Course_ID, Course_Name, Description, Fee, Duration_Weeks)
VALUES
(201, 'Python Foundation', 'Python programming fundamentals', 5000, 8),
(202, 'Java Development', 'Java programming and OOP', 6500, 10),
(203, 'SQL Database', 'SQL Server and database fundamentals', 4000, 6);



INSERT INTO Trainer
(Trainer_ID, Trainer_Name, Email, Phone)
VALUES
(301, 'Bhavana', 'bhavana@gmail.com', '9000000001'),
(302, 'Amit Kumar', 'amitkumar@gmail.com', '9000000002'),
(303, 'Divya', 'trainerdivya@gmail.com', '9000000003');


INSERT INTO Batch
(Batch_ID, Batch_Name, Course_ID, Trainer_ID,
 Start_Date, End_Date, Capacity)
VALUES
(401, 'Python Batch 31', 201, 301, '2026-12-14', '2027-02-14', 30),
(402, 'Java Batch 32', 202, 302, '2026-12-15', '2027-03-01', 25),
(403, 'SQL Batch 33', 203, 303, '2026-12-16', '2027-01-27', 20);

INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID)
VALUES
(1001, 101, 401),
(1002, 102, 401),
(1003, 103, 402),
(1004, 104, 403),
(1005, 105, 403);

INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date, Attendance_Status)
VALUES
(5001, 1001, '2026-12-14', 'Present'),
(5002, 1001, '2026-12-15', 'Present'),
(5003, 1002, '2026-12-14', 'Absent'),
(5004, 1003, '2026-12-15', 'Present'),
(5005, 1004, '2026-12-16', 'Late'),
(5006, 1005, '2026-12-16', 'Present');

INSERT INTO Assessment_Score
(Assessment_ID, Enrollment_ID, Assessment_Name, Score, Max_Score)
VALUES
(6001, 1001, 'Python Test', 85, 100),
(6002, 1002, 'Python Test', 90, 100),
(6003, 1003, 'Java Test', 78, 100),
(6004, 1004, 'SQL Test', 92, 100),
(6005, 1005, 'SQL Test', 88, 100);
GO

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

SELECT *
FROM Learner
WHERE City = 'Salem';

SELECT *
FROM Learner
WHERE Learner_Name LIKE 'A%';

SELECT *
FROM Course
WHERE Fee > 4500;

UPDATE Learner
SET City = 'Chennai'
WHERE Learner_ID = 101;

SELECT *
FROM Learner
WHERE Learner_ID = 101;


DELETE FROM Learner
WHERE Learner_ID = 106;

SELECT *
FROM Learner
WHERE Learner_ID = 106;


SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name,
    T.Trainer_Name
FROM Enrollment E

INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID

INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID

INNER JOIN Course C
    ON B.Course_ID = C.Course_ID

INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;




SELECT
    L.Learner_Name,
    A.Attendance_Date,
    A.Attendance_Status,
    S.Assessment_Name,
    S.Score,
    S.Max_Score
FROM Enrollment E

INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID

LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID

LEFT JOIN Assessment_Score S
    ON E.Enrollment_ID = S.Enrollment_ID

ORDER BY L.Learner_Name;




INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID)
VALUES
(1006, 999, 401);

CREATE TABLE DataType_Demo (
    ID INT,
    Name VARCHAR(100),
    Joining_Date DATE,
    Fee DECIMAL(10,2),
    Is_Active BIT,
    Created_At DATETIME
);

INSERT INTO DataType_Demo
VALUES (
    101,
    'Amit',
    '2026-12-18',
    5000.50,
    1,
    '2026-12-18 09:30:00'
);

SELECT * FROM DataType_Demo;

CREATE TABLE Constraint_Demo (
    ID INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Age INT CHECK (Age >= 18),
    Is_Active BIT DEFAULT 1,
    Course_ID INT,
    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID)
);